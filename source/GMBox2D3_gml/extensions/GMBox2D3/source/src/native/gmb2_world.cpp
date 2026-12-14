// Worlds: creation, parameters, stepping, reading moves and events, snapshots, recordings and replays
#include "gmb2_common.h"

#include <cstdio>

using namespace gmb2;
using P = gm_enums::Box2DWorldParam;

namespace gmb2
{

// ---------------------------------------------------------------------------------------------------------------------
// Friction and bounce mixing (Box2DMix). Box2D calls these from its worker threads
// ---------------------------------------------------------------------------------------------------------------------

static float mixMean(float a, std::uint64_t, float b, std::uint64_t) { return sqrtf(a * b); }
static float mixMin(float a, std::uint64_t, float b, std::uint64_t) { return b2MinFloat(a, b); }
static float mixMax(float a, std::uint64_t, float b, std::uint64_t) { return b2MaxFloat(a, b); }
static float mixAverage(float a, std::uint64_t, float b, std::uint64_t) { return 0.5f * (a + b); }
static float mixMultiply(float a, std::uint64_t, float b, std::uint64_t) { return a * b; }

static void applyMix(World& w)
{
    static b2FrictionCallbackFcn* const mixes[] = {mixMean, mixMin, mixMax, mixAverage, mixMultiply};
    b2World_SetFrictionCallback(w.id, mixes[w.frictionMix]);
    b2World_SetRestitutionCallback(w.id, w.restitutionMix == 0 ? mixMax : mixes[w.restitutionMix]);
}

static int workersIn(double count)
{
#ifdef __EMSCRIPTEN__
    (void)count; // no threads in the WASM build
    return 1;
#else
    return b2ClampInt((int)b2ClampFloat((float)count, 1, B2_MAX_WORKERS), 1, B2_MAX_WORKERS);
#endif
}

static double createWorld(const b2WorldDef& def, double scale, const char* who)
{
    const b2WorldId id = b2CreateWorld(&def);
    if (B2_IS_NULL(id))
    {
        fail(LimitReached, who, "at most %d worlds at once", B2_MAX_WORLDS - 1);
        return 0;
    }
    World* w = adoptWorld(id, scale);
    w->maxWorkers = b2World_GetWorkerCount(id);
    ok();
    return packWorld(*w);
}

static bool goodScale(double scale, const char* who)
{
    if (allFinite(scale) && scale >= 0.01 && scale <= 100000) return true;
    fail(InvalidArgument, who, "pixels_per_metre is %g (0.01 - 100000 allowed; 32 is usual)", scale);
    return false;
}

// Runs one step and collects what it did
static void step(World& w, float dt, int subSteps)
{
    b2World_Step(w.id, dt, subSteps);
    collectStep(w, dt);
}

static World* steppable(double world, const char* who)
{
    World* w = getWorld(world);
    if (w != nullptr && w->replay)
    {
        fail(NotSupported, who, "this world belongs to a replay: use box2d_replay_step");
        return nullptr;
    }
    return w;
}

static void stepFixed(World& w) { step(w, (float)(1.0 / w.hz), w.subSteps); }

// Takes the fixed steps that are due out of the accumulator
static int due(World& w, double seconds)
{
    beginPhase(w);
    w.acc += seconds;
    // A little slack, so 1/60 + 1/60 + ... makes whole steps however it is cut up. It stays in the accumulator (slightly
    // below 0), so the next updates pay it back
    const double steps = w.acc * w.hz + 1.0e-3;
    int n = steps >= 1.0e6 ? 1000000 : (int)std::floor(steps);
    w.acc -= (double)n / w.hz;
    if (n > w.maxSteps)
    {
        n = w.maxSteps; // a long hitch: the rest of the time is dropped instead of making the next frames slow as well
        w.acc = 0;
    }
    return n;
}

} // namespace gmb2

double box2d_world_create(double gravity_x, double gravity_y, double pixels_per_metre)
{
    GMB2_FINITE_0(gravity_x, gravity_y);
    if (!goodScale(pixels_per_metre, __func__)) return 0;
    b2WorldDef def = b2DefaultWorldDef();
    def.gravity = {(float)(gravity_x / pixels_per_metre), (float)(gravity_y / pixels_per_metre)};
    def.workerCount = 1;
    return createWorld(def, pixels_per_metre, __func__);
}

