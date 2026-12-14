// ##### extgen :: Auto-generated file do not edit!! #####

#pragma once
#include <cstdint>
#include <string_view>
#include <vector>
#include <array>
#include <optional>
#include "core/GMExtWire.h"

namespace gm_consts
{
}


namespace gm_enums
{
    enum class Box2DError : std::int32_t
    {
        Ok = 0,
        InvalidHandle = -1,
        InvalidArgument = -2,
        BufferTooSmall = -3,
        InvalidData = -4,
        NotSupported = -5,
        LimitReached = -6
    };

    enum class Box2DKind : std::int32_t
    {
        None = 0,
        World = 1,
        Body = 2,
        Shape = 3,
        Joint = 4,
        Chain = 5,
        Contact = 6,
        Character = 7
    };

    enum class Box2DBodyType : std::int32_t
    {
        Static = 0,
        Kinematic = 1,
        Dynamic = 2
    };

    enum class Box2DShapeType : std::int32_t
    {
        Circle = 0,
        Capsule = 1,
        Segment = 2,
        Polygon = 3,
        ChainSegment = 4
    };

    enum class Box2DJointType : std::int32_t
    {
        Distance = 0,
        Filter = 1,
        Motor = 2,
        Mover = 3,
        Pogo = 4,
        Prismatic = 5,
        Revolute = 6,
        Weld = 7,
        Wheel = 8
    };

    enum class Box2DMix : std::int32_t
    {
        Default = 0,
        Minimum = 1,
        Maximum = 2,
        Average = 3,
        Multiply = 4
    };

    enum class Box2DEvent : std::int32_t
    {
        ContactBegin = 1,
        ContactEnd = 2,
        ContactHit = 4,
        SensorBegin = 8,
        SensorEnd = 16,
        Joint = 32,
        BodySleep = 64,
        All = 127
    };

    enum class Box2DDebug : std::int32_t
    {
        Shapes = 1,
        Outlines = 2,
        Joints = 4,
        JointExtras = 8,
        Bounds = 16,
        Mass = 32,
        Contacts = 64,
        ContactNormals = 128,
        ContactForces = 256,
        FrictionForces = 512,
        Islands = 1024,
        Characters = 2048,
        Interpolated = 4096,
        Standard = 6149
    };

    enum class Box2DWorldParam : std::int32_t
    {
        GravityX = 0,
        GravityY = 1,
        PixelsPerMetre = 2,
        FixedHz = 3,
        SubSteps = 4,
        MaxSteps = 5,
        Alpha = 6,
        Steps = 7,
        Time = 8,
        Sleeping = 9,
        Continuous = 10,
        WarmStarting = 11,
        Simd = 12,
        Workers = 13,
        RestitutionThreshold = 14,
        RestitutionIterations = 15,
        RestitutionPropagation = 16,
        HitEventThreshold = 17,
        ContactHertz = 18,
        ContactDamping = 19,
        ContactPushSpeed = 20,
        ContactRecycleDistance = 21,
        MaxLinearSpeed = 22,
        FrictionMix = 23,
        RestitutionMix = 24,
        BodyCount = 25,
        AwakeBodyCount = 26,
        ShapeCount = 27,
        ContactCount = 28,
        JointCount = 29,
        IslandCount = 30,
        ByteCount = 31,
        StepMs = 32
    };

    enum class Box2DBodyParam : std::int32_t
    {
        Type = 0,
        User = 1,
        LinearDamping = 2,
        AngularDamping = 3,
        GravityScale = 4,
        Awake = 5,
        Enabled = 6,
        Bullet = 7,
        AllowSleep = 8,
        SleepThreshold = 9,
        SafetyFactor = 10,
        LockX = 11,
        LockY = 12,
        LockAngle = 13,
        ContactRecycling = 14,
        ContactEvents = 15,
        HitEvents = 16,
        Mass = 17,
        Inertia = 18,
        CenterX = 19,
        CenterY = 20,
        LocalCenterX = 21,
        LocalCenterY = 22,
        MinExtent = 23,
        MaxExtent = 24,
        World = 25,
        ShapeCount = 26,
        JointCount = 27,
        ContactCapacity = 28
    };

    enum class Box2DShapeParam : std::int32_t
    {
        Type = 0,
        Body = 1,
        Chain = 2,
        Sensor = 3,
        User = 4,
        Density = 5,
        Friction = 6,
        Restitution = 7,
        RollingResistance = 8,
        TangentSpeed = 9,
        Material = 10,
        Color = 11,
        Category = 12,
        Mask = 13,
        Group = 14,
        ContactEvents = 15,
        HitEvents = 16,
        SensorEvents = 17
    };

    enum class Box2DJointParam : std::int32_t
    {
        Type = 0,
        BodyA = 1,
        BodyB = 2,
        User = 3,
        CollideConnected = 4,
        ForceThreshold = 5,
        TorqueThreshold = 6,
        ConstraintHertz = 7,
        ConstraintDamping = 8,
        ForceX = 9,
        ForceY = 10,
        Torque = 11,
        LinearSeparation = 12,
        AngularSeparation = 13,
        EnableSpring = 14,
        SpringHertz = 15,
        SpringDamping = 16,
        EnableLimit = 17,
        LowerLimit = 18,
        UpperLimit = 19,
        EnableMotor = 20,
        MotorSpeed = 21,
        MaxMotorForce = 22,
        MaxMotorTorque = 23,
        MotorForce = 24,
        MotorTorque = 25,
        Length = 26,
        CurrentLength = 27,
        MinSpringForce = 28,
        MaxSpringForce = 29,
        SpringForce = 30,
        Target = 31,
        Translation = 32,
        Speed = 33,
        Angle = 34,
        VelocityX = 35,
        VelocityY = 36,
        AngularVelocity = 37,
        MaxForceX = 38,
        MaxForceY = 39,
        MaxTorque = 40,
        LinearHertz = 41,
        LinearDamping = 42,
        AngularHertz = 43,
        AngularDamping = 44,
        MaxSpringTorque = 45,
        Impulse = 46
    };

    enum class Box2DCharacterParam : std::int32_t
    {
        X = 0,
        Y = 1,
        RenderX = 2,
        RenderY = 3,
        VelocityX = 4,
        VelocityY = 5,
        OnGround = 6,
        GroundBody = 7,
        GroundNormalX = 8,
        GroundNormalY = 9,
        WallLeft = 10,
        WallRight = 11,
        Ceiling = 12,
        MaxSpeed = 13,
        JumpSpeed = 14,
        Accelerate = 15,
        Friction = 16,
        StopSpeed = 17,
        AirSteer = 18,
        Gravity = 19,
        MaxFallSpeed = 20,
        StepHeight = 21,
        MaxSlope = 22,
        PushForce = 23,
        CoyoteTime = 24,
        JumpBuffer = 25,
        Category = 26,
        Mask = 27,
        Radius = 28,
        Height = 29
    };

}


