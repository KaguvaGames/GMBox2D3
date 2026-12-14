// Joints. Angles change sign between GameMaker and Box2D, so a lower angle limit here is an upper one there
#include "gmb2_common.h"

using namespace gmb2;
using JP = gm_enums::Box2DJointParam;

namespace gmb2
{

static double torqueOut(const World& w, float t) { const double v = -(double)t * w.scale * w.scale; return v == 0 ? 0.0 : v; }
// Limits on the size of a force or torque have no sign. Very large ones mean "no limit"
static float forceLimitIn(const World& w, double f) { return b2ClampFloat((float)(f * w.inv), 0.0f, FLT_MAX); }
static float torqueLimitIn(const World& w, double t) { return b2ClampFloat((float)(t * w.inv * w.inv), 0.0f, FLT_MAX); }

static World* twoBodies(double a, double b, b2JointDef& base, const char* who)
{
    World* w = getBody(a, base.bodyIdA);
    if (w == nullptr) return nullptr;
    const World* w2 = getBody(b, base.bodyIdB);
    if (w2 == nullptr) return nullptr;
    if (w != w2) { fail(InvalidArgument, who, "the bodies are in different worlds"); return nullptr; }
    if (B2_ID_EQUALS(base.bodyIdA, base.bodyIdB)) { fail(InvalidArgument, who, "both bodies are the same one"); return nullptr; }
    if (w->replay) { fail(NotSupported, who, "the world of a replay can't be changed"); return nullptr; }
    return w;
}

static b2Transform localFrame(b2BodyId body, b2Vec2 anchor, b2Rot axis)
{
    const b2Transform t = b2Body_GetTransform(body);
    return {b2InvTransformPoint(t, anchor), b2InvMulRot(t.q, axis)};
}

static void setFrames(b2JointDef& base, b2Vec2 a, b2Vec2 b, b2Rot axis)
{
    base.localFrameA = localFrame(base.bodyIdA, a, axis);
    base.localFrameB = localFrame(base.bodyIdB, b, axis);
}

static double created(World& w, b2JointId id, int user, const char* who)
{
    if (B2_IS_NULL(id)) { fail(InvalidArgument, who, "Box2D refused the joint"); return 0; }
    jointX(w, id).user = user;
    ok();
    return pack(id);
}

static float anchorDistance(const b2JointDef& base)
{
    const b2Vec2 a = b2TransformPoint(b2Body_GetTransform(base.bodyIdA), base.localFrameA.p);
    const b2Vec2 b = b2TransformPoint(b2Body_GetTransform(base.bodyIdB), base.localFrameB.p);
    return b2MaxFloat(b2Distance(a, b), 0.005f);
}

} // namespace gmb2

double box2d_joint_create_distance(double body_a, double body_b, double x1, double y1, double x2, double y2)
{
    b2DistanceJointDef def = b2DefaultDistanceJointDef();
    World* w = twoBodies(body_a, body_b, def.base, __func__);
    if (w == nullptr) return 0;
    GMB2_FINITE_0(x1, y1, x2, y2);
    setFrames(def.base, w->in(x1, y1), w->in(x2, y2), b2Rot_identity);
    def.length = anchorDistance(def.base);
    return created(*w, b2CreateDistanceJoint(w->id, &def), kNoone, __func__);
}

double box2d_joint_create_revolute(double body_a, double body_b, double x, double y)
{
    b2RevoluteJointDef def = b2DefaultRevoluteJointDef();
    World* w = twoBodies(body_a, body_b, def.base, __func__);
    if (w == nullptr) return 0;
    GMB2_FINITE_0(x, y);
    setFrames(def.base, w->in(x, y), w->in(x, y), b2Rot_identity);
    return created(*w, b2CreateRevoluteJoint(w->id, &def), kNoone, __func__);
}

double box2d_joint_create_prismatic(double body_a, double body_b, double x, double y, double axis)
{
    b2PrismaticJointDef def = b2DefaultPrismaticJointDef();
    World* w = twoBodies(body_a, body_b, def.base, __func__);
    if (w == nullptr) return 0;
    GMB2_FINITE_0(x, y, axis);
    setFrames(def.base, w->in(x, y), w->in(x, y), rotIn(axis));
    return created(*w, b2CreatePrismaticJoint(w->id, &def), kNoone, __func__);
}

double box2d_joint_create_wheel(double body_a, double body_b, double x, double y, double axis)
{
    b2WheelJointDef def = b2DefaultWheelJointDef();
    World* w = twoBodies(body_a, body_b, def.base, __func__);
    if (w == nullptr) return 0;
    GMB2_FINITE_0(x, y, axis);
    setFrames(def.base, w->in(x, y), w->in(x, y), rotIn(axis));
    return created(*w, b2CreateWheelJoint(w->id, &def), kNoone, __func__);
}

