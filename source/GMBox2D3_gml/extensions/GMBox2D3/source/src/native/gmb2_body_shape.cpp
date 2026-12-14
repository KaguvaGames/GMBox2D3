// Bodies, shapes, contacts and chains
#include "gmb2_common.h"

using namespace gmb2;
using BP = gm_enums::Box2DBodyParam;
using SP = gm_enums::Box2DShapeParam;

namespace gmb2
{

// ---------------------------------------------------------------------------------------------------------------------
// Bodies
// ---------------------------------------------------------------------------------------------------------------------

static double createBody(World& w, const b2BodyDef& def, int user, const char* who)
{
    const b2BodyId id = b2CreateBody(w.id, &def);
    if (B2_IS_NULL(id)) { fail(InvalidArgument, who, "Box2D refused the body"); return 0; }
    bodyX(w, id).user = user;
    ok();
    return pack(id);
}

static bool goodType(int type, const char* who)
{
    if (type >= b2_staticBody && type <= b2_dynamicBody) return true;
    fail(InvalidArgument, who, "%d is not a Box2DBodyType", type);
    return false;
}

static World* liveWorld(double world, const char* who)
{
    World* w = getWorld(world);
    if (w != nullptr && w->replay) { fail(NotSupported, who, "the world of a replay can't be changed"); return nullptr; }
    return w;
}

// Where the body is for the game: interpolated after box2d_world_update
static b2Transform transformOf(World& w, b2BodyId id)
{
    return w.interp ? renderTransform(w, bodyX(w, id)) : b2Body_GetTransform(id);
}

} // namespace gmb2

double box2d_body_create(double world, std::int32_t type, double x, double y, double angle)
{
    World* w = liveWorld(world, __func__);
    if (w == nullptr || !goodType(type, __func__)) return 0;
    GMB2_FINITE_0(x, y, angle);
    b2BodyDef def = b2DefaultBodyDef();
    def.type = (b2BodyType)type;
    def.position = w->in(x, y);
    def.rotation = rotIn(angle);
    return createBody(*w, def, kNoone, __func__);
}

double box2d_body_create_def(double world, const gm_structs::Box2DBodyDef& d)
{
    World* w = liveWorld(world, __func__);
    if (w == nullptr || !goodType(d.type.value_or(0), __func__)) return 0;
    GMB2_FINITE_0(d.x.value_or(0), d.y.value_or(0), d.angle.value_or(0), d.velocity_x.value_or(0), d.velocity_y.value_or(0),
                  d.angular_velocity.value_or(0), d.linear_damping.value_or(0), d.angular_damping.value_or(0), d.gravity_scale.value_or(0),
                  d.sleep_threshold.value_or(0));
    if (d.linear_damping.value_or(0) < 0 || d.angular_damping.value_or(0) < 0 || d.sleep_threshold.value_or(0) < 0)
    {
        fail(InvalidArgument, __func__, "damping and sleep_threshold can't be negative");
        return 0;
    }
    b2BodyDef def = b2DefaultBodyDef();
    def.type = (b2BodyType)d.type.value_or(0);
    def.position = w->in(d.x.value_or(0), d.y.value_or(0));
    def.rotation = rotIn(d.angle.value_or(0));
    def.linearVelocity = w->in(d.velocity_x.value_or(0), d.velocity_y.value_or(0));
    def.angularVelocity = radIn(d.angular_velocity.value_or(0));
    def.linearDamping = (float)d.linear_damping.value_or(0);
    def.angularDamping = (float)d.angular_damping.value_or(0);
    def.gravityScale = (float)d.gravity_scale.value_or(1);
    if (d.sleep_threshold) def.sleepThreshold = w->in(*d.sleep_threshold);
    def.enableSleep = d.allow_sleep.value_or(true);
    def.isAwake = d.awake.value_or(true);
    def.isEnabled = d.enabled.value_or(true);
    def.isBullet = d.bullet.value_or(false);
    def.motionLocks = {d.lock_x.value_or(false), d.lock_y.value_or(false), d.lock_angle.value_or(false)};
    def.allowFastRotation = d.allow_fast_rotation.value_or(false);
    def.enableContactRecycling = d.contact_recycling.value_or(true);
    std::string name;
    if (d.name) { name = std::string(*d.name); def.name = name.c_str(); }
    return createBody(*w, def, d.user.value_or(kNoone), __func__);
}

// Functions that change a body start with this
#define GMB2_BODY(body)                                                                                                \
    b2BodyId id;                                                                                                       \
    World* w = getBody(body, id);                                                                                      \
    if (w == nullptr) return lastErrorCode();                                                                          \
    if (w->replay) return fail(NotSupported, __func__, "the world of a replay can't be changed")

std::int32_t box2d_body_destroy(double body)
{
    GMB2_BODY(body);
    BodyX& x = bodyX(*w, id);
    // its shapes and joints go too: give their tables an entry, so their end events still find the user value
    static std::vector<b2ShapeId> shapes;
    shapes.resize((std::size_t)b2Body_GetShapeCount(id));
    const int n = b2Body_GetShapes(id, shapes.data(), (int)shapes.size());
    for (int i = 0; i < n; ++i) shapeX(*w, shapes[(std::size_t)i]);
    if (x.quad.on) { x.quad.on = 0; w->quads -= 1; }
    x.dead = 1;
    b2DestroyBody(id);
    return Ok;
}