namespace gm_structs
{
    struct Box2DWorldDef;
    struct Box2DBodyDef;
    struct Box2DShapeDef;
    struct Box2DJointDef;
    struct Box2DCharacterDef;
    struct Box2DHit;
    struct Box2DVec2;
    struct Box2DRect;
    struct Box2DReplayInfo;
    struct Box2DProfile;

    struct Box2DWorldDef
    {
        std::optional<double> gravity_x;
        std::optional<double> gravity_y;
        std::optional<double> pixels_per_metre;
        std::optional<double> fixed_hz;
        std::optional<std::int32_t> sub_steps;
        std::optional<std::int32_t> max_steps;
        std::optional<std::int32_t> workers;
        std::optional<bool> sleeping;
        std::optional<bool> continuous;
        std::optional<double> restitution_threshold;
        std::optional<double> hit_event_threshold;
        std::optional<double> contact_hertz;
        std::optional<double> contact_damping;
        std::optional<double> contact_push_speed;
        std::optional<double> max_linear_speed;
        std::optional<std::int32_t> body_capacity;
        std::optional<std::int32_t> shape_capacity;
        std::optional<std::int32_t> contact_capacity;
    };

    struct Box2DBodyDef
    {
        std::optional<std::int32_t> type;
        std::optional<double> x;
        std::optional<double> y;
        std::optional<double> angle;
        std::optional<double> velocity_x;
        std::optional<double> velocity_y;
        std::optional<double> angular_velocity;
        std::optional<double> linear_damping;
        std::optional<double> angular_damping;
        std::optional<double> gravity_scale;
        std::optional<double> sleep_threshold;
        std::optional<bool> allow_sleep;
        std::optional<bool> awake;
        std::optional<bool> enabled;
        std::optional<bool> bullet;
        std::optional<bool> lock_x;
        std::optional<bool> lock_y;
        std::optional<bool> lock_angle;
        std::optional<bool> allow_fast_rotation;
        std::optional<bool> contact_recycling;
        std::optional<std::int32_t> user;
        std::optional<std::string> name;
    };

    struct Box2DShapeDef
    {
        std::optional<double> density;
        std::optional<double> friction;
        std::optional<double> restitution;
        std::optional<double> rolling_resistance;
        std::optional<double> tangent_speed;
        std::optional<double> material;
        std::optional<double> color;
        std::optional<double> category;
        std::optional<double> mask;
        std::optional<std::int32_t> group;
        std::optional<bool> sensor;
        std::optional<bool> sensor_events;
        std::optional<bool> contact_events;
        std::optional<bool> hit_events;
        std::optional<bool> contact_creation;
        std::optional<bool> update_mass;
        std::optional<std::int32_t> user;
    };

    struct Box2DJointDef
    {
        std::optional<std::int32_t> type;
        std::optional<double> body_a;
        std::optional<double> body_b;
        std::optional<double> x;
        std::optional<double> y;
        std::optional<double> x2;
        std::optional<double> y2;
        std::optional<double> axis;
        std::optional<double> local_ax;
        std::optional<double> local_ay;
        std::optional<double> local_a_angle;
        std::optional<double> local_bx;
        std::optional<double> local_by;
        std::optional<double> local_b_angle;
        std::optional<bool> collide_connected;
        std::optional<double> force_threshold;
        std::optional<double> torque_threshold;
        std::optional<bool> enable_spring;
        std::optional<double> spring_hertz;
        std::optional<double> spring_damping;
        std::optional<bool> enable_limit;
        std::optional<double> lower_limit;
        std::optional<double> upper_limit;
        std::optional<bool> enable_motor;
        std::optional<double> motor_speed;
        std::optional<double> max_motor_force;
        std::optional<double> max_motor_torque;
        std::optional<double> length;
        std::optional<double> min_spring_force;
        std::optional<double> max_spring_force;
        std::optional<double> target;
        std::optional<double> velocity_x;
        std::optional<double> velocity_y;
        std::optional<double> angular_velocity;
        std::optional<double> max_force_x;
        std::optional<double> max_force_y;
        std::optional<double> max_torque;
        std::optional<double> linear_hertz;
        std::optional<double> linear_damping;
        std::optional<double> angular_hertz;
        std::optional<double> angular_damping;
        std::optional<double> max_spring_torque;
        std::optional<double> normal_x;
        std::optional<double> normal_y;
        std::optional<double> max_tension;
        std::optional<double> max_compression;
        std::optional<double> impulse;
        std::optional<double> pogo_speed;
        std::optional<std::int32_t> user;
    };

    struct Box2DCharacterDef
    {
        std::optional<double> x;
        std::optional<double> y;
        std::optional<double> radius;
        std::optional<double> height;
        std::optional<double> max_speed;
        std::optional<double> jump_speed;
        std::optional<double> accelerate;
        std::optional<double> friction;
        std::optional<double> stop_speed;
        std::optional<double> air_steer;
        std::optional<double> gravity;
        std::optional<double> max_fall_speed;
        std::optional<double> step_height;
        std::optional<double> max_slope;
        std::optional<bool> push;
        std::optional<double> push_force;
        std::optional<double> coyote_time;
        std::optional<double> jump_buffer;
        std::optional<double> category;
        std::optional<double> mask;
    };

    struct Box2DHit
    {
        bool hit;
        double shape;
        double body;
        std::int32_t user;
        double x;
        double y;
        double normal_x;
        double normal_y;
        double fraction;
    };

    struct Box2DVec2
    {
        double x;
        double y;
    };

    struct Box2DRect
    {
        double x1;
        double y1;
        double x2;
        double y2;
    };

    struct Box2DReplayInfo
    {
        double world;
        std::int32_t frame;
        std::int32_t frame_count;
        bool at_end;
        bool diverged;
        std::int32_t diverge_frame;
        double time_step;
    };

    struct Box2DProfile
    {
        double step;
        double pairs;
        double collide;
        double solve;
        double solver_setup;
        double constraints;
        double prepare_constraints;
        double integrate_velocities;
        double warm_start;
        double solve_impulses;
        double integrate_positions;
        double relax_impulses;
        double restitution;
        double store_impulses;
        double split_islands;
        double transforms;
        double sensor_hits;
        double joint_events;
        double hit_events;
        double refit;
        double bullets;
        double sleep_islands;
        double sensors;
    };

}