double box2d_joint_create_weld(double body_a, double body_b, double x, double y)
{
    b2WeldJointDef def = b2DefaultWeldJointDef();
    World* w = twoBodies(body_a, body_b, def.base, __func__);
    if (w == nullptr) return 0;
    GMB2_FINITE_0(x, y);
    setFrames(def.base, w->in(x, y), w->in(x, y), b2Rot_identity);
    return created(*w, b2CreateWeldJoint(w->id, &def), kNoone, __func__);
}

double box2d_joint_create_motor(double body_a, double body_b)
{
    b2MotorJointDef def = b2DefaultMotorJointDef();
    World* w = twoBodies(body_a, body_b, def.base, __func__);
    if (w == nullptr) return 0;
    def.maxSpringForce = FLT_MAX; // only used when a hertz is set
    def.maxSpringTorque = FLT_MAX;
    return created(*w, b2CreateMotorJoint(w->id, &def), kNoone, __func__);
}

double box2d_joint_create_filter(double body_a, double body_b)
{
    b2FilterJointDef def = b2DefaultFilterJointDef();
    World* w = twoBodies(body_a, body_b, def.base, __func__);
    if (w == nullptr) return 0;
    return created(*w, b2CreateFilterJoint(w->id, &def), kNoone, __func__);
}

