// Shared state: errors, handles, per world tables, angles, one-way platforms, event and transform collection
#include "gmb2_common.h"

#include <cstdarg>
#include <cstdio>

namespace gmb2
{

std::unique_ptr<World> g_worlds[B2_MAX_WORLDS];

// ---------------------------------------------------------------------------------------------------------------------
// Errors
// ---------------------------------------------------------------------------------------------------------------------

static int s_code = Ok;
static std::string s_text;
static const std::string s_none;

int ok()
{
    s_code = Ok;
    return Ok;
}

int fail(int code, const char* who, const char* format, ...)
{
    char text[512];
    va_list args;
    va_start(args, format);
    std::vsnprintf(text, sizeof(text), format, args);
    va_end(args);
    s_code = code;
    s_text = who != nullptr ? std::string(who) + ": " + text : std::string(text);
    return code;
}

int lastErrorCode() { return s_code; }
const std::string& lastErrorText() { return s_code == Ok ? s_none : s_text; }

// ---------------------------------------------------------------------------------------------------------------------
// Angles. Box2D's own sine and arc tangent are quick approximations (90 degrees would come back as 89.99). These are
// exact to a float and use nothing but + - * /, so they give the same bits on every platform, unlike the C library's.
// ---------------------------------------------------------------------------------------------------------------------

static void sinCosDegrees(double degrees, double& s, double& c)
{
    double d = std::fmod(degrees, 360.0); // exact
    double n = std::floor(d / 90.0 + 0.5);
    const int quadrant = (int)n & 3;
    const double r = (d - n * 90.0) * kDegToRad; // -pi/4 .. pi/4
    const double r2 = r * r;
    const double sr = r * (1.0 + r2 * (-1.0 / 6 + r2 * (1.0 / 120 + r2 * (-1.0 / 5040 + r2 * (1.0 / 362880 + r2 * (-1.0 / 39916800))))));
    const double cr = 1.0 + r2 * (-0.5 + r2 * (1.0 / 24 + r2 * (-1.0 / 720 + r2 * (1.0 / 40320 + r2 * (-1.0 / 3628800 + r2 / 479001600)))));
    switch (quadrant)
    {
    case 0: s = sr; c = cr; break;
    case 1: s = cr; c = -sr; break;
    case 2: s = -sr; c = -cr; break;
    default: s = -cr; c = sr; break;
    }
}

b2Rot rotIn(double degrees)
{
    double s, c;
    sinCosDegrees(-degrees, s, c);
    return {(float)c, (float)s};
}

double angleOut(b2Rot q)
{
    if (q.s == 0.0f) return q.c >= 0.0f ? 0.0 : 180.0;
    // Box2D's approximation is good to about 1e-4; one correction step makes the error vanish
    double degrees = (double)b2Rot_GetAngle(q) * kRadToDeg;
    double s, c;
    sinCosDegrees(degrees, s, c);
    const double e = (double)q.s * c - (double)q.c * s; // sin(true - guess)
    degrees += (e + e * e * e / 6.0) * kRadToDeg;
    return degrees == 0.0 ? 0.0 : -degrees;
}

// ---------------------------------------------------------------------------------------------------------------------
// Handles
// ---------------------------------------------------------------------------------------------------------------------

bool unpack(double handle, std::uint64_t& bits)
{
    if (!(handle >= 1.0 && handle < 9007199254740992.0)) return false;
    bits = (std::uint64_t)handle;
    return (double)bits == handle;
}

int kindOf(double handle)
{
    std::uint64_t bits;
    return unpack(handle, bits) ? (int)(bits & 7) : (int)KNone;
}

static World* badHandle(double handle, Kind wanted)
{
    static const char* const names[] = {"nothing", "world", "body", "shape", "joint", "chain", "contact", "character"};
    const int kind = kindOf(handle);
    if (handle == 0.0) fail(InvalidHandle, nullptr, "0 is not a %s: creating it failed, or the variable was never set", names[wanted]);
    else if (kind == wanted) fail(InvalidHandle, nullptr, "this %s does not exist any more", names[wanted]);
    else if (kind != KNone) fail(InvalidHandle, nullptr, "this is the handle of a %s, not of a %s", names[kind], names[wanted]);
    else fail(InvalidHandle, nullptr, "%g is not the handle of a %s", handle, names[wanted]);
    return nullptr;
}

struct Parts
{
    std::uint16_t world0;
    std::uint16_t gen;
    std::int32_t index1;
};

static inline bool split(double handle, Kind kind, Parts& p)
{
    std::uint64_t bits;
    if (!unpack(handle, bits) || (int)(bits & 7) != kind) return false;
    p.world0 = (std::uint16_t)(bits >> 3 & 127);
    p.gen = (std::uint16_t)(bits >> 10 & 0xFFFF);
    p.index1 = (std::int32_t)(bits >> 26);
    return g_worlds[p.world0] != nullptr;
}

World* getWorld(double handle)
{
    Parts p;
    if (split(handle, KWorld, p))
    {
        World* w = g_worlds[p.world0].get();
        if (w->id.generation == p.gen && b2World_IsValid(w->id)) { s_code = Ok; return w; }
    }
    return badHandle(handle, KWorld);
}

World* getBody(double handle, b2BodyId& id)
{
    Parts p;
    if (split(handle, KBody, p))
    {
        id = {p.index1, p.world0, p.gen};
        if (b2Body_IsValid(id)) { s_code = Ok; return g_worlds[p.world0].get(); }
    }
    return badHandle(handle, KBody);
}

World* getShape(double handle, b2ShapeId& id)
{
    Parts p;
    if (split(handle, KShape, p))
    {
        id = {p.index1, p.world0, p.gen};
        if (b2Shape_IsValid(id)) { s_code = Ok; return g_worlds[p.world0].get(); }
    }
    return badHandle(handle, KShape);
}

World* getJoint(double handle, b2JointId& id)
{
    Parts p;
    if (split(handle, KJoint, p))
    {
        id = {p.index1, p.world0, p.gen};
        if (b2Joint_IsValid(id)) { s_code = Ok; return g_worlds[p.world0].get(); }
    }
    return badHandle(handle, KJoint);
}

World* getChain(double handle, b2ChainId& id)
{
    Parts p;
    if (split(handle, KChain, p))
    {
        id = {p.index1, p.world0, p.gen};
        if (b2Chain_IsValid(id)) { s_code = Ok; return g_worlds[p.world0].get(); }
    }
    return badHandle(handle, KChain);
}

World* getContact(double handle, b2ContactId& id)
{
    std::uint64_t bits;
    if (unpack(handle, bits) && (int)(bits & 7) == KContact)
    {
        const int world0 = (int)(bits >> 3 & 127);
        if (g_worlds[world0] != nullptr)
        {
            id = gmb2_ContactFromHandle(world0, (int)(bits >> 29), (unsigned)(bits >> 10 & 0x7FFFF));
            if (id.index1 != 0) { s_code = Ok; return g_worlds[world0].get(); }
        }
    }
    return badHandle(handle, KContact);
}

World* getCharacter(double handle, Character*& c)
{
    Parts p;
    if (split(handle, KCharacter, p))
    {
        World* w = g_worlds[p.world0].get();
        if (p.index1 >= 1 && p.index1 <= (int)w->characters.size())
        {
            c = &w->characters[(std::size_t)p.index1 - 1];
            if (c->alive && (c->gen & 0xFFFF) == p.gen) { s_code = Ok; return w; }
        }
    }
    return badHandle(handle, KCharacter);
}

// ---------------------------------------------------------------------------------------------------------------------
// Tables next to Box2D's
// ---------------------------------------------------------------------------------------------------------------------

BodyX& bodyX(World& w, b2BodyId id)
{
    const std::size_t i = (std::size_t)id.index1 - 1;
    if (i >= w.bodies.size())
    {
        BodyX none = {};
        none.gen = -1;
        none.user = kNoone;
        w.bodies.resize(i + 1 + i / 2, none);
    }
    BodyX& x = w.bodies[i];
    if (x.gen != id.generation)
    {
        const std::uint8_t inList = x.inList; // the list holds indices: the slot stays where it is
        x = {};
        x.inList = inList;
        x.gen = id.generation;
        x.user = kNoone;
        x.prev = x.cur = b2Body_GetTransform(id);
    }
    return x;
}

ShapeX& shapeX(World& w, b2ShapeId id)
{
    const std::size_t i = (std::size_t)id.index1 - 1;
    if (i >= w.shapes.size()) w.shapes.resize(i + 1 + i / 2, ShapeX{-1, kNoone, -1, -1, {0, 0}});
    ShapeX& x = w.shapes[i];
    if (x.gen != id.generation)
    {
        const b2BodyId body = b2Shape_GetBody(id);
        bodyX(w, body);
        x = {id.generation, kNoone, body.index1 - 1, body.generation, {0, 0}};
    }
    return x;
}

JointX& jointX(World& w, b2JointId id)
{
    const std::size_t i = (std::size_t)id.index1 - 1;
    if (i >= w.joints.size()) w.joints.resize(i + 1 + i / 2, JointX{-1, kNoone});
    JointX& x = w.joints[i];
    if (x.gen != id.generation) x = {id.generation, kNoone};
    return x;
}

int userOfShape(World& w, b2ShapeId id)
{
    const std::size_t i = (std::size_t)id.index1 - 1;
    if (i >= w.shapes.size() || w.shapes[i].gen != id.generation)
    {
        if (!b2Shape_IsValid(id)) return kNoone;
        shapeX(w, id);
    }
    const ShapeX& s = w.shapes[i];
    if (s.body < 0 || s.body >= (int)w.bodies.size()) return kNoone;
    const BodyX& b = w.bodies[(std::size_t)s.body];
    return b.gen == s.bodyGen ? b.user : kNoone;
}

static void track(World& w, int index)
{
    BodyX& x = w.bodies[(std::size_t)index];
    if (!x.inList)
    {
        x.inList = 1;
        w.moving.push_back(index);
    }
}

void touchTransform(World& w, b2BodyId id)
{
    BodyX& x = bodyX(w, id);
    x.prev = x.cur = b2Body_GetTransform(id);
    x.settled = 0;
    track(w, id.index1 - 1);
}

b2Transform renderTransform(const World& w, const BodyX& x)
{
    if (!w.interp) return x.cur;
    const float t = (float)w.alpha();
    return {b2Lerp(x.prev.p, x.cur.p, t), b2NLerp(x.prev.q, x.cur.q, t)};
}

World* adoptWorld(b2WorldId id, double scale)
{
    const int index = id.index1 - 1;
    g_worlds[index] = std::make_unique<World>();
    World& w = *g_worlds[index];
    w.id = id;
    w.index = index;
    w.scale = scale;
    w.inv = 1.0 / scale;
    return &w;
}

void dropWorld(int index)
{
    World* w = g_worlds[index].get();
    if (w == nullptr) return;
    if (w->recording != nullptr)
    {
        if (w->isRecording && b2World_IsValid(w->id)) b2World_StopRecording(w->id);
        b2DestroyRecording(w->recording);
    }
    if (!w->replay && b2World_IsValid(w->id)) b2DestroyWorld(w->id);
    g_worlds[index].reset();
}

// ---------------------------------------------------------------------------------------------------------------------
// One-way platforms. Box2D calls these from its worker threads while the world is locked: read only, no public getters
// ---------------------------------------------------------------------------------------------------------------------

// +1 when shape A is one-way, -1 when B is, 0 when neither. up: the solid side, in the world
static int oneWaySide(const World& w, b2ShapeId a, b2ShapeId b, b2Vec2& up)
{
    for (int side = 1; side >= -1; side -= 2)
    {
        const b2ShapeId id = side > 0 ? a : b;
        const std::size_t i = (std::size_t)id.index1 - 1;
        if (i >= w.shapes.size()) continue;
        const ShapeX& s = w.shapes[i];
        if (s.gen != id.generation || (s.oneWay.x == 0.0f && s.oneWay.y == 0.0f)) continue;
        up = b2RotateVector(gmb2_BodyRotation(w.id, s.body), s.oneWay);
        return side;
    }
    return 0;
}

static void preSolve(b2ShapeId a, b2ShapeId b, b2Manifold* manifold, void* context)
{
    const World& w = *(const World*)context;
    b2Vec2 up;
    const int side = oneWaySide(w, a, b, up);
    if (side == 0) return;

    float separation = FLT_MAX;
    bool held = false; // it already carried this contact in the last step
    for (int i = 0; i < manifold->pointCount; ++i)
    {
        separation = b2MinFloat(separation, manifold->points[i].separation);
        held = held || (manifold->points[i].persisted && manifold->points[i].totalNormalImpulse > 0.0f);
    }
    // the normal points from A to B: towards the visitor when A is the platform
    const bool above = (float)side * b2Dot(manifold->normal, up) > 0.5f;
    if (above && !held)
    {
        const int platform = w.shapes[(std::size_t)(side > 0 ? a : b).index1 - 1].body;
        const std::size_t vi = (std::size_t)(side > 0 ? b : a).index1 - 1;
        if (vi < w.shapes.size())
        {
            const float speed = gmb2_SpeedAlong(w.id, w.shapes[vi].body, up) - gmb2_SpeedAlong(w.id, platform, up);
            // Only as deep as it can have fallen in since the last step: deeper means it came from below or from inside
            const float reach = b2MaxFloat(0.05f, -1.5f * speed * w.dt);
            if (separation < -0.01f && (speed > 0.1f || separation < -reach)) manifold->pointCount = 0;
        }
        return;
    }
    if (!above) manifold->pointCount = 0;
}

static bool preContinuous(b2ShapeId a, b2ShapeId b, b2Pos, b2Vec2 normal, void* context)
{
    const World& w = *(const World*)context;
    b2Vec2 up;
    const int side = oneWaySide(w, a, b, up);
    return side == 0 || (float)side * b2Dot(normal, up) > 0.5f;
}

void ensurePreSolve(World& w)
{
    if (w.preSolve) return;
    b2World_SetPreSolveCallback(w.id, preSolve, preContinuous, &w);
    w.preSolve = true;
}

// ---------------------------------------------------------------------------------------------------------------------
// After a step
// ---------------------------------------------------------------------------------------------------------------------

void beginPhase(World& w)
{
    w.events.clear();
    w.stepInPhase = 0;
    std::size_t n = 0;
    for (const int i : w.moving)
    {
        BodyX& x = w.bodies[(std::size_t)i];
        if (x.settled || x.dead) { x.inList = 0; x.settled = 0; }
        else w.moving[n++] = i;
    }
    w.moving.resize(n);
}

static void addPair(World& w, int kind, b2ShapeId a, b2ShapeId b, double contact)
{
    Event e = {};
    e.kind = kind;
    e.step = w.stepInPhase;
    e.a = pack(a);
    e.b = pack(b);
    e.contact = contact;
    e.userA = userOfShape(w, a);
    e.userB = userOfShape(w, b);
    w.events.push_back(e);
}

void collectStep(World& w, float dt)
{
    w.steps += 1;
    w.time += (double)dt;
    w.dt = dt;

    const b2BodyEvents moves = b2World_GetBodyEvents(w.id);
    for (const int i : w.moving) w.bodies[(std::size_t)i].moved = 0;
    const std::size_t before = w.events.size();
    for (int i = 0; i < moves.moveCount; ++i)
    {
        const b2BodyMoveEvent& m = moves.moveEvents[i];
        if (!b2Body_IsValid(m.bodyId)) continue;
        BodyX& x = bodyX(w, m.bodyId);
        x.prev = x.cur;
        x.cur = m.transform;
        x.moved = 1;
        x.settled = 0;
        track(w, m.bodyId.index1 - 1);
    }
    for (const int i : w.moving)
    {
        BodyX& x = w.bodies[(std::size_t)i];
        if (!x.moved) { x.prev = x.cur; x.settled = 1; }
    }

    const b2ContactEvents c = b2World_GetContactEvents(w.id);
    for (int i = 0; i < c.endCount; ++i) addPair(w, 2, c.endEvents[i].shapeIdA, c.endEvents[i].shapeIdB, pack(c.endEvents[i].contactId));
    for (int i = 0; i < c.beginCount; ++i)
    {
        const b2ContactBeginTouchEvent& b = c.beginEvents[i];
        addPair(w, 1, b.shapeIdA, b.shapeIdB, pack(b.contactId));
        if (b2Contact_IsValid(b.contactId))
        {
            const ContactRecord r = contactRecord(w, b2Contact_GetData(b.contactId));
            Event& e = w.events.back();
            e.nx = r.nx;
            e.ny = r.ny;
            for (int k = 0; k < r.points; ++k)
            {
                e.x += r.p[k].x / (float)r.points;
                e.y += r.p[k].y / (float)r.points;
                e.speed = b2MaxFloat(e.speed, -r.p[k].normalVelocity);
            }
        }
    }
    for (int i = 0; i < c.hitCount; ++i)
    {
        const b2ContactHitEvent& h = c.hitEvents[i];
        addPair(w, 4, h.shapeIdA, h.shapeIdB, pack(h.contactId));
        Event& e = w.events.back();
        e.x = (float)w.out(h.point.x);
        e.y = (float)w.out(h.point.y);
        e.nx = h.normal.x;
        e.ny = h.normal.y;
        e.speed = (float)w.out(h.approachSpeed);
    }
    const b2SensorEvents s = b2World_GetSensorEvents(w.id);
    for (int i = 0; i < s.endCount; ++i) addPair(w, 16, s.endEvents[i].sensorShapeId, s.endEvents[i].visitorShapeId, 0);
    for (int i = 0; i < s.beginCount; ++i) addPair(w, 8, s.beginEvents[i].sensorShapeId, s.beginEvents[i].visitorShapeId, 0);

    const b2JointEvents j = b2World_GetJointEvents(w.id);
    for (int i = 0; i < j.count; ++i)
    {
        Event e = {};
        e.kind = 32;
        e.step = w.stepInPhase;
        e.a = pack(j.jointEvents[i].jointId);
        e.userA = jointX(w, j.jointEvents[i].jointId).user;
        e.userB = kNoone;
        w.events.push_back(e);
    }
    for (int i = 0; i < moves.moveCount; ++i)
    {
        const b2BodyMoveEvent& m = moves.moveEvents[i];
        if (!m.fellAsleep || !b2Body_IsValid(m.bodyId)) continue;
        Event e = {};
        e.kind = 64;
        e.step = w.stepInPhase;
        e.a = pack(m.bodyId);
        e.userA = bodyX(w, m.bodyId).user;
        e.userB = kNoone;
        w.events.push_back(e);
    }
    (void)before;
    w.stepInPhase += 1;
}

void resync(World& w)
{
    beginPhase(w);
    w.interp = false;
    for (BodyX& x : w.bodies) x.dead = 1;
    const int n = gmb2_BodySlots(w.id);
    for (int i = 0; i < n; ++i)
    {
        const b2BodyId id = gmb2_BodyAt(w.id, i);
        if (B2_IS_NULL(id)) continue;
        touchTransform(w, id);
        w.bodies[(std::size_t)i].dead = 0;
    }
}

bool readPoints(const World& w, const GMBuffer& b, int offset, int count, int maxCount, std::vector<b2Vec2>& out, const char* what)
{
    if (count < 1 || count > maxCount)
    {
        fail(InvalidArgument, what, "%d points (1 - %d allowed)", count, maxCount);
        return false;
    }
    if (offset < 0 || b.data() == nullptr || (std::uint64_t)offset + (std::uint64_t)count * 8 > b.length())
    {
        fail(InvalidArgument, what, "the buffer is too small for %d points at offset %d", count, offset);
        return false;
    }
    out.resize((std::size_t)count);
    const std::uint8_t* p = (const std::uint8_t*)b.data() + offset;
    reading(p, (std::size_t)count * 8);
    for (int i = 0; i < count; ++i)
    {
        float v[2];
        std::memcpy(v, p + (std::size_t)i * 8, 8);
        if (!allFinite(v[0], v[1]))
        {
            fail(InvalidArgument, what, "point %d is not a finite number", i);
            return false;
        }
        out[(std::size_t)i] = w.in((double)v[0], (double)v[1]);
    }
    return true;
}

ContactRecord contactRecord(const World& w, const b2ContactData& d)
{
    ContactRecord r = {};
    r.contact = pack(d.contactId);
    r.shapeA = pack(d.shapeIdA);
    r.shapeB = pack(d.shapeIdB);
    r.nx = d.manifold.normal.x;
    r.ny = d.manifold.normal.y;
    r.points = d.manifold.pointCount;
    if (r.points > 0)
    {
        const b2Vec2 center = b2Body_GetWorldCenter(b2Shape_GetBody(d.shapeIdA));
        for (int i = 0; i < r.points; ++i)
        {
            const b2ManifoldPoint& m = d.manifold.points[i];
            const b2Vec2 p = b2Add(center, m.anchorA);
            r.p[i] = {(float)w.out(p.x), (float)w.out(p.y), (float)w.out(m.separation), (float)w.out(m.totalNormalImpulse),
                      (float)w.out(m.tangentImpulse), (float)w.out(m.normalVelocity)};
        }
    }
    return r;
}

} // namespace gmb2