namespace gm::wire::codec
{
    template<>
    inline void writeValue<gm_structs::Box2DWorldDef>(gm::byteio::IByteWriter& _buf, const gm_structs::Box2DWorldDef& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.gravity_x);
        gm::wire::codec::writeValue(_buf, obj.gravity_y);
        gm::wire::codec::writeValue(_buf, obj.pixels_per_metre);
        gm::wire::codec::writeValue(_buf, obj.fixed_hz);
        gm::wire::codec::writeValue(_buf, obj.sub_steps);
        gm::wire::codec::writeValue(_buf, obj.max_steps);
        gm::wire::codec::writeValue(_buf, obj.workers);
        gm::wire::codec::writeValue(_buf, obj.sleeping);
        gm::wire::codec::writeValue(_buf, obj.continuous);
        gm::wire::codec::writeValue(_buf, obj.restitution_threshold);
        gm::wire::codec::writeValue(_buf, obj.hit_event_threshold);
        gm::wire::codec::writeValue(_buf, obj.contact_hertz);
        gm::wire::codec::writeValue(_buf, obj.contact_damping);
        gm::wire::codec::writeValue(_buf, obj.contact_push_speed);
        gm::wire::codec::writeValue(_buf, obj.max_linear_speed);
        gm::wire::codec::writeValue(_buf, obj.body_capacity);
        gm::wire::codec::writeValue(_buf, obj.shape_capacity);
        gm::wire::codec::writeValue(_buf, obj.contact_capacity);
    }

    template<>
    inline gm_structs::Box2DWorldDef readValue<gm_structs::Box2DWorldDef>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::Box2DWorldDef obj;
        obj.gravity_x = gm::wire::codec::readOptional<double>(_buf);
        obj.gravity_y = gm::wire::codec::readOptional<double>(_buf);
        obj.pixels_per_metre = gm::wire::codec::readOptional<double>(_buf);
        obj.fixed_hz = gm::wire::codec::readOptional<double>(_buf);
        obj.sub_steps = gm::wire::codec::readOptional<std::int32_t>(_buf);
        obj.max_steps = gm::wire::codec::readOptional<std::int32_t>(_buf);
        obj.workers = gm::wire::codec::readOptional<std::int32_t>(_buf);
        obj.sleeping = gm::wire::codec::readOptional<bool>(_buf);
        obj.continuous = gm::wire::codec::readOptional<bool>(_buf);
        obj.restitution_threshold = gm::wire::codec::readOptional<double>(_buf);
        obj.hit_event_threshold = gm::wire::codec::readOptional<double>(_buf);
        obj.contact_hertz = gm::wire::codec::readOptional<double>(_buf);
        obj.contact_damping = gm::wire::codec::readOptional<double>(_buf);
        obj.contact_push_speed = gm::wire::codec::readOptional<double>(_buf);
        obj.max_linear_speed = gm::wire::codec::readOptional<double>(_buf);
        obj.body_capacity = gm::wire::codec::readOptional<std::int32_t>(_buf);
        obj.shape_capacity = gm::wire::codec::readOptional<std::int32_t>(_buf);
        obj.contact_capacity = gm::wire::codec::readOptional<std::int32_t>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::Box2DBodyDef>(gm::byteio::IByteWriter& _buf, const gm_structs::Box2DBodyDef& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.type);
        gm::wire::codec::writeValue(_buf, obj.x);
        gm::wire::codec::writeValue(_buf, obj.y);
        gm::wire::codec::writeValue(_buf, obj.angle);
        gm::wire::codec::writeValue(_buf, obj.velocity_x);
        gm::wire::codec::writeValue(_buf, obj.velocity_y);
        gm::wire::codec::writeValue(_buf, obj.angular_velocity);
        gm::wire::codec::writeValue(_buf, obj.linear_damping);
        gm::wire::codec::writeValue(_buf, obj.angular_damping);
        gm::wire::codec::writeValue(_buf, obj.gravity_scale);
        gm::wire::codec::writeValue(_buf, obj.sleep_threshold);
        gm::wire::codec::writeValue(_buf, obj.allow_sleep);
        gm::wire::codec::writeValue(_buf, obj.awake);
        gm::wire::codec::writeValue(_buf, obj.enabled);
        gm::wire::codec::writeValue(_buf, obj.bullet);
        gm::wire::codec::writeValue(_buf, obj.lock_x);
        gm::wire::codec::writeValue(_buf, obj.lock_y);
        gm::wire::codec::writeValue(_buf, obj.lock_angle);
        gm::wire::codec::writeValue(_buf, obj.allow_fast_rotation);
        gm::wire::codec::writeValue(_buf, obj.contact_recycling);
        gm::wire::codec::writeValue(_buf, obj.user);
        gm::wire::codec::writeValue(_buf, obj.name);
    }

    template<>
    inline gm_structs::Box2DBodyDef readValue<gm_structs::Box2DBodyDef>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::Box2DBodyDef obj;
        obj.type = gm::wire::codec::readOptional<std::int32_t>(_buf);
        obj.x = gm::wire::codec::readOptional<double>(_buf);
        obj.y = gm::wire::codec::readOptional<double>(_buf);
        obj.angle = gm::wire::codec::readOptional<double>(_buf);
        obj.velocity_x = gm::wire::codec::readOptional<double>(_buf);
        obj.velocity_y = gm::wire::codec::readOptional<double>(_buf);
        obj.angular_velocity = gm::wire::codec::readOptional<double>(_buf);
        obj.linear_damping = gm::wire::codec::readOptional<double>(_buf);
        obj.angular_damping = gm::wire::codec::readOptional<double>(_buf);
        obj.gravity_scale = gm::wire::codec::readOptional<double>(_buf);
        obj.sleep_threshold = gm::wire::codec::readOptional<double>(_buf);
        obj.allow_sleep = gm::wire::codec::readOptional<bool>(_buf);
        obj.awake = gm::wire::codec::readOptional<bool>(_buf);
        obj.enabled = gm::wire::codec::readOptional<bool>(_buf);
        obj.bullet = gm::wire::codec::readOptional<bool>(_buf);
        obj.lock_x = gm::wire::codec::readOptional<bool>(_buf);
        obj.lock_y = gm::wire::codec::readOptional<bool>(_buf);
        obj.lock_angle = gm::wire::codec::readOptional<bool>(_buf);
        obj.allow_fast_rotation = gm::wire::codec::readOptional<bool>(_buf);
        obj.contact_recycling = gm::wire::codec::readOptional<bool>(_buf);
        obj.user = gm::wire::codec::readOptional<std::int32_t>(_buf);
        obj.name = gm::wire::codec::readOptional<std::string>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::Box2DShapeDef>(gm::byteio::IByteWriter& _buf, const gm_structs::Box2DShapeDef& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.density);
        gm::wire::codec::writeValue(_buf, obj.friction);
        gm::wire::codec::writeValue(_buf, obj.restitution);
        gm::wire::codec::writeValue(_buf, obj.rolling_resistance);
        gm::wire::codec::writeValue(_buf, obj.tangent_speed);
        gm::wire::codec::writeValue(_buf, obj.material);
        gm::wire::codec::writeValue(_buf, obj.color);
        gm::wire::codec::writeValue(_buf, obj.category);
        gm::wire::codec::writeValue(_buf, obj.mask);
        gm::wire::codec::writeValue(_buf, obj.group);
        gm::wire::codec::writeValue(_buf, obj.sensor);
        gm::wire::codec::writeValue(_buf, obj.sensor_events);
        gm::wire::codec::writeValue(_buf, obj.contact_events);
        gm::wire::codec::writeValue(_buf, obj.hit_events);
        gm::wire::codec::writeValue(_buf, obj.contact_creation);
        gm::wire::codec::writeValue(_buf, obj.update_mass);
        gm::wire::codec::writeValue(_buf, obj.user);
    }

    template<>
    inline gm_structs::Box2DShapeDef readValue<gm_structs::Box2DShapeDef>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::Box2DShapeDef obj;
        obj.density = gm::wire::codec::readOptional<double>(_buf);
        obj.friction = gm::wire::codec::readOptional<double>(_buf);
        obj.restitution = gm::wire::codec::readOptional<double>(_buf);
        obj.rolling_resistance = gm::wire::codec::readOptional<double>(_buf);
        obj.tangent_speed = gm::wire::codec::readOptional<double>(_buf);
        obj.material = gm::wire::codec::readOptional<double>(_buf);
        obj.color = gm::wire::codec::readOptional<double>(_buf);
        obj.category = gm::wire::codec::readOptional<double>(_buf);
        obj.mask = gm::wire::codec::readOptional<double>(_buf);
        obj.group = gm::wire::codec::readOptional<std::int32_t>(_buf);
        obj.sensor = gm::wire::codec::readOptional<bool>(_buf);
        obj.sensor_events = gm::wire::codec::readOptional<bool>(_buf);
        obj.contact_events = gm::wire::codec::readOptional<bool>(_buf);
        obj.hit_events = gm::wire::codec::readOptional<bool>(_buf);
        obj.contact_creation = gm::wire::codec::readOptional<bool>(_buf);
        obj.update_mass = gm::wire::codec::readOptional<bool>(_buf);
        obj.user = gm::wire::codec::readOptional<std::int32_t>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::Box2DJointDef>(gm::byteio::IByteWriter& _buf, const gm_structs::Box2DJointDef& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.type);
        gm::wire::codec::writeValue(_buf, obj.body_a);
        gm::wire::codec::writeValue(_buf, obj.body_b);
        gm::wire::codec::writeValue(_buf, obj.x);
        gm::wire::codec::writeValue(_buf, obj.y);
        gm::wire::codec::writeValue(_buf, obj.x2);
        gm::wire::codec::writeValue(_buf, obj.y2);
        gm::wire::codec::writeValue(_buf, obj.axis);
        gm::wire::codec::writeValue(_buf, obj.local_ax);
        gm::wire::codec::writeValue(_buf, obj.local_ay);
        gm::wire::codec::writeValue(_buf, obj.local_a_angle);
        gm::wire::codec::writeValue(_buf, obj.local_bx);
        gm::wire::codec::writeValue(_buf, obj.local_by);
        gm::wire::codec::writeValue(_buf, obj.local_b_angle);
        gm::wire::codec::writeValue(_buf, obj.collide_connected);
        gm::wire::codec::writeValue(_buf, obj.force_threshold);
        gm::wire::codec::writeValue(_buf, obj.torque_threshold);
        gm::wire::codec::writeValue(_buf, obj.enable_spring);
        gm::wire::codec::writeValue(_buf, obj.spring_hertz);
        gm::wire::codec::writeValue(_buf, obj.spring_damping);
        gm::wire::codec::writeValue(_buf, obj.enable_limit);
        gm::wire::codec::writeValue(_buf, obj.lower_limit);
        gm::wire::codec::writeValue(_buf, obj.upper_limit);
        gm::wire::codec::writeValue(_buf, obj.enable_motor);
        gm::wire::codec::writeValue(_buf, obj.motor_speed);
        gm::wire::codec::writeValue(_buf, obj.max_motor_force);
        gm::wire::codec::writeValue(_buf, obj.max_motor_torque);
        gm::wire::codec::writeValue(_buf, obj.length);
        gm::wire::codec::writeValue(_buf, obj.min_spring_force);
        gm::wire::codec::writeValue(_buf, obj.max_spring_force);
        gm::wire::codec::writeValue(_buf, obj.target);
        gm::wire::codec::writeValue(_buf, obj.velocity_x);
        gm::wire::codec::writeValue(_buf, obj.velocity_y);
        gm::wire::codec::writeValue(_buf, obj.angular_velocity);
        gm::wire::codec::writeValue(_buf, obj.max_force_x);
        gm::wire::codec::writeValue(_buf, obj.max_force_y);
        gm::wire::codec::writeValue(_buf, obj.max_torque);
        gm::wire::codec::writeValue(_buf, obj.linear_hertz);
        gm::wire::codec::writeValue(_buf, obj.linear_damping);
        gm::wire::codec::writeValue(_buf, obj.angular_hertz);
        gm::wire::codec::writeValue(_buf, obj.angular_damping);
        gm::wire::codec::writeValue(_buf, obj.max_spring_torque);
        gm::wire::codec::writeValue(_buf, obj.normal_x);
        gm::wire::codec::writeValue(_buf, obj.normal_y);
        gm::wire::codec::writeValue(_buf, obj.max_tension);
        gm::wire::codec::writeValue(_buf, obj.max_compression);
        gm::wire::codec::writeValue(_buf, obj.impulse);
        gm::wire::codec::writeValue(_buf, obj.pogo_speed);
        gm::wire::codec::writeValue(_buf, obj.user);
    }

    template<>
    inline gm_structs::Box2DJointDef readValue<gm_structs::Box2DJointDef>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::Box2DJointDef obj;
        obj.type = gm::wire::codec::readOptional<std::int32_t>(_buf);
        obj.body_a = gm::wire::codec::readOptional<double>(_buf);
        obj.body_b = gm::wire::codec::readOptional<double>(_buf);
        obj.x = gm::wire::codec::readOptional<double>(_buf);
        obj.y = gm::wire::codec::readOptional<double>(_buf);
        obj.x2 = gm::wire::codec::readOptional<double>(_buf);
        obj.y2 = gm::wire::codec::readOptional<double>(_buf);
        obj.axis = gm::wire::codec::readOptional<double>(_buf);
        obj.local_ax = gm::wire::codec::readOptional<double>(_buf);
        obj.local_ay = gm::wire::codec::readOptional<double>(_buf);
        obj.local_a_angle = gm::wire::codec::readOptional<double>(_buf);
        obj.local_bx = gm::wire::codec::readOptional<double>(_buf);
        obj.local_by = gm::wire::codec::readOptional<double>(_buf);
        obj.local_b_angle = gm::wire::codec::readOptional<double>(_buf);
        obj.collide_connected = gm::wire::codec::readOptional<bool>(_buf);
        obj.force_threshold = gm::wire::codec::readOptional<double>(_buf);
        obj.torque_threshold = gm::wire::codec::readOptional<double>(_buf);
        obj.enable_spring = gm::wire::codec::readOptional<bool>(_buf);
        obj.spring_hertz = gm::wire::codec::readOptional<double>(_buf);
        obj.spring_damping = gm::wire::codec::readOptional<double>(_buf);
        obj.enable_limit = gm::wire::codec::readOptional<bool>(_buf);
        obj.lower_limit = gm::wire::codec::readOptional<double>(_buf);
        obj.upper_limit = gm::wire::codec::readOptional<double>(_buf);
        obj.enable_motor = gm::wire::codec::readOptional<bool>(_buf);
        obj.motor_speed = gm::wire::codec::readOptional<double>(_buf);
        obj.max_motor_force = gm::wire::codec::readOptional<double>(_buf);
        obj.max_motor_torque = gm::wire::codec::readOptional<double>(_buf);
        obj.length = gm::wire::codec::readOptional<double>(_buf);
        obj.min_spring_force = gm::wire::codec::readOptional<double>(_buf);
        obj.max_spring_force = gm::wire::codec::readOptional<double>(_buf);
        obj.target = gm::wire::codec::readOptional<double>(_buf);
        obj.velocity_x = gm::wire::codec::readOptional<double>(_buf);
        obj.velocity_y = gm::wire::codec::readOptional<double>(_buf);
        obj.angular_velocity = gm::wire::codec::readOptional<double>(_buf);
        obj.max_force_x = gm::wire::codec::readOptional<double>(_buf);
        obj.max_force_y = gm::wire::codec::readOptional<double>(_buf);
        obj.max_torque = gm::wire::codec::readOptional<double>(_buf);
        obj.linear_hertz = gm::wire::codec::readOptional<double>(_buf);
        obj.linear_damping = gm::wire::codec::readOptional<double>(_buf);
        obj.angular_hertz = gm::wire::codec::readOptional<double>(_buf);
        obj.angular_damping = gm::wire::codec::readOptional<double>(_buf);
        obj.max_spring_torque = gm::wire::codec::readOptional<double>(_buf);
        obj.normal_x = gm::wire::codec::readOptional<double>(_buf);
        obj.normal_y = gm::wire::codec::readOptional<double>(_buf);
        obj.max_tension = gm::wire::codec::readOptional<double>(_buf);
        obj.max_compression = gm::wire::codec::readOptional<double>(_buf);
        obj.impulse = gm::wire::codec::readOptional<double>(_buf);
        obj.pogo_speed = gm::wire::codec::readOptional<double>(_buf);
        obj.user = gm::wire::codec::readOptional<std::int32_t>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::Box2DCharacterDef>(gm::byteio::IByteWriter& _buf, const gm_structs::Box2DCharacterDef& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.x);
        gm::wire::codec::writeValue(_buf, obj.y);
        gm::wire::codec::writeValue(_buf, obj.radius);
        gm::wire::codec::writeValue(_buf, obj.height);
        gm::wire::codec::writeValue(_buf, obj.max_speed);
        gm::wire::codec::writeValue(_buf, obj.jump_speed);
        gm::wire::codec::writeValue(_buf, obj.accelerate);
        gm::wire::codec::writeValue(_buf, obj.friction);
        gm::wire::codec::writeValue(_buf, obj.stop_speed);
        gm::wire::codec::writeValue(_buf, obj.air_steer);
        gm::wire::codec::writeValue(_buf, obj.gravity);
        gm::wire::codec::writeValue(_buf, obj.max_fall_speed);
        gm::wire::codec::writeValue(_buf, obj.step_height);
        gm::wire::codec::writeValue(_buf, obj.max_slope);
        gm::wire::codec::writeValue(_buf, obj.push);
        gm::wire::codec::writeValue(_buf, obj.push_force);
        gm::wire::codec::writeValue(_buf, obj.coyote_time);
        gm::wire::codec::writeValue(_buf, obj.jump_buffer);
        gm::wire::codec::writeValue(_buf, obj.category);
        gm::wire::codec::writeValue(_buf, obj.mask);
    }

    template<>
    inline gm_structs::Box2DCharacterDef readValue<gm_structs::Box2DCharacterDef>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::Box2DCharacterDef obj;
        obj.x = gm::wire::codec::readOptional<double>(_buf);
        obj.y = gm::wire::codec::readOptional<double>(_buf);
        obj.radius = gm::wire::codec::readOptional<double>(_buf);
        obj.height = gm::wire::codec::readOptional<double>(_buf);
        obj.max_speed = gm::wire::codec::readOptional<double>(_buf);
        obj.jump_speed = gm::wire::codec::readOptional<double>(_buf);
        obj.accelerate = gm::wire::codec::readOptional<double>(_buf);
        obj.friction = gm::wire::codec::readOptional<double>(_buf);
        obj.stop_speed = gm::wire::codec::readOptional<double>(_buf);
        obj.air_steer = gm::wire::codec::readOptional<double>(_buf);
        obj.gravity = gm::wire::codec::readOptional<double>(_buf);
        obj.max_fall_speed = gm::wire::codec::readOptional<double>(_buf);
        obj.step_height = gm::wire::codec::readOptional<double>(_buf);
        obj.max_slope = gm::wire::codec::readOptional<double>(_buf);
        obj.push = gm::wire::codec::readOptional<bool>(_buf);
        obj.push_force = gm::wire::codec::readOptional<double>(_buf);
        obj.coyote_time = gm::wire::codec::readOptional<double>(_buf);
        obj.jump_buffer = gm::wire::codec::readOptional<double>(_buf);
        obj.category = gm::wire::codec::readOptional<double>(_buf);
        obj.mask = gm::wire::codec::readOptional<double>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::Box2DHit>(gm::byteio::IByteWriter& _buf, const gm_structs::Box2DHit& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.hit);
        gm::wire::codec::writeValue(_buf, obj.shape);
        gm::wire::codec::writeValue(_buf, obj.body);
        gm::wire::codec::writeValue(_buf, obj.user);
        gm::wire::codec::writeValue(_buf, obj.x);
        gm::wire::codec::writeValue(_buf, obj.y);
        gm::wire::codec::writeValue(_buf, obj.normal_x);
        gm::wire::codec::writeValue(_buf, obj.normal_y);
        gm::wire::codec::writeValue(_buf, obj.fraction);
    }

    template<>
    inline gm_structs::Box2DHit readValue<gm_structs::Box2DHit>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::Box2DHit obj;
        obj.hit = gm::wire::codec::readValue<bool>(_buf);
        obj.shape = gm::wire::codec::readValue<double>(_buf);
        obj.body = gm::wire::codec::readValue<double>(_buf);
        obj.user = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.x = gm::wire::codec::readValue<double>(_buf);
        obj.y = gm::wire::codec::readValue<double>(_buf);
        obj.normal_x = gm::wire::codec::readValue<double>(_buf);
        obj.normal_y = gm::wire::codec::readValue<double>(_buf);
        obj.fraction = gm::wire::codec::readValue<double>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::Box2DVec2>(gm::byteio::IByteWriter& _buf, const gm_structs::Box2DVec2& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.x);
        gm::wire::codec::writeValue(_buf, obj.y);
    }

    template<>
    inline gm_structs::Box2DVec2 readValue<gm_structs::Box2DVec2>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::Box2DVec2 obj;
        obj.x = gm::wire::codec::readValue<double>(_buf);
        obj.y = gm::wire::codec::readValue<double>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::Box2DRect>(gm::byteio::IByteWriter& _buf, const gm_structs::Box2DRect& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.x1);
        gm::wire::codec::writeValue(_buf, obj.y1);
        gm::wire::codec::writeValue(_buf, obj.x2);
        gm::wire::codec::writeValue(_buf, obj.y2);
    }

    template<>
    inline gm_structs::Box2DRect readValue<gm_structs::Box2DRect>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::Box2DRect obj;
        obj.x1 = gm::wire::codec::readValue<double>(_buf);
        obj.y1 = gm::wire::codec::readValue<double>(_buf);
        obj.x2 = gm::wire::codec::readValue<double>(_buf);
        obj.y2 = gm::wire::codec::readValue<double>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::Box2DReplayInfo>(gm::byteio::IByteWriter& _buf, const gm_structs::Box2DReplayInfo& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.world);
        gm::wire::codec::writeValue(_buf, obj.frame);
        gm::wire::codec::writeValue(_buf, obj.frame_count);
        gm::wire::codec::writeValue(_buf, obj.at_end);
        gm::wire::codec::writeValue(_buf, obj.diverged);
        gm::wire::codec::writeValue(_buf, obj.diverge_frame);
        gm::wire::codec::writeValue(_buf, obj.time_step);
    }

    template<>
    inline gm_structs::Box2DReplayInfo readValue<gm_structs::Box2DReplayInfo>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::Box2DReplayInfo obj;
        obj.world = gm::wire::codec::readValue<double>(_buf);
        obj.frame = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.frame_count = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.at_end = gm::wire::codec::readValue<bool>(_buf);
        obj.diverged = gm::wire::codec::readValue<bool>(_buf);
        obj.diverge_frame = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.time_step = gm::wire::codec::readValue<double>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::Box2DProfile>(gm::byteio::IByteWriter& _buf, const gm_structs::Box2DProfile& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.step);
        gm::wire::codec::writeValue(_buf, obj.pairs);
        gm::wire::codec::writeValue(_buf, obj.collide);
        gm::wire::codec::writeValue(_buf, obj.solve);
        gm::wire::codec::writeValue(_buf, obj.solver_setup);
        gm::wire::codec::writeValue(_buf, obj.constraints);
        gm::wire::codec::writeValue(_buf, obj.prepare_constraints);
        gm::wire::codec::writeValue(_buf, obj.integrate_velocities);
        gm::wire::codec::writeValue(_buf, obj.warm_start);
        gm::wire::codec::writeValue(_buf, obj.solve_impulses);
        gm::wire::codec::writeValue(_buf, obj.integrate_positions);
        gm::wire::codec::writeValue(_buf, obj.relax_impulses);
        gm::wire::codec::writeValue(_buf, obj.restitution);
        gm::wire::codec::writeValue(_buf, obj.store_impulses);
        gm::wire::codec::writeValue(_buf, obj.split_islands);
        gm::wire::codec::writeValue(_buf, obj.transforms);
        gm::wire::codec::writeValue(_buf, obj.sensor_hits);
        gm::wire::codec::writeValue(_buf, obj.joint_events);
        gm::wire::codec::writeValue(_buf, obj.hit_events);
        gm::wire::codec::writeValue(_buf, obj.refit);
        gm::wire::codec::writeValue(_buf, obj.bullets);
        gm::wire::codec::writeValue(_buf, obj.sleep_islands);
        gm::wire::codec::writeValue(_buf, obj.sensors);
    }

    template<>
    inline gm_structs::Box2DProfile readValue<gm_structs::Box2DProfile>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::Box2DProfile obj;
        obj.step = gm::wire::codec::readValue<double>(_buf);
        obj.pairs = gm::wire::codec::readValue<double>(_buf);
        obj.collide = gm::wire::codec::readValue<double>(_buf);
        obj.solve = gm::wire::codec::readValue<double>(_buf);
        obj.solver_setup = gm::wire::codec::readValue<double>(_buf);
        obj.constraints = gm::wire::codec::readValue<double>(_buf);
        obj.prepare_constraints = gm::wire::codec::readValue<double>(_buf);
        obj.integrate_velocities = gm::wire::codec::readValue<double>(_buf);
        obj.warm_start = gm::wire::codec::readValue<double>(_buf);
        obj.solve_impulses = gm::wire::codec::readValue<double>(_buf);
        obj.integrate_positions = gm::wire::codec::readValue<double>(_buf);
        obj.relax_impulses = gm::wire::codec::readValue<double>(_buf);
        obj.restitution = gm::wire::codec::readValue<double>(_buf);
        obj.store_impulses = gm::wire::codec::readValue<double>(_buf);
        obj.split_islands = gm::wire::codec::readValue<double>(_buf);
        obj.transforms = gm::wire::codec::readValue<double>(_buf);
        obj.sensor_hits = gm::wire::codec::readValue<double>(_buf);
        obj.joint_events = gm::wire::codec::readValue<double>(_buf);
        obj.hit_events = gm::wire::codec::readValue<double>(_buf);
        obj.refit = gm::wire::codec::readValue<double>(_buf);
        obj.bullets = gm::wire::codec::readValue<double>(_buf);
        obj.sleep_islands = gm::wire::codec::readValue<double>(_buf);
        obj.sensors = gm::wire::codec::readValue<double>(_buf);
        return obj;
    }

}