double box2d_joint_create_def(const gm_structs::Box2DJointDef& d)
{
    b2JointDef base = b2DefaultFilterJointDef().base;
    World* w = twoBodies(d.body_a.value_or(0), d.body_b.value_or(0), base, __func__);
    if (w == nullptr) return 0;
    for (const std::optional<double>* v : {&d.x, &d.y, &d.x2, &d.y2, &d.axis, &d.local_ax, &d.local_ay, &d.local_a_angle, &d.local_bx, &d.local_by,
                                           &d.local_b_angle, &d.force_threshold, &d.torque_threshold, &d.spring_hertz, &d.spring_damping, &d.lower_limit,
                                           &d.upper_limit, &d.motor_speed, &d.max_motor_force, &d.max_motor_torque, &d.length, &d.min_spring_force,
                                           &d.max_spring_force, &d.target, &d.velocity_x, &d.velocity_y, &d.angular_velocity, &d.max_force_x, &d.max_force_y,
                                           &d.max_torque, &d.linear_hertz, &d.linear_damping, &d.angular_hertz, &d.angular_damping, &d.max_spring_torque,
                                           &d.normal_x, &d.normal_y, &d.max_tension, &d.max_compression, &d.impulse, &d.pogo_speed})
        if (*v && !allFinite(**v)) { fail(InvalidArgument, __func__, "a value is not a finite number"); return 0; }

    if (d.x || d.y)
    {
        const b2Vec2 a = w->in(d.x.value_or(0), d.y.value_or(0));
        const b2Vec2 b = d.x2 || d.y2 ? w->in(d.x2.value_or(0), d.y2.value_or(0)) : a;
        setFrames(base, a, b, rotIn(d.axis.value_or(0)));
    }
    else
    {
        base.localFrameA = {w->in(d.local_ax.value_or(0), d.local_ay.value_or(0)), rotIn(d.local_a_angle.value_or(d.axis.value_or(0)))};
        base.localFrameB = {w->in(d.local_bx.value_or(0), d.local_by.value_or(0)), rotIn(d.local_b_angle.value_or(d.axis.value_or(0)))};
    }
    base.collideConnected = d.collide_connected.value_or(false);
    if (d.force_threshold) base.forceThreshold = forceLimitIn(*w, *d.force_threshold);
    if (d.torque_threshold) base.torqueThreshold = torqueLimitIn(*w, *d.torque_threshold);

    const bool spring = d.enable_spring.value_or(d.spring_hertz.has_value());
    const bool limit = d.enable_limit.value_or(d.lower_limit || d.upper_limit);
    const bool motor = d.enable_motor.value_or(d.motor_speed.has_value());
    const float hertz = (float)d.spring_hertz.value_or(0), damping = (float)d.spring_damping.value_or(0);
    const double lower = d.lower_limit.value_or(0), upper = d.upper_limit.value_or(0);
    const int user = d.user.value_or(kNoone);
    if (limit && d.lower_limit && d.upper_limit && lower > upper) { fail(InvalidArgument, __func__, "lower_limit is more than upper_limit"); return 0; }

    switch ((gm_enums::Box2DJointType)d.type.value_or(-1))
    {
    case gm_enums::Box2DJointType::Distance:
    {
        b2DistanceJointDef def = b2DefaultDistanceJointDef();
        def.base = base;
        def.length = d.length ? b2MaxFloat(w->in(*d.length), 0.005f) : anchorDistance(base);
        def.enableSpring = spring;
        def.hertz = hertz;
        def.dampingRatio = damping;
        if (d.min_spring_force) def.lowerSpringForce = w->in(*d.min_spring_force);
        if (d.max_spring_force) def.upperSpringForce = w->in(*d.max_spring_force);
        if (def.lowerSpringForce > def.upperSpringForce) { fail(InvalidArgument, __func__, "min_spring_force is more than max_spring_force"); return 0; }
        def.enableLimit = limit;
        def.minLength = w->in(lower);
        if (d.upper_limit) def.maxLength = w->in(upper);
        def.enableMotor = motor;
        def.motorSpeed = w->in(d.motor_speed.value_or(0));
        def.maxMotorForce = forceLimitIn(*w, d.max_motor_force.value_or(0));
        return created(*w, b2CreateDistanceJoint(w->id, &def), user, __func__);
    }
    case gm_enums::Box2DJointType::Filter:
    {
        b2FilterJointDef def = b2DefaultFilterJointDef();
        def.base = base;
        return created(*w, b2CreateFilterJoint(w->id, &def), user, __func__);
    }
    case gm_enums::Box2DJointType::Motor:
    {
        b2MotorJointDef def = b2DefaultMotorJointDef();
        def.base = base;
        def.linearVelocity = w->in(d.velocity_x.value_or(0), d.velocity_y.value_or(0));
        def.angularVelocity = radIn(d.angular_velocity.value_or(0));
        def.maxVelocityForce = forceLimitIn(*w, d.max_force_x.value_or(0));
        def.maxVelocityTorque = torqueLimitIn(*w, d.max_torque.value_or(0));
        def.linearHertz = (float)d.linear_hertz.value_or(0);
        def.linearDampingRatio = (float)d.linear_damping.value_or(1);
        def.angularHertz = (float)d.angular_hertz.value_or(0);
        def.angularDampingRatio = (float)d.angular_damping.value_or(1);
        def.maxSpringForce = d.max_spring_force ? forceLimitIn(*w, *d.max_spring_force) : FLT_MAX;
        def.maxSpringTorque = d.max_spring_torque ? torqueLimitIn(*w, *d.max_spring_torque) : FLT_MAX;
        return created(*w, b2CreateMotorJoint(w->id, &def), user, __func__);
    }
    case gm_enums::Box2DJointType::Mover:
    {
        b2MoverJointDef def = b2DefaultMoverJointDef();
        def.base = base;
        def.linearVelocity = w->in(d.velocity_x.value_or(0), d.velocity_y.value_or(0));
        def.maxVelocityForce = {forceLimitIn(*w, d.max_force_x.value_or(0)), forceLimitIn(*w, d.max_force_y.value_or(0))};
        return created(*w, b2CreateMoverJoint(w->id, &def), user, __func__);
    }
    case gm_enums::Box2DJointType::Pogo:
    {
        b2PogoJointDef def = b2DefaultPogoJointDef();
        def.base = base;
        const b2Vec2 n = b2Normalize({(float)d.normal_x.value_or(0), (float)d.normal_y.value_or(-1)});
        if (n.x == 0.0f && n.y == 0.0f) { fail(InvalidArgument, __func__, "the normal is zero"); return 0; }
        def.normal = n;
        def.hertz = d.spring_hertz ? hertz : 5.0f;
        def.dampingRatio = d.spring_damping ? damping : 0.8f;
        def.restLength = d.length ? w->in(*d.length) : anchorDistance(base);
        def.maxTensionForce = d.max_tension ? forceLimitIn(*w, *d.max_tension) : FLT_MAX;
        def.maxCompressionForce = d.max_compression ? forceLimitIn(*w, *d.max_compression) : FLT_MAX;
        def.impulse = w->in(d.impulse.value_or(0));
        def.velocity = w->in(d.pogo_speed.value_or(0));
        return created(*w, b2CreatePogoJoint(w->id, &def), user, __func__);
    }
    case gm_enums::Box2DJointType::Prismatic:
    {
        b2PrismaticJointDef def = b2DefaultPrismaticJointDef();
        def.base = base;
        def.enableSpring = spring;
        def.hertz = hertz;
        def.dampingRatio = damping;
        def.targetTranslation = w->in(d.target.value_or(0));
        def.enableLimit = limit;
        def.lowerTranslation = w->in(b2MinFloat((float)lower, (float)upper));
        def.upperTranslation = w->in(b2MaxFloat((float)lower, (float)upper));
        def.enableMotor = motor;
        def.motorSpeed = w->in(d.motor_speed.value_or(0));
        def.maxMotorForce = forceLimitIn(*w, d.max_motor_force.value_or(0));
        return created(*w, b2CreatePrismaticJoint(w->id, &def), user, __func__);
    }
    case gm_enums::Box2DJointType::Revolute:
    {
        b2RevoluteJointDef def = b2DefaultRevoluteJointDef();
        def.base = base;
        def.enableSpring = spring;
        def.hertz = hertz;
        def.dampingRatio = damping;
        def.targetAngle = radIn(d.target.value_or(0));
        def.enableLimit = limit;
        def.lowerAngle = b2ClampFloat(radIn(b2MaxFloat((float)lower, (float)upper)), -0.99f * B2_PI, 0.99f * B2_PI);
        def.upperAngle = b2ClampFloat(radIn(b2MinFloat((float)lower, (float)upper)), -0.99f * B2_PI, 0.99f * B2_PI);
        def.enableMotor = motor;
        def.motorSpeed = radIn(d.motor_speed.value_or(0));
        def.maxMotorTorque = torqueLimitIn(*w, d.max_motor_torque.value_or(0));
        return created(*w, b2CreateRevoluteJoint(w->id, &def), user, __func__);
    }
    case gm_enums::Box2DJointType::Weld:
    {
        b2WeldJointDef def = b2DefaultWeldJointDef();
        def.base = base;
        def.linearHertz = (float)d.linear_hertz.value_or(0);
        def.linearDampingRatio = (float)d.linear_damping.value_or(1);
        def.angularHertz = (float)d.angular_hertz.value_or(0);
        def.angularDampingRatio = (float)d.angular_damping.value_or(1);
        return created(*w, b2CreateWeldJoint(w->id, &def), user, __func__);
    }
    case gm_enums::Box2DJointType::Wheel:
    {
        b2WheelJointDef def = b2DefaultWheelJointDef();
        def.base = base;
        def.enableSpring = d.enable_spring.value_or(true);
        if (d.spring_hertz) def.hertz = hertz;
        if (d.spring_damping) def.dampingRatio = damping;
        def.enableLimit = limit;
        def.lowerTranslation = w->in(b2MinFloat((float)lower, (float)upper));
        def.upperTranslation = w->in(b2MaxFloat((float)lower, (float)upper));
        def.enableMotor = motor;
        def.motorSpeed = radIn(d.motor_speed.value_or(0));
        def.maxMotorTorque = torqueLimitIn(*w, d.max_motor_torque.value_or(0));
        return created(*w, b2CreateWheelJoint(w->id, &def), user, __func__);
    }
    }
    fail(InvalidArgument, __func__, "%d is not a Box2DJointType (type, body_a and body_b are needed)", d.type.value_or(-1));
    return 0;
}