// ---------------------------------------------------------------------------------------------------------------------
// General
// ---------------------------------------------------------------------------------------------------------------------

using namespace gmb2;

std::string box2d_get_version()
{
    const b2Version v = b2GetVersion();
    char text[64];
    std::snprintf(text, sizeof(text), "GMBox2D3 1.0.0 (Box2D %d.%d.%d)", v.major, v.minor, v.revision);
    return text;
}

std::int32_t box2d_last_error_code() { return lastErrorCode(); }
std::string box2d_last_error() { return lastErrorText(); }
std::int32_t box2d_handle_kind(double handle) { return kindOf(handle); }

bool box2d_is_valid(double handle)
{
    bool good = false;
    switch (kindOf(handle))
    {
    case KWorld: good = getWorld(handle) != nullptr; break;
    case KBody: { b2BodyId id; good = getBody(handle, id) != nullptr; break; }
    case KShape: { b2ShapeId id; good = getShape(handle, id) != nullptr; break; }
    case KJoint: { b2JointId id; good = getJoint(handle, id) != nullptr; break; }
    case KChain: { b2ChainId id; good = getChain(handle, id) != nullptr; break; }
    case KContact: { b2ContactId id; good = getContact(handle, id) != nullptr; break; }
    case KCharacter: { Character* c; good = getCharacter(handle, c) != nullptr; break; }
    default: break;
    }
    ok(); // asking is never an error
    return good;
}

void box2d_destroy_all()
{
    destroyReplays();
    for (int i = 0; i < B2_MAX_WORLDS; ++i) dropWorld(i);
    clearShapeDefs();
    clearDebugDraw();
    ok();
}