double box2d_world_create_def(const gm_structs::Box2DWorldDef& d)
{
    const double scale = d.pixels_per_metre.value_or(32.0);
    if (!goodScale(scale, __func__)) return 0;
    const double inv = 1.0 / scale;
    b2WorldDef def = b2DefaultWorldDef();
    const double gx = d.gravity_x.value_or(0.0), gy = d.gravity_y.value_or(10.0 * scale);
    const double hz = d.fixed_hz.value_or(60.0);
    GMB2_FINITE_0(gx, gy, hz, d.restitution_threshold.value_or(0), d.hit_event_threshold.value_or(0), d.contact_hertz.value_or(0),
                  d.contact_damping.value_or(0), d.contact_push_speed.value_or(0), d.max_linear_speed.value_or(1));
    if (hz < 1 || hz > 1000) { fail(InvalidArgument, __func__, "fixed_hz is %g (1 - 1000 allowed)", hz); return 0; }
    if (d.max_linear_speed.value_or(1) <= 0) { fail(InvalidArgument, __func__, "max_linear_speed must be more than 0"); return 0; }
    def.gravity = {(float)(gx * inv), (float)(gy * inv)};
    def.workerCount = workersIn(d.workers.value_or(1));
    def.enableSleep = d.sleeping.value_or(true);
    def.enableContinuous = d.continuous.value_or(true);
    if (d.restitution_threshold) def.restitutionThreshold = (float)(*d.restitution_threshold * inv);
    if (d.hit_event_threshold) def.hitEventThreshold = (float)(*d.hit_event_threshold * inv);
    if (d.contact_hertz) def.contactHertz = (float)*d.contact_hertz;
    if (d.contact_damping) def.contactDampingRatio = (float)*d.contact_damping;
    if (d.contact_push_speed) def.contactSpeed = (float)(*d.contact_push_speed * inv);
    if (d.max_linear_speed) def.maximumLinearSpeed = (float)(*d.max_linear_speed * inv);
    const auto room = [](const std::optional<std::int32_t>& v) { return b2ClampInt(v.value_or(0), 0, 1 << 20); };
    def.capacity.dynamicBodyCount = room(d.body_capacity);
    def.capacity.dynamicShapeCount = room(d.shape_capacity);
    def.capacity.contactCount = room(d.contact_capacity);
    const double handle = createWorld(def, scale, __func__);
    if (handle != 0)
    {
        World& w = *getWorld(handle);
        w.hz = hz;
        w.subSteps = b2ClampInt(d.sub_steps.value_or(4), 1, 64);
        w.maxSteps = b2ClampInt(d.max_steps.value_or(8), 1, 1000);
    }
    return handle;
}

std::int32_t box2d_world_destroy(double world)
{
    World* w = steppable(world, __func__);
    if (w == nullptr) return lastErrorCode();
    dropWorld(w->index);
    return ok();
}

double box2d_world_get(double world, std::int32_t param)
{
    World* w = getWorld(world);
    if (w == nullptr) return 0;
    const b2WorldId id = w->id;
    float hertz, damping, push;
    switch ((P)param)
    {
    case P::GravityX: return w->out(b2World_GetGravity(id).x);
    case P::GravityY: return w->out(b2World_GetGravity(id).y);
    case P::PixelsPerMetre: return w->scale;
    case P::FixedHz: return w->hz;
    case P::SubSteps: return w->subSteps;
    case P::MaxSteps: return w->maxSteps;
    case P::Alpha: return w->alpha();
    case P::Steps: return w->steps;
    case P::Time: return w->time;
    case P::Sleeping: return b2World_IsSleepingEnabled(id);
    case P::Continuous: return b2World_IsContinuousEnabled(id);
    case P::WarmStarting: return b2World_IsWarmStartingEnabled(id);
    case P::Simd: return gmb2_SimdWidth(id);
    case P::Workers: return b2World_GetWorkerCount(id);
    case P::RestitutionThreshold: return w->out(b2World_GetRestitutionThreshold(id));
    case P::RestitutionIterations: return b2World_GetRestitutionIterations(id);
    case P::RestitutionPropagation: return b2World_IsRestitutionPropagationEnabled(id);
    case P::HitEventThreshold: return w->out(b2World_GetHitEventThreshold(id));
    case P::ContactHertz: b2World_GetContactTuning(id, &hertz, &damping, &push); return (double)hertz;
    case P::ContactDamping: b2World_GetContactTuning(id, &hertz, &damping, &push); return (double)damping;
    case P::ContactPushSpeed: b2World_GetContactTuning(id, &hertz, &damping, &push); return w->out(push);
    case P::ContactRecycleDistance: return w->out(b2World_GetContactRecycleDistance(id));
    case P::MaxLinearSpeed: return w->out(b2World_GetMaxLinearSpeed(id));
    case P::FrictionMix: return w->frictionMix;
    case P::RestitutionMix: return w->restitutionMix;
    case P::BodyCount: return b2World_GetCounters(id).bodyCount;
    case P::AwakeBodyCount: return b2World_GetAwakeBodyCount(id);
    case P::ShapeCount: return b2World_GetCounters(id).shapeCount;
    case P::ContactCount: return b2World_GetCounters(id).contactCount;
    case P::JointCount: return b2World_GetCounters(id).jointCount;
    case P::IslandCount: return b2World_GetCounters(id).islandCount;
    case P::ByteCount: return (double)b2World_GetCounters(id).byteCount;
    case P::StepMs: return (double)b2World_GetProfile(id).step;
    }
    fail(InvalidArgument, __func__, "%d is not a Box2DWorldParam", param);
    return 0;
}