#define GMB2_JOINT(joint)                                                                                              \
    b2JointId id;                                                                                                      \
    World* w = getJoint(joint, id);                                                                                    \
    if (w == nullptr) return lastErrorCode();                                                                          \
    if (w->replay) return fail(NotSupported, __func__, "the world of a replay can't be changed")

std::int32_t box2d_joint_destroy(double joint)
{
    GMB2_JOINT(joint);
    b2DestroyJoint(id);
    return Ok;
}

double box2d_joint_get(double joint, std::int32_t param)
{
    b2JointId id;
    World* w = getJoint(joint, id);
    if (w == nullptr) return 0;
    const b2JointType type = b2Joint_GetType(id);
    const bool dis = type == b2_distanceJoint, mot = type == b2_motorJoint, mov = type == b2_moverJoint, pog = type == b2_pogoJoint;
    const bool pri = type == b2_prismaticJoint, rev = type == b2_revoluteJoint, wel = type == b2_weldJoint, whe = type == b2_wheelJoint;
    float a, b;
    switch ((JP)param)
    {
    case JP::Type: return type;
    case JP::BodyA: return pack(b2Joint_GetBodyA(id));
    case JP::BodyB: return pack(b2Joint_GetBodyB(id));
    case JP::User: return jointX(*w, id).user;
    case JP::CollideConnected: return b2Joint_GetCollideConnected(id);
    case JP::ForceThreshold: return w->out(b2Joint_GetForceThreshold(id));
    case JP::TorqueThreshold: return -torqueOut(*w, b2Joint_GetTorqueThreshold(id));
    case JP::ConstraintHertz: b2Joint_GetConstraintTuning(id, &a, &b); return (double)a;
    case JP::ConstraintDamping: b2Joint_GetConstraintTuning(id, &a, &b); return (double)b;
    case JP::ForceX: return w->out(b2Joint_GetConstraintForce(id).x);
    case JP::ForceY: return w->out(b2Joint_GetConstraintForce(id).y);
    case JP::Torque: return torqueOut(*w, b2Joint_GetConstraintTorque(id));
    case JP::LinearSeparation: return w->out(b2Joint_GetLinearSeparation(id));
    case JP::AngularSeparation: return degOut(b2Joint_GetAngularSeparation(id));
    case JP::EnableSpring:
        if (dis) return b2DistanceJoint_IsSpringEnabled(id);
        if (pri) return b2PrismaticJoint_IsSpringEnabled(id);
        if (rev) return b2RevoluteJoint_IsSpringEnabled(id);
        if (whe) return b2WheelJoint_IsSpringEnabled(id);
        break;
    case JP::SpringHertz:
        if (dis) return (double)b2DistanceJoint_GetSpringHertz(id);
        if (pri) return (double)b2PrismaticJoint_GetSpringHertz(id);
        if (rev) return (double)b2RevoluteJoint_GetSpringHertz(id);
        if (whe) return (double)b2WheelJoint_GetSpringHertz(id);
        if (pog) return (double)b2PogoJoint_GetSpringHertz(id);
        break;
    case JP::SpringDamping:
        if (dis) return (double)b2DistanceJoint_GetSpringDampingRatio(id);
        if (pri) return (double)b2PrismaticJoint_GetSpringDampingRatio(id);
        if (rev) return (double)b2RevoluteJoint_GetSpringDampingRatio(id);
        if (whe) return (double)b2WheelJoint_GetSpringDampingRatio(id);
        if (pog) return (double)b2PogoJoint_GetSpringDampingRatio(id);
        break;
    case JP::EnableLimit:
        if (dis) return b2DistanceJoint_IsLimitEnabled(id);
        if (pri) return b2PrismaticJoint_IsLimitEnabled(id);
        if (rev) return b2RevoluteJoint_IsLimitEnabled(id);
        if (whe) return b2WheelJoint_IsLimitEnabled(id);
        break;
    case JP::LowerLimit:
        if (dis) return w->out(b2DistanceJoint_GetLowerLimit(id));
        if (pri) return w->out(b2PrismaticJoint_GetLowerLimit(id));
        if (rev) return degOut(b2RevoluteJoint_GetUpperLimit(id));
        if (whe) return w->out(b2WheelJoint_GetLowerLimit(id));
        break;
    case JP::UpperLimit:
        if (dis) return w->out(b2DistanceJoint_GetUpperLimit(id));
        if (pri) return w->out(b2PrismaticJoint_GetUpperLimit(id));
        if (rev) return degOut(b2RevoluteJoint_GetLowerLimit(id));
        if (whe) return w->out(b2WheelJoint_GetUpperLimit(id));
        break;
    case JP::EnableMotor:
        if (dis) return b2DistanceJoint_IsMotorEnabled(id);
        if (pri) return b2PrismaticJoint_IsMotorEnabled(id);
        if (rev) return b2RevoluteJoint_IsMotorEnabled(id);
        if (whe) return b2WheelJoint_IsMotorEnabled(id);
        break;
    case JP::MotorSpeed:
        if (dis) return w->out(b2DistanceJoint_GetTargetMotorSpeed(id));
        if (pri) return w->out(b2PrismaticJoint_GetTargetMotorSpeed(id));
        if (rev) return degOut(b2RevoluteJoint_GetTargetMotorSpeed(id));
        if (whe) return degOut(b2WheelJoint_GetTargetMotorSpeed(id));
        break;
    case JP::MaxMotorForce:
        if (dis) return w->out(b2DistanceJoint_GetMaxMotorForce(id));
        if (pri) return w->out(b2PrismaticJoint_GetMaxMotorForce(id));
        break;
    case JP::MaxMotorTorque:
        if (rev) return -torqueOut(*w, b2RevoluteJoint_GetMaxMotorTorque(id));
        if (whe) return -torqueOut(*w, b2WheelJoint_GetMaxMotorTorque(id));
        break;
    case JP::MotorForce:
        if (dis) return w->out(b2DistanceJoint_GetCurrentMotorForce(id));
        if (pri) return w->out(b2PrismaticJoint_GetCurrentMotorForce(id));
        break;
    case JP::MotorTorque:
        if (rev) return torqueOut(*w, b2RevoluteJoint_GetCurrentMotorTorque(id));
        if (whe) return torqueOut(*w, b2WheelJoint_GetCurrentMotorTorque(id));
        break;
    case JP::Length:
        if (dis) return w->out(b2DistanceJoint_GetRestLength(id));
        if (pog) return w->out(b2PogoJoint_GetRestLength(id));
        break;
    case JP::CurrentLength:
        if (dis) return w->out(b2DistanceJoint_GetCurrentLength(id));
        if (pog) return w->out(b2PogoJoint_GetCurrentLength(id));
        break;
    case JP::MinSpringForce:
        if (dis) { b2DistanceJoint_GetSpringForceRange(id, &a, &b); return w->out(a); }
        break;
    case JP::MaxSpringForce:
        if (dis) { b2DistanceJoint_GetSpringForceRange(id, &a, &b); return w->out(b); }
        if (mot) return w->out(b2MotorJoint_GetMaxSpringForce(id));
        break;
    case JP::SpringForce: if (dis) return w->out(b2DistanceJoint_GetSpringForce(id)); break;
    case JP::Target:
        if (pri) return w->out(b2PrismaticJoint_GetTargetTranslation(id));
        if (rev) return degOut(b2RevoluteJoint_GetTargetAngle(id));
        break;
    case JP::Translation: if (pri) return w->out(b2PrismaticJoint_GetCurrentTranslation(id)); break;
    case JP::Speed:
        if (pri) return w->out(b2PrismaticJoint_GetCurrentSpeed(id));
        if (rev) return degOut(b2RevoluteJoint_GetCurrentSpeed(id));
        if (pog) return w->out(b2PogoJoint_GetCurrentSpeed(id));
        break;
    case JP::Angle: if (rev) return degOut(b2RevoluteJoint_GetCurrentAngle(id)); break;
    case JP::VelocityX:
        if (mot) return w->out(b2MotorJoint_GetLinearVelocity(id).x);
        if (mov) return w->out(b2MoverJoint_GetLinearVelocity(id).x);
        break;
    case JP::VelocityY:
        if (mot) return w->out(b2MotorJoint_GetLinearVelocity(id).y);
        if (mov) return w->out(b2MoverJoint_GetLinearVelocity(id).y);
        break;
    case JP::AngularVelocity: if (mot) return degOut(b2MotorJoint_GetAngularVelocity(id)); break;
    case JP::MaxForceX:
        if (mot) return w->out(b2MotorJoint_GetMaxVelocityForce(id));
        if (mov) return w->out(b2MoverJoint_GetMaxVelocityForce(id).x);
        break;
    case JP::MaxForceY: if (mov) return w->out(b2MoverJoint_GetMaxVelocityForce(id).y); break;
    case JP::MaxTorque: if (mot) return -torqueOut(*w, b2MotorJoint_GetMaxVelocityTorque(id)); break;
    case JP::LinearHertz:
        if (wel) return (double)b2WeldJoint_GetLinearHertz(id);
        if (mot) return (double)b2MotorJoint_GetLinearHertz(id);
        break;
    case JP::LinearDamping:
        if (wel) return (double)b2WeldJoint_GetLinearDampingRatio(id);
        if (mot) return (double)b2MotorJoint_GetLinearDampingRatio(id);
        break;
    case JP::AngularHertz:
        if (wel) return (double)b2WeldJoint_GetAngularHertz(id);
        if (mot) return (double)b2MotorJoint_GetAngularHertz(id);
        break;
    case JP::AngularDamping:
        if (wel) return (double)b2WeldJoint_GetAngularDampingRatio(id);
        if (mot) return (double)b2MotorJoint_GetAngularDampingRatio(id);
        break;
    case JP::MaxSpringTorque: if (mot) return -torqueOut(*w, b2MotorJoint_GetMaxSpringTorque(id)); break;
    case JP::Impulse: if (pog) return w->out(b2PogoJoint_GetImpulse(id)); break;
    default: fail(InvalidArgument, __func__, "%d is not a Box2DJointParam", param); return 0;
    }
    fail(NotSupported, __func__, "this type of joint (%d) has no parameter %d", (int)type, param);
    return 0;
}