double box2d_body_get(double body, std::int32_t param)
{
    b2BodyId id;
    World* w = getBody(body, id);
    if (w == nullptr) return 0;
    const double s = w->scale;
    switch ((BP)param)
    {
    case BP::Type: return b2Body_GetType(id);
    case BP::User: return bodyX(*w, id).user;
    case BP::LinearDamping: return (double)b2Body_GetLinearDamping(id);
    case BP::AngularDamping: return (double)b2Body_GetAngularDamping(id);
    case BP::GravityScale: return (double)b2Body_GetGravityScale(id);
    case BP::Awake: return b2Body_IsAwake(id);
    case BP::Enabled: return b2Body_IsEnabled(id);
    case BP::Bullet: return b2Body_IsBullet(id);
    case BP::AllowSleep: return b2Body_IsSleepingEnabled(id);
    case BP::SleepThreshold: return w->out(b2Body_GetSleepThreshold(id));
    case BP::SafetyFactor: return (double)b2Body_GetSafetyFactor(id);
    case BP::LockX: return b2Body_GetMotionLocks(id).linearX;
    case BP::LockY: return b2Body_GetMotionLocks(id).linearY;
    case BP::LockAngle: return b2Body_GetMotionLocks(id).angularZ;
    case BP::ContactRecycling: return b2Body_IsContactRecyclingEnabled(id);
    case BP::Mass: return (double)b2Body_GetMass(id);
    case BP::Inertia: return (double)b2Body_GetRotationalInertia(id) * s * s;
    case BP::CenterX: return w->out(b2Body_GetWorldCenter(id).x);
    case BP::CenterY: return w->out(b2Body_GetWorldCenter(id).y);
    case BP::LocalCenterX: return w->out(b2Body_GetLocalCenter(id).x);
    case BP::LocalCenterY: return w->out(b2Body_GetLocalCenter(id).y);
    case BP::MinExtent: return w->out(b2Body_GetMinExtent(id));
    case BP::MaxExtent: return w->out(b2Body_GetMaxExtent(id));
    case BP::World: return packWorld(*w);
    case BP::ShapeCount: return b2Body_GetShapeCount(id);
    case BP::JointCount: return b2Body_GetJointCount(id);
    case BP::ContactCapacity: return b2Body_GetContactCapacity(id);
    case BP::ContactEvents: case BP::HitEvents: fail(NotSupported, __func__, "this parameter is write only: ask the shapes"); return 0;
    }
    fail(InvalidArgument, __func__, "%d is not a Box2DBodyParam", param);
    return 0;
}

std::int32_t box2d_body_set(double body, std::int32_t param, double value)
{
    GMB2_BODY(body);
    GMB2_FINITE(value);
    const bool on = value > 0.5;
    b2MotionLocks locks = b2Body_GetMotionLocks(id);
    switch ((BP)param)
    {
    case BP::Type:
        if (!goodType((int)value, __func__)) return InvalidArgument;
        b2Body_SetType(id, (b2BodyType)(int)value);
        return Ok;
    case BP::User: bodyX(*w, id).user = (std::int32_t)value; return Ok;
    case BP::LinearDamping:
    case BP::AngularDamping:
        if (value < 0) return fail(InvalidArgument, __func__, "damping can't be negative");
        if ((BP)param == BP::LinearDamping) b2Body_SetLinearDamping(id, (float)value);
        else b2Body_SetAngularDamping(id, (float)value);
        return Ok;
    case BP::GravityScale: b2Body_SetGravityScale(id, (float)value); return Ok;
    case BP::Awake: b2Body_SetAwake(id, on); return Ok;
    case BP::Enabled: if (on) b2Body_Enable(id); else b2Body_Disable(id); return Ok;
    case BP::Bullet: b2Body_SetBullet(id, on); return Ok;
    case BP::AllowSleep: b2Body_EnableSleeping(id, on); return Ok;
    case BP::SleepThreshold:
        if (value < 0) return fail(InvalidArgument, __func__, "SleepThreshold can't be negative");
        b2Body_SetSleepThreshold(id, w->in(value));
        return Ok;
    case BP::SafetyFactor:
        if (value < 0.01 || value > 0.5) return fail(InvalidArgument, __func__, "SafetyFactor is %g (0.01 - 0.5 allowed)", value);
        b2Body_SetSafetyFactor(id, (float)value);
        return Ok;
    case BP::LockX: locks.linearX = on; b2Body_SetMotionLocks(id, locks); return Ok;
    case BP::LockY: locks.linearY = on; b2Body_SetMotionLocks(id, locks); return Ok;
    case BP::LockAngle: locks.angularZ = on; b2Body_SetMotionLocks(id, locks); return Ok;
    case BP::ContactRecycling: b2Body_EnableContactRecycling(id, on); return Ok;
    case BP::ContactEvents: b2Body_EnableContactEvents(id, on); return Ok;
    case BP::HitEvents: b2Body_EnableHitEvents(id, on); return Ok;
    case BP::Mass: case BP::Inertia: case BP::CenterX: case BP::CenterY: case BP::LocalCenterX: case BP::LocalCenterY:
        return fail(NotSupported, __func__, "use box2d_body_set_mass");
    case BP::MinExtent: case BP::MaxExtent: case BP::World: case BP::ShapeCount: case BP::JointCount: case BP::ContactCapacity:
        return fail(NotSupported, __func__, "parameter %d is read only", param);
    }
    return fail(InvalidArgument, __func__, "%d is not a Box2DBodyParam", param);
}

double box2d_body_get_x(double body)
{
    b2BodyId id;
    World* w = getBody(body, id);
    return w == nullptr ? 0 : w->out(transformOf(*w, id).p.x);
}

double box2d_body_get_y(double body)
{
    b2BodyId id;
    World* w = getBody(body, id);
    return w == nullptr ? 0 : w->out(transformOf(*w, id).p.y);
}

double box2d_body_get_angle(double body)
{
    b2BodyId id;
    World* w = getBody(body, id);
    return w == nullptr ? 0 : angleOut(transformOf(*w, id).q);
}

double box2d_body_get_velocity_x(double body)
{
    b2BodyId id;
    World* w = getBody(body, id);
    return w == nullptr ? 0 : w->out(b2Body_GetLinearVelocity(id).x);
}

double box2d_body_get_velocity_y(double body)
{
    b2BodyId id;
    World* w = getBody(body, id);
    return w == nullptr ? 0 : w->out(b2Body_GetLinearVelocity(id).y);
}

double box2d_body_get_angular_velocity(double body)
{
    b2BodyId id;
    return getBody(body, id) == nullptr ? 0 : degOut(b2Body_GetAngularVelocity(id));
}

std::int32_t box2d_body_set_transform(double body, double x, double y, double angle)
{
    GMB2_BODY(body);
    GMB2_FINITE(x, y, angle);
    b2Body_SetTransform(id, w->in(x, y), rotIn(angle));
    touchTransform(*w, id);
    return Ok;
}

std::int32_t box2d_body_set_target(double body, double x, double y, double angle, double seconds, bool wake)
{
    GMB2_BODY(body);
    GMB2_FINITE(x, y, angle, seconds);
    if (seconds <= 0) return fail(InvalidArgument, __func__, "seconds must be more than 0");
    b2Body_SetTargetTransform(id, {w->in(x, y), rotIn(angle)}, (float)seconds, wake);
    return Ok;
}