std::int32_t box2d_world_set(double world, std::int32_t param, double value)
{
    World* w = steppable(world, __func__);
    if (w == nullptr) return lastErrorCode();
    GMB2_FINITE(value);
    const b2WorldId id = w->id;
    const bool on = value > 0.5;
    const float f = (float)value;
    float hertz, damping, push;
    b2World_GetContactTuning(id, &hertz, &damping, &push);
    const auto range = [&](double lo, double hi) {
        if (value >= lo && value <= hi) return true;
        fail(InvalidArgument, "box2d_world_set", "%g is out of range (%g - %g) for parameter %d", value, lo, hi, param);
        return false;
    };
    switch ((P)param)
    {
    case P::GravityX:
    case P::GravityY:
    {
        b2Vec2 g = b2World_GetGravity(id);
        ((P)param == P::GravityX ? g.x : g.y) = w->in(value);
        b2World_SetGravity(id, g);
        return Ok;
    }
    case P::FixedHz:
        if (!range(1, 1000)) return InvalidArgument;
        w->hz = value;
        return Ok;
    case P::SubSteps:
        if (!range(1, 64)) return InvalidArgument;
        w->subSteps = (int)value;
        return Ok;
    case P::MaxSteps:
        if (!range(1, 1000)) return InvalidArgument;
        w->maxSteps = (int)value;
        return Ok;
    case P::Sleeping: b2World_EnableSleeping(id, on); return Ok;
    case P::Continuous: b2World_EnableContinuous(id, on); return Ok;
    case P::WarmStarting: b2World_EnableWarmStarting(id, on); return Ok;
    case P::Simd:
        if (!range(1, 8)) return InvalidArgument;
        b2World_EnableSSE2Fallback(id, value < 8);
        return Ok;
    case P::Workers:
        if (value > 1 && value > w->maxWorkers)
            return fail(NotSupported, __func__, "this world was made with %d workers: set workers in the Box2DWorldDef", w->maxWorkers);
        b2World_SetWorkerCount(id, b2ClampInt((int)value, 1, w->maxWorkers));
        return Ok;
    case P::RestitutionThreshold:
        if (!range(0, 1e9)) return InvalidArgument;
        b2World_SetRestitutionThreshold(id, w->in(value));
        return Ok;
    case P::RestitutionIterations:
        if (!range(0, 63)) return InvalidArgument;
        b2World_SetRestitutionIterations(id, (int)value);
        return Ok;
    case P::RestitutionPropagation: b2World_EnableRestitutionPropagation(id, on); return Ok;
    case P::HitEventThreshold:
        if (!range(0, 1e9)) return InvalidArgument;
        b2World_SetHitEventThreshold(id, w->in(value));
        return Ok;
    case P::ContactHertz:
        if (!range(0, 1000)) return InvalidArgument;
        b2World_SetContactTuning(id, f, damping, push);
        return Ok;
    case P::ContactDamping:
        if (!range(0, 1000)) return InvalidArgument;
        b2World_SetContactTuning(id, hertz, f, push);
        return Ok;
    case P::ContactPushSpeed:
        if (!range(0, 1e9)) return InvalidArgument;
        b2World_SetContactTuning(id, hertz, damping, w->in(value));
        return Ok;
    case P::ContactRecycleDistance:
        if (!range(0, 1e9)) return InvalidArgument;
        b2World_SetContactRecycleDistance(id, w->in(value));
        return Ok;
    case P::MaxLinearSpeed:
        if (value <= 0) return fail(InvalidArgument, __func__, "MaxLinearSpeed must be more than 0");
        b2World_SetMaxLinearSpeed(id, w->in(value));
        return Ok;
    case P::FrictionMix:
    case P::RestitutionMix:
        if (!range(0, 4)) return InvalidArgument;
        ((P)param == P::FrictionMix ? w->frictionMix : w->restitutionMix) = (int)value;
        applyMix(*w);
        return Ok;
    case P::PixelsPerMetre: case P::Alpha: case P::Steps: case P::Time: case P::BodyCount: case P::AwakeBodyCount:
    case P::ShapeCount: case P::ContactCount: case P::JointCount: case P::IslandCount: case P::ByteCount: case P::StepMs:
        return fail(NotSupported, __func__, "parameter %d is read only", param);
    }
    return fail(InvalidArgument, __func__, "%d is not a Box2DWorldParam", param);
}