std::int32_t box2d_joint_set(double joint, std::int32_t param, double value)
{
    GMB2_JOINT(joint);
    GMB2_FINITE(value);
    const b2JointType type = b2Joint_GetType(id);
    const bool dis = type == b2_distanceJoint, mot = type == b2_motorJoint, mov = type == b2_moverJoint, pog = type == b2_pogoJoint;
    const bool pri = type == b2_prismaticJoint, rev = type == b2_revoluteJoint, wel = type == b2_weldJoint, whe = type == b2_wheelJoint;
    const bool on = value > 0.5;
    const float f = (float)value;
    float a, b;
    switch ((JP)param)
    {
    case JP::ForceThreshold: case JP::TorqueThreshold: case JP::ConstraintHertz: case JP::ConstraintDamping: case JP::SpringHertz:
    case JP::SpringDamping: case JP::MaxMotorForce: case JP::MaxMotorTorque: case JP::Length: case JP::MaxForceX: case JP::MaxForceY:
    case JP::MaxTorque: case JP::LinearHertz: case JP::LinearDamping: case JP::AngularHertz: case JP::AngularDamping: case JP::MaxSpringTorque:
        if (value < 0) return fail(InvalidArgument, __func__, "%g is negative, parameter %d can't be", value, param);
        break;
    default: break;
    }
    const b2Vec2 velocity = mot ? b2MotorJoint_GetLinearVelocity(id) : mov ? b2MoverJoint_GetLinearVelocity(id) : b2Vec2{0, 0};
    switch ((JP)param)
    {
    case JP::User: jointX(*w, id).user = (std::int32_t)value; return Ok;
    case JP::CollideConnected: b2Joint_SetCollideConnected(id, on); return Ok;
    case JP::ForceThreshold: b2Joint_SetForceThreshold(id, forceLimitIn(*w, value)); return Ok;
    case JP::TorqueThreshold: b2Joint_SetTorqueThreshold(id, torqueLimitIn(*w, value)); return Ok;
    case JP::ConstraintHertz: b2Joint_GetConstraintTuning(id, &a, &b); b2Joint_SetConstraintTuning(id, f, b); return Ok;
    case JP::ConstraintDamping: b2Joint_GetConstraintTuning(id, &a, &b); b2Joint_SetConstraintTuning(id, a, f); return Ok;
    case JP::EnableSpring:
        if (dis) { b2DistanceJoint_EnableSpring(id, on); return Ok; }
        if (pri) { b2PrismaticJoint_EnableSpring(id, on); return Ok; }
        if (rev) { b2RevoluteJoint_EnableSpring(id, on); return Ok; }
        if (whe) { b2WheelJoint_EnableSpring(id, on); return Ok; }
        break;
    case JP::SpringHertz:
        if (dis) { b2DistanceJoint_SetSpringHertz(id, f); return Ok; }
        if (pri) { b2PrismaticJoint_SetSpringHertz(id, f); return Ok; }
        if (rev) { b2RevoluteJoint_SetSpringHertz(id, f); return Ok; }
        if (whe) { b2WheelJoint_SetSpringHertz(id, f); return Ok; }
        if (pog) { b2PogoJoint_SetSpringHertz(id, f); return Ok; }
        break;
    case JP::SpringDamping:
        if (dis) { b2DistanceJoint_SetSpringDampingRatio(id, f); return Ok; }
        if (pri) { b2PrismaticJoint_SetSpringDampingRatio(id, f); return Ok; }
        if (rev) { b2RevoluteJoint_SetSpringDampingRatio(id, f); return Ok; }
        if (whe) { b2WheelJoint_SetSpringDampingRatio(id, f); return Ok; }
        if (pog) { b2PogoJoint_SetSpringDampingRatio(id, f); return Ok; }
        break;
    case JP::EnableLimit:
        if (dis) { b2DistanceJoint_EnableLimit(id, on); return Ok; }
        if (pri) { b2PrismaticJoint_EnableLimit(id, on); return Ok; }
        if (rev) { b2RevoluteJoint_EnableLimit(id, on); return Ok; }
        if (whe) { b2WheelJoint_EnableLimit(id, on); return Ok; }
        break;
    case JP::LowerLimit:
    case JP::UpperLimit:
    {
        if (!(dis || pri || rev || whe)) break;
        // keep the other one, unless the new value passes it
        double lower = box2d_joint_get(joint, (int)JP::LowerLimit), upper = box2d_joint_get(joint, (int)JP::UpperLimit);
        if ((JP)param == JP::LowerLimit) { lower = value; if (upper < lower) upper = lower; }
        else { upper = value; if (lower > upper) lower = upper; }
        const bool was = box2d_joint_get(joint, (int)JP::EnableLimit) != 0;
        const int result = box2d_joint_set_limits(joint, lower, upper);
        if (result == Ok && !was) return box2d_joint_set(joint, (int)JP::EnableLimit, 0);
        return result;
    }
    case JP::EnableMotor:
        if (dis) { b2DistanceJoint_EnableMotor(id, on); return Ok; }
        if (pri) { b2PrismaticJoint_EnableMotor(id, on); return Ok; }
        if (rev) { b2RevoluteJoint_EnableMotor(id, on); return Ok; }
        if (whe) { b2WheelJoint_EnableMotor(id, on); return Ok; }
        break;
    case JP::MotorSpeed:
        if (dis) { b2DistanceJoint_SetTargetMotorSpeed(id, w->in(value)); return Ok; }
        if (pri) { b2PrismaticJoint_SetTargetMotorSpeed(id, w->in(value)); return Ok; }
        if (rev) { b2RevoluteJoint_SetTargetMotorSpeed(id, radIn(value)); return Ok; }
        if (whe) { b2WheelJoint_SetTargetMotorSpeed(id, radIn(value)); return Ok; }
        break;
    case JP::MaxMotorForce:
        if (dis) { b2DistanceJoint_SetMaxMotorForce(id, forceLimitIn(*w, value)); return Ok; }
        if (pri) { b2PrismaticJoint_SetMaxMotorForce(id, forceLimitIn(*w, value)); return Ok; }
        break;
    case JP::MaxMotorTorque:
        if (rev) { b2RevoluteJoint_SetMaxMotorTorque(id, torqueLimitIn(*w, value)); return Ok; }
        if (whe) { b2WheelJoint_SetMaxMotorTorque(id, torqueLimitIn(*w, value)); return Ok; }
        break;
    case JP::Length:
        if (dis) { b2DistanceJoint_SetRestLength(id, b2MaxFloat(w->in(value), 0.005f)); return Ok; }
        if (pog) { b2PogoJoint_SetRestLength(id, w->in(value)); return Ok; }
        break;
    case JP::MinSpringForce:
    case JP::MaxSpringForce:
        if (dis)
        {
            b2DistanceJoint_GetSpringForceRange(id, &a, &b);
            if ((JP)param == JP::MinSpringForce) { a = w->in(value); b = b2MaxFloat(a, b); }
            else { b = w->in(value); a = b2MinFloat(a, b); }
            b2DistanceJoint_SetSpringForceRange(id, a, b);
            return Ok;
        }
        if (mot && (JP)param == JP::MaxSpringForce) { b2MotorJoint_SetMaxSpringForce(id, forceLimitIn(*w, value)); return Ok; }
        break;
    case JP::Target:
        if (pri) { b2PrismaticJoint_SetTargetTranslation(id, w->in(value)); return Ok; }
        if (rev) { b2RevoluteJoint_SetTargetAngle(id, radIn(value)); return Ok; }
        break;
    case JP::VelocityX:
        if (mot) { b2MotorJoint_SetLinearVelocity(id, {w->in(value), velocity.y}); return Ok; }
        if (mov) { b2MoverJoint_SetLinearVelocity(id, {w->in(value), velocity.y}); return Ok; }
        break;
    case JP::VelocityY:
        if (mot) { b2MotorJoint_SetLinearVelocity(id, {velocity.x, w->in(value)}); return Ok; }
        if (mov) { b2MoverJoint_SetLinearVelocity(id, {velocity.x, w->in(value)}); return Ok; }
        break;
    case JP::AngularVelocity: if (mot) { b2MotorJoint_SetAngularVelocity(id, radIn(value)); return Ok; } break;
    case JP::MaxForceX:
        if (mot) { b2MotorJoint_SetMaxVelocityForce(id, forceLimitIn(*w, value)); return Ok; }
        if (mov) { b2MoverJoint_SetMaxVelocityForce(id, {forceLimitIn(*w, value), b2MoverJoint_GetMaxVelocityForce(id).y}); return Ok; }
        break;
    case JP::MaxForceY: if (mov) { b2MoverJoint_SetMaxVelocityForce(id, {b2MoverJoint_GetMaxVelocityForce(id).x, forceLimitIn(*w, value)}); return Ok; } break;
    case JP::MaxTorque: if (mot) { b2MotorJoint_SetMaxVelocityTorque(id, torqueLimitIn(*w, value)); return Ok; } break;
    case JP::LinearHertz:
        if (wel) { b2WeldJoint_SetLinearHertz(id, f); return Ok; }
        if (mot) { b2MotorJoint_SetLinearHertz(id, f); return Ok; }
        break;
    case JP::LinearDamping:
        if (wel) { b2WeldJoint_SetLinearDampingRatio(id, f); return Ok; }
        if (mot) { b2MotorJoint_SetLinearDampingRatio(id, f); return Ok; }
        break;
    case JP::AngularHertz:
        if (wel) { b2WeldJoint_SetAngularHertz(id, f); return Ok; }
        if (mot) { b2MotorJoint_SetAngularHertz(id, f); return Ok; }
        break;
    case JP::AngularDamping:
        if (wel) { b2WeldJoint_SetAngularDampingRatio(id, f); return Ok; }
        if (mot) { b2MotorJoint_SetAngularDampingRatio(id, f); return Ok; }
        break;
    case JP::MaxSpringTorque: if (mot) { b2MotorJoint_SetMaxSpringTorque(id, torqueLimitIn(*w, value)); return Ok; } break;
    case JP::Type: case JP::BodyA: case JP::BodyB: case JP::ForceX: case JP::ForceY: case JP::Torque: case JP::LinearSeparation:
    case JP::AngularSeparation: case JP::MotorForce: case JP::MotorTorque: case JP::CurrentLength: case JP::SpringForce: case JP::Translation:
    case JP::Speed: case JP::Angle: case JP::Impulse:
        return fail(NotSupported, __func__, "parameter %d is read only", param);
    default: return fail(InvalidArgument, __func__, "%d is not a Box2DJointParam", param);
    }
    return fail(NotSupported, __func__, "this type of joint (%d) has no parameter %d", (int)type, param);
}

