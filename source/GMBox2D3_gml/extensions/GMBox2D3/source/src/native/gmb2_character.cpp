// A platform character on Box2D's geometric mover: a capsule that is cast and pushed out of the world. Not a body.
// The movement model follows the GeometricMover of Box2D's samples (Quake's ground and air movement plus a spring that
// holds the capsule above the ground, so it climbs steps). Added here: moving platforms, one-way platforms, coyote time,
// jump buffer, fall speed limit, slope limit, walls and ceiling.
#include "gmb2_common.h"

using namespace gmb2;
using CP = gm_enums::Box2DCharacterParam;

namespace gmb2
{

constexpr float kSlop = 0.005f;
constexpr int kMaxPlanes = 16;

static b2Capsule capsuleOf(const Character& c)
{
    const float half = b2MaxFloat(0.5f * (c.height - 2.0f * c.radius), 0.0f);
    return {{0, -half}, {0, half}, c.radius};
}

// What the callbacks need
struct Mover
{
    World* w;
    b2Vec2 pos;
    b2Capsule capsule;
    b2Vec2 velocity; // in the world
    bool drop;
    b2QueryFilter filter;

    b2CollisionPlane planes[kMaxPlanes];
    b2Vec2 points[kMaxPlanes];
    b2ShapeId shapes[kMaxPlanes];
    int count = 0;

    b2ShapeId groundShape = b2_nullShapeId;
    b2Vec2 groundPoint = {0, 0}, groundNormal = {0, 0};
    float groundFraction = 1;
};

// Is this shape solid for the mover? Sensors never are; one-way shapes only from their open side and while moving towards them
static bool solid(const Mover& m, b2ShapeId id)
{
    if (b2Shape_IsSensor(id)) return false;
    World& w = *m.w;
    const std::size_t i = (std::size_t)id.index1 - 1;
    if (!w.preSolve || i >= w.shapes.size()) return true;
    const ShapeX& s = w.shapes[i];
    if (s.gen != id.generation || (s.oneWay.x == 0.0f && s.oneWay.y == 0.0f)) return true;
    const b2BodyId body = b2Shape_GetBody(id);
    const b2Vec2 up = b2RotateVector(b2Body_GetRotation(body), s.oneWay);
    if (m.drop && up.y < -0.5f) return false;
    // the end of the capsule that arrives first
    const b2Vec2 end = b2Dot(m.capsule.center1, up) < b2Dot(m.capsule.center2, up) ? m.capsule.center1 : m.capsule.center2;
    const b2Vec2 p = b2Add(m.pos, end);
    if (b2Dot(b2Sub(m.velocity, b2Body_GetWorldPointVelocity(body, p)), up) > 0.05f) return false;
    const b2Vec2 d = b2Sub(p, b2Shape_GetClosestPoint(id, p));
    const float length = b2Length(d);
    return length > 1.0e-4f && b2Dot(d, up) > 0.5f * length;
}

static float groundCallback(b2ShapeId id, b2Pos point, b2Vec2 normal, float fraction, void* context)
{
    Mover& m = *(Mover*)context;
    if (fraction <= 0.0f || !solid(m, id)) return -1.0f;
    m.groundShape = id;
    m.groundPoint = point;
    m.groundNormal = normal;
    m.groundFraction = fraction;
    return fraction;
}

static bool castFilter(b2ShapeId id, void* context) { return solid(*(const Mover*)context, id); }

static bool planeCallback(b2ShapeId id, const b2PlaneResult* r, void* context)
{
    Mover& m = *(Mover*)context;
    if (m.count >= kMaxPlanes) return false;
    if (!solid(m, id)) return true;
    m.planes[m.count] = {r->plane, FLT_MAX, 0.0f, true};
    // Box2D 3.2.0 returns the point in the frame of the body, not relative to the mover as documented
    m.points[m.count] = b2TransformPoint(b2Body_GetTransform(b2Shape_GetBody(id)), r->point);
    m.shapes[m.count] = id;
    m.count += 1;
    return true;
}

// Moves towards pos + delta, sliding along whatever is in the way
static void slide(Mover& m, b2Vec2 delta)
{
    const b2Vec2 target = b2Add(m.pos, delta);
    for (int i = 0; i < 5; ++i)
    {
        m.count = 0;
        b2World_CollideMover(m.w->id, m.pos, &m.capsule, m.filter, planeCallback, &m);
        const b2PlaneSolverResult r = b2SolvePlanes(b2Sub(target, m.pos), m.planes, m.count);
        const float fraction = gmb2_CastMover(m.w->id, m.pos, &m.capsule, r.delta, m.filter, castFilter, &m);
        const b2Vec2 d = b2MulSV(fraction, r.delta);
        m.pos = b2Add(m.pos, d);
        if (b2LengthSquared(d) < kSlop * kSlop) break;
    }
}

// The contact constraint of the solver with a character of infinite mass: the whole impulse goes to the body
static void pushBodies(const Mover& m)
{
    for (int i = 0; i < m.count; ++i)
    {
        const b2BodyId id = b2Shape_GetBody(m.shapes[i]);
        if (b2Body_GetType(id) != b2_dynamicBody) continue;
        const b2Vec2 normal = b2Neg(m.planes[i].plane.normal); // towards the body
        const float mass = b2Body_GetMass(id), inertia = b2Body_GetRotationalInertia(id);
        const b2Vec2 arm = b2Sub(m.points[i], b2Body_GetWorldCenter(id));
        const float rn = b2Cross(arm, normal);
        const float k = (mass > 0.0f ? 1.0f / mass : 0.0f) + (inertia > 0.0f ? rn * rn / inertia : 0.0f);
        if (k <= 0.0f) continue;
        const b2Vec2 v = b2Add(b2Body_GetLinearVelocity(id), b2CrossSV(b2Body_GetAngularVelocity(id), arm));
        const float vn = b2Dot(b2Sub(v, m.velocity), normal);
        if (vn < 0.0f) b2Body_ApplyLinearImpulse(id, b2MulSV(-vn / k, normal), m.points[i], true);
    }
}

static void touching(Character& c, const Mover& m)
{
    c.wallL = c.wallR = c.ceiling = 0;
    for (int i = 0; i < m.count; ++i)
    {
        const b2Vec2 n = m.planes[i].plane.normal;
        if (n.x > 0.7f) c.wallL = 1;
        if (n.x < -0.7f) c.wallR = 1;
        if (n.y > 0.7f) c.ceiling = 1;
    }
}

static void leaveGround(Character& c)
{
    c.vel = b2Add(c.vel, c.carry); // keeps the speed of a moving platform
    c.carry = {0, 0};
    c.ground = b2_nullBodyId;
    c.onGround = 0;
    c.pogoVel = 0;
}

static void takeOff(Character& c)
{
    const float lift = c.onGround ? b2MinFloat(c.carry.y, 0.0f) : 0.0f; // a rising platform adds to the jump, a sinking one takes nothing
    leaveGround(c);
    c.vel.y = -c.jumpSpeed + lift;
    c.coyote = 0;
    c.buffer = 0;
}

static World* characterOf(double handle, Character*& c, const char* who)
{
    World* w = getCharacter(handle, c);
    if (w != nullptr && w->replay) { fail(NotSupported, who, "the world of a replay can't be changed"); return nullptr; }
    return w;
}

} // namespace gmb2