std::int32_t box2d_body_set_velocity(double body, double velocity_x, double velocity_y)
{
    GMB2_BODY(body);
    GMB2_FINITE(velocity_x, velocity_y);
    b2Body_SetLinearVelocity(id, w->in(velocity_x, velocity_y));
    return Ok;
}

std::int32_t box2d_body_set_angular_velocity(double body, double degrees)
{
    GMB2_BODY(body);
    GMB2_FINITE(degrees);
    b2Body_SetAngularVelocity(id, radIn(degrees));
    return Ok;
}

std::int32_t box2d_body_apply_force(double body, double force_x, double force_y, double x, double y, bool wake)
{
    GMB2_BODY(body);
    GMB2_FINITE(force_x, force_y, x, y);
    b2Body_ApplyForce(id, w->in(force_x, force_y), w->in(x, y), wake);
    return Ok;
}

std::int32_t box2d_body_apply_force_center(double body, double force_x, double force_y, bool wake)
{
    GMB2_BODY(body);
    GMB2_FINITE(force_x, force_y);
    b2Body_ApplyForceToCenter(id, w->in(force_x, force_y), wake);
    return Ok;
}

std::int32_t box2d_body_apply_torque(double body, double torque, bool wake)
{
    GMB2_BODY(body);
    GMB2_FINITE(torque);
    b2Body_ApplyTorque(id, (float)(-torque * w->inv * w->inv), wake);
    return Ok;
}

std::int32_t box2d_body_apply_impulse(double body, double impulse_x, double impulse_y, double x, double y, bool wake)
{
    GMB2_BODY(body);
    GMB2_FINITE(impulse_x, impulse_y, x, y);
    b2Body_ApplyLinearImpulse(id, w->in(impulse_x, impulse_y), w->in(x, y), wake);
    return Ok;
}

std::int32_t box2d_body_apply_impulse_center(double body, double impulse_x, double impulse_y, bool wake)
{
    GMB2_BODY(body);
    GMB2_FINITE(impulse_x, impulse_y);
    b2Body_ApplyLinearImpulseToCenter(id, w->in(impulse_x, impulse_y), wake);
    return Ok;
}

std::int32_t box2d_body_apply_angular_impulse(double body, double impulse, bool wake)
{
    GMB2_BODY(body);
    GMB2_FINITE(impulse);
    b2Body_ApplyAngularImpulse(id, (float)(-impulse * w->inv * w->inv), wake);
    return Ok;
}

std::int32_t box2d_body_clear_forces(double body)
{
    GMB2_BODY(body);
    b2Body_ClearForces(id);
    return Ok;
}

std::int32_t box2d_body_set_mass(double body, double mass, double center_x, double center_y, double inertia)
{
    GMB2_BODY(body);
    GMB2_FINITE(mass, center_x, center_y, inertia);
    if (mass < 0 || inertia < 0) return fail(InvalidArgument, __func__, "mass and inertia can't be negative");
    b2MassData m;
    m.mass = (float)mass;
    m.center = w->in(center_x, center_y);
    m.rotationalInertia = (float)(inertia * w->inv * w->inv);
    b2Body_SetMassData(id, m);
    return Ok;
}

std::int32_t box2d_body_update_mass(double body)
{
    GMB2_BODY(body);
    b2Body_UpdateMassFromShapes(id);
    return Ok;
}

std::int32_t box2d_body_wake_touching(double body)
{
    GMB2_BODY(body);
    b2Body_WakeTouching(id);
    return Ok;
}

std::int32_t box2d_body_set_name(double body, std::string_view name)
{
    GMB2_BODY(body);
    b2Body_SetName(id, std::string(name).c_str());
    return Ok;
}

std::string box2d_body_get_name(double body)
{
    b2BodyId id;
    if (getBody(body, id) == nullptr) return {};
    const char* name = b2Body_GetName(id);
    return name == nullptr ? std::string() : std::string(name);
}

gm_structs::Box2DVec2 box2d_body_to_world(double body, double x, double y)
{
    b2BodyId id;
    World* w = getBody(body, id);
    if (w == nullptr) return {};
    GMB2_FINITE_0(x, y);
    const b2Vec2 p = b2TransformPoint(transformOf(*w, id), w->in(x, y));
    return {w->out(p.x), w->out(p.y)};
}

gm_structs::Box2DVec2 box2d_body_to_local(double body, double x, double y)
{
    b2BodyId id;
    World* w = getBody(body, id);
    if (w == nullptr) return {};
    GMB2_FINITE_0(x, y);
    const b2Vec2 p = b2InvTransformPoint(transformOf(*w, id), w->in(x, y));
    return {w->out(p.x), w->out(p.y)};
}

gm_structs::Box2DVec2 box2d_body_point_velocity(double body, double x, double y)
{
    b2BodyId id;
    World* w = getBody(body, id);
    if (w == nullptr) return {};
    GMB2_FINITE_0(x, y);
    const b2Vec2 v = b2Body_GetWorldPointVelocity(id, w->in(x, y));
    return {w->out(v.x), w->out(v.y)};
}

gm_structs::Box2DRect box2d_body_get_bounds(double body)
{
    b2BodyId id;
    World* w = getBody(body, id);
    if (w == nullptr) return {};
    return rectOut(*w, b2Body_ComputeBounds(id));
}

std::int32_t box2d_body_read_shapes(double body, GMBuffer buffer, std::int32_t offset)
{
    b2BodyId id;
    if (getBody(body, id) == nullptr) return 0;
    GMB2_RECORDS(out, buffer, offset, 8);
    static std::vector<b2ShapeId> ids;
    ids.resize((std::size_t)b2Body_GetShapeCount(id));
    const int n = b2Body_GetShapes(id, ids.data(), (int)ids.size());
    for (int i = 0; i < n; ++i) if (!out.push(pack(ids[(std::size_t)i]))) break;
    return out.finish(__func__);
}

std::int32_t box2d_body_read_joints(double body, GMBuffer buffer, std::int32_t offset)
{
    b2BodyId id;
    if (getBody(body, id) == nullptr) return 0;
    GMB2_RECORDS(out, buffer, offset, 8);
    static std::vector<b2JointId> ids;
    ids.resize((std::size_t)b2Body_GetJointCount(id));
    const int n = b2Body_GetJoints(id, ids.data(), (int)ids.size());
    for (int i = 0; i < n; ++i) if (!out.push(pack(ids[(std::size_t)i]))) break;
    return out.finish(__func__);
}