std::int32_t box2d_joint_set_limits(double joint, double lower, double upper)
{
    GMB2_JOINT(joint);
    GMB2_FINITE(lower, upper);
    if (lower > upper) return fail(InvalidArgument, __func__, "lower (%g) is more than upper (%g)", lower, upper);
    const float most = 0.99f * B2_PI;
    switch (b2Joint_GetType(id))
    {
    case b2_distanceJoint: b2DistanceJoint_SetLimits(id, w->in(lower), w->in(upper)); b2DistanceJoint_EnableLimit(id, true); return Ok;
    case b2_prismaticJoint: b2PrismaticJoint_SetLimits(id, w->in(lower), w->in(upper)); b2PrismaticJoint_EnableLimit(id, true); return Ok;
    case b2_wheelJoint: b2WheelJoint_SetLimits(id, w->in(lower), w->in(upper)); b2WheelJoint_EnableLimit(id, true); return Ok;
    case b2_revoluteJoint:
        b2RevoluteJoint_SetLimits(id, b2ClampFloat(radIn(upper), -most, most), b2ClampFloat(radIn(lower), -most, most));
        b2RevoluteJoint_EnableLimit(id, true);
        return Ok;
    default: return fail(NotSupported, __func__, "this type of joint has no limits");
    }
}

std::int32_t box2d_joint_set_frame_a(double joint, double x, double y, double angle)
{
    GMB2_JOINT(joint);
    GMB2_FINITE(x, y, angle);
    b2Joint_SetLocalFrameA(id, {w->in(x, y), rotIn(angle)});
    return Ok;
}

std::int32_t box2d_joint_set_frame_b(double joint, double x, double y, double angle)
{
    GMB2_JOINT(joint);
    GMB2_FINITE(x, y, angle);
    b2Joint_SetLocalFrameB(id, {w->in(x, y), rotIn(angle)});
    return Ok;
}

std::int32_t box2d_joint_wake(double joint)
{
    GMB2_JOINT(joint);
    b2Joint_WakeBodies(id);
    return Ok;
}