double box2d_character_create(double world, const gm_structs::Box2DCharacterDef& d)
{
    World* w = getWorld(world);
    if (w == nullptr) return 0;
    if (w->replay) { fail(NotSupported, __func__, "the world of a replay can't be changed"); return 0; }
    for (const std::optional<double>* v : {&d.x, &d.y, &d.radius, &d.height, &d.max_speed, &d.jump_speed, &d.accelerate, &d.friction, &d.stop_speed,
                                           &d.air_steer, &d.gravity, &d.max_fall_speed, &d.step_height, &d.max_slope, &d.push_force, &d.coyote_time,
                                           &d.jump_buffer, &d.category, &d.mask})
        if (*v && !allFinite(**v)) { fail(InvalidArgument, __func__, "a value is not a finite number"); return 0; }
    // pixels, or the default in metres
    const auto px = [w](const std::optional<double>& v, float metres) { return v ? w->in(*v) : metres; };
    Character c = {};
    c.alive = 1;
    c.pos = c.prev = w->in(d.x.value_or(0), d.y.value_or(0));
    c.radius = px(d.radius, 0.3f);
    c.height = b2MaxFloat(px(d.height, 1.6f), 2.0f * c.radius);
    if (c.radius <= 0.011f) { fail(InvalidArgument, __func__, "radius is %g pixels: at least %g needed", w->out(c.radius), w->out(0.011f)); return 0; }
    c.step = b2MaxFloat(px(d.step_height, 0.4f), 2.0f * kSlop);
    c.maxSpeed = px(d.max_speed, 6.0f);
    c.jumpSpeed = px(d.jump_speed, 10.0f);
    c.accelerate = (float)d.accelerate.value_or(20);
    c.friction = (float)d.friction.value_or(8);
    c.stopSpeed = px(d.stop_speed, 3.0f);
    c.airSteer = (float)d.air_steer.value_or(0.2);
    c.gravity = px(d.gravity, 30.0f);
    c.maxFall = px(d.max_fall_speed, 25.0f);
    c.minGroundNormal = rotIn(b2ClampFloat((float)d.max_slope.value_or(45), 0, 89)).c - 1.0e-3f;
    c.push = d.push.value_or(true);
    c.pushForce = px(d.push_force, 50.0f);
    c.coyoteTime = (float)d.coyote_time.value_or(0.08);
    c.bufferTime = (float)d.jump_buffer.value_or(0.1);
    c.category = bitsIn(d.category.value_or(1));
    c.mask = bitsIn(d.mask.value_or(-1));
    c.ground = b2_nullBodyId;
    std::size_t slot = 0;
    while (slot < w->characters.size() && w->characters[slot].alive) ++slot;
    if (slot == w->characters.size())
    {
        w->characters.emplace_back();
        w->characters.back().gen = 0;
    }
    c.gen = w->characters[slot].gen + 1;
    w->characters[slot] = c;
    ok();
    return pack(KCharacter, w->index, (std::uint32_t)c.gen, (int)slot + 1);
}