namespace gmb2
{
static std::vector<b2ContactData> s_contacts;

static int writeContacts(const World& w, int n, const GMBuffer& buffer, int offset, const char* who)
{
    Records out(buffer, offset, sizeof(ContactRecord));
    if (out.bad()) { fail(InvalidArgument, who, "offset is outside the buffer"); return 0; }
    for (int i = 0; i < n; ++i) if (!out.push(contactRecord(w, s_contacts[(std::size_t)i]))) break;
    return out.finish(who);
}
} // namespace gmb2

std::int32_t box2d_body_read_contacts(double body, GMBuffer buffer, std::int32_t offset)
{
    b2BodyId id;
    World* w = getBody(body, id);
    if (w == nullptr) return 0;
    s_contacts.resize((std::size_t)b2Body_GetContactCapacity(id));
    return writeContacts(*w, b2Body_GetContactData(id, s_contacts.data(), (int)s_contacts.size()), buffer, offset, __func__);
}

// ---------------------------------------------------------------------------------------------------------------------
// Shape definitions
// ---------------------------------------------------------------------------------------------------------------------

namespace gmb2
{
struct ShapeDef
{
    bool used = false;
    b2ShapeDef def;
    double tangentSpeed = 0; // pixels / s: the definition does not know the world's scale
    int user = kNoone;
};
static std::vector<ShapeDef> s_defs;

void clearShapeDefs() { s_defs.clear(); }

static const ShapeDef* getDef(int number, const char* who)
{
    static const ShapeDef plain = [] { ShapeDef d; d.def = b2DefaultShapeDef(); d.def.enableContactEvents = false; d.def.enableSensorEvents = false; return d; }();
    if (number == 0) return &plain;
    if (number > 0 && number <= (int)s_defs.size() && s_defs[(std::size_t)number - 1].used) return &s_defs[(std::size_t)number - 1];
    fail(InvalidHandle, who, "%d is not a shape definition (box2d_shape_def_create; 0 = defaults)", number);
    return nullptr;
}

static std::uint32_t colorIn(double color) { return color < 0 ? 0u : swapRB((std::uint32_t)color & 0xFFFFFF) | 0x1000000u; }

// What every shape_create function needs
struct Maker
{
    World* w = nullptr;
    b2BodyId body;
    const ShapeDef* d = nullptr;
    b2ShapeDef def;

    Maker(double handle, int definition, const char* who)
    {
        w = getBody(handle, body);
        if (w == nullptr) return;
        if (w->replay) { fail(NotSupported, who, "the world of a replay can't be changed"); w = nullptr; return; }
        d = getDef(definition, who);
        if (d == nullptr) { w = nullptr; return; }
        def = d->def;
        def.material.tangentSpeed = w->in(d->tangentSpeed);
    }
    double finish(b2ShapeId id, const char* who) const
    {
        if (B2_IS_NULL(id)) { fail(InvalidArgument, who, "Box2D refused the shape"); return 0; }
        shapeX(*w, id).user = d->user;
        ok();
        return pack(id);
    }
};

// Geometry from pixels. Each returns false with the error set
static bool makeCircle(const World& w, double x, double y, double radius, b2Circle& c, const char* who)
{
    if (!allFinite(x, y, radius) || radius <= 0) { fail(InvalidArgument, who, "radius is %g (more than 0 needed)", radius); return false; }
    c = {w.in(x, y), w.in(radius)};
    return true;
}

static bool makeCapsule(const World& w, double x1, double y1, double x2, double y2, double radius, b2Capsule& c, const char* who)
{
    if (!allFinite(x1, y1, x2, y2, radius) || radius <= 0) { fail(InvalidArgument, who, "radius is %g (more than 0 needed)", radius); return false; }
    c = {w.in(x1, y1), w.in(x2, y2), w.in(radius)};
    return true;
}
static bool isPoint(b2Vec2 a, b2Vec2 b) { return b2DistanceSquared(a, b) <= 0.005f * 0.005f; }

static bool makeSegment(const World& w, double x1, double y1, double x2, double y2, b2Segment& s, const char* who)
{
    if (!allFinite(x1, y1, x2, y2)) { fail(InvalidArgument, who, "a value is not a finite number"); return false; }
    s = {w.in(x1, y1), w.in(x2, y2)};
    if (isPoint(s.point1, s.point2)) { fail(InvalidArgument, who, "the segment is too short"); return false; }
    return true;
}

static bool makeBox(const World& w, double width, double height, double x, double y, double angle, double radius, b2Polygon& p, const char* who)
{
    if (!allFinite(width, height, x, y, angle, radius) || width <= 0 || height <= 0)
    {
        fail(InvalidArgument, who, "the size is %g x %g (more than 0 needed)", width, height);
        return false;
    }
    const double most = (width < height ? width : height) * 0.5;
    if (radius < 0 || radius >= most) { fail(InvalidArgument, who, "radius is %g (0 up to less than %g, half the smaller side)", radius, most); return false; }
    const float r = w.in(radius);
    p = b2MakeOffsetRoundedBox(w.in(width * 0.5 - radius), w.in(height * 0.5 - radius), w.in(x, y), rotIn(angle), r);
    return true;
}

static bool makePolygon(const World& w, const GMBuffer& b, int offset, int count, double radius, b2Polygon& p, const char* who)
{
    static std::vector<b2Vec2> points;
    if (!readPoints(w, b, offset, count, B2_MAX_POLYGON_VERTICES, points, who)) return false;
    if (!allFinite(radius) || radius < 0) { fail(InvalidArgument, who, "radius is %g (0 or more needed)", radius); return false; }
    const b2Hull hull = b2ComputeHull(points.data(), count);
    if (count < 3 || hull.count < 3)
    {
        fail(InvalidArgument, who, "the points make no convex polygon: at least 3 are needed, not in a line and not closer than about %.2g pixels", 0.005 * w.scale);
        return false;
    }
    p = b2MakePolygon(&hull, w.in(radius));
    return true;
}
} // namespace gmb2