// ---------------------------------------------------------------------------------------------------------------------
// Stepping
// ---------------------------------------------------------------------------------------------------------------------

std::int32_t box2d_world_step(double world, double seconds, std::int32_t sub_steps)
{
    World* w = steppable(world, __func__);
    if (w == nullptr) return lastErrorCode();
    if (!allFinite(seconds) || seconds < 0 || seconds > 1)
        return fail(InvalidArgument, __func__, "seconds is %g (0 - 1 allowed; 1 / 60 is usual)", seconds);
    beginPhase(*w);
    w->interp = false;
    w->pending = 0;
    step(*w, (float)seconds, b2ClampInt(sub_steps, 1, 64));
    return Ok;
}

std::int32_t box2d_world_update_begin(double world, double seconds)
{
    World* w = steppable(world, __func__);
    if (w == nullptr) return 0;
    if (!allFinite(seconds) || seconds < 0) { fail(InvalidArgument, __func__, "seconds is %g", seconds); return 0; }
    w->pending = due(*w, seconds);
    w->interp = w->pending == 0; // game logic inside the steps reads exact positions
    return w->pending;
}

std::int32_t box2d_world_update_step(double world)
{
    World* w = steppable(world, __func__);
    if (w == nullptr) return lastErrorCode();
    if (w->pending <= 0) return fail(InvalidArgument, __func__, "call it as many times as box2d_world_update_begin said");
    stepFixed(*w);
    w->pending -= 1;
    if (w->pending == 0) w->interp = true;
    return Ok;
}

std::int32_t box2d_world_update(double world, double seconds)
{
    World* w = steppable(world, __func__);
    if (w == nullptr) return 0;
    if (!allFinite(seconds) || seconds < 0) { fail(InvalidArgument, __func__, "seconds is %g", seconds); return 0; }
    const int n = due(*w, seconds);
    for (int i = 0; i < n; ++i) stepFixed(*w);
    w->pending = 0;
    w->interp = true;
    return n;
}

// ---------------------------------------------------------------------------------------------------------------------
// Moves and events
// ---------------------------------------------------------------------------------------------------------------------

std::int32_t box2d_world_count_moves(double world)
{
    World* w = getWorld(world);
    if (w == nullptr) return 0;
    int n = 0;
    for (const int i : w->moving) n += !w->bodies[(std::size_t)i].dead;
    return n;
}

namespace
{
struct Move
{
    std::int32_t user;
    float x, y, angle;
};
static_assert(sizeof(Move) == 16, "move records are 16 bytes");
struct MoveExt
{
    std::int32_t user;
    float x, y, angle;
    double body;
    float vx, vy;
};
static_assert(sizeof(MoveExt) == 32, "extended move records are 32 bytes");
} // namespace

std::int32_t box2d_world_read_moves(double world, GMBuffer buffer, std::int32_t offset)
{
    World* w = getWorld(world);
    if (w == nullptr) return 0;
    GMB2_RECORDS(out, buffer, offset, sizeof(Move));
    for (const int i : w->moving)
    {
        const BodyX& x = w->bodies[(std::size_t)i];
        if (x.dead) continue;
        const b2Transform t = renderTransform(*w, x);
        if (!out.push(Move{x.user, (float)w->out(t.p.x), (float)w->out(t.p.y), (float)angleOut(t.q)})) break;
    }
    return out.finish(__func__);
}

std::int32_t box2d_world_read_moves_ext(double world, GMBuffer buffer, std::int32_t offset)
{
    World* w = getWorld(world);
    if (w == nullptr) return 0;
    GMB2_RECORDS(out, buffer, offset, sizeof(MoveExt));
    for (const int i : w->moving)
    {
        const BodyX& x = w->bodies[(std::size_t)i];
        if (x.dead) continue;
        const b2BodyId id = {i + 1, (std::uint16_t)w->index, (std::uint16_t)x.gen};
        const b2Transform t = renderTransform(*w, x);
        const b2Vec2 v = b2Body_GetLinearVelocity(id);
        if (!out.push(MoveExt{x.user, (float)w->out(t.p.x), (float)w->out(t.p.y), (float)angleOut(t.q), pack(id), (float)w->out(v.x),
                              (float)w->out(v.y)})) break;
    }
    return out.finish(__func__);
}

std::int32_t box2d_world_count_events(double world, std::int32_t kinds)
{
    World* w = getWorld(world);
    if (w == nullptr) return 0;
    int n = 0;
    for (const Event& e : w->events) n += (e.kind & kinds) != 0;
    return n;
}