std::int32_t box2d_character_destroy(double character)
{
    Character* c;
    if (characterOf(character, c, __func__) == nullptr) return lastErrorCode();
    c->alive = 0;
    return Ok;
}

std::int32_t box2d_character_update(double character, double seconds, double throttle)
{
    Character* cp;
    World* w = characterOf(character, cp, __func__);
    if (w == nullptr) return lastErrorCode();
    GMB2_FINITE(seconds, throttle);
    if (seconds <= 0 || seconds > 1) return fail(InvalidArgument, __func__, "seconds is %g (more than 0, at most 1; 1 / 60 is usual)", seconds);
    Character& c = *cp;
    const float dt = (float)seconds;
    c.prev = c.pos;
    c.buffer = b2MaxFloat(c.buffer - dt, 0);
    c.coyote = b2MaxFloat(c.coyote - dt, 0);
    c.drop = b2MaxFloat(c.drop - dt, 0);

    // Walk. Velocities are relative to the ground while standing on it
    const float speed = b2Length(c.vel);
    if (c.onGround && speed > 0.0f)
    {
        const float drop = b2MaxFloat(speed, c.stopSpeed) * c.friction * dt;
        c.vel = speed < 0.1f && throttle == 0 ? b2Vec2{0, 0} : b2MulSV(b2MaxFloat(0, speed - drop) / speed, c.vel);
    }
    const float push = b2ClampFloat((float)throttle, -1, 1);
    const float wanted = c.maxSpeed * b2AbsFloat(push), direction = push < 0 ? -1.0f : 1.0f;
    const float missing = wanted - c.vel.x * direction;
    if (wanted > 0.0f && missing > 0.0f)
    {
        const float most = (c.onGround ? 1.0f : c.airSteer) * c.accelerate * c.maxSpeed * dt;
        c.vel.x += direction * b2MinFloat(most, missing);
    }

    Mover m = {};
    m.w = w;
    m.pos = c.pos;
    m.capsule = capsuleOf(c);
    m.velocity = b2Add(c.vel, c.carry);
    m.drop = c.drop > 0;
    m.filter = {c.category, c.mask};

    // Ground. The probe reaches past the rest length while standing, so the spring also pulls down on slopes and steps
    const float rest = c.radius + c.step;
    const float length = c.onGround ? 2.0f * rest : rest;
    b2World_CastRay(w->id, b2Add(m.pos, m.capsule.center2), {0, length}, m.filter, groundCallback, &m);
    c.rayLength = length;
    c.rayFraction = m.groundFraction;
    const bool hit = B2_IS_NON_NULL(m.groundShape) && -m.groundNormal.y > c.minGroundNormal;
    if (hit && (c.onGround || m.velocity.y >= -0.01f))
    {
        const b2BodyId ground = b2Shape_GetBody(m.groundShape);
        const b2Vec2 carry = b2Body_GetWorldPointVelocity(ground, m.groundPoint);
        if (!c.onGround || !B2_ID_EQUALS(ground, c.ground)) c.vel = b2Sub(b2Add(c.vel, c.carry), carry); // same speed in the world
        c.carry = carry;
        c.ground = ground;
        c.groundNormal = m.groundNormal;
        c.onGround = 1;
        c.coyote = c.coyoteTime;
        if (c.buffer > 0) takeOff(c); // pressed just before landing
    }
    else if (c.onGround) leaveGround(c);

    float lift = 0;
    if (c.onGround)
    {
        c.vel.y = 0;
        // positive pogoVel moves up
        c.pogoVel = b2SpringDamper(5.0f, 0.8f, m.groundFraction * length - rest, c.pogoVel, dt);
        lift = -c.pogoVel * dt;
        if (c.pushForce > 0 && b2Body_GetType(c.ground) == b2_dynamicBody) b2Body_ApplyForce(c.ground, {0, c.pushForce}, m.groundPoint, true);
    }
    else
    {
        c.groundNormal = {0, 0};
        c.vel.y = b2MinFloat(c.vel.y + c.gravity * dt, c.maxFall);
    }

    const b2Vec2 worldVelocity = b2Add(c.vel, c.carry);
    m.velocity = worldVelocity;
    b2Vec2 delta = b2MulSV(dt, worldVelocity);
    delta.y += lift;
    slide(m, delta);
    c.pos = m.pos;
    if (c.push) pushBodies(m);
    touching(c, m);
    // No speed builds up against a wall
    c.vel = b2Sub(b2ClipVector(worldVelocity, m.planes, m.count), c.carry);
    return Ok;
}