std::int32_t box2d_shape_def_create(const gm_structs::Box2DShapeDef& d)
{
    GMB2_FINITE_0(d.density.value_or(0), d.friction.value_or(0), d.restitution.value_or(0), d.rolling_resistance.value_or(0),
                  d.tangent_speed.value_or(0), d.material.value_or(0), d.color.value_or(0), d.category.value_or(0), d.mask.value_or(0));
    if (d.density.value_or(1) < 0 || d.friction.value_or(0) < 0 || d.restitution.value_or(0) < 0 || d.rolling_resistance.value_or(0) < 0)
    {
        fail(InvalidArgument, __func__, "density, friction, restitution and rolling_resistance can't be negative");
        return 0;
    }
    ShapeDef s;
    s.used = true;
    s.def = b2DefaultShapeDef();
    s.def.density = (float)d.density.value_or(1);
    s.def.material.friction = (float)d.friction.value_or(0.6);
    s.def.material.restitution = (float)d.restitution.value_or(0);
    s.def.material.rollingResistance = (float)d.rolling_resistance.value_or(0);
    s.def.material.userMaterialId = bitsIn(d.material.value_or(0));
    s.def.material.customColor = colorIn(d.color.value_or(-1));
    s.def.filter.categoryBits = bitsIn(d.category.value_or(1));
    s.def.filter.maskBits = bitsIn(d.mask.value_or(-1));
    s.def.filter.groupIndex = d.group.value_or(0);
    s.def.isSensor = d.sensor.value_or(false);
    s.def.enableSensorEvents = d.sensor_events.value_or(s.def.isSensor);
    s.def.enableContactEvents = d.contact_events.value_or(false);
    s.def.enableHitEvents = d.hit_events.value_or(false);
    s.def.invokeContactCreation = d.contact_creation.value_or(true);
    s.def.updateBodyMass = d.update_mass.value_or(true);
    s.tangentSpeed = d.tangent_speed.value_or(0);
    s.user = d.user.value_or(kNoone);
    std::size_t slot = 0;
    while (slot < s_defs.size() && s_defs[slot].used) ++slot;
    if (slot == s_defs.size()) s_defs.emplace_back();
    s_defs[slot] = s;
    ok();
    return (int)slot + 1;
}

std::int32_t box2d_shape_def_destroy(std::int32_t definition)
{
    if (definition == 0) return fail(InvalidArgument, __func__, "0 is the default definition");
    if (getDef(definition, __func__) == nullptr) return lastErrorCode();
    s_defs[(std::size_t)definition - 1] = ShapeDef();
    return ok();
}

// ---------------------------------------------------------------------------------------------------------------------
// Shapes
// ---------------------------------------------------------------------------------------------------------------------

double box2d_shape_create_circle(double body, std::int32_t definition, double x, double y, double radius)
{
    Maker m(body, definition, __func__);
    b2Circle c;
    if (m.w == nullptr || !makeCircle(*m.w, x, y, radius, c, __func__)) return 0;
    return m.finish(b2CreateCircleShape(m.body, &m.def, &c), __func__);
}

double box2d_shape_create_capsule(double body, std::int32_t definition, double x1, double y1, double x2, double y2, double radius)
{
    Maker m(body, definition, __func__);
    b2Capsule c;
    if (m.w == nullptr || !makeCapsule(*m.w, x1, y1, x2, y2, radius, c, __func__)) return 0;
    if (isPoint(c.center1, c.center2))
    {
        const b2Circle circle = {c.center1, c.radius}; // no length: Box2D wants a circle
        return m.finish(b2CreateCircleShape(m.body, &m.def, &circle), __func__);
    }
    return m.finish(b2CreateCapsuleShape(m.body, &m.def, &c), __func__);
}

double box2d_shape_create_box(double body, std::int32_t definition, double width, double height, double x, double y, double angle, double radius)
{
    Maker m(body, definition, __func__);
    b2Polygon p;
    if (m.w == nullptr || !makeBox(*m.w, width, height, x, y, angle, radius, p, __func__)) return 0;
    return m.finish(b2CreatePolygonShape(m.body, &m.def, &p), __func__);
}

double box2d_shape_create_polygon(double body, std::int32_t definition, GMBuffer points, std::int32_t offset, std::int32_t count, double radius)
{
    Maker m(body, definition, __func__);
    b2Polygon p;
    if (m.w == nullptr || !makePolygon(*m.w, points, offset, count, radius, p, __func__)) return 0;
    return m.finish(b2CreatePolygonShape(m.body, &m.def, &p), __func__);
}

double box2d_shape_create_segment(double body, std::int32_t definition, double x1, double y1, double x2, double y2)
{
    Maker m(body, definition, __func__);
    b2Segment s;
    if (m.w == nullptr || !makeSegment(*m.w, x1, y1, x2, y2, s, __func__)) return 0;
    return m.finish(b2CreateSegmentShape(m.body, &m.def, &s), __func__);
}

double box2d_shape_create_chain_segment(double body, std::int32_t definition, double ghost_x1, double ghost_y1, double x1, double y1, double x2,
                                        double y2, double ghost_x2, double ghost_y2)
{
    Maker m(body, definition, __func__);
    b2Segment s;
    if (m.w == nullptr || !makeSegment(*m.w, x1, y1, x2, y2, s, __func__)) return 0;
    GMB2_FINITE_0(ghost_x1, ghost_y1, ghost_x2, ghost_y2);
    const b2ChainSegment c = {m.w->in(ghost_x1, ghost_y1), s, m.w->in(ghost_x2, ghost_y2), -1};
    return m.finish(b2CreateChainSegmentShape(m.body, &m.def, &c), __func__);
}

#define GMB2_SHAPE(shape)                                                                                              \
    b2ShapeId id;                                                                                                      \
    World* w = getShape(shape, id);                                                                                    \
    if (w == nullptr) return lastErrorCode();                                                                          \
    if (w->replay) return fail(NotSupported, __func__, "the world of a replay can't be changed")

std::int32_t box2d_shape_destroy(double shape, bool update_mass)
{
    GMB2_SHAPE(shape);
    if (B2_IS_NON_NULL(b2Shape_GetParentChain(id))) return fail(NotSupported, __func__, "this shape is a segment of a chain: use box2d_chain_destroy");
    shapeX(*w, id);
    b2DestroyShape(id, update_mass);
    return Ok;
}