std::int32_t box2d_world_read_events(double world, std::int32_t kinds, GMBuffer buffer, std::int32_t offset)
{
    World* w = getWorld(world);
    if (w == nullptr) return 0;
    GMB2_RECORDS(out, buffer, offset, sizeof(Event));
    for (const Event& e : w->events)
        if ((e.kind & kinds) != 0 && !out.push(e)) break;
    return out.finish(__func__);
}

std::int32_t box2d_world_explode(double world, double x, double y, double radius, double falloff, double impulse_per_length, double mask)
{
    World* w = steppable(world, __func__);
    if (w == nullptr) return lastErrorCode();
    GMB2_FINITE(x, y, radius, falloff, impulse_per_length, mask);
    if (radius < 0 || falloff < 0) return fail(InvalidArgument, __func__, "radius and falloff can't be negative");
    b2ExplosionDef def = b2DefaultExplosionDef();
    def.position = w->in(x, y);
    def.radius = w->in(radius);
    def.falloff = w->in(falloff);
    def.impulsePerLength = (float)impulse_per_length; // kg * px / s per px = kg * m / s per m
    def.maskBits = bitsIn(mask);
    b2World_Explode(w->id, &def);
    return Ok;
}

gm_structs::Box2DRect box2d_world_get_bounds(double world)
{
    World* w = getWorld(world);
    if (w == nullptr || b2World_GetCounters(w->id).shapeCount == 0) return {};
    return rectOut(*w, b2World_GetBounds(w->id));
}

gm_structs::Box2DProfile box2d_world_get_profile(double world)
{
    World* w = getWorld(world);
    if (w == nullptr) return {};
    const b2Profile p = b2World_GetProfile(w->id);
    gm_structs::Box2DProfile r = {};
#define GMB2_COPY(a, b) r.a = (double)p.b
    GMB2_COPY(step, step); GMB2_COPY(pairs, pairs); GMB2_COPY(collide, collide); GMB2_COPY(solve, solve);
    GMB2_COPY(solver_setup, solverSetup); GMB2_COPY(constraints, constraints); GMB2_COPY(prepare_constraints, prepareConstraints);
    GMB2_COPY(integrate_velocities, integrateVelocities); GMB2_COPY(warm_start, warmStart); GMB2_COPY(solve_impulses, solveImpulses);
    GMB2_COPY(integrate_positions, integratePositions); GMB2_COPY(relax_impulses, relaxImpulses); GMB2_COPY(restitution, restitution);
    GMB2_COPY(store_impulses, storeImpulses); GMB2_COPY(split_islands, splitIslands); GMB2_COPY(transforms, transforms);
    GMB2_COPY(sensor_hits, sensorHits); GMB2_COPY(joint_events, jointEvents); GMB2_COPY(hit_events, hitEvents); GMB2_COPY(refit, refit);
    GMB2_COPY(bullets, bullets); GMB2_COPY(sleep_islands, sleepIslands); GMB2_COPY(sensors, sensors);
#undef GMB2_COPY
    return r;
}

std::string box2d_world_get_hash(double world)
{
    World* w = getWorld(world);
    if (w == nullptr) return {};
    char text[24];
    std::snprintf(text, sizeof(text), "%016llx", (unsigned long long)b2World_GetStateHash(w->id));
    return text;
}

std::int32_t box2d_world_rebuild_static_tree(double world)
{
    World* w = steppable(world, __func__);
    if (w == nullptr) return lastErrorCode();
    b2World_RebuildStaticTree(w->id);
    return Ok;
}

// ---------------------------------------------------------------------------------------------------------------------
// Snapshots: our header and tables, then Box2D's image. A checksum covers all of it, because Box2D trusts its image
// ---------------------------------------------------------------------------------------------------------------------