bool box2d_character_jump(double character)
{
    Character* c;
    if (characterOf(character, c, __func__) == nullptr) return false;
    if (c->onGround || c->coyote > 0)
    {
        takeOff(*c);
        return true;
    }
    c->buffer = c->bufferTime;
    return false;
}

std::int32_t box2d_character_cut_jump(double character, double factor)
{
    Character* c;
    if (characterOf(character, c, __func__) == nullptr) return lastErrorCode();
    GMB2_FINITE(factor);
    if (c->vel.y < 0 && !c->onGround) c->vel.y *= b2ClampFloat((float)factor, 0, 1);
    return Ok;
}

std::int32_t box2d_character_drop(double character, double seconds)
{
    Character* c;
    if (characterOf(character, c, __func__) == nullptr) return lastErrorCode();
    GMB2_FINITE(seconds);
    c->drop = b2MaxFloat((float)seconds, 0);
    return Ok;
}

std::int32_t box2d_character_move(double character, double dx, double dy)
{
    Character* c;
    World* w = characterOf(character, c, __func__);
    if (w == nullptr) return 0;
    GMB2_FINITE_0(dx, dy);
    Mover m = {};
    m.w = w;
    m.pos = c->pos;
    m.capsule = capsuleOf(*c);
    m.velocity = b2MulSV((float)w->hz, w->in(dx, dy));
    m.drop = c->drop > 0;
    m.filter = {c->category, c->mask};
    c->prev = c->pos;
    slide(m, w->in(dx, dy));
    c->pos = m.pos;
    if (c->push) pushBodies(m);
    touching(*c, m);
    return m.count;
}

std::int32_t box2d_character_teleport(double character, double x, double y)
{
    Character* c;
    World* w = characterOf(character, c, __func__);
    if (w == nullptr) return lastErrorCode();
    GMB2_FINITE(x, y);
    if (c->onGround) leaveGround(*c);
    c->pos = c->prev = w->in(x, y);
    c->coyote = 0;
    c->wallL = c->wallR = c->ceiling = 0;
    return Ok;
}