double box2d_shape_get(double shape, std::int32_t param)
{
    b2ShapeId id;
    World* w = getShape(shape, id);
    if (w == nullptr) return 0;
    switch ((SP)param)
    {
    case SP::Type: return b2Shape_GetType(id);
    case SP::Body: return pack(b2Shape_GetBody(id));
    case SP::Chain: return pack(b2Shape_GetParentChain(id));
    case SP::Sensor: return b2Shape_IsSensor(id);
    case SP::User: return shapeX(*w, id).user;
    case SP::Density: return (double)b2Shape_GetDensity(id);
    case SP::Friction: return (double)b2Shape_GetFriction(id);
    case SP::Restitution: return (double)b2Shape_GetRestitution(id);
    case SP::RollingResistance: return (double)b2Shape_GetSurfaceMaterial(id).rollingResistance;
    case SP::TangentSpeed: return w->out(b2Shape_GetSurfaceMaterial(id).tangentSpeed);
    case SP::Material: return bitsOut(b2Shape_GetUserMaterial(id));
    case SP::Color:
    {
        const std::uint32_t c = b2Shape_GetSurfaceMaterial(id).customColor;
        return c == 0 ? -1.0 : (double)swapRB(c & 0xFFFFFF);
    }
    case SP::Category: return bitsOut(b2Shape_GetFilter(id).categoryBits);
    case SP::Mask: return bitsOut(b2Shape_GetFilter(id).maskBits);
    case SP::Group: return b2Shape_GetFilter(id).groupIndex;
    case SP::ContactEvents: return b2Shape_AreContactEventsEnabled(id);
    case SP::HitEvents: return b2Shape_AreHitEventsEnabled(id);
    case SP::SensorEvents: return b2Shape_AreSensorEventsEnabled(id);
    }
    fail(InvalidArgument, __func__, "%d is not a Box2DShapeParam", param);
    return 0;
}

std::int32_t box2d_shape_set(double shape, std::int32_t param, double value)
{
    GMB2_SHAPE(shape);
    GMB2_FINITE(value);
    const bool on = value > 0.5;
    b2SurfaceMaterial m = b2Shape_GetSurfaceMaterial(id);
    b2Filter f = b2Shape_GetFilter(id);
    switch ((SP)param)
    {
    case SP::Density: case SP::Friction: case SP::Restitution: case SP::RollingResistance:
        if (value < 0) return fail(InvalidArgument, __func__, "%g is negative", value);
        break;
    default: break;
    }
    switch ((SP)param)
    {
    case SP::User: shapeX(*w, id).user = (std::int32_t)value; return Ok;
    case SP::Density: b2Shape_SetDensity(id, (float)value, true); return Ok;
    case SP::Friction: b2Shape_SetFriction(id, (float)value); return Ok;
    case SP::Restitution: b2Shape_SetRestitution(id, (float)value); return Ok;
    case SP::RollingResistance: m.rollingResistance = (float)value; b2Shape_SetSurfaceMaterial(id, &m); return Ok;
    case SP::TangentSpeed: m.tangentSpeed = w->in(value); b2Shape_SetSurfaceMaterial(id, &m); return Ok;
    case SP::Material: b2Shape_SetUserMaterial(id, bitsIn(value)); return Ok;
    case SP::Color: m.customColor = colorIn(value); b2Shape_SetSurfaceMaterial(id, &m); return Ok;
    case SP::Category: f.categoryBits = bitsIn(value); b2Shape_SetFilter(id, f); return Ok;
    case SP::Mask: f.maskBits = bitsIn(value); b2Shape_SetFilter(id, f); return Ok;
    case SP::Group: f.groupIndex = (int)value; b2Shape_SetFilter(id, f); return Ok;
    case SP::ContactEvents: b2Shape_EnableContactEvents(id, on); return Ok;
    case SP::HitEvents: b2Shape_EnableHitEvents(id, on); return Ok;
    case SP::SensorEvents: b2Shape_EnableSensorEvents(id, on); return Ok;
    case SP::Type: case SP::Body: case SP::Chain: case SP::Sensor: return fail(NotSupported, __func__, "parameter %d is read only", param);
    }
    return fail(InvalidArgument, __func__, "%d is not a Box2DShapeParam", param);
}

std::int32_t box2d_shape_set_filter(double shape, double category, double mask, std::int32_t group)
{
    GMB2_SHAPE(shape);
    GMB2_FINITE(category, mask);
    b2Shape_SetFilter(id, {bitsIn(category), bitsIn(mask), group});
    return Ok;
}

std::int32_t box2d_shape_set_one_way(double shape, double normal_x, double normal_y)
{
    GMB2_SHAPE(shape);
    GMB2_FINITE(normal_x, normal_y);
    const b2Vec2 n = {(float)normal_x, (float)normal_y};
    const float length = b2Length(n);
    if (length > 0.0f)
    {
        if (w->isRecording) return fail(NotSupported, __func__, "Box2D can't record worlds with one-way shapes");
        shapeX(*w, id).oneWay = {n.x / length, n.y / length};
        ensurePreSolve(*w);
    }
    else shapeX(*w, id).oneWay = {0, 0};
    b2Shape_EnablePreSolveEvents(id, length > 0.0f);
    return Ok;
}

std::int32_t box2d_shape_set_circle(double shape, double x, double y, double radius)
{
    GMB2_SHAPE(shape);
    b2Circle c;
    if (!makeCircle(*w, x, y, radius, c, __func__)) return lastErrorCode();
    b2Shape_SetCircle(id, &c);
    return Ok;
}

std::int32_t box2d_shape_set_capsule(double shape, double x1, double y1, double x2, double y2, double radius)
{
    GMB2_SHAPE(shape);
    b2Capsule c;
    if (!makeCapsule(*w, x1, y1, x2, y2, radius, c, __func__)) return lastErrorCode();
    const b2Circle circle = {c.center1, c.radius};
    if (isPoint(c.center1, c.center2)) b2Shape_SetCircle(id, &circle);
    else b2Shape_SetCapsule(id, &c);
    return Ok;
}

std::int32_t box2d_shape_set_box(double shape, double width, double height, double x, double y, double angle, double radius)
{
    GMB2_SHAPE(shape);
    b2Polygon p;
    if (!makeBox(*w, width, height, x, y, angle, radius, p, __func__)) return lastErrorCode();
    b2Shape_SetPolygon(id, &p);
    return Ok;
}