namespace
{
constexpr std::uint32_t kMagic = 0x53324247; // "GB2S"
constexpr std::int32_t kVersion = 1;

struct SnapHeader
{
    std::uint32_t magic;
    std::int32_t version;
    std::int32_t size; // all of it
    std::uint32_t check;
    double scale, hz, acc, time;
    std::uint32_t steps;
    std::int32_t subSteps, maxSteps, frictionMix, restitutionMix, interp;
    float dt;
    std::int32_t bodies, shapes, joints, characters, image, layout, zero;
};

// Snapshots hold raw tables: refuse one from a build that lays them out differently
constexpr std::int32_t kLayout = (std::int32_t)(sizeof(void*) + 256 * sizeof(BodyX) + 65536 * sizeof(ShapeX)) ^ (std::int32_t)(sizeof(Character) << 20);

std::uint32_t checksum(const std::uint8_t* p, int n)
{
    std::uint32_t a = 1, b = 0; // Adler-32 in blocks
    while (n > 0)
    {
        int k = n < 5552 ? n : 5552;
        n -= k;
        while (k-- > 0) { a += *p++; b += a; }
        a %= 65521;
        b %= 65521;
    }
    return b << 16 | a;
}

int tablesSize(const World& w)
{
    return (int)(sizeof(SnapHeader) + w.bodies.size() * sizeof(BodyX) + w.shapes.size() * sizeof(ShapeX) + w.joints.size() * sizeof(JointX) +
                 w.characters.size() * sizeof(Character));
}

template <typename T> std::uint8_t* put(std::uint8_t* p, const std::vector<T>& v)
{
    if (!v.empty()) std::memcpy(p, v.data(), v.size() * sizeof(T));
    return p + v.size() * sizeof(T);
}
template <typename T> const std::uint8_t* take(const std::uint8_t* p, std::vector<T>& v, int n)
{
    v.resize((std::size_t)n);
    if (n > 0) std::memcpy(v.data(), p, (std::size_t)n * sizeof(T));
    return p + (std::size_t)n * sizeof(T);
}

bool openSnapshot(const GMBuffer& b, int offset, int size, SnapHeader& h, const std::uint8_t*& p, const char* who)
{
    if (offset < 0 || size < 0 || b.data() == nullptr || (std::uint64_t)offset + (std::uint64_t)size > b.length())
    {
        fail(InvalidArgument, who, "offset + size is outside the buffer");
        return false;
    }
    p = (const std::uint8_t*)b.data() + offset;
    reading(p, (std::size_t)size);
    if (size >= (int)sizeof(SnapHeader)) std::memcpy(&h, p, sizeof(h));
    if (size < (int)sizeof(SnapHeader) || h.magic != kMagic)
    {
        fail(InvalidData, who, "this is not a snapshot");
        return false;
    }
    if (h.version != kVersion || h.layout != kLayout)
    {
        fail(InvalidData, who, "this snapshot comes from another version or kind of device");
        return false;
    }
    const std::int64_t need = (std::int64_t)sizeof(SnapHeader) + (std::int64_t)h.bodies * (std::int64_t)sizeof(BodyX) +
                              (std::int64_t)h.shapes * (std::int64_t)sizeof(ShapeX) + (std::int64_t)h.joints * (std::int64_t)sizeof(JointX) +
                              (std::int64_t)h.characters * (std::int64_t)sizeof(Character) + h.image;
    if (h.bodies < 0 || h.shapes < 0 || h.joints < 0 || h.characters < 0 || h.image <= 0 || need != h.size || h.size > size ||
        checksum(p + 16, h.size - 16) != h.check)
    {
        fail(InvalidData, who, "the snapshot is damaged or cut short");
        return false;
    }
    return true;
}

void loadTables(World& w, const SnapHeader& h, const std::uint8_t* p)
{
    w.scale = h.scale;
    w.inv = 1.0 / h.scale;
    w.hz = h.hz;
    w.acc = h.acc;
    w.time = h.time;
    w.steps = h.steps;
    w.subSteps = h.subSteps;
    w.maxSteps = h.maxSteps;
    w.frictionMix = h.frictionMix;
    w.restitutionMix = h.restitutionMix;
    w.interp = h.interp != 0;
    w.dt = h.dt;
    w.pending = 0;
    w.stepInPhase = 0;
    w.events.clear();
    p = take(p + sizeof(SnapHeader), w.bodies, h.bodies);
    p = take(p, w.shapes, h.shapes);
    p = take(p, w.joints, h.joints);
    take(p, w.characters, h.characters);
    for (Character& c : w.characters) if (B2_IS_NON_NULL(c.ground)) c.ground.world0 = (std::uint16_t)w.index;
    // everything may have jumped: report every body once
    w.moving.clear();
    w.quads = 0;
    bool oneWay = false;
    for (std::size_t i = 0; i < w.bodies.size(); ++i)
    {
        BodyX& x = w.bodies[i];
        x.inList = x.gen >= 0 && !x.dead;
        x.settled = 0;
        if (x.inList) w.moving.push_back((int)i);
        w.quads += x.inList && x.quad.on;
    }
    for (const ShapeX& s : w.shapes) oneWay = oneWay || s.oneWay.x != 0.0f || s.oneWay.y != 0.0f;
    if (oneWay) ensurePreSolve(w);
    if (w.frictionMix != 0 || w.restitutionMix != 0) applyMix(w);
}
} // namespace

std::int32_t box2d_world_snapshot_size(double world)
{
    World* w = getWorld(world);
    return w == nullptr ? 0 : tablesSize(*w) + b2World_GetSnapshot(w->id, nullptr, 0);
}