double box2d_character_get(double character, std::int32_t param)
{
    Character* c;
    World* w = getCharacter(character, c);
    if (w == nullptr) return 0;
    const b2Vec2 render = w->interp ? b2Lerp(c->prev, c->pos, (float)w->alpha()) : c->pos;
    switch ((CP)param)
    {
    case CP::X: return w->out(c->pos.x);
    case CP::Y: return w->out(c->pos.y);
    case CP::RenderX: return w->out(render.x);
    case CP::RenderY: return w->out(render.y);
    case CP::VelocityX: return w->out(c->vel.x + c->carry.x);
    case CP::VelocityY: return w->out(c->vel.y + c->carry.y);
    case CP::OnGround: return c->onGround;
    case CP::GroundBody: return c->onGround && b2Body_IsValid(c->ground) ? pack(c->ground) : 0.0;
    case CP::GroundNormalX: return (double)c->groundNormal.x;
    case CP::GroundNormalY: return (double)c->groundNormal.y;
    case CP::WallLeft: return c->wallL;
    case CP::WallRight: return c->wallR;
    case CP::Ceiling: return c->ceiling;
    case CP::MaxSpeed: return w->out(c->maxSpeed);
    case CP::JumpSpeed: return w->out(c->jumpSpeed);
    case CP::Accelerate: return (double)c->accelerate;
    case CP::Friction: return (double)c->friction;
    case CP::StopSpeed: return w->out(c->stopSpeed);
    case CP::AirSteer: return (double)c->airSteer;
    case CP::Gravity: return w->out(c->gravity);
    case CP::MaxFallSpeed: return w->out(c->maxFall);
    case CP::StepHeight: return w->out(c->step);
    case CP::MaxSlope: return std::acos((double)b2ClampFloat(c->minGroundNormal + 1.0e-3f, -1, 1)) * kRadToDeg;
    case CP::PushForce: return w->out(c->pushForce);
    case CP::CoyoteTime: return (double)c->coyoteTime;
    case CP::JumpBuffer: return (double)c->bufferTime;
    case CP::Category: return bitsOut(c->category);
    case CP::Mask: return bitsOut(c->mask);
    case CP::Radius: return w->out(c->radius);
    case CP::Height: return w->out(c->height);
    }
    fail(InvalidArgument, __func__, "%d is not a Box2DCharacterParam", param);
    return 0;
}

std::int32_t box2d_character_set(double character, std::int32_t param, double value)
{
    Character* c;
    World* w = characterOf(character, c, __func__);
    if (w == nullptr) return lastErrorCode();
    GMB2_FINITE(value);
    const float f = (float)value, m = w->in(value);
    switch ((CP)param)
    {
    case CP::X: return box2d_character_teleport(character, value, w->out(c->pos.y));
    case CP::Y: return box2d_character_teleport(character, w->out(c->pos.x), value);
    case CP::VelocityX: c->vel.x = m - c->carry.x; return Ok;
    case CP::VelocityY:
        if (m < 0 && c->onGround) leaveGround(*c); // a spring or a trampoline
        c->vel.y = m - c->carry.y;
        return Ok;
    case CP::MaxSpeed: c->maxSpeed = b2MaxFloat(m, 0); return Ok;
    case CP::JumpSpeed: c->jumpSpeed = b2MaxFloat(m, 0); return Ok;
    case CP::Accelerate: c->accelerate = b2MaxFloat(f, 0); return Ok;
    case CP::Friction: c->friction = b2MaxFloat(f, 0); return Ok;
    case CP::StopSpeed: c->stopSpeed = b2MaxFloat(m, 0); return Ok;
    case CP::AirSteer: c->airSteer = b2MaxFloat(f, 0); return Ok;
    case CP::Gravity: c->gravity = m; return Ok;
    case CP::MaxFallSpeed: c->maxFall = b2MaxFloat(m, 0); return Ok;
    case CP::StepHeight: c->step = b2MaxFloat(m, 2.0f * kSlop); return Ok;
    case CP::MaxSlope: c->minGroundNormal = rotIn(b2ClampFloat(f, 0, 89)).c - 1.0e-3f; return Ok;
    case CP::PushForce: c->pushForce = b2MaxFloat(m, 0); return Ok;
    case CP::CoyoteTime: c->coyoteTime = b2MaxFloat(f, 0); return Ok;
    case CP::JumpBuffer: c->bufferTime = b2MaxFloat(f, 0); return Ok;
    case CP::Category: c->category = bitsIn(value); return Ok;
    case CP::Mask: c->mask = bitsIn(value); return Ok;
    case CP::RenderX: case CP::RenderY: case CP::OnGround: case CP::GroundBody: case CP::GroundNormalX: case CP::GroundNormalY: case CP::WallLeft:
    case CP::WallRight: case CP::Ceiling: case CP::Radius: case CP::Height:
        return fail(NotSupported, __func__, "parameter %d is read only", param);
    }
    return fail(InvalidArgument, __func__, "%d is not a Box2DCharacterParam", param);
}

// ---------------------------------------------------------------------------------------------------------------------
// The pieces, for other movement code
// ---------------------------------------------------------------------------------------------------------------------