std::int32_t box2d_shape_set_polygon(double shape, GMBuffer points, std::int32_t offset, std::int32_t count, double radius)
{
    GMB2_SHAPE(shape);
    b2Polygon p;
    if (!makePolygon(*w, points, offset, count, radius, p, __func__)) return lastErrorCode();
    b2Shape_SetPolygon(id, &p);
    return Ok;
}

std::int32_t box2d_shape_set_segment(double shape, double x1, double y1, double x2, double y2)
{
    GMB2_SHAPE(shape);
    b2Segment s;
    if (!makeSegment(*w, x1, y1, x2, y2, s, __func__)) return lastErrorCode();
    b2Shape_SetSegment(id, &s);
    return Ok;
}

namespace gmb2
{
// Points (body frame) and radius of any shape
static int geometry(b2ShapeId id, b2Vec2* p, float& radius)
{
    radius = 0;
    switch (b2Shape_GetType(id))
    {
    case b2_circleShape: { const b2Circle c = b2Shape_GetCircle(id); p[0] = c.center; radius = c.radius; return 1; }
    case b2_capsuleShape: { const b2Capsule c = b2Shape_GetCapsule(id); p[0] = c.center1; p[1] = c.center2; radius = c.radius; return 2; }
    case b2_segmentShape: { const b2Segment s = b2Shape_GetSegment(id); p[0] = s.point1; p[1] = s.point2; return 2; }
    case b2_chainSegmentShape: { const b2ChainSegment s = b2Shape_GetChainSegment(id); p[0] = s.segment.point1; p[1] = s.segment.point2; return 2; }
    case b2_polygonShape:
    {
        const b2Polygon q = b2Shape_GetPolygon(id);
        for (int i = 0; i < q.count; ++i) p[i] = q.vertices[i];
        radius = q.radius;
        return q.count;
    }
    default: return 0;
    }
}
} // namespace gmb2

std::int32_t box2d_shape_read_geometry(double shape, GMBuffer buffer, std::int32_t offset)
{
    b2ShapeId id;
    World* w = getShape(shape, id);
    if (w == nullptr) return 0;
    b2Vec2 p[B2_MAX_POLYGON_VERTICES];
    float radius;
    const int n = geometry(id, p, radius);
    const std::size_t bytes = (std::size_t)n * 8 + 4;
    if (offset < 0 || buffer.data() == nullptr || (std::uint64_t)offset + bytes > buffer.length())
    {
        fail(BufferTooSmall, __func__, "this shape needs %d bytes", (int)bytes);
        return 0;
    }
    std::uint8_t* out = (std::uint8_t*)buffer.data() + offset;
    for (int i = 0; i < n; ++i)
    {
        const float v[2] = {(float)w->out(p[i].x), (float)w->out(p[i].y)};
        std::memcpy(out + i * 8, v, 8);
    }
    const float r = (float)w->out(radius);
    std::memcpy(out + n * 8, &r, 4);
    written(out, bytes);
    return n;
}

bool box2d_shape_test_point(double shape, double x, double y)
{
    b2ShapeId id;
    World* w = getShape(shape, id);
    if (w == nullptr) return false;
    GMB2_FINITE_0(x, y);
    return b2Shape_TestPoint(id, w->in(x, y));
}

gm_structs::Box2DHit box2d_shape_cast_ray(double shape, double x1, double y1, double x2, double y2)
{
    b2ShapeId id;
    World* w = getShape(shape, id);
    if (w == nullptr) return {};
    GMB2_FINITE_0(x1, y1, x2, y2);
    const b2Vec2 from = w->in(x1, y1);
    const b2WorldCastOutput r = b2Shape_CastRay(id, from, b2Sub(w->in(x2, y2), from));
    if (!r.hit) return {};
    return {true, shape, pack(b2Shape_GetBody(id)), userOfShape(*w, id), w->out(r.point.x), w->out(r.point.y), (double)r.normal.x,
            (double)r.normal.y, (double)r.fraction};
}

gm_structs::Box2DVec2 box2d_shape_closest_point(double shape, double x, double y)
{
    b2ShapeId id;
    World* w = getShape(shape, id);
    if (w == nullptr) return {};
    GMB2_FINITE_0(x, y);
    const b2Vec2 p = b2Shape_GetClosestPoint(id, w->in(x, y));
    return {w->out(p.x), w->out(p.y)};
}

gm_structs::Box2DRect box2d_shape_get_bounds(double shape)
{
    b2ShapeId id;
    World* w = getShape(shape, id);
    if (w == nullptr) return {};
    return rectOut(*w, b2Shape_GetBounds(id));
}

std::int32_t box2d_shape_apply_wind(double shape, double wind_x, double wind_y, double drag, double lift, bool wake)
{
    GMB2_SHAPE(shape);
    GMB2_FINITE(wind_x, wind_y, drag, lift);
    const b2ShapeType type = b2Shape_GetType(id);
    if (type != b2_circleShape && type != b2_capsuleShape && type != b2_polygonShape)
        return fail(NotSupported, __func__, "wind works on circles, capsules and polygons");
    b2Shape_ApplyWind(id, w->in(wind_x, wind_y), (float)drag, (float)lift, wake);
    return Ok;
}

std::int32_t box2d_shape_read_contacts(double shape, GMBuffer buffer, std::int32_t offset)
{
    b2ShapeId id;
    World* w = getShape(shape, id);
    if (w == nullptr) return 0;
    if (b2Shape_IsSensor(id)) { fail(NotSupported, __func__, "sensors have no contacts: use box2d_shape_read_overlaps"); return 0; }
    s_contacts.resize((std::size_t)b2Shape_GetContactCapacity(id));
    return writeContacts(*w, b2Shape_GetContactData(id, s_contacts.data(), (int)s_contacts.size()), buffer, offset, __func__);
}

std::int32_t box2d_shape_read_overlaps(double shape, GMBuffer buffer, std::int32_t offset)
{
    b2ShapeId id;
    World* w = getShape(shape, id);
    if (w == nullptr) return 0;
    if (!b2Shape_IsSensor(id)) { fail(NotSupported, __func__, "this shape is not a sensor"); return 0; }
    GMB2_RECORDS(out, buffer, offset, sizeof(OverlapRecord));
    static std::vector<b2ShapeId> ids;
    ids.resize((std::size_t)b2Shape_GetSensorCapacity(id));
    const int n = b2Shape_GetSensorData(id, ids.data(), (int)ids.size());
    for (int i = 0; i < n; ++i)
    {
        const b2ShapeId visitor = ids[(std::size_t)i];
        if (b2Shape_IsValid(visitor) && !out.push(OverlapRecord{pack(visitor), userOfShape(*w, visitor), 0})) break;
    }
    return out.finish(__func__);
}