std::int32_t box2d_world_snapshot_save(double world, GMBuffer buffer, std::int32_t offset)
{
    World* w = getWorld(world);
    if (w == nullptr) return 0;
    if (offset < 0 || (std::uint64_t)offset > buffer.length() || buffer.data() == nullptr)
    {
        fail(InvalidArgument, __func__, "offset is outside the buffer");
        return 0;
    }
    const int tables = tablesSize(*w);
    const std::int64_t room = (std::int64_t)buffer.length() - offset - tables;
    std::uint8_t* start = (std::uint8_t*)buffer.data() + offset;
    const int image = room > 0 ? b2World_GetSnapshot(w->id, start + tables, (int)(room < INT32_MAX ? room : INT32_MAX)) : INT32_MAX;
    if ((std::int64_t)image > room)
    {
        fail(BufferTooSmall, __func__, "the buffer needs %d bytes (box2d_world_snapshot_size)", tables + b2World_GetSnapshot(w->id, nullptr, 0));
        return 0;
    }
    SnapHeader h = {};
    h.magic = kMagic;
    h.version = kVersion;
    h.size = tables + image;
    h.scale = w->scale;
    h.hz = w->hz;
    h.acc = w->acc;
    h.time = w->time;
    h.steps = w->steps;
    h.subSteps = w->subSteps;
    h.maxSteps = w->maxSteps;
    h.frictionMix = w->frictionMix;
    h.restitutionMix = w->restitutionMix;
    h.interp = w->interp;
    h.dt = w->dt;
    h.bodies = (int)w->bodies.size();
    h.shapes = (int)w->shapes.size();
    h.joints = (int)w->joints.size();
    h.characters = (int)w->characters.size();
    h.image = image;
    h.layout = kLayout;
    std::uint8_t* p = put(start + sizeof(SnapHeader), w->bodies);
    p = put(p, w->shapes);
    p = put(p, w->joints);
    put(p, w->characters);
    std::memcpy(start, &h, sizeof(h));
    h.check = checksum(start + 16, h.size - 16);
    std::memcpy(start, &h, sizeof(h));
    written(start, (std::size_t)h.size);
    return h.size;
}

std::int32_t box2d_world_snapshot_restore(double world, GMBuffer buffer, std::int32_t offset, std::int32_t size)
{
    World* w = steppable(world, __func__);
    if (w == nullptr) return lastErrorCode();
    if (w->isRecording) return fail(NotSupported, __func__, "stop the recording first");
    SnapHeader h = {};
    const std::uint8_t* p;
    if (!openSnapshot(buffer, offset, size, h, p, __func__)) return lastErrorCode();
    if (!b2World_RestoreFromSnapshot(w->id, p + (h.size - h.image), h.image))
        return fail(InvalidData, __func__, "Box2D refused the snapshot");
    loadTables(*w, h, p);
    return ok();
}

double box2d_world_create_from_snapshot(GMBuffer buffer, std::int32_t offset, std::int32_t size)
{
    SnapHeader h = {};
    const std::uint8_t* p;
    if (!openSnapshot(buffer, offset, size, h, p, __func__)) return 0;
    const b2WorldId id = b2CreateWorldFromSnapshot(p + (h.size - h.image), h.image, 1);
    if (!b2World_IsValid(id)) { fail(InvalidData, __func__, "Box2D refused the snapshot, or there are too many worlds"); return 0; }
    World* w = adoptWorld(id, h.scale);
    loadTables(*w, h, p);
    ok();
    return packWorld(*w);
}

// ---------------------------------------------------------------------------------------------------------------------
// Recordings and replays
// ---------------------------------------------------------------------------------------------------------------------

std::int32_t box2d_world_record_start(double world)
{
    World* w = steppable(world, __func__);
    if (w == nullptr) return lastErrorCode();
    if (w->isRecording) return fail(InvalidArgument, __func__, "this world is being recorded already");
    if (w->preSolve) return fail(NotSupported, __func__, "Box2D can't record worlds with one-way shapes");
    if (w->frictionMix != 0 || w->restitutionMix != 0) return fail(NotSupported, __func__, "Box2D can't record worlds with a FrictionMix or RestitutionMix");
    if (w->recording != nullptr) b2DestroyRecording(w->recording);
    w->recording = b2CreateRecording(0);
    b2World_StartRecording(w->id, w->recording);
    w->isRecording = true;
    return Ok;
}

std::int32_t box2d_world_record_stop(double world)
{
    World* w = getWorld(world);
    if (w == nullptr) return 0;
    if (!w->isRecording) { fail(InvalidArgument, __func__, "this world is not being recorded"); return 0; }
    b2World_StopRecording(w->id);
    w->isRecording = false;
    return b2Recording_GetSize(w->recording);
}