namespace gmb2
{
struct PlaneRecord
{
    double shape;
    float nx, ny, offset, x, y;
    std::int32_t user;
};
static_assert(sizeof(PlaneRecord) == 32, "plane records are 32 bytes");

static bool goodMover(double radius, const World& w, const char* who)
{
    if (allFinite(radius) && w.in(radius) > 0.011f) return true;
    fail(InvalidArgument, who, "radius is %g pixels: at least %g needed", radius, w.out(0.011f));
    return false;
}

struct Collected
{
    World* w;
    b2Vec2 origin;
    Records* out;
};

static bool collectPlane(b2ShapeId id, const b2PlaneResult* r, void* context)
{
    Collected& c = *(Collected*)context;
    if (b2Shape_IsSensor(id)) return true;
    const World& w = *c.w;
    const b2Vec2 p = b2TransformPoint(b2Body_GetTransform(b2Shape_GetBody(id)), r->point);
    return c.out->push(PlaneRecord{pack(id), r->plane.normal.x, r->plane.normal.y, (float)w.out(r->plane.offset), (float)w.out(p.x), (float)w.out(p.y),
                                   userOfShape(*c.w, id)});
}

static bool notSensor(b2ShapeId id, void*) { return !b2Shape_IsSensor(id); }

static bool readPlanes(const GMBuffer& b, int offset, int count, std::vector<b2CollisionPlane>& planes, const char* who)
{
    if (count < 0 || offset < 0 || (count > 0 && b.data() == nullptr) || (std::uint64_t)offset + (std::uint64_t)count * sizeof(PlaneRecord) > b.length())
    {
        fail(InvalidArgument, who, "the buffer is too small for %d planes at offset %d", count, offset);
        return false;
    }
    reading((const std::uint8_t*)b.data() + offset, (std::size_t)count * sizeof(PlaneRecord));
    planes.resize((std::size_t)count);
    for (int i = 0; i < count; ++i)
    {
        PlaneRecord r;
        std::memcpy(&r, (const std::uint8_t*)b.data() + offset + (std::size_t)i * sizeof(r), sizeof(r));
        planes[(std::size_t)i] = {{{r.nx, r.ny}, r.offset}, FLT_MAX, 1.0f, true};
    }
    return true;
}
static std::vector<b2CollisionPlane> s_planes;
} // namespace gmb2

double box2d_world_cast_mover(double world, double x1, double y1, double x2, double y2, double radius, double dx, double dy, double category, double mask)
{
    World* w = getWorld(world);
    if (w == nullptr || !goodMover(radius, *w, __func__)) return 0;
    GMB2_FINITE_0(x1, y1, x2, y2, dx, dy, category, mask);
    const b2Vec2 origin = w->in(x1, y1);
    const b2Capsule c = {{0, 0}, b2Sub(w->in(x2, y2), origin), w->in(radius)};
    return (double)gmb2_CastMover(w->id, origin, &c, w->in(dx, dy), filterIn(category, mask), notSensor, nullptr);
}

std::int32_t box2d_world_collide_mover(double world, double x1, double y1, double x2, double y2, double radius, double category, double mask,
                                       GMBuffer buffer, std::int32_t offset)
{
    World* w = getWorld(world);
    if (w == nullptr || !goodMover(radius, *w, __func__)) return 0;
    GMB2_FINITE_0(x1, y1, x2, y2, category, mask);
    GMB2_RECORDS(out, buffer, offset, sizeof(PlaneRecord));
    Collected c = {w, w->in(x1, y1), &out};
    const b2Capsule capsule = {{0, 0}, b2Sub(w->in(x2, y2), c.origin), w->in(radius)};
    b2World_CollideMover(w->id, c.origin, &capsule, filterIn(category, mask), collectPlane, &c);
    return out.finish(__func__);
}

gm_structs::Box2DVec2 box2d_solve_planes(double dx, double dy, GMBuffer planes, std::int32_t offset, std::int32_t count)
{
    GMB2_FINITE_0(dx, dy);
    if (!readPlanes(planes, offset, count, s_planes, __func__)) return {};
    const b2Vec2 d = b2SolvePlanes({(float)dx, (float)dy}, s_planes.data(), count).delta;
    ok();
    return {(double)d.x, (double)d.y};
}

gm_structs::Box2DVec2 box2d_clip_vector(double x, double y, GMBuffer planes, std::int32_t offset, std::int32_t count)
{
    GMB2_FINITE_0(x, y);
    if (!readPlanes(planes, offset, count, s_planes, __func__)) return {};
    const b2Vec2 v = b2ClipVector({(float)x, (float)y}, s_planes.data(), count);
    ok();
    return {(double)v.x, (double)v.y};
}