namespace gm::wire::details
{
    template<>
    struct gm_struct_traits<gm_structs::Box2DWorldDef>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 0;
    };

    template<>
    struct gm_struct_traits<gm_structs::Box2DBodyDef>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 1;
    };

    template<>
    struct gm_struct_traits<gm_structs::Box2DShapeDef>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 2;
    };

    template<>
    struct gm_struct_traits<gm_structs::Box2DJointDef>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 3;
    };

    template<>
    struct gm_struct_traits<gm_structs::Box2DCharacterDef>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 4;
    };

    template<>
    struct gm_struct_traits<gm_structs::Box2DHit>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 5;
    };

    template<>
    struct gm_struct_traits<gm_structs::Box2DVec2>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 6;
    };

    template<>
    struct gm_struct_traits<gm_structs::Box2DRect>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 7;
    };

    template<>
    struct gm_struct_traits<gm_structs::Box2DReplayInfo>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 8;
    };

    template<>
    struct gm_struct_traits<gm_structs::Box2DProfile>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 9;
    };

}

std::string box2d_get_version();
std::int32_t box2d_last_error_code();
std::string box2d_last_error();
bool box2d_is_valid(double handle);
std::int32_t box2d_handle_kind(double handle);
void box2d_destroy_all();
double box2d_world_create(double gravity_x, double gravity_y, double pixels_per_metre);
double box2d_world_create_def(const gm_structs::Box2DWorldDef& def);
std::int32_t box2d_world_destroy(double world);
double box2d_world_get(double world, std::int32_t param);
std::int32_t box2d_world_set(double world, std::int32_t param, double value);
std::int32_t box2d_world_step(double world, double seconds, std::int32_t sub_steps);
std::int32_t box2d_world_update(double world, double seconds);
std::int32_t box2d_world_update_begin(double world, double seconds);
std::int32_t box2d_world_update_step(double world);
std::int32_t box2d_world_count_moves(double world);
std::int32_t box2d_world_read_moves(double world, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_world_read_moves_ext(double world, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_world_count_events(double world, std::int32_t kinds);
std::int32_t box2d_world_read_events(double world, std::int32_t kinds, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_world_explode(double world, double x, double y, double radius, double falloff, double impulse_per_length, double mask);
gm_structs::Box2DRect box2d_world_get_bounds(double world);
gm_structs::Box2DProfile box2d_world_get_profile(double world);
std::string box2d_world_get_hash(double world);
std::int32_t box2d_world_rebuild_static_tree(double world);
gm_structs::Box2DHit box2d_world_cast_ray(double world, double x1, double y1, double x2, double y2, double category, double mask);
std::int32_t box2d_world_cast_ray_all(double world, double x1, double y1, double x2, double y2, double category, double mask, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_world_cast_rays(double world, gm::wire::GMBuffer rays, std::int32_t rays_offset, std::int32_t count, double category, double mask, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_world_cast_circle(double world, double x, double y, double radius, double dx, double dy, double category, double mask, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_world_cast_capsule(double world, double x1, double y1, double x2, double y2, double radius, double dx, double dy, double category, double mask, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_world_cast_box(double world, double x, double y, double width, double height, double angle, double dx, double dy, double category, double mask, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_world_cast_polygon(double world, gm::wire::GMBuffer points, std::int32_t points_offset, std::int32_t count, double radius, double dx, double dy, double category, double mask, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_world_overlap_point(double world, double x, double y, double category, double mask, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_world_overlap_rect(double world, double x1, double y1, double x2, double y2, double category, double mask, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_world_overlap_circle(double world, double x, double y, double radius, double category, double mask, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_world_overlap_capsule(double world, double x1, double y1, double x2, double y2, double radius, double category, double mask, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_world_overlap_box(double world, double x, double y, double width, double height, double angle, double category, double mask, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_world_overlap_polygon(double world, gm::wire::GMBuffer points, std::int32_t points_offset, std::int32_t count, double radius, double category, double mask, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_world_debug_build(double world, std::int32_t flags, double x1, double y1, double x2, double y2);
std::int32_t box2d_debug_count_lines();
std::int32_t box2d_debug_read_triangles(gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_debug_read_lines(gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_body_set_quad(double body, double width, double height, double origin_x, double origin_y, double u1, double v1, double u2, double v2, double color, double alpha);
std::int32_t box2d_body_clear_quad(double body);
std::int32_t box2d_world_count_quads(double world);
std::int32_t box2d_world_read_quads(double world, gm::wire::GMBuffer buffer, std::int32_t offset, double depth, double x1, double y1, double x2, double y2);
std::int32_t box2d_world_snapshot_size(double world);
std::int32_t box2d_world_snapshot_save(double world, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_world_snapshot_restore(double world, gm::wire::GMBuffer buffer, std::int32_t offset, std::int32_t size);
double box2d_world_create_from_snapshot(gm::wire::GMBuffer buffer, std::int32_t offset, std::int32_t size);
std::int32_t box2d_world_record_start(double world);
std::int32_t box2d_world_record_stop(double world);
std::int32_t box2d_world_record_save(double world, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_replay_create(gm::wire::GMBuffer buffer, std::int32_t offset, std::int32_t size, double pixels_per_metre);
bool box2d_replay_step(std::int32_t replay);
std::int32_t box2d_replay_seek(std::int32_t replay, std::int32_t frame);
gm_structs::Box2DReplayInfo box2d_replay_get_info(std::int32_t replay);
std::int32_t box2d_replay_destroy(std::int32_t replay);
double box2d_body_create(double world, std::int32_t type, double x, double y, double angle);
double box2d_body_create_def(double world, const gm_structs::Box2DBodyDef& def);
std::int32_t box2d_body_destroy(double body);
double box2d_body_get(double body, std::int32_t param);
std::int32_t box2d_body_set(double body, std::int32_t param, double value);
double box2d_body_get_x(double body);
double box2d_body_get_y(double body);
double box2d_body_get_angle(double body);
double box2d_body_get_velocity_x(double body);
double box2d_body_get_velocity_y(double body);
double box2d_body_get_angular_velocity(double body);
std::int32_t box2d_body_set_transform(double body, double x, double y, double angle);
std::int32_t box2d_body_set_target(double body, double x, double y, double angle, double seconds, bool wake);
std::int32_t box2d_body_set_velocity(double body, double velocity_x, double velocity_y);
std::int32_t box2d_body_set_angular_velocity(double body, double degrees);
std::int32_t box2d_body_apply_force(double body, double force_x, double force_y, double x, double y, bool wake);
std::int32_t box2d_body_apply_force_center(double body, double force_x, double force_y, bool wake);
std::int32_t box2d_body_apply_torque(double body, double torque, bool wake);
std::int32_t box2d_body_apply_impulse(double body, double impulse_x, double impulse_y, double x, double y, bool wake);
std::int32_t box2d_body_apply_impulse_center(double body, double impulse_x, double impulse_y, bool wake);
std::int32_t box2d_body_apply_angular_impulse(double body, double impulse, bool wake);
std::int32_t box2d_body_clear_forces(double body);
std::int32_t box2d_body_set_mass(double body, double mass, double center_x, double center_y, double inertia);
std::int32_t box2d_body_update_mass(double body);
std::int32_t box2d_body_wake_touching(double body);
std::int32_t box2d_body_set_name(double body, std::string_view name);
std::string box2d_body_get_name(double body);
gm_structs::Box2DVec2 box2d_body_to_world(double body, double x, double y);
gm_structs::Box2DVec2 box2d_body_to_local(double body, double x, double y);
gm_structs::Box2DVec2 box2d_body_point_velocity(double body, double x, double y);
gm_structs::Box2DRect box2d_body_get_bounds(double body);
std::int32_t box2d_body_read_shapes(double body, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_body_read_joints(double body, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_body_read_contacts(double body, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_shape_def_create(const gm_structs::Box2DShapeDef& def);
std::int32_t box2d_shape_def_destroy(std::int32_t definition);
double box2d_shape_create_circle(double body, std::int32_t definition, double x, double y, double radius);
double box2d_shape_create_capsule(double body, std::int32_t definition, double x1, double y1, double x2, double y2, double radius);
double box2d_shape_create_box(double body, std::int32_t definition, double width, double height, double x, double y, double angle, double radius);
double box2d_shape_create_polygon(double body, std::int32_t definition, gm::wire::GMBuffer points, std::int32_t offset, std::int32_t count, double radius);
double box2d_shape_create_segment(double body, std::int32_t definition, double x1, double y1, double x2, double y2);
double box2d_shape_create_chain_segment(double body, std::int32_t definition, double ghost_x1, double ghost_y1, double x1, double y1, double x2, double y2, double ghost_x2, double ghost_y2);
std::int32_t box2d_shape_destroy(double shape, bool update_mass);
double box2d_shape_get(double shape, std::int32_t param);
std::int32_t box2d_shape_set(double shape, std::int32_t param, double value);
std::int32_t box2d_shape_set_filter(double shape, double category, double mask, std::int32_t group);
std::int32_t box2d_shape_set_one_way(double shape, double normal_x, double normal_y);
std::int32_t box2d_shape_set_circle(double shape, double x, double y, double radius);
std::int32_t box2d_shape_set_capsule(double shape, double x1, double y1, double x2, double y2, double radius);
std::int32_t box2d_shape_set_box(double shape, double width, double height, double x, double y, double angle, double radius);
std::int32_t box2d_shape_set_polygon(double shape, gm::wire::GMBuffer points, std::int32_t offset, std::int32_t count, double radius);
std::int32_t box2d_shape_set_segment(double shape, double x1, double y1, double x2, double y2);
std::int32_t box2d_shape_read_geometry(double shape, gm::wire::GMBuffer buffer, std::int32_t offset);
bool box2d_shape_test_point(double shape, double x, double y);
gm_structs::Box2DHit box2d_shape_cast_ray(double shape, double x1, double y1, double x2, double y2);
gm_structs::Box2DVec2 box2d_shape_closest_point(double shape, double x, double y);
gm_structs::Box2DRect box2d_shape_get_bounds(double shape);
std::int32_t box2d_shape_apply_wind(double shape, double wind_x, double wind_y, double drag, double lift, bool wake);
std::int32_t box2d_shape_read_contacts(double shape, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_shape_read_overlaps(double shape, gm::wire::GMBuffer buffer, std::int32_t offset);
double box2d_shape_distance(double shape_a, double shape_b);
std::int32_t box2d_contact_read(double contact, gm::wire::GMBuffer buffer, std::int32_t offset);
double box2d_chain_create(double body, std::int32_t definition, gm::wire::GMBuffer points, std::int32_t offset, std::int32_t count, bool loop);
std::int32_t box2d_chain_destroy(double chain);
std::int32_t box2d_chain_count(double chain);
std::int32_t box2d_chain_read_segments(double chain, gm::wire::GMBuffer buffer, std::int32_t offset);
std::int32_t box2d_chain_set_material(double chain, std::int32_t segment, double friction, double restitution, double rolling_resistance, double tangent_speed, double material);
double box2d_joint_create_def(const gm_structs::Box2DJointDef& def);
double box2d_joint_create_distance(double body_a, double body_b, double x1, double y1, double x2, double y2);
double box2d_joint_create_revolute(double body_a, double body_b, double x, double y);
double box2d_joint_create_prismatic(double body_a, double body_b, double x, double y, double axis);
double box2d_joint_create_wheel(double body_a, double body_b, double x, double y, double axis);
double box2d_joint_create_weld(double body_a, double body_b, double x, double y);
double box2d_joint_create_motor(double body_a, double body_b);
double box2d_joint_create_filter(double body_a, double body_b);
std::int32_t box2d_joint_destroy(double joint);
double box2d_joint_get(double joint, std::int32_t param);
std::int32_t box2d_joint_set(double joint, std::int32_t param, double value);
std::int32_t box2d_joint_set_limits(double joint, double lower, double upper);
std::int32_t box2d_joint_set_frame_a(double joint, double x, double y, double angle);
std::int32_t box2d_joint_set_frame_b(double joint, double x, double y, double angle);
std::int32_t box2d_joint_wake(double joint);
double box2d_character_create(double world, const gm_structs::Box2DCharacterDef& def);
std::int32_t box2d_character_destroy(double character);
std::int32_t box2d_character_update(double character, double seconds, double throttle);
bool box2d_character_jump(double character);
std::int32_t box2d_character_cut_jump(double character, double factor);
std::int32_t box2d_character_drop(double character, double seconds);
std::int32_t box2d_character_move(double character, double dx, double dy);
std::int32_t box2d_character_teleport(double character, double x, double y);
double box2d_character_get(double character, std::int32_t param);
std::int32_t box2d_character_set(double character, std::int32_t param, double value);
double box2d_world_cast_mover(double world, double x1, double y1, double x2, double y2, double radius, double dx, double dy, double category, double mask);
std::int32_t box2d_world_collide_mover(double world, double x1, double y1, double x2, double y2, double radius, double category, double mask, gm::wire::GMBuffer buffer, std::int32_t offset);
gm_structs::Box2DVec2 box2d_solve_planes(double dx, double dy, gm::wire::GMBuffer planes, std::int32_t offset, std::int32_t count);
gm_structs::Box2DVec2 box2d_clip_vector(double x, double y, gm::wire::GMBuffer planes, std::int32_t offset, std::int32_t count);