std::int32_t box2d_world_record_save(double world, GMBuffer buffer, std::int32_t offset)
{
    World* w = getWorld(world);
    if (w == nullptr) return 0;
    if (w->recording == nullptr || w->isRecording) { fail(InvalidArgument, __func__, "no finished recording (box2d_world_record_stop)"); return 0; }
    const int size = b2Recording_GetSize(w->recording);
    if (offset < 0 || buffer.data() == nullptr || (std::uint64_t)offset + (std::uint64_t)size > buffer.length())
    {
        fail(BufferTooSmall, __func__, "the recording is %d bytes", size);
        return 0;
    }
    std::memcpy((std::uint8_t*)buffer.data() + offset, b2Recording_GetData(w->recording), (std::size_t)size);
    written((std::uint8_t*)buffer.data() + offset, (std::size_t)size);
    return size;
}

namespace gmb2
{
struct Replay
{
    b2Replay* player = nullptr;
    int world = -1;
};
static std::vector<Replay> s_replays;

static Replay* getReplay(int number)
{
    if (number >= 1 && number <= (int)s_replays.size() && s_replays[(std::size_t)number - 1].player != nullptr)
    {
        ok();
        return &s_replays[(std::size_t)number - 1];
    }
    fail(InvalidHandle, nullptr, "%d is not an open replay", number);
    return nullptr;
}

static void closeReplay(Replay& r)
{
    if (r.player == nullptr) return;
    dropWorld(r.world); // ours only: the player destroys the Box2D world
    b2DestroyReplay(r.player);
    r = Replay();
}

void destroyReplays()
{
    for (Replay& r : s_replays) closeReplay(r);
    s_replays.clear();
}
} // namespace gmb2

std::int32_t box2d_replay_create(GMBuffer buffer, std::int32_t offset, std::int32_t size, double pixels_per_metre)
{
    if (!goodScale(pixels_per_metre, __func__)) return 0;
    if (offset < 0 || size < 0 || buffer.data() == nullptr || (std::uint64_t)offset + (std::uint64_t)size > buffer.length())
    {
        fail(InvalidArgument, __func__, "offset + size is outside the buffer");
        return 0;
    }
    reading((const std::uint8_t*)buffer.data() + offset, (std::size_t)size);
    Replay r;
    r.player = b2CreateReplay((const std::uint8_t*)buffer.data() + offset, size, 1);
    if (r.player == nullptr)
    {
        fail(InvalidData, __func__, "not a recording of this version (a 64-bit device can't replay one from a 32-bit device or a browser)");
        return 0;
    }
    World* w = adoptWorld(b2Replay_GetWorldId(r.player), pixels_per_metre);
    w->replay = true;
    r.world = w->index;
    resync(*w);
    std::size_t slot = 0;
    while (slot < s_replays.size() && s_replays[slot].player != nullptr) ++slot;
    if (slot == s_replays.size()) s_replays.emplace_back();
    s_replays[slot] = r;
    ok();
    return (int)slot + 1;
}

bool box2d_replay_step(std::int32_t replay)
{
    Replay* r = getReplay(replay);
    if (r == nullptr) return false;
    const bool stepped = b2Replay_StepFrame(r->player);
    World& w = *g_worlds[r->world];
    if (stepped)
    {
        resync(w);
        w.steps = (std::uint32_t)b2Replay_GetFrame(r->player);
    }
    ok();
    return stepped;
}

std::int32_t box2d_replay_seek(std::int32_t replay, std::int32_t frame)
{
    Replay* r = getReplay(replay);
    if (r == nullptr) return lastErrorCode();
    const int count = b2Replay_GetInfo(r->player).frameCount;
    if (frame < 0 || frame > count) return fail(InvalidArgument, __func__, "step %d of %d", frame, count);
    if (frame == 0) b2Replay_Restart(r->player);
    else b2Replay_SeekFrame(r->player, frame);
    World& w = *g_worlds[r->world];
    resync(w);
    w.steps = (std::uint32_t)b2Replay_GetFrame(r->player);
    return ok();
}

gm_structs::Box2DReplayInfo box2d_replay_get_info(std::int32_t replay)
{
    Replay* r = getReplay(replay);
    if (r == nullptr) return {};
    const b2ReplayInfo info = b2Replay_GetInfo(r->player);
    gm_structs::Box2DReplayInfo out = {};
    out.world = packWorld(*g_worlds[r->world]);
    out.frame = b2Replay_GetFrame(r->player);
    out.frame_count = info.frameCount;
    out.at_end = b2Replay_IsAtEnd(r->player);
    out.diverged = b2Replay_HasDiverged(r->player);
    out.diverge_frame = b2Replay_GetDivergeFrame(r->player);
    out.time_step = (double)info.timeStep;
    return out;
}

std::int32_t box2d_replay_destroy(std::int32_t replay)
{
    Replay* r = getReplay(replay);
    if (r == nullptr) return lastErrorCode();
    closeReplay(*r);
    return ok();
}