double box2d_shape_distance(double shape_a, double shape_b)
{
    b2ShapeId a, b;
    World* w = getShape(shape_a, a);
    if (w == nullptr) return 0;
    const World* w2 = getShape(shape_b, b);
    if (w2 == nullptr) return 0;
    b2Vec2 pa[B2_MAX_POLYGON_VERTICES], pb[B2_MAX_POLYGON_VERTICES];
    float ra, rb;
    const int na = geometry(a, pa, ra), nb = geometry(b, pb, rb);
    b2DistanceInput input = {};
    input.proxyA = b2MakeProxy(pa, na, ra);
    input.proxyB = b2MakeProxy(pb, nb, rb);
    input.transform = b2InvMulTransforms(b2Body_GetTransform(b2Shape_GetBody(a)), b2Body_GetTransform(b2Shape_GetBody(b)));
    input.useRadii = true;
    b2SimplexCache cache = {};
    return w->out(b2ComputeShapeDistance(&input, &cache, nullptr, 0).distance);
}

std::int32_t box2d_contact_read(double contact, GMBuffer buffer, std::int32_t offset)
{
    b2ContactId id;
    World* w = getContact(contact, id);
    if (w == nullptr) return 0;
    s_contacts.resize(1);
    s_contacts[0] = b2Contact_GetData(id);
    return writeContacts(*w, 1, buffer, offset, __func__);
}

// ---------------------------------------------------------------------------------------------------------------------
// Chains
// ---------------------------------------------------------------------------------------------------------------------

double box2d_chain_create(double body, std::int32_t definition, GMBuffer points, std::int32_t offset, std::int32_t count, bool loop)
{
    Maker m(body, definition, __func__);
    if (m.w == nullptr) return 0;
    const int least = loop ? 3 : 4;
    if (count < least) { fail(InvalidArgument, __func__, "%d points: %s needs at least %d", count, loop ? "a loop" : "an open chain", least); return 0; }
    static std::vector<b2Vec2> p;
    if (!readPoints(*m.w, points, offset, count, 1 << 20, p, __func__)) return 0;
    for (int i = 0; i < count - (loop ? 0 : 1); ++i)
        if (isPoint(p[(std::size_t)i], p[(std::size_t)((i + 1) % count)]))
        {
            fail(InvalidArgument, __func__, "points %d and %d are too close together", i, (i + 1) % count);
            return 0;
        }
    b2ChainDef def = b2DefaultChainDef();
    // Open chains: the first and last points are the ghosts. 3.2.0 wants them apart from the solid points
    def.points = loop ? p.data() : p.data() + 1;
    def.pointCount = loop ? count : count - 2;
    if (!loop)
    {
        def.ghost1 = p.front();
        def.ghost2 = p.back();
    }
    def.isLoop = loop;
    def.materials = &m.def.material;
    def.materialCount = 1;
    def.filter = m.def.filter;
    def.enableSensorEvents = m.def.enableSensorEvents;
    const b2ChainId id = b2CreateChain(m.body, &def);
    if (B2_IS_NULL(id)) { fail(InvalidArgument, __func__, "Box2D refused the chain"); return 0; }
    static std::vector<b2ShapeId> ids;
    ids.resize((std::size_t)b2Chain_GetSegmentCount(id));
    b2Chain_GetSegments(id, ids.data(), (int)ids.size());
    for (const b2ShapeId s : ids)
    {
        shapeX(*m.w, s).user = m.d->user;
        if (m.def.enableContactEvents) b2Shape_EnableContactEvents(s, true);
        if (m.def.enableHitEvents) b2Shape_EnableHitEvents(s, true);
    }
    ok();
    return pack(id);
}

#define GMB2_CHAIN(chain)                                                                                              \
    b2ChainId id;                                                                                                      \
    World* w = getChain(chain, id);                                                                                    \
    if (w == nullptr) return lastErrorCode();                                                                          \
    if (w->replay) return fail(NotSupported, __func__, "the world of a replay can't be changed")

std::int32_t box2d_chain_destroy(double chain)
{
    GMB2_CHAIN(chain);
    b2DestroyChain(id);
    return Ok;
}

std::int32_t box2d_chain_count(double chain)
{
    b2ChainId id;
    return getChain(chain, id) == nullptr ? 0 : b2Chain_GetSegmentCount(id);
}

std::int32_t box2d_chain_read_segments(double chain, GMBuffer buffer, std::int32_t offset)
{
    b2ChainId id;
    if (getChain(chain, id) == nullptr) return 0;
    GMB2_RECORDS(out, buffer, offset, 8);
    static std::vector<b2ShapeId> ids;
    ids.resize((std::size_t)b2Chain_GetSegmentCount(id));
    const int n = b2Chain_GetSegments(id, ids.data(), (int)ids.size());
    for (int i = 0; i < n; ++i) if (!out.push(pack(ids[(std::size_t)i]))) break;
    return out.finish(__func__);
}

std::int32_t box2d_chain_set_material(double chain, std::int32_t segment, double friction, double restitution, double rolling_resistance,
                                      double tangent_speed, double material)
{
    GMB2_CHAIN(chain);
    GMB2_FINITE(friction, restitution, rolling_resistance, tangent_speed, material);
    if (friction < 0 || restitution < 0 || rolling_resistance < 0) return fail(InvalidArgument, __func__, "friction, restitution and rolling_resistance can't be negative");
    const int count = b2Chain_GetSegmentCount(id);
    if (segment < -1 || segment >= count) return fail(InvalidArgument, __func__, "segment %d of %d", segment, count);
    b2SurfaceMaterial m = b2DefaultSurfaceMaterial();
    m.friction = (float)friction;
    m.restitution = (float)restitution;
    m.rollingResistance = (float)rolling_resistance;
    m.tangentSpeed = w->in(tangent_speed);
    m.userMaterialId = bitsIn(material);
    if (segment < 0) b2Chain_SetAllSurfaceMaterials(id, &m);
    else b2Chain_SetSurfaceMaterial(id, &m, segment);
    return Ok;
}
