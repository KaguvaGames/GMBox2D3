// ##### extgen :: Auto-generated file do not edit!! #####

// #####################################################################
// # Macros
// #####################################################################

// #####################################################################
// # Enums
// #####################################################################

enum Box2DError
{
    Ok = 0,
    InvalidHandle = -1,
    InvalidArgument = -2,
    BufferTooSmall = -3,
    InvalidData = -4,
    NotSupported = -5,
    LimitReached = -6
}

enum Box2DKind
{
    None = 0,
    World = 1,
    Body = 2,
    Shape = 3,
    Joint = 4,
    Chain = 5,
    Contact = 6,
    Character = 7
}

enum Box2DBodyType
{
    Static = 0,
    Kinematic = 1,
    Dynamic = 2
}

enum Box2DShapeType
{
    Circle = 0,
    Capsule = 1,
    Segment = 2,
    Polygon = 3,
    ChainSegment = 4
}

enum Box2DJointType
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
}

enum Box2DMix
{
    Default = 0,
    Minimum = 1,
    Maximum = 2,
    Average = 3,
    Multiply = 4
}

enum Box2DEvent
{
    ContactBegin = 1,
    ContactEnd = 2,
    ContactHit = 4,
    SensorBegin = 8,
    SensorEnd = 16,
    Joint = 32,
    BodySleep = 64,
    All = 127
}

enum Box2DDebug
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
}

enum Box2DWorldParam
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
}

enum Box2DBodyParam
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
}

enum Box2DShapeParam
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
}

enum Box2DJointParam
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
}

enum Box2DCharacterParam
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
}

// #####################################################################
// # Constructors
// #####################################################################

/**
 * @returns {Struct.Box2DWorldDef}
 */
function Box2DWorldDef() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 1485579967;

    self.gravity_x = undefined;
    self.gravity_y = undefined;
    self.pixels_per_metre = undefined;
    self.fixed_hz = undefined;
    self.sub_steps = undefined;
    self.max_steps = undefined;
    self.workers = undefined;
    self.sleeping = undefined;
    self.continuous = undefined;
    self.restitution_threshold = undefined;
    self.hit_event_threshold = undefined;
    self.contact_hertz = undefined;
    self.contact_damping = undefined;
    self.contact_push_speed = undefined;
    self.max_linear_speed = undefined;
    self.body_capacity = undefined;
    self.shape_capacity = undefined;
    self.contact_capacity = undefined;

}

/**
 * @returns {Struct.Box2DBodyDef}
 */
function Box2DBodyDef() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 3597435951;

    self.type = undefined;
    self.x = undefined;
    self.y = undefined;
    self.angle = undefined;
    self.velocity_x = undefined;
    self.velocity_y = undefined;
    self.angular_velocity = undefined;
    self.linear_damping = undefined;
    self.angular_damping = undefined;
    self.gravity_scale = undefined;
    self.sleep_threshold = undefined;
    self.allow_sleep = undefined;
    self.awake = undefined;
    self.enabled = undefined;
    self.bullet = undefined;
    self.lock_x = undefined;
    self.lock_y = undefined;
    self.lock_angle = undefined;
    self.allow_fast_rotation = undefined;
    self.contact_recycling = undefined;
    self.user = undefined;
    self.name = undefined;

}

/**
 * @returns {Struct.Box2DShapeDef}
 */
function Box2DShapeDef() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 2219873048;

    self.density = undefined;
    self.friction = undefined;
    self.restitution = undefined;
    self.rolling_resistance = undefined;
    self.tangent_speed = undefined;
    self.material = undefined;
    self.color = undefined;
    self.category = undefined;
    self.mask = undefined;
    self.group = undefined;
    self.sensor = undefined;
    self.sensor_events = undefined;
    self.contact_events = undefined;
    self.hit_events = undefined;
    self.contact_creation = undefined;
    self.update_mass = undefined;
    self.user = undefined;

}

/**
 * @returns {Struct.Box2DJointDef}
 */
function Box2DJointDef() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 2511935247;

    self.type = undefined;
    self.body_a = undefined;
    self.body_b = undefined;
    self.x = undefined;
    self.y = undefined;
    self.x2 = undefined;
    self.y2 = undefined;
    self.axis = undefined;
    self.local_ax = undefined;
    self.local_ay = undefined;
    self.local_a_angle = undefined;
    self.local_bx = undefined;
    self.local_by = undefined;
    self.local_b_angle = undefined;
    self.collide_connected = undefined;
    self.force_threshold = undefined;
    self.torque_threshold = undefined;
    self.enable_spring = undefined;
    self.spring_hertz = undefined;
    self.spring_damping = undefined;
    self.enable_limit = undefined;
    self.lower_limit = undefined;
    self.upper_limit = undefined;
    self.enable_motor = undefined;
    self.motor_speed = undefined;
    self.max_motor_force = undefined;
    self.max_motor_torque = undefined;
    self.length = undefined;
    self.min_spring_force = undefined;
    self.max_spring_force = undefined;
    self.target = undefined;
    self.velocity_x = undefined;
    self.velocity_y = undefined;
    self.angular_velocity = undefined;
    self.max_force_x = undefined;
    self.max_force_y = undefined;
    self.max_torque = undefined;
    self.linear_hertz = undefined;
    self.linear_damping = undefined;
    self.angular_hertz = undefined;
    self.angular_damping = undefined;
    self.max_spring_torque = undefined;
    self.normal_x = undefined;
    self.normal_y = undefined;
    self.max_tension = undefined;
    self.max_compression = undefined;
    self.impulse = undefined;
    self.pogo_speed = undefined;
    self.user = undefined;

}

/**
 * @returns {Struct.Box2DCharacterDef}
 */
function Box2DCharacterDef() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 1817482946;

    self.x = undefined;
    self.y = undefined;
    self.radius = undefined;
    self.height = undefined;
    self.max_speed = undefined;
    self.jump_speed = undefined;
    self.accelerate = undefined;
    self.friction = undefined;
    self.stop_speed = undefined;
    self.air_steer = undefined;
    self.gravity = undefined;
    self.max_fall_speed = undefined;
    self.step_height = undefined;
    self.max_slope = undefined;
    self.push = undefined;
    self.push_force = undefined;
    self.coyote_time = undefined;
    self.jump_buffer = undefined;
    self.category = undefined;
    self.mask = undefined;

}

/**
 * @returns {Struct.Box2DHit}
 */
function Box2DHit() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 3949888497;

    self.hit = undefined;
    self.shape = undefined;
    self.body = undefined;
    self.user = undefined;
    self.x = undefined;
    self.y = undefined;
    self.normal_x = undefined;
    self.normal_y = undefined;
    self.fraction = undefined;

}

/**
 * @returns {Struct.Box2DVec2}
 */
function Box2DVec2() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 1632280748;

    self.x = undefined;
    self.y = undefined;

}

/**
 * @returns {Struct.Box2DRect}
 */
function Box2DRect() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 1900955866;

    self.x1 = undefined;
    self.y1 = undefined;
    self.x2 = undefined;
    self.y2 = undefined;

}

/**
 * @returns {Struct.Box2DReplayInfo}
 */
function Box2DReplayInfo() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 2769031151;

    self.world = undefined;
    self.frame = undefined;
    self.frame_count = undefined;
    self.at_end = undefined;
    self.diverged = undefined;
    self.diverge_frame = undefined;
    self.time_step = undefined;

}

/**
 * @returns {Struct.Box2DProfile}
 */
function Box2DProfile() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 238834009;

    self.step = undefined;
    self.pairs = undefined;
    self.collide = undefined;
    self.solve = undefined;
    self.solver_setup = undefined;
    self.constraints = undefined;
    self.prepare_constraints = undefined;
    self.integrate_velocities = undefined;
    self.warm_start = undefined;
    self.solve_impulses = undefined;
    self.integrate_positions = undefined;
    self.relax_impulses = undefined;
    self.restitution = undefined;
    self.store_impulses = undefined;
    self.split_islands = undefined;
    self.transforms = undefined;
    self.sensor_hits = undefined;
    self.joint_events = undefined;
    self.hit_events = undefined;
    self.refit = undefined;
    self.bullets = undefined;
    self.sleep_islands = undefined;
    self.sensors = undefined;

}

// #####################################################################
// # Codecs
// #####################################################################

/**
 * @func __Box2DWorldDef_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.Box2DWorldDef} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __Box2DWorldDef_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: gravity_x, type: optional<Float64>
        if (is_undefined(self.gravity_x))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.gravity_x)) show_error($"{_where} :: self.gravity_x expected number", true);
            buffer_write(_buffer, buffer_f64, self.gravity_x);
        }

        // field: gravity_y, type: optional<Float64>
        if (is_undefined(self.gravity_y))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.gravity_y)) show_error($"{_where} :: self.gravity_y expected number", true);
            buffer_write(_buffer, buffer_f64, self.gravity_y);
        }

        // field: pixels_per_metre, type: optional<Float64>
        if (is_undefined(self.pixels_per_metre))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.pixels_per_metre)) show_error($"{_where} :: self.pixels_per_metre expected number", true);
            buffer_write(_buffer, buffer_f64, self.pixels_per_metre);
        }

        // field: fixed_hz, type: optional<Float64>
        if (is_undefined(self.fixed_hz))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.fixed_hz)) show_error($"{_where} :: self.fixed_hz expected number", true);
            buffer_write(_buffer, buffer_f64, self.fixed_hz);
        }

        // field: sub_steps, type: optional<Int32>
        if (is_undefined(self.sub_steps))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.sub_steps)) show_error($"{_where} :: self.sub_steps expected number", true);
            buffer_write(_buffer, buffer_s32, self.sub_steps);
        }

        // field: max_steps, type: optional<Int32>
        if (is_undefined(self.max_steps))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.max_steps)) show_error($"{_where} :: self.max_steps expected number", true);
            buffer_write(_buffer, buffer_s32, self.max_steps);
        }

        // field: workers, type: optional<Int32>
        if (is_undefined(self.workers))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.workers)) show_error($"{_where} :: self.workers expected number", true);
            buffer_write(_buffer, buffer_s32, self.workers);
        }

        // field: sleeping, type: optional<Bool>
        if (is_undefined(self.sleeping))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.sleeping)) show_error($"{_where} :: self.sleeping expected bool", true);
            buffer_write(_buffer, buffer_bool, self.sleeping);
        }

        // field: continuous, type: optional<Bool>
        if (is_undefined(self.continuous))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.continuous)) show_error($"{_where} :: self.continuous expected bool", true);
            buffer_write(_buffer, buffer_bool, self.continuous);
        }

        // field: restitution_threshold, type: optional<Float64>
        if (is_undefined(self.restitution_threshold))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.restitution_threshold)) show_error($"{_where} :: self.restitution_threshold expected number", true);
            buffer_write(_buffer, buffer_f64, self.restitution_threshold);
        }

        // field: hit_event_threshold, type: optional<Float64>
        if (is_undefined(self.hit_event_threshold))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.hit_event_threshold)) show_error($"{_where} :: self.hit_event_threshold expected number", true);
            buffer_write(_buffer, buffer_f64, self.hit_event_threshold);
        }

        // field: contact_hertz, type: optional<Float64>
        if (is_undefined(self.contact_hertz))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.contact_hertz)) show_error($"{_where} :: self.contact_hertz expected number", true);
            buffer_write(_buffer, buffer_f64, self.contact_hertz);
        }

        // field: contact_damping, type: optional<Float64>
        if (is_undefined(self.contact_damping))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.contact_damping)) show_error($"{_where} :: self.contact_damping expected number", true);
            buffer_write(_buffer, buffer_f64, self.contact_damping);
        }

        // field: contact_push_speed, type: optional<Float64>
        if (is_undefined(self.contact_push_speed))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.contact_push_speed)) show_error($"{_where} :: self.contact_push_speed expected number", true);
            buffer_write(_buffer, buffer_f64, self.contact_push_speed);
        }

        // field: max_linear_speed, type: optional<Float64>
        if (is_undefined(self.max_linear_speed))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.max_linear_speed)) show_error($"{_where} :: self.max_linear_speed expected number", true);
            buffer_write(_buffer, buffer_f64, self.max_linear_speed);
        }

        // field: body_capacity, type: optional<Int32>
        if (is_undefined(self.body_capacity))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.body_capacity)) show_error($"{_where} :: self.body_capacity expected number", true);
            buffer_write(_buffer, buffer_s32, self.body_capacity);
        }

        // field: shape_capacity, type: optional<Int32>
        if (is_undefined(self.shape_capacity))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.shape_capacity)) show_error($"{_where} :: self.shape_capacity expected number", true);
            buffer_write(_buffer, buffer_s32, self.shape_capacity);
        }

        // field: contact_capacity, type: optional<Int32>
        if (is_undefined(self.contact_capacity))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.contact_capacity)) show_error($"{_where} :: self.contact_capacity expected number", true);
            buffer_write(_buffer, buffer_s32, self.contact_capacity);
        }

    }
}

/**
 * @func __Box2DWorldDef_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.Box2DWorldDef}
 * @ignore
 */
function __Box2DWorldDef_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new Box2DWorldDef();
    with (_inst)
    {
        // field: gravity_x, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.gravity_x = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.gravity_x = undefined;
        }

        // field: gravity_y, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.gravity_y = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.gravity_y = undefined;
        }

        // field: pixels_per_metre, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.pixels_per_metre = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.pixels_per_metre = undefined;
        }

        // field: fixed_hz, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.fixed_hz = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.fixed_hz = undefined;
        }

        // field: sub_steps, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.sub_steps = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.sub_steps = undefined;
        }

        // field: max_steps, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.max_steps = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.max_steps = undefined;
        }

        // field: workers, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.workers = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.workers = undefined;
        }

        // field: sleeping, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.sleeping = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.sleeping = undefined;
        }

        // field: continuous, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.continuous = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.continuous = undefined;
        }

        // field: restitution_threshold, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.restitution_threshold = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.restitution_threshold = undefined;
        }

        // field: hit_event_threshold, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.hit_event_threshold = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.hit_event_threshold = undefined;
        }

        // field: contact_hertz, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.contact_hertz = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.contact_hertz = undefined;
        }

        // field: contact_damping, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.contact_damping = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.contact_damping = undefined;
        }

        // field: contact_push_speed, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.contact_push_speed = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.contact_push_speed = undefined;
        }

        // field: max_linear_speed, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.max_linear_speed = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.max_linear_speed = undefined;
        }

        // field: body_capacity, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.body_capacity = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.body_capacity = undefined;
        }

        // field: shape_capacity, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.shape_capacity = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.shape_capacity = undefined;
        }

        // field: contact_capacity, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.contact_capacity = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.contact_capacity = undefined;
        }

    }

    return _inst;
}

/**
 * @func __Box2DBodyDef_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.Box2DBodyDef} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __Box2DBodyDef_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: type, type: optional<Int32>
        if (is_undefined(self.type))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.type)) show_error($"{_where} :: self.type expected number", true);
            buffer_write(_buffer, buffer_s32, self.type);
        }

        // field: x, type: optional<Float64>
        if (is_undefined(self.x))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.x)) show_error($"{_where} :: self.x expected number", true);
            buffer_write(_buffer, buffer_f64, self.x);
        }

        // field: y, type: optional<Float64>
        if (is_undefined(self.y))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.y)) show_error($"{_where} :: self.y expected number", true);
            buffer_write(_buffer, buffer_f64, self.y);
        }

        // field: angle, type: optional<Float64>
        if (is_undefined(self.angle))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.angle)) show_error($"{_where} :: self.angle expected number", true);
            buffer_write(_buffer, buffer_f64, self.angle);
        }

        // field: velocity_x, type: optional<Float64>
        if (is_undefined(self.velocity_x))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.velocity_x)) show_error($"{_where} :: self.velocity_x expected number", true);
            buffer_write(_buffer, buffer_f64, self.velocity_x);
        }

        // field: velocity_y, type: optional<Float64>
        if (is_undefined(self.velocity_y))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.velocity_y)) show_error($"{_where} :: self.velocity_y expected number", true);
            buffer_write(_buffer, buffer_f64, self.velocity_y);
        }

        // field: angular_velocity, type: optional<Float64>
        if (is_undefined(self.angular_velocity))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.angular_velocity)) show_error($"{_where} :: self.angular_velocity expected number", true);
            buffer_write(_buffer, buffer_f64, self.angular_velocity);
        }

        // field: linear_damping, type: optional<Float64>
        if (is_undefined(self.linear_damping))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.linear_damping)) show_error($"{_where} :: self.linear_damping expected number", true);
            buffer_write(_buffer, buffer_f64, self.linear_damping);
        }

        // field: angular_damping, type: optional<Float64>
        if (is_undefined(self.angular_damping))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.angular_damping)) show_error($"{_where} :: self.angular_damping expected number", true);
            buffer_write(_buffer, buffer_f64, self.angular_damping);
        }

        // field: gravity_scale, type: optional<Float64>
        if (is_undefined(self.gravity_scale))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.gravity_scale)) show_error($"{_where} :: self.gravity_scale expected number", true);
            buffer_write(_buffer, buffer_f64, self.gravity_scale);
        }

        // field: sleep_threshold, type: optional<Float64>
        if (is_undefined(self.sleep_threshold))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.sleep_threshold)) show_error($"{_where} :: self.sleep_threshold expected number", true);
            buffer_write(_buffer, buffer_f64, self.sleep_threshold);
        }

        // field: allow_sleep, type: optional<Bool>
        if (is_undefined(self.allow_sleep))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.allow_sleep)) show_error($"{_where} :: self.allow_sleep expected bool", true);
            buffer_write(_buffer, buffer_bool, self.allow_sleep);
        }

        // field: awake, type: optional<Bool>
        if (is_undefined(self.awake))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.awake)) show_error($"{_where} :: self.awake expected bool", true);
            buffer_write(_buffer, buffer_bool, self.awake);
        }

        // field: enabled, type: optional<Bool>
        if (is_undefined(self.enabled))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.enabled)) show_error($"{_where} :: self.enabled expected bool", true);
            buffer_write(_buffer, buffer_bool, self.enabled);
        }

        // field: bullet, type: optional<Bool>
        if (is_undefined(self.bullet))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.bullet)) show_error($"{_where} :: self.bullet expected bool", true);
            buffer_write(_buffer, buffer_bool, self.bullet);
        }

        // field: lock_x, type: optional<Bool>
        if (is_undefined(self.lock_x))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.lock_x)) show_error($"{_where} :: self.lock_x expected bool", true);
            buffer_write(_buffer, buffer_bool, self.lock_x);
        }

        // field: lock_y, type: optional<Bool>
        if (is_undefined(self.lock_y))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.lock_y)) show_error($"{_where} :: self.lock_y expected bool", true);
            buffer_write(_buffer, buffer_bool, self.lock_y);
        }

        // field: lock_angle, type: optional<Bool>
        if (is_undefined(self.lock_angle))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.lock_angle)) show_error($"{_where} :: self.lock_angle expected bool", true);
            buffer_write(_buffer, buffer_bool, self.lock_angle);
        }

        // field: allow_fast_rotation, type: optional<Bool>
        if (is_undefined(self.allow_fast_rotation))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.allow_fast_rotation)) show_error($"{_where} :: self.allow_fast_rotation expected bool", true);
            buffer_write(_buffer, buffer_bool, self.allow_fast_rotation);
        }

        // field: contact_recycling, type: optional<Bool>
        if (is_undefined(self.contact_recycling))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.contact_recycling)) show_error($"{_where} :: self.contact_recycling expected bool", true);
            buffer_write(_buffer, buffer_bool, self.contact_recycling);
        }

        // field: user, type: optional<Int32>
        if (is_undefined(self.user))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.user)) show_error($"{_where} :: self.user expected number", true);
            buffer_write(_buffer, buffer_s32, self.user);
        }

        // field: name, type: optional<String>
        if (is_undefined(self.name))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_string(self.name)) show_error($"{_where} :: self.name expected string", true);
            buffer_write(_buffer, buffer_u32, string_byte_length(self.name));
            buffer_write(_buffer, buffer_string, self.name);
        }

    }
}

/**
 * @func __Box2DBodyDef_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.Box2DBodyDef}
 * @ignore
 */
function __Box2DBodyDef_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new Box2DBodyDef();
    with (_inst)
    {
        // field: type, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.type = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.type = undefined;
        }

        // field: x, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.x = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.x = undefined;
        }

        // field: y, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.y = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.y = undefined;
        }

        // field: angle, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.angle = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.angle = undefined;
        }

        // field: velocity_x, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.velocity_x = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.velocity_x = undefined;
        }

        // field: velocity_y, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.velocity_y = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.velocity_y = undefined;
        }

        // field: angular_velocity, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.angular_velocity = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.angular_velocity = undefined;
        }

        // field: linear_damping, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.linear_damping = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.linear_damping = undefined;
        }

        // field: angular_damping, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.angular_damping = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.angular_damping = undefined;
        }

        // field: gravity_scale, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.gravity_scale = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.gravity_scale = undefined;
        }

        // field: sleep_threshold, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.sleep_threshold = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.sleep_threshold = undefined;
        }

        // field: allow_sleep, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.allow_sleep = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.allow_sleep = undefined;
        }

        // field: awake, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.awake = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.awake = undefined;
        }

        // field: enabled, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.enabled = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.enabled = undefined;
        }

        // field: bullet, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.bullet = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.bullet = undefined;
        }

        // field: lock_x, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.lock_x = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.lock_x = undefined;
        }

        // field: lock_y, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.lock_y = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.lock_y = undefined;
        }

        // field: lock_angle, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.lock_angle = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.lock_angle = undefined;
        }

        // field: allow_fast_rotation, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.allow_fast_rotation = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.allow_fast_rotation = undefined;
        }

        // field: contact_recycling, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.contact_recycling = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.contact_recycling = undefined;
        }

        // field: user, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.user = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.user = undefined;
        }

        // field: name, type: optional<String>
        if (buffer_read(_buffer, buffer_bool))
        {
            buffer_read(_buffer, buffer_u32);
            self.name = buffer_read(_buffer, buffer_string);
        }
        else
        {
            self.name = undefined;
        }

    }

    return _inst;
}

/**
 * @func __Box2DShapeDef_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.Box2DShapeDef} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __Box2DShapeDef_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: density, type: optional<Float64>
        if (is_undefined(self.density))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.density)) show_error($"{_where} :: self.density expected number", true);
            buffer_write(_buffer, buffer_f64, self.density);
        }

        // field: friction, type: optional<Float64>
        if (is_undefined(self.friction))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.friction)) show_error($"{_where} :: self.friction expected number", true);
            buffer_write(_buffer, buffer_f64, self.friction);
        }

        // field: restitution, type: optional<Float64>
        if (is_undefined(self.restitution))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.restitution)) show_error($"{_where} :: self.restitution expected number", true);
            buffer_write(_buffer, buffer_f64, self.restitution);
        }

        // field: rolling_resistance, type: optional<Float64>
        if (is_undefined(self.rolling_resistance))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.rolling_resistance)) show_error($"{_where} :: self.rolling_resistance expected number", true);
            buffer_write(_buffer, buffer_f64, self.rolling_resistance);
        }

        // field: tangent_speed, type: optional<Float64>
        if (is_undefined(self.tangent_speed))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.tangent_speed)) show_error($"{_where} :: self.tangent_speed expected number", true);
            buffer_write(_buffer, buffer_f64, self.tangent_speed);
        }

        // field: material, type: optional<Float64>
        if (is_undefined(self.material))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.material)) show_error($"{_where} :: self.material expected number", true);
            buffer_write(_buffer, buffer_f64, self.material);
        }

        // field: color, type: optional<Float64>
        if (is_undefined(self.color))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.color)) show_error($"{_where} :: self.color expected number", true);
            buffer_write(_buffer, buffer_f64, self.color);
        }

        // field: category, type: optional<Float64>
        if (is_undefined(self.category))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.category)) show_error($"{_where} :: self.category expected number", true);
            buffer_write(_buffer, buffer_f64, self.category);
        }

        // field: mask, type: optional<Float64>
        if (is_undefined(self.mask))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.mask)) show_error($"{_where} :: self.mask expected number", true);
            buffer_write(_buffer, buffer_f64, self.mask);
        }

        // field: group, type: optional<Int32>
        if (is_undefined(self.group))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.group)) show_error($"{_where} :: self.group expected number", true);
            buffer_write(_buffer, buffer_s32, self.group);
        }

        // field: sensor, type: optional<Bool>
        if (is_undefined(self.sensor))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.sensor)) show_error($"{_where} :: self.sensor expected bool", true);
            buffer_write(_buffer, buffer_bool, self.sensor);
        }

        // field: sensor_events, type: optional<Bool>
        if (is_undefined(self.sensor_events))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.sensor_events)) show_error($"{_where} :: self.sensor_events expected bool", true);
            buffer_write(_buffer, buffer_bool, self.sensor_events);
        }

        // field: contact_events, type: optional<Bool>
        if (is_undefined(self.contact_events))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.contact_events)) show_error($"{_where} :: self.contact_events expected bool", true);
            buffer_write(_buffer, buffer_bool, self.contact_events);
        }

        // field: hit_events, type: optional<Bool>
        if (is_undefined(self.hit_events))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.hit_events)) show_error($"{_where} :: self.hit_events expected bool", true);
            buffer_write(_buffer, buffer_bool, self.hit_events);
        }

        // field: contact_creation, type: optional<Bool>
        if (is_undefined(self.contact_creation))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.contact_creation)) show_error($"{_where} :: self.contact_creation expected bool", true);
            buffer_write(_buffer, buffer_bool, self.contact_creation);
        }

        // field: update_mass, type: optional<Bool>
        if (is_undefined(self.update_mass))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.update_mass)) show_error($"{_where} :: self.update_mass expected bool", true);
            buffer_write(_buffer, buffer_bool, self.update_mass);
        }

        // field: user, type: optional<Int32>
        if (is_undefined(self.user))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.user)) show_error($"{_where} :: self.user expected number", true);
            buffer_write(_buffer, buffer_s32, self.user);
        }

    }
}

/**
 * @func __Box2DShapeDef_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.Box2DShapeDef}
 * @ignore
 */
function __Box2DShapeDef_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new Box2DShapeDef();
    with (_inst)
    {
        // field: density, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.density = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.density = undefined;
        }

        // field: friction, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.friction = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.friction = undefined;
        }

        // field: restitution, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.restitution = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.restitution = undefined;
        }

        // field: rolling_resistance, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.rolling_resistance = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.rolling_resistance = undefined;
        }

        // field: tangent_speed, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.tangent_speed = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.tangent_speed = undefined;
        }

        // field: material, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.material = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.material = undefined;
        }

        // field: color, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.color = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.color = undefined;
        }

        // field: category, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.category = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.category = undefined;
        }

        // field: mask, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.mask = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.mask = undefined;
        }

        // field: group, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.group = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.group = undefined;
        }

        // field: sensor, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.sensor = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.sensor = undefined;
        }

        // field: sensor_events, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.sensor_events = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.sensor_events = undefined;
        }

        // field: contact_events, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.contact_events = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.contact_events = undefined;
        }

        // field: hit_events, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.hit_events = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.hit_events = undefined;
        }

        // field: contact_creation, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.contact_creation = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.contact_creation = undefined;
        }

        // field: update_mass, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.update_mass = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.update_mass = undefined;
        }

        // field: user, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.user = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.user = undefined;
        }

    }

    return _inst;
}

/**
 * @func __Box2DJointDef_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.Box2DJointDef} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __Box2DJointDef_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: type, type: optional<Int32>
        if (is_undefined(self.type))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.type)) show_error($"{_where} :: self.type expected number", true);
            buffer_write(_buffer, buffer_s32, self.type);
        }

        // field: body_a, type: optional<Float64>
        if (is_undefined(self.body_a))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.body_a)) show_error($"{_where} :: self.body_a expected number", true);
            buffer_write(_buffer, buffer_f64, self.body_a);
        }

        // field: body_b, type: optional<Float64>
        if (is_undefined(self.body_b))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.body_b)) show_error($"{_where} :: self.body_b expected number", true);
            buffer_write(_buffer, buffer_f64, self.body_b);
        }

        // field: x, type: optional<Float64>
        if (is_undefined(self.x))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.x)) show_error($"{_where} :: self.x expected number", true);
            buffer_write(_buffer, buffer_f64, self.x);
        }

        // field: y, type: optional<Float64>
        if (is_undefined(self.y))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.y)) show_error($"{_where} :: self.y expected number", true);
            buffer_write(_buffer, buffer_f64, self.y);
        }

        // field: x2, type: optional<Float64>
        if (is_undefined(self.x2))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.x2)) show_error($"{_where} :: self.x2 expected number", true);
            buffer_write(_buffer, buffer_f64, self.x2);
        }

        // field: y2, type: optional<Float64>
        if (is_undefined(self.y2))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.y2)) show_error($"{_where} :: self.y2 expected number", true);
            buffer_write(_buffer, buffer_f64, self.y2);
        }

        // field: axis, type: optional<Float64>
        if (is_undefined(self.axis))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.axis)) show_error($"{_where} :: self.axis expected number", true);
            buffer_write(_buffer, buffer_f64, self.axis);
        }

        // field: local_ax, type: optional<Float64>
        if (is_undefined(self.local_ax))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.local_ax)) show_error($"{_where} :: self.local_ax expected number", true);
            buffer_write(_buffer, buffer_f64, self.local_ax);
        }

        // field: local_ay, type: optional<Float64>
        if (is_undefined(self.local_ay))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.local_ay)) show_error($"{_where} :: self.local_ay expected number", true);
            buffer_write(_buffer, buffer_f64, self.local_ay);
        }

        // field: local_a_angle, type: optional<Float64>
        if (is_undefined(self.local_a_angle))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.local_a_angle)) show_error($"{_where} :: self.local_a_angle expected number", true);
            buffer_write(_buffer, buffer_f64, self.local_a_angle);
        }

        // field: local_bx, type: optional<Float64>
        if (is_undefined(self.local_bx))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.local_bx)) show_error($"{_where} :: self.local_bx expected number", true);
            buffer_write(_buffer, buffer_f64, self.local_bx);
        }

        // field: local_by, type: optional<Float64>
        if (is_undefined(self.local_by))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.local_by)) show_error($"{_where} :: self.local_by expected number", true);
            buffer_write(_buffer, buffer_f64, self.local_by);
        }

        // field: local_b_angle, type: optional<Float64>
        if (is_undefined(self.local_b_angle))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.local_b_angle)) show_error($"{_where} :: self.local_b_angle expected number", true);
            buffer_write(_buffer, buffer_f64, self.local_b_angle);
        }

        // field: collide_connected, type: optional<Bool>
        if (is_undefined(self.collide_connected))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.collide_connected)) show_error($"{_where} :: self.collide_connected expected bool", true);
            buffer_write(_buffer, buffer_bool, self.collide_connected);
        }

        // field: force_threshold, type: optional<Float64>
        if (is_undefined(self.force_threshold))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.force_threshold)) show_error($"{_where} :: self.force_threshold expected number", true);
            buffer_write(_buffer, buffer_f64, self.force_threshold);
        }

        // field: torque_threshold, type: optional<Float64>
        if (is_undefined(self.torque_threshold))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.torque_threshold)) show_error($"{_where} :: self.torque_threshold expected number", true);
            buffer_write(_buffer, buffer_f64, self.torque_threshold);
        }

        // field: enable_spring, type: optional<Bool>
        if (is_undefined(self.enable_spring))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.enable_spring)) show_error($"{_where} :: self.enable_spring expected bool", true);
            buffer_write(_buffer, buffer_bool, self.enable_spring);
        }

        // field: spring_hertz, type: optional<Float64>
        if (is_undefined(self.spring_hertz))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.spring_hertz)) show_error($"{_where} :: self.spring_hertz expected number", true);
            buffer_write(_buffer, buffer_f64, self.spring_hertz);
        }

        // field: spring_damping, type: optional<Float64>
        if (is_undefined(self.spring_damping))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.spring_damping)) show_error($"{_where} :: self.spring_damping expected number", true);
            buffer_write(_buffer, buffer_f64, self.spring_damping);
        }

        // field: enable_limit, type: optional<Bool>
        if (is_undefined(self.enable_limit))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.enable_limit)) show_error($"{_where} :: self.enable_limit expected bool", true);
            buffer_write(_buffer, buffer_bool, self.enable_limit);
        }

        // field: lower_limit, type: optional<Float64>
        if (is_undefined(self.lower_limit))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.lower_limit)) show_error($"{_where} :: self.lower_limit expected number", true);
            buffer_write(_buffer, buffer_f64, self.lower_limit);
        }

        // field: upper_limit, type: optional<Float64>
        if (is_undefined(self.upper_limit))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.upper_limit)) show_error($"{_where} :: self.upper_limit expected number", true);
            buffer_write(_buffer, buffer_f64, self.upper_limit);
        }

        // field: enable_motor, type: optional<Bool>
        if (is_undefined(self.enable_motor))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.enable_motor)) show_error($"{_where} :: self.enable_motor expected bool", true);
            buffer_write(_buffer, buffer_bool, self.enable_motor);
        }

        // field: motor_speed, type: optional<Float64>
        if (is_undefined(self.motor_speed))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.motor_speed)) show_error($"{_where} :: self.motor_speed expected number", true);
            buffer_write(_buffer, buffer_f64, self.motor_speed);
        }

        // field: max_motor_force, type: optional<Float64>
        if (is_undefined(self.max_motor_force))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.max_motor_force)) show_error($"{_where} :: self.max_motor_force expected number", true);
            buffer_write(_buffer, buffer_f64, self.max_motor_force);
        }

        // field: max_motor_torque, type: optional<Float64>
        if (is_undefined(self.max_motor_torque))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.max_motor_torque)) show_error($"{_where} :: self.max_motor_torque expected number", true);
            buffer_write(_buffer, buffer_f64, self.max_motor_torque);
        }

        // field: length, type: optional<Float64>
        if (is_undefined(self.length))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.length)) show_error($"{_where} :: self.length expected number", true);
            buffer_write(_buffer, buffer_f64, self.length);
        }

        // field: min_spring_force, type: optional<Float64>
        if (is_undefined(self.min_spring_force))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.min_spring_force)) show_error($"{_where} :: self.min_spring_force expected number", true);
            buffer_write(_buffer, buffer_f64, self.min_spring_force);
        }

        // field: max_spring_force, type: optional<Float64>
        if (is_undefined(self.max_spring_force))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.max_spring_force)) show_error($"{_where} :: self.max_spring_force expected number", true);
            buffer_write(_buffer, buffer_f64, self.max_spring_force);
        }

        // field: target, type: optional<Float64>
        if (is_undefined(self.target))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.target)) show_error($"{_where} :: self.target expected number", true);
            buffer_write(_buffer, buffer_f64, self.target);
        }

        // field: velocity_x, type: optional<Float64>
        if (is_undefined(self.velocity_x))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.velocity_x)) show_error($"{_where} :: self.velocity_x expected number", true);
            buffer_write(_buffer, buffer_f64, self.velocity_x);
        }

        // field: velocity_y, type: optional<Float64>
        if (is_undefined(self.velocity_y))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.velocity_y)) show_error($"{_where} :: self.velocity_y expected number", true);
            buffer_write(_buffer, buffer_f64, self.velocity_y);
        }

        // field: angular_velocity, type: optional<Float64>
        if (is_undefined(self.angular_velocity))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.angular_velocity)) show_error($"{_where} :: self.angular_velocity expected number", true);
            buffer_write(_buffer, buffer_f64, self.angular_velocity);
        }

        // field: max_force_x, type: optional<Float64>
        if (is_undefined(self.max_force_x))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.max_force_x)) show_error($"{_where} :: self.max_force_x expected number", true);
            buffer_write(_buffer, buffer_f64, self.max_force_x);
        }

        // field: max_force_y, type: optional<Float64>
        if (is_undefined(self.max_force_y))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.max_force_y)) show_error($"{_where} :: self.max_force_y expected number", true);
            buffer_write(_buffer, buffer_f64, self.max_force_y);
        }

        // field: max_torque, type: optional<Float64>
        if (is_undefined(self.max_torque))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.max_torque)) show_error($"{_where} :: self.max_torque expected number", true);
            buffer_write(_buffer, buffer_f64, self.max_torque);
        }

        // field: linear_hertz, type: optional<Float64>
        if (is_undefined(self.linear_hertz))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.linear_hertz)) show_error($"{_where} :: self.linear_hertz expected number", true);
            buffer_write(_buffer, buffer_f64, self.linear_hertz);
        }

        // field: linear_damping, type: optional<Float64>
        if (is_undefined(self.linear_damping))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.linear_damping)) show_error($"{_where} :: self.linear_damping expected number", true);
            buffer_write(_buffer, buffer_f64, self.linear_damping);
        }

        // field: angular_hertz, type: optional<Float64>
        if (is_undefined(self.angular_hertz))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.angular_hertz)) show_error($"{_where} :: self.angular_hertz expected number", true);
            buffer_write(_buffer, buffer_f64, self.angular_hertz);
        }

        // field: angular_damping, type: optional<Float64>
        if (is_undefined(self.angular_damping))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.angular_damping)) show_error($"{_where} :: self.angular_damping expected number", true);
            buffer_write(_buffer, buffer_f64, self.angular_damping);
        }

        // field: max_spring_torque, type: optional<Float64>
        if (is_undefined(self.max_spring_torque))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.max_spring_torque)) show_error($"{_where} :: self.max_spring_torque expected number", true);
            buffer_write(_buffer, buffer_f64, self.max_spring_torque);
        }

        // field: normal_x, type: optional<Float64>
        if (is_undefined(self.normal_x))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.normal_x)) show_error($"{_where} :: self.normal_x expected number", true);
            buffer_write(_buffer, buffer_f64, self.normal_x);
        }

        // field: normal_y, type: optional<Float64>
        if (is_undefined(self.normal_y))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.normal_y)) show_error($"{_where} :: self.normal_y expected number", true);
            buffer_write(_buffer, buffer_f64, self.normal_y);
        }

        // field: max_tension, type: optional<Float64>
        if (is_undefined(self.max_tension))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.max_tension)) show_error($"{_where} :: self.max_tension expected number", true);
            buffer_write(_buffer, buffer_f64, self.max_tension);
        }

        // field: max_compression, type: optional<Float64>
        if (is_undefined(self.max_compression))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.max_compression)) show_error($"{_where} :: self.max_compression expected number", true);
            buffer_write(_buffer, buffer_f64, self.max_compression);
        }

        // field: impulse, type: optional<Float64>
        if (is_undefined(self.impulse))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.impulse)) show_error($"{_where} :: self.impulse expected number", true);
            buffer_write(_buffer, buffer_f64, self.impulse);
        }

        // field: pogo_speed, type: optional<Float64>
        if (is_undefined(self.pogo_speed))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.pogo_speed)) show_error($"{_where} :: self.pogo_speed expected number", true);
            buffer_write(_buffer, buffer_f64, self.pogo_speed);
        }

        // field: user, type: optional<Int32>
        if (is_undefined(self.user))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.user)) show_error($"{_where} :: self.user expected number", true);
            buffer_write(_buffer, buffer_s32, self.user);
        }

    }
}

/**
 * @func __Box2DJointDef_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.Box2DJointDef}
 * @ignore
 */
function __Box2DJointDef_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new Box2DJointDef();
    with (_inst)
    {
        // field: type, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.type = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.type = undefined;
        }

        // field: body_a, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.body_a = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.body_a = undefined;
        }

        // field: body_b, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.body_b = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.body_b = undefined;
        }

        // field: x, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.x = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.x = undefined;
        }

        // field: y, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.y = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.y = undefined;
        }

        // field: x2, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.x2 = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.x2 = undefined;
        }

        // field: y2, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.y2 = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.y2 = undefined;
        }

        // field: axis, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.axis = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.axis = undefined;
        }

        // field: local_ax, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.local_ax = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.local_ax = undefined;
        }

        // field: local_ay, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.local_ay = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.local_ay = undefined;
        }

        // field: local_a_angle, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.local_a_angle = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.local_a_angle = undefined;
        }

        // field: local_bx, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.local_bx = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.local_bx = undefined;
        }

        // field: local_by, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.local_by = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.local_by = undefined;
        }

        // field: local_b_angle, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.local_b_angle = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.local_b_angle = undefined;
        }

        // field: collide_connected, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.collide_connected = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.collide_connected = undefined;
        }

        // field: force_threshold, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.force_threshold = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.force_threshold = undefined;
        }

        // field: torque_threshold, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.torque_threshold = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.torque_threshold = undefined;
        }

        // field: enable_spring, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.enable_spring = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.enable_spring = undefined;
        }

        // field: spring_hertz, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.spring_hertz = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.spring_hertz = undefined;
        }

        // field: spring_damping, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.spring_damping = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.spring_damping = undefined;
        }

        // field: enable_limit, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.enable_limit = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.enable_limit = undefined;
        }

        // field: lower_limit, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.lower_limit = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.lower_limit = undefined;
        }

        // field: upper_limit, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.upper_limit = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.upper_limit = undefined;
        }

        // field: enable_motor, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.enable_motor = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.enable_motor = undefined;
        }

        // field: motor_speed, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.motor_speed = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.motor_speed = undefined;
        }

        // field: max_motor_force, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.max_motor_force = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.max_motor_force = undefined;
        }

        // field: max_motor_torque, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.max_motor_torque = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.max_motor_torque = undefined;
        }

        // field: length, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.length = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.length = undefined;
        }

        // field: min_spring_force, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.min_spring_force = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.min_spring_force = undefined;
        }

        // field: max_spring_force, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.max_spring_force = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.max_spring_force = undefined;
        }

        // field: target, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.target = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.target = undefined;
        }

        // field: velocity_x, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.velocity_x = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.velocity_x = undefined;
        }

        // field: velocity_y, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.velocity_y = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.velocity_y = undefined;
        }

        // field: angular_velocity, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.angular_velocity = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.angular_velocity = undefined;
        }

        // field: max_force_x, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.max_force_x = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.max_force_x = undefined;
        }

        // field: max_force_y, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.max_force_y = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.max_force_y = undefined;
        }

        // field: max_torque, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.max_torque = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.max_torque = undefined;
        }

        // field: linear_hertz, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.linear_hertz = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.linear_hertz = undefined;
        }

        // field: linear_damping, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.linear_damping = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.linear_damping = undefined;
        }

        // field: angular_hertz, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.angular_hertz = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.angular_hertz = undefined;
        }

        // field: angular_damping, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.angular_damping = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.angular_damping = undefined;
        }

        // field: max_spring_torque, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.max_spring_torque = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.max_spring_torque = undefined;
        }

        // field: normal_x, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.normal_x = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.normal_x = undefined;
        }

        // field: normal_y, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.normal_y = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.normal_y = undefined;
        }

        // field: max_tension, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.max_tension = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.max_tension = undefined;
        }

        // field: max_compression, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.max_compression = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.max_compression = undefined;
        }

        // field: impulse, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.impulse = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.impulse = undefined;
        }

        // field: pogo_speed, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.pogo_speed = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.pogo_speed = undefined;
        }

        // field: user, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.user = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.user = undefined;
        }

    }

    return _inst;
}

/**
 * @func __Box2DCharacterDef_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.Box2DCharacterDef} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __Box2DCharacterDef_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: x, type: optional<Float64>
        if (is_undefined(self.x))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.x)) show_error($"{_where} :: self.x expected number", true);
            buffer_write(_buffer, buffer_f64, self.x);
        }

        // field: y, type: optional<Float64>
        if (is_undefined(self.y))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.y)) show_error($"{_where} :: self.y expected number", true);
            buffer_write(_buffer, buffer_f64, self.y);
        }

        // field: radius, type: optional<Float64>
        if (is_undefined(self.radius))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.radius)) show_error($"{_where} :: self.radius expected number", true);
            buffer_write(_buffer, buffer_f64, self.radius);
        }

        // field: height, type: optional<Float64>
        if (is_undefined(self.height))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.height)) show_error($"{_where} :: self.height expected number", true);
            buffer_write(_buffer, buffer_f64, self.height);
        }

        // field: max_speed, type: optional<Float64>
        if (is_undefined(self.max_speed))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.max_speed)) show_error($"{_where} :: self.max_speed expected number", true);
            buffer_write(_buffer, buffer_f64, self.max_speed);
        }

        // field: jump_speed, type: optional<Float64>
        if (is_undefined(self.jump_speed))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.jump_speed)) show_error($"{_where} :: self.jump_speed expected number", true);
            buffer_write(_buffer, buffer_f64, self.jump_speed);
        }

        // field: accelerate, type: optional<Float64>
        if (is_undefined(self.accelerate))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.accelerate)) show_error($"{_where} :: self.accelerate expected number", true);
            buffer_write(_buffer, buffer_f64, self.accelerate);
        }

        // field: friction, type: optional<Float64>
        if (is_undefined(self.friction))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.friction)) show_error($"{_where} :: self.friction expected number", true);
            buffer_write(_buffer, buffer_f64, self.friction);
        }

        // field: stop_speed, type: optional<Float64>
        if (is_undefined(self.stop_speed))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.stop_speed)) show_error($"{_where} :: self.stop_speed expected number", true);
            buffer_write(_buffer, buffer_f64, self.stop_speed);
        }

        // field: air_steer, type: optional<Float64>
        if (is_undefined(self.air_steer))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.air_steer)) show_error($"{_where} :: self.air_steer expected number", true);
            buffer_write(_buffer, buffer_f64, self.air_steer);
        }

        // field: gravity, type: optional<Float64>
        if (is_undefined(self.gravity))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.gravity)) show_error($"{_where} :: self.gravity expected number", true);
            buffer_write(_buffer, buffer_f64, self.gravity);
        }

        // field: max_fall_speed, type: optional<Float64>
        if (is_undefined(self.max_fall_speed))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.max_fall_speed)) show_error($"{_where} :: self.max_fall_speed expected number", true);
            buffer_write(_buffer, buffer_f64, self.max_fall_speed);
        }

        // field: step_height, type: optional<Float64>
        if (is_undefined(self.step_height))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.step_height)) show_error($"{_where} :: self.step_height expected number", true);
            buffer_write(_buffer, buffer_f64, self.step_height);
        }

        // field: max_slope, type: optional<Float64>
        if (is_undefined(self.max_slope))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.max_slope)) show_error($"{_where} :: self.max_slope expected number", true);
            buffer_write(_buffer, buffer_f64, self.max_slope);
        }

        // field: push, type: optional<Bool>
        if (is_undefined(self.push))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.push)) show_error($"{_where} :: self.push expected bool", true);
            buffer_write(_buffer, buffer_bool, self.push);
        }

        // field: push_force, type: optional<Float64>
        if (is_undefined(self.push_force))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.push_force)) show_error($"{_where} :: self.push_force expected number", true);
            buffer_write(_buffer, buffer_f64, self.push_force);
        }

        // field: coyote_time, type: optional<Float64>
        if (is_undefined(self.coyote_time))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.coyote_time)) show_error($"{_where} :: self.coyote_time expected number", true);
            buffer_write(_buffer, buffer_f64, self.coyote_time);
        }

        // field: jump_buffer, type: optional<Float64>
        if (is_undefined(self.jump_buffer))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.jump_buffer)) show_error($"{_where} :: self.jump_buffer expected number", true);
            buffer_write(_buffer, buffer_f64, self.jump_buffer);
        }

        // field: category, type: optional<Float64>
        if (is_undefined(self.category))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.category)) show_error($"{_where} :: self.category expected number", true);
            buffer_write(_buffer, buffer_f64, self.category);
        }

        // field: mask, type: optional<Float64>
        if (is_undefined(self.mask))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.mask)) show_error($"{_where} :: self.mask expected number", true);
            buffer_write(_buffer, buffer_f64, self.mask);
        }

    }
}

/**
 * @func __Box2DCharacterDef_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.Box2DCharacterDef}
 * @ignore
 */
function __Box2DCharacterDef_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new Box2DCharacterDef();
    with (_inst)
    {
        // field: x, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.x = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.x = undefined;
        }

        // field: y, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.y = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.y = undefined;
        }

        // field: radius, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.radius = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.radius = undefined;
        }

        // field: height, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.height = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.height = undefined;
        }

        // field: max_speed, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.max_speed = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.max_speed = undefined;
        }

        // field: jump_speed, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.jump_speed = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.jump_speed = undefined;
        }

        // field: accelerate, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.accelerate = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.accelerate = undefined;
        }

        // field: friction, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.friction = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.friction = undefined;
        }

        // field: stop_speed, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.stop_speed = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.stop_speed = undefined;
        }

        // field: air_steer, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.air_steer = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.air_steer = undefined;
        }

        // field: gravity, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.gravity = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.gravity = undefined;
        }

        // field: max_fall_speed, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.max_fall_speed = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.max_fall_speed = undefined;
        }

        // field: step_height, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.step_height = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.step_height = undefined;
        }

        // field: max_slope, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.max_slope = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.max_slope = undefined;
        }

        // field: push, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.push = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.push = undefined;
        }

        // field: push_force, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.push_force = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.push_force = undefined;
        }

        // field: coyote_time, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.coyote_time = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.coyote_time = undefined;
        }

        // field: jump_buffer, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.jump_buffer = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.jump_buffer = undefined;
        }

        // field: category, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.category = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.category = undefined;
        }

        // field: mask, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.mask = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.mask = undefined;
        }

    }

    return _inst;
}

/**
 * @func __Box2DHit_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.Box2DHit} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __Box2DHit_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: hit, type: Bool
        if (!is_bool(self.hit)) show_error($"{_where} :: self.hit expected bool", true);
        buffer_write(_buffer, buffer_bool, self.hit);

        // field: shape, type: Float64
        if (!is_numeric(self.shape)) show_error($"{_where} :: self.shape expected number", true);
        buffer_write(_buffer, buffer_f64, self.shape);

        // field: body, type: Float64
        if (!is_numeric(self.body)) show_error($"{_where} :: self.body expected number", true);
        buffer_write(_buffer, buffer_f64, self.body);

        // field: user, type: Int32
        if (!is_numeric(self.user)) show_error($"{_where} :: self.user expected number", true);
        buffer_write(_buffer, buffer_s32, self.user);

        // field: x, type: Float64
        if (!is_numeric(self.x)) show_error($"{_where} :: self.x expected number", true);
        buffer_write(_buffer, buffer_f64, self.x);

        // field: y, type: Float64
        if (!is_numeric(self.y)) show_error($"{_where} :: self.y expected number", true);
        buffer_write(_buffer, buffer_f64, self.y);

        // field: normal_x, type: Float64
        if (!is_numeric(self.normal_x)) show_error($"{_where} :: self.normal_x expected number", true);
        buffer_write(_buffer, buffer_f64, self.normal_x);

        // field: normal_y, type: Float64
        if (!is_numeric(self.normal_y)) show_error($"{_where} :: self.normal_y expected number", true);
        buffer_write(_buffer, buffer_f64, self.normal_y);

        // field: fraction, type: Float64
        if (!is_numeric(self.fraction)) show_error($"{_where} :: self.fraction expected number", true);
        buffer_write(_buffer, buffer_f64, self.fraction);

    }
}

/**
 * @func __Box2DHit_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.Box2DHit}
 * @ignore
 */
function __Box2DHit_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new Box2DHit();
    with (_inst)
    {
        // field: hit, type: Bool
        self.hit = bool(buffer_read(_buffer, buffer_bool));

        // field: shape, type: Float64
        self.shape = buffer_read(_buffer, buffer_f64);

        // field: body, type: Float64
        self.body = buffer_read(_buffer, buffer_f64);

        // field: user, type: Int32
        self.user = buffer_read(_buffer, buffer_s32);

        // field: x, type: Float64
        self.x = buffer_read(_buffer, buffer_f64);

        // field: y, type: Float64
        self.y = buffer_read(_buffer, buffer_f64);

        // field: normal_x, type: Float64
        self.normal_x = buffer_read(_buffer, buffer_f64);

        // field: normal_y, type: Float64
        self.normal_y = buffer_read(_buffer, buffer_f64);

        // field: fraction, type: Float64
        self.fraction = buffer_read(_buffer, buffer_f64);

    }

    return _inst;
}

/**
 * @func __Box2DVec2_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.Box2DVec2} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __Box2DVec2_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: x, type: Float64
        if (!is_numeric(self.x)) show_error($"{_where} :: self.x expected number", true);
        buffer_write(_buffer, buffer_f64, self.x);

        // field: y, type: Float64
        if (!is_numeric(self.y)) show_error($"{_where} :: self.y expected number", true);
        buffer_write(_buffer, buffer_f64, self.y);

    }
}

/**
 * @func __Box2DVec2_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.Box2DVec2}
 * @ignore
 */
function __Box2DVec2_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new Box2DVec2();
    with (_inst)
    {
        // field: x, type: Float64
        self.x = buffer_read(_buffer, buffer_f64);

        // field: y, type: Float64
        self.y = buffer_read(_buffer, buffer_f64);

    }

    return _inst;
}

/**
 * @func __Box2DRect_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.Box2DRect} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __Box2DRect_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: x1, type: Float64
        if (!is_numeric(self.x1)) show_error($"{_where} :: self.x1 expected number", true);
        buffer_write(_buffer, buffer_f64, self.x1);

        // field: y1, type: Float64
        if (!is_numeric(self.y1)) show_error($"{_where} :: self.y1 expected number", true);
        buffer_write(_buffer, buffer_f64, self.y1);

        // field: x2, type: Float64
        if (!is_numeric(self.x2)) show_error($"{_where} :: self.x2 expected number", true);
        buffer_write(_buffer, buffer_f64, self.x2);

        // field: y2, type: Float64
        if (!is_numeric(self.y2)) show_error($"{_where} :: self.y2 expected number", true);
        buffer_write(_buffer, buffer_f64, self.y2);

    }
}

/**
 * @func __Box2DRect_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.Box2DRect}
 * @ignore
 */
function __Box2DRect_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new Box2DRect();
    with (_inst)
    {
        // field: x1, type: Float64
        self.x1 = buffer_read(_buffer, buffer_f64);

        // field: y1, type: Float64
        self.y1 = buffer_read(_buffer, buffer_f64);

        // field: x2, type: Float64
        self.x2 = buffer_read(_buffer, buffer_f64);

        // field: y2, type: Float64
        self.y2 = buffer_read(_buffer, buffer_f64);

    }

    return _inst;
}

/**
 * @func __Box2DReplayInfo_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.Box2DReplayInfo} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __Box2DReplayInfo_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: world, type: Float64
        if (!is_numeric(self.world)) show_error($"{_where} :: self.world expected number", true);
        buffer_write(_buffer, buffer_f64, self.world);

        // field: frame, type: Int32
        if (!is_numeric(self.frame)) show_error($"{_where} :: self.frame expected number", true);
        buffer_write(_buffer, buffer_s32, self.frame);

        // field: frame_count, type: Int32
        if (!is_numeric(self.frame_count)) show_error($"{_where} :: self.frame_count expected number", true);
        buffer_write(_buffer, buffer_s32, self.frame_count);

        // field: at_end, type: Bool
        if (!is_bool(self.at_end)) show_error($"{_where} :: self.at_end expected bool", true);
        buffer_write(_buffer, buffer_bool, self.at_end);

        // field: diverged, type: Bool
        if (!is_bool(self.diverged)) show_error($"{_where} :: self.diverged expected bool", true);
        buffer_write(_buffer, buffer_bool, self.diverged);

        // field: diverge_frame, type: Int32
        if (!is_numeric(self.diverge_frame)) show_error($"{_where} :: self.diverge_frame expected number", true);
        buffer_write(_buffer, buffer_s32, self.diverge_frame);

        // field: time_step, type: Float64
        if (!is_numeric(self.time_step)) show_error($"{_where} :: self.time_step expected number", true);
        buffer_write(_buffer, buffer_f64, self.time_step);

    }
}

/**
 * @func __Box2DReplayInfo_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.Box2DReplayInfo}
 * @ignore
 */
function __Box2DReplayInfo_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new Box2DReplayInfo();
    with (_inst)
    {
        // field: world, type: Float64
        self.world = buffer_read(_buffer, buffer_f64);

        // field: frame, type: Int32
        self.frame = buffer_read(_buffer, buffer_s32);

        // field: frame_count, type: Int32
        self.frame_count = buffer_read(_buffer, buffer_s32);

        // field: at_end, type: Bool
        self.at_end = bool(buffer_read(_buffer, buffer_bool));

        // field: diverged, type: Bool
        self.diverged = bool(buffer_read(_buffer, buffer_bool));

        // field: diverge_frame, type: Int32
        self.diverge_frame = buffer_read(_buffer, buffer_s32);

        // field: time_step, type: Float64
        self.time_step = buffer_read(_buffer, buffer_f64);

    }

    return _inst;
}

/**
 * @func __Box2DProfile_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.Box2DProfile} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __Box2DProfile_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: step, type: Float64
        if (!is_numeric(self.step)) show_error($"{_where} :: self.step expected number", true);
        buffer_write(_buffer, buffer_f64, self.step);

        // field: pairs, type: Float64
        if (!is_numeric(self.pairs)) show_error($"{_where} :: self.pairs expected number", true);
        buffer_write(_buffer, buffer_f64, self.pairs);

        // field: collide, type: Float64
        if (!is_numeric(self.collide)) show_error($"{_where} :: self.collide expected number", true);
        buffer_write(_buffer, buffer_f64, self.collide);

        // field: solve, type: Float64
        if (!is_numeric(self.solve)) show_error($"{_where} :: self.solve expected number", true);
        buffer_write(_buffer, buffer_f64, self.solve);

        // field: solver_setup, type: Float64
        if (!is_numeric(self.solver_setup)) show_error($"{_where} :: self.solver_setup expected number", true);
        buffer_write(_buffer, buffer_f64, self.solver_setup);

        // field: constraints, type: Float64
        if (!is_numeric(self.constraints)) show_error($"{_where} :: self.constraints expected number", true);
        buffer_write(_buffer, buffer_f64, self.constraints);

        // field: prepare_constraints, type: Float64
        if (!is_numeric(self.prepare_constraints)) show_error($"{_where} :: self.prepare_constraints expected number", true);
        buffer_write(_buffer, buffer_f64, self.prepare_constraints);

        // field: integrate_velocities, type: Float64
        if (!is_numeric(self.integrate_velocities)) show_error($"{_where} :: self.integrate_velocities expected number", true);
        buffer_write(_buffer, buffer_f64, self.integrate_velocities);

        // field: warm_start, type: Float64
        if (!is_numeric(self.warm_start)) show_error($"{_where} :: self.warm_start expected number", true);
        buffer_write(_buffer, buffer_f64, self.warm_start);

        // field: solve_impulses, type: Float64
        if (!is_numeric(self.solve_impulses)) show_error($"{_where} :: self.solve_impulses expected number", true);
        buffer_write(_buffer, buffer_f64, self.solve_impulses);

        // field: integrate_positions, type: Float64
        if (!is_numeric(self.integrate_positions)) show_error($"{_where} :: self.integrate_positions expected number", true);
        buffer_write(_buffer, buffer_f64, self.integrate_positions);

        // field: relax_impulses, type: Float64
        if (!is_numeric(self.relax_impulses)) show_error($"{_where} :: self.relax_impulses expected number", true);
        buffer_write(_buffer, buffer_f64, self.relax_impulses);

        // field: restitution, type: Float64
        if (!is_numeric(self.restitution)) show_error($"{_where} :: self.restitution expected number", true);
        buffer_write(_buffer, buffer_f64, self.restitution);

        // field: store_impulses, type: Float64
        if (!is_numeric(self.store_impulses)) show_error($"{_where} :: self.store_impulses expected number", true);
        buffer_write(_buffer, buffer_f64, self.store_impulses);

        // field: split_islands, type: Float64
        if (!is_numeric(self.split_islands)) show_error($"{_where} :: self.split_islands expected number", true);
        buffer_write(_buffer, buffer_f64, self.split_islands);

        // field: transforms, type: Float64
        if (!is_numeric(self.transforms)) show_error($"{_where} :: self.transforms expected number", true);
        buffer_write(_buffer, buffer_f64, self.transforms);

        // field: sensor_hits, type: Float64
        if (!is_numeric(self.sensor_hits)) show_error($"{_where} :: self.sensor_hits expected number", true);
        buffer_write(_buffer, buffer_f64, self.sensor_hits);

        // field: joint_events, type: Float64
        if (!is_numeric(self.joint_events)) show_error($"{_where} :: self.joint_events expected number", true);
        buffer_write(_buffer, buffer_f64, self.joint_events);

        // field: hit_events, type: Float64
        if (!is_numeric(self.hit_events)) show_error($"{_where} :: self.hit_events expected number", true);
        buffer_write(_buffer, buffer_f64, self.hit_events);

        // field: refit, type: Float64
        if (!is_numeric(self.refit)) show_error($"{_where} :: self.refit expected number", true);
        buffer_write(_buffer, buffer_f64, self.refit);

        // field: bullets, type: Float64
        if (!is_numeric(self.bullets)) show_error($"{_where} :: self.bullets expected number", true);
        buffer_write(_buffer, buffer_f64, self.bullets);

        // field: sleep_islands, type: Float64
        if (!is_numeric(self.sleep_islands)) show_error($"{_where} :: self.sleep_islands expected number", true);
        buffer_write(_buffer, buffer_f64, self.sleep_islands);

        // field: sensors, type: Float64
        if (!is_numeric(self.sensors)) show_error($"{_where} :: self.sensors expected number", true);
        buffer_write(_buffer, buffer_f64, self.sensors);

    }
}

/**
 * @func __Box2DProfile_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.Box2DProfile}
 * @ignore
 */
function __Box2DProfile_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new Box2DProfile();
    with (_inst)
    {
        // field: step, type: Float64
        self.step = buffer_read(_buffer, buffer_f64);

        // field: pairs, type: Float64
        self.pairs = buffer_read(_buffer, buffer_f64);

        // field: collide, type: Float64
        self.collide = buffer_read(_buffer, buffer_f64);

        // field: solve, type: Float64
        self.solve = buffer_read(_buffer, buffer_f64);

        // field: solver_setup, type: Float64
        self.solver_setup = buffer_read(_buffer, buffer_f64);

        // field: constraints, type: Float64
        self.constraints = buffer_read(_buffer, buffer_f64);

        // field: prepare_constraints, type: Float64
        self.prepare_constraints = buffer_read(_buffer, buffer_f64);

        // field: integrate_velocities, type: Float64
        self.integrate_velocities = buffer_read(_buffer, buffer_f64);

        // field: warm_start, type: Float64
        self.warm_start = buffer_read(_buffer, buffer_f64);

        // field: solve_impulses, type: Float64
        self.solve_impulses = buffer_read(_buffer, buffer_f64);

        // field: integrate_positions, type: Float64
        self.integrate_positions = buffer_read(_buffer, buffer_f64);

        // field: relax_impulses, type: Float64
        self.relax_impulses = buffer_read(_buffer, buffer_f64);

        // field: restitution, type: Float64
        self.restitution = buffer_read(_buffer, buffer_f64);

        // field: store_impulses, type: Float64
        self.store_impulses = buffer_read(_buffer, buffer_f64);

        // field: split_islands, type: Float64
        self.split_islands = buffer_read(_buffer, buffer_f64);

        // field: transforms, type: Float64
        self.transforms = buffer_read(_buffer, buffer_f64);

        // field: sensor_hits, type: Float64
        self.sensor_hits = buffer_read(_buffer, buffer_f64);

        // field: joint_events, type: Float64
        self.joint_events = buffer_read(_buffer, buffer_f64);

        // field: hit_events, type: Float64
        self.hit_events = buffer_read(_buffer, buffer_f64);

        // field: refit, type: Float64
        self.refit = buffer_read(_buffer, buffer_f64);

        // field: bullets, type: Float64
        self.bullets = buffer_read(_buffer, buffer_f64);

        // field: sleep_islands, type: Float64
        self.sleep_islands = buffer_read(_buffer, buffer_f64);

        // field: sensors, type: Float64
        self.sensors = buffer_read(_buffer, buffer_f64);

    }

    return _inst;
}

// #####################################################################
// # Functions
// #####################################################################

// Skipping function box2d_get_version (no wrapper is required)


// Skipping function box2d_last_error_code (no wrapper is required)


// Skipping function box2d_last_error (no wrapper is required)


// Skipping function box2d_is_valid (no wrapper is required)


// Skipping function box2d_handle_kind (no wrapper is required)


// Skipping function box2d_destroy_all (no wrapper is required)


// Skipping function box2d_world_create (no wrapper is required)


/**
 * @param {Struct.Box2DWorldDef} _def
 * @returns {Real}
 */
function box2d_world_create_def(_def)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _def, type: struct Box2DWorldDef
    if (_def.__uid != 1485579967) show_error($"{_GMFUNCTION_} :: _def expected Box2DWorldDef", true);
    __Box2DWorldDef_encode(_def, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);

    var __return_value__ = __box2d_world_create_def(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function box2d_world_destroy (no wrapper is required)


// Skipping function box2d_world_get (no wrapper is required)


// Skipping function box2d_world_set (no wrapper is required)


// Skipping function box2d_world_step (no wrapper is required)


// Skipping function box2d_world_update (no wrapper is required)


// Skipping function box2d_world_update_begin (no wrapper is required)


// Skipping function box2d_world_update_step (no wrapper is required)


// Skipping function box2d_world_count_moves (no wrapper is required)


/**
 * @param {Real} _world
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_world_read_moves(_world, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_world_read_moves(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _world
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_world_read_moves_ext(_world, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_world_read_moves_ext(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function box2d_world_count_events (no wrapper is required)


/**
 * @param {Real} _world
 * @param {Real} _kinds
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_world_read_events(_world, _kinds, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _kinds, type: Int32
    if (!is_numeric(_kinds)) show_error($"{_GMFUNCTION_} :: _kinds expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _kinds);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_world_read_events(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function box2d_world_explode (no wrapper is required)


/**
 * @param {Real} _world
 * @returns {Struct.Box2DRect}
 */
function box2d_world_get_bounds(_world)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __box2d_world_get_bounds(_world, buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __Box2DRect_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

/**
 * @param {Real} _world
 * @returns {Struct.Box2DProfile}
 */
function box2d_world_get_profile(_world)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __box2d_world_get_profile(_world, buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __Box2DProfile_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

// Skipping function box2d_world_get_hash (no wrapper is required)


// Skipping function box2d_world_rebuild_static_tree (no wrapper is required)


/**
 * @param {Real} _world
 * @param {Real} _x1
 * @param {Real} _y1
 * @param {Real} _x2
 * @param {Real} _y2
 * @param {Real} _category
 * @param {Real} _mask
 * @returns {Struct.Box2DHit}
 */
function box2d_world_cast_ray(_world, _x1, _y1, _x2, _y2, _category, _mask)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _x1, type: Float64
    if (!is_numeric(_x1)) show_error($"{_GMFUNCTION_} :: _x1 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x1);

    // param: _y1, type: Float64
    if (!is_numeric(_y1)) show_error($"{_GMFUNCTION_} :: _y1 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y1);

    // param: _x2, type: Float64
    if (!is_numeric(_x2)) show_error($"{_GMFUNCTION_} :: _x2 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x2);

    // param: _y2, type: Float64
    if (!is_numeric(_y2)) show_error($"{_GMFUNCTION_} :: _y2 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y2);

    // param: _category, type: Float64
    if (!is_numeric(_category)) show_error($"{_GMFUNCTION_} :: _category expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _category);

    // param: _mask, type: Float64
    if (!is_numeric(_mask)) show_error($"{_GMFUNCTION_} :: _mask expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _mask);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __box2d_world_cast_ray(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __Box2DHit_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

/**
 * @param {Real} _world
 * @param {Real} _x1
 * @param {Real} _y1
 * @param {Real} _x2
 * @param {Real} _y2
 * @param {Real} _category
 * @param {Real} _mask
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_world_cast_ray_all(_world, _x1, _y1, _x2, _y2, _category, _mask, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _x1, type: Float64
    if (!is_numeric(_x1)) show_error($"{_GMFUNCTION_} :: _x1 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x1);

    // param: _y1, type: Float64
    if (!is_numeric(_y1)) show_error($"{_GMFUNCTION_} :: _y1 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y1);

    // param: _x2, type: Float64
    if (!is_numeric(_x2)) show_error($"{_GMFUNCTION_} :: _x2 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x2);

    // param: _y2, type: Float64
    if (!is_numeric(_y2)) show_error($"{_GMFUNCTION_} :: _y2 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y2);

    // param: _category, type: Float64
    if (!is_numeric(_category)) show_error($"{_GMFUNCTION_} :: _category expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _category);

    // param: _mask, type: Float64
    if (!is_numeric(_mask)) show_error($"{_GMFUNCTION_} :: _mask expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _mask);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_world_cast_ray_all(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _world
 * @param {Id.Buffer} _rays
 * @param {Real} _rays_offset
 * @param {Real} _count
 * @param {Real} _category
 * @param {Real} _mask
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_world_cast_rays(_world, _rays, _rays_offset, _count, _category, _mask, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _rays, type: Buffer
    if (!buffer_exists(_rays)) show_error($"{_GMFUNCTION_} :: _rays expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_rays), buffer_get_size(_rays));

    // param: _rays_offset, type: Int32
    if (!is_numeric(_rays_offset)) show_error($"{_GMFUNCTION_} :: _rays_offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _rays_offset);

    // param: _count, type: Int32
    if (!is_numeric(_count)) show_error($"{_GMFUNCTION_} :: _count expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _count);

    // param: _category, type: Float64
    if (!is_numeric(_category)) show_error($"{_GMFUNCTION_} :: _category expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _category);

    // param: _mask, type: Float64
    if (!is_numeric(_mask)) show_error($"{_GMFUNCTION_} :: _mask expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _mask);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_world_cast_rays(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _world
 * @param {Real} _x
 * @param {Real} _y
 * @param {Real} _radius
 * @param {Real} _dx
 * @param {Real} _dy
 * @param {Real} _category
 * @param {Real} _mask
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_world_cast_circle(_world, _x, _y, _radius, _dx, _dy, _category, _mask, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _x, type: Float64
    if (!is_numeric(_x)) show_error($"{_GMFUNCTION_} :: _x expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x);

    // param: _y, type: Float64
    if (!is_numeric(_y)) show_error($"{_GMFUNCTION_} :: _y expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y);

    // param: _radius, type: Float64
    if (!is_numeric(_radius)) show_error($"{_GMFUNCTION_} :: _radius expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _radius);

    // param: _dx, type: Float64
    if (!is_numeric(_dx)) show_error($"{_GMFUNCTION_} :: _dx expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _dx);

    // param: _dy, type: Float64
    if (!is_numeric(_dy)) show_error($"{_GMFUNCTION_} :: _dy expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _dy);

    // param: _category, type: Float64
    if (!is_numeric(_category)) show_error($"{_GMFUNCTION_} :: _category expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _category);

    // param: _mask, type: Float64
    if (!is_numeric(_mask)) show_error($"{_GMFUNCTION_} :: _mask expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _mask);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_world_cast_circle(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _world
 * @param {Real} _x1
 * @param {Real} _y1
 * @param {Real} _x2
 * @param {Real} _y2
 * @param {Real} _radius
 * @param {Real} _dx
 * @param {Real} _dy
 * @param {Real} _category
 * @param {Real} _mask
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_world_cast_capsule(_world, _x1, _y1, _x2, _y2, _radius, _dx, _dy, _category, _mask, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _x1, type: Float64
    if (!is_numeric(_x1)) show_error($"{_GMFUNCTION_} :: _x1 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x1);

    // param: _y1, type: Float64
    if (!is_numeric(_y1)) show_error($"{_GMFUNCTION_} :: _y1 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y1);

    // param: _x2, type: Float64
    if (!is_numeric(_x2)) show_error($"{_GMFUNCTION_} :: _x2 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x2);

    // param: _y2, type: Float64
    if (!is_numeric(_y2)) show_error($"{_GMFUNCTION_} :: _y2 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y2);

    // param: _radius, type: Float64
    if (!is_numeric(_radius)) show_error($"{_GMFUNCTION_} :: _radius expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _radius);

    // param: _dx, type: Float64
    if (!is_numeric(_dx)) show_error($"{_GMFUNCTION_} :: _dx expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _dx);

    // param: _dy, type: Float64
    if (!is_numeric(_dy)) show_error($"{_GMFUNCTION_} :: _dy expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _dy);

    // param: _category, type: Float64
    if (!is_numeric(_category)) show_error($"{_GMFUNCTION_} :: _category expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _category);

    // param: _mask, type: Float64
    if (!is_numeric(_mask)) show_error($"{_GMFUNCTION_} :: _mask expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _mask);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_world_cast_capsule(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _world
 * @param {Real} _x
 * @param {Real} _y
 * @param {Real} _width
 * @param {Real} _height
 * @param {Real} _angle
 * @param {Real} _dx
 * @param {Real} _dy
 * @param {Real} _category
 * @param {Real} _mask
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_world_cast_box(_world, _x, _y, _width, _height, _angle, _dx, _dy, _category, _mask, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _x, type: Float64
    if (!is_numeric(_x)) show_error($"{_GMFUNCTION_} :: _x expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x);

    // param: _y, type: Float64
    if (!is_numeric(_y)) show_error($"{_GMFUNCTION_} :: _y expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y);

    // param: _width, type: Float64
    if (!is_numeric(_width)) show_error($"{_GMFUNCTION_} :: _width expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _width);

    // param: _height, type: Float64
    if (!is_numeric(_height)) show_error($"{_GMFUNCTION_} :: _height expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _height);

    // param: _angle, type: Float64
    if (!is_numeric(_angle)) show_error($"{_GMFUNCTION_} :: _angle expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _angle);

    // param: _dx, type: Float64
    if (!is_numeric(_dx)) show_error($"{_GMFUNCTION_} :: _dx expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _dx);

    // param: _dy, type: Float64
    if (!is_numeric(_dy)) show_error($"{_GMFUNCTION_} :: _dy expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _dy);

    // param: _category, type: Float64
    if (!is_numeric(_category)) show_error($"{_GMFUNCTION_} :: _category expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _category);

    // param: _mask, type: Float64
    if (!is_numeric(_mask)) show_error($"{_GMFUNCTION_} :: _mask expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _mask);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_world_cast_box(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _world
 * @param {Id.Buffer} _points
 * @param {Real} _points_offset
 * @param {Real} _count
 * @param {Real} _radius
 * @param {Real} _dx
 * @param {Real} _dy
 * @param {Real} _category
 * @param {Real} _mask
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_world_cast_polygon(_world, _points, _points_offset, _count, _radius, _dx, _dy, _category, _mask, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _points, type: Buffer
    if (!buffer_exists(_points)) show_error($"{_GMFUNCTION_} :: _points expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_points), buffer_get_size(_points));

    // param: _points_offset, type: Int32
    if (!is_numeric(_points_offset)) show_error($"{_GMFUNCTION_} :: _points_offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _points_offset);

    // param: _count, type: Int32
    if (!is_numeric(_count)) show_error($"{_GMFUNCTION_} :: _count expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _count);

    // param: _radius, type: Float64
    if (!is_numeric(_radius)) show_error($"{_GMFUNCTION_} :: _radius expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _radius);

    // param: _dx, type: Float64
    if (!is_numeric(_dx)) show_error($"{_GMFUNCTION_} :: _dx expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _dx);

    // param: _dy, type: Float64
    if (!is_numeric(_dy)) show_error($"{_GMFUNCTION_} :: _dy expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _dy);

    // param: _category, type: Float64
    if (!is_numeric(_category)) show_error($"{_GMFUNCTION_} :: _category expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _category);

    // param: _mask, type: Float64
    if (!is_numeric(_mask)) show_error($"{_GMFUNCTION_} :: _mask expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _mask);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_world_cast_polygon(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _world
 * @param {Real} _x
 * @param {Real} _y
 * @param {Real} _category
 * @param {Real} _mask
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_world_overlap_point(_world, _x, _y, _category, _mask, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _x, type: Float64
    if (!is_numeric(_x)) show_error($"{_GMFUNCTION_} :: _x expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x);

    // param: _y, type: Float64
    if (!is_numeric(_y)) show_error($"{_GMFUNCTION_} :: _y expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y);

    // param: _category, type: Float64
    if (!is_numeric(_category)) show_error($"{_GMFUNCTION_} :: _category expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _category);

    // param: _mask, type: Float64
    if (!is_numeric(_mask)) show_error($"{_GMFUNCTION_} :: _mask expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _mask);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_world_overlap_point(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _world
 * @param {Real} _x1
 * @param {Real} _y1
 * @param {Real} _x2
 * @param {Real} _y2
 * @param {Real} _category
 * @param {Real} _mask
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_world_overlap_rect(_world, _x1, _y1, _x2, _y2, _category, _mask, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _x1, type: Float64
    if (!is_numeric(_x1)) show_error($"{_GMFUNCTION_} :: _x1 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x1);

    // param: _y1, type: Float64
    if (!is_numeric(_y1)) show_error($"{_GMFUNCTION_} :: _y1 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y1);

    // param: _x2, type: Float64
    if (!is_numeric(_x2)) show_error($"{_GMFUNCTION_} :: _x2 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x2);

    // param: _y2, type: Float64
    if (!is_numeric(_y2)) show_error($"{_GMFUNCTION_} :: _y2 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y2);

    // param: _category, type: Float64
    if (!is_numeric(_category)) show_error($"{_GMFUNCTION_} :: _category expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _category);

    // param: _mask, type: Float64
    if (!is_numeric(_mask)) show_error($"{_GMFUNCTION_} :: _mask expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _mask);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_world_overlap_rect(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _world
 * @param {Real} _x
 * @param {Real} _y
 * @param {Real} _radius
 * @param {Real} _category
 * @param {Real} _mask
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_world_overlap_circle(_world, _x, _y, _radius, _category, _mask, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _x, type: Float64
    if (!is_numeric(_x)) show_error($"{_GMFUNCTION_} :: _x expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x);

    // param: _y, type: Float64
    if (!is_numeric(_y)) show_error($"{_GMFUNCTION_} :: _y expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y);

    // param: _radius, type: Float64
    if (!is_numeric(_radius)) show_error($"{_GMFUNCTION_} :: _radius expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _radius);

    // param: _category, type: Float64
    if (!is_numeric(_category)) show_error($"{_GMFUNCTION_} :: _category expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _category);

    // param: _mask, type: Float64
    if (!is_numeric(_mask)) show_error($"{_GMFUNCTION_} :: _mask expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _mask);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_world_overlap_circle(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _world
 * @param {Real} _x1
 * @param {Real} _y1
 * @param {Real} _x2
 * @param {Real} _y2
 * @param {Real} _radius
 * @param {Real} _category
 * @param {Real} _mask
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_world_overlap_capsule(_world, _x1, _y1, _x2, _y2, _radius, _category, _mask, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _x1, type: Float64
    if (!is_numeric(_x1)) show_error($"{_GMFUNCTION_} :: _x1 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x1);

    // param: _y1, type: Float64
    if (!is_numeric(_y1)) show_error($"{_GMFUNCTION_} :: _y1 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y1);

    // param: _x2, type: Float64
    if (!is_numeric(_x2)) show_error($"{_GMFUNCTION_} :: _x2 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x2);

    // param: _y2, type: Float64
    if (!is_numeric(_y2)) show_error($"{_GMFUNCTION_} :: _y2 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y2);

    // param: _radius, type: Float64
    if (!is_numeric(_radius)) show_error($"{_GMFUNCTION_} :: _radius expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _radius);

    // param: _category, type: Float64
    if (!is_numeric(_category)) show_error($"{_GMFUNCTION_} :: _category expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _category);

    // param: _mask, type: Float64
    if (!is_numeric(_mask)) show_error($"{_GMFUNCTION_} :: _mask expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _mask);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_world_overlap_capsule(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _world
 * @param {Real} _x
 * @param {Real} _y
 * @param {Real} _width
 * @param {Real} _height
 * @param {Real} _angle
 * @param {Real} _category
 * @param {Real} _mask
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_world_overlap_box(_world, _x, _y, _width, _height, _angle, _category, _mask, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _x, type: Float64
    if (!is_numeric(_x)) show_error($"{_GMFUNCTION_} :: _x expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x);

    // param: _y, type: Float64
    if (!is_numeric(_y)) show_error($"{_GMFUNCTION_} :: _y expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y);

    // param: _width, type: Float64
    if (!is_numeric(_width)) show_error($"{_GMFUNCTION_} :: _width expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _width);

    // param: _height, type: Float64
    if (!is_numeric(_height)) show_error($"{_GMFUNCTION_} :: _height expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _height);

    // param: _angle, type: Float64
    if (!is_numeric(_angle)) show_error($"{_GMFUNCTION_} :: _angle expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _angle);

    // param: _category, type: Float64
    if (!is_numeric(_category)) show_error($"{_GMFUNCTION_} :: _category expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _category);

    // param: _mask, type: Float64
    if (!is_numeric(_mask)) show_error($"{_GMFUNCTION_} :: _mask expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _mask);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_world_overlap_box(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _world
 * @param {Id.Buffer} _points
 * @param {Real} _points_offset
 * @param {Real} _count
 * @param {Real} _radius
 * @param {Real} _category
 * @param {Real} _mask
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_world_overlap_polygon(_world, _points, _points_offset, _count, _radius, _category, _mask, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _points, type: Buffer
    if (!buffer_exists(_points)) show_error($"{_GMFUNCTION_} :: _points expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_points), buffer_get_size(_points));

    // param: _points_offset, type: Int32
    if (!is_numeric(_points_offset)) show_error($"{_GMFUNCTION_} :: _points_offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _points_offset);

    // param: _count, type: Int32
    if (!is_numeric(_count)) show_error($"{_GMFUNCTION_} :: _count expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _count);

    // param: _radius, type: Float64
    if (!is_numeric(_radius)) show_error($"{_GMFUNCTION_} :: _radius expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _radius);

    // param: _category, type: Float64
    if (!is_numeric(_category)) show_error($"{_GMFUNCTION_} :: _category expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _category);

    // param: _mask, type: Float64
    if (!is_numeric(_mask)) show_error($"{_GMFUNCTION_} :: _mask expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _mask);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_world_overlap_polygon(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function box2d_world_debug_build (no wrapper is required)


// Skipping function box2d_debug_count_lines (no wrapper is required)


/**
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_debug_read_triangles(_buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_debug_read_triangles(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_debug_read_lines(_buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_debug_read_lines(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function box2d_body_set_quad (no wrapper is required)


// Skipping function box2d_body_clear_quad (no wrapper is required)


// Skipping function box2d_world_count_quads (no wrapper is required)


/**
 * @param {Real} _world
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {Real} _depth
 * @param {Real} _x1
 * @param {Real} _y1
 * @param {Real} _x2
 * @param {Real} _y2
 * @returns {Real}
 */
function box2d_world_read_quads(_world, _buffer, _offset, _depth, _x1, _y1, _x2, _y2)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    // param: _depth, type: Float64
    if (!is_numeric(_depth)) show_error($"{_GMFUNCTION_} :: _depth expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _depth);

    // param: _x1, type: Float64
    if (!is_numeric(_x1)) show_error($"{_GMFUNCTION_} :: _x1 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x1);

    // param: _y1, type: Float64
    if (!is_numeric(_y1)) show_error($"{_GMFUNCTION_} :: _y1 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y1);

    // param: _x2, type: Float64
    if (!is_numeric(_x2)) show_error($"{_GMFUNCTION_} :: _x2 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x2);

    // param: _y2, type: Float64
    if (!is_numeric(_y2)) show_error($"{_GMFUNCTION_} :: _y2 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y2);

    var __return_value__ = __box2d_world_read_quads(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function box2d_world_snapshot_size (no wrapper is required)


/**
 * @param {Real} _world
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_world_snapshot_save(_world, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_world_snapshot_save(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _world
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {Real} _size
 * @returns {Real}
 */
function box2d_world_snapshot_restore(_world, _buffer, _offset, _size)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    // param: _size, type: Int32
    if (!is_numeric(_size)) show_error($"{_GMFUNCTION_} :: _size expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _size);

    var __return_value__ = __box2d_world_snapshot_restore(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {Real} _size
 * @returns {Real}
 */
function box2d_world_create_from_snapshot(_buffer, _offset, _size)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    // param: _size, type: Int32
    if (!is_numeric(_size)) show_error($"{_GMFUNCTION_} :: _size expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _size);

    var __return_value__ = __box2d_world_create_from_snapshot(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function box2d_world_record_start (no wrapper is required)


// Skipping function box2d_world_record_stop (no wrapper is required)


/**
 * @param {Real} _world
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_world_record_save(_world, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_world_record_save(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {Real} _size
 * @param {Real} _pixels_per_metre
 * @returns {Real}
 */
function box2d_replay_create(_buffer, _offset, _size, _pixels_per_metre)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    // param: _size, type: Int32
    if (!is_numeric(_size)) show_error($"{_GMFUNCTION_} :: _size expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _size);

    // param: _pixels_per_metre, type: Float64
    if (!is_numeric(_pixels_per_metre)) show_error($"{_GMFUNCTION_} :: _pixels_per_metre expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _pixels_per_metre);

    var __return_value__ = __box2d_replay_create(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function box2d_replay_step (no wrapper is required)


// Skipping function box2d_replay_seek (no wrapper is required)


/**
 * @param {Real} _replay
 * @returns {Struct.Box2DReplayInfo}
 */
function box2d_replay_get_info(_replay)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __box2d_replay_get_info(_replay, buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __Box2DReplayInfo_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

// Skipping function box2d_replay_destroy (no wrapper is required)


// Skipping function box2d_body_create (no wrapper is required)


/**
 * @param {Real} _world
 * @param {Struct.Box2DBodyDef} _def
 * @returns {Real}
 */
function box2d_body_create_def(_world, _def)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _def, type: struct Box2DBodyDef
    if (_def.__uid != 3597435951) show_error($"{_GMFUNCTION_} :: _def expected Box2DBodyDef", true);
    __Box2DBodyDef_encode(_def, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);

    var __return_value__ = __box2d_body_create_def(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function box2d_body_destroy (no wrapper is required)


// Skipping function box2d_body_get (no wrapper is required)


// Skipping function box2d_body_set (no wrapper is required)


// Skipping function box2d_body_get_x (no wrapper is required)


// Skipping function box2d_body_get_y (no wrapper is required)


// Skipping function box2d_body_get_angle (no wrapper is required)


// Skipping function box2d_body_get_velocity_x (no wrapper is required)


// Skipping function box2d_body_get_velocity_y (no wrapper is required)


// Skipping function box2d_body_get_angular_velocity (no wrapper is required)


// Skipping function box2d_body_set_transform (no wrapper is required)


// Skipping function box2d_body_set_target (no wrapper is required)


// Skipping function box2d_body_set_velocity (no wrapper is required)


// Skipping function box2d_body_set_angular_velocity (no wrapper is required)


// Skipping function box2d_body_apply_force (no wrapper is required)


// Skipping function box2d_body_apply_force_center (no wrapper is required)


// Skipping function box2d_body_apply_torque (no wrapper is required)


// Skipping function box2d_body_apply_impulse (no wrapper is required)


// Skipping function box2d_body_apply_impulse_center (no wrapper is required)


// Skipping function box2d_body_apply_angular_impulse (no wrapper is required)


// Skipping function box2d_body_clear_forces (no wrapper is required)


// Skipping function box2d_body_set_mass (no wrapper is required)


// Skipping function box2d_body_update_mass (no wrapper is required)


// Skipping function box2d_body_wake_touching (no wrapper is required)


// Skipping function box2d_body_set_name (no wrapper is required)


// Skipping function box2d_body_get_name (no wrapper is required)


/**
 * @param {Real} _body
 * @param {Real} _x
 * @param {Real} _y
 * @returns {Struct.Box2DVec2}
 */
function box2d_body_to_world(_body, _x, _y)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _body, type: Float64
    if (!is_numeric(_body)) show_error($"{_GMFUNCTION_} :: _body expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _body);

    // param: _x, type: Float64
    if (!is_numeric(_x)) show_error($"{_GMFUNCTION_} :: _x expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x);

    // param: _y, type: Float64
    if (!is_numeric(_y)) show_error($"{_GMFUNCTION_} :: _y expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __box2d_body_to_world(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __Box2DVec2_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

/**
 * @param {Real} _body
 * @param {Real} _x
 * @param {Real} _y
 * @returns {Struct.Box2DVec2}
 */
function box2d_body_to_local(_body, _x, _y)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _body, type: Float64
    if (!is_numeric(_body)) show_error($"{_GMFUNCTION_} :: _body expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _body);

    // param: _x, type: Float64
    if (!is_numeric(_x)) show_error($"{_GMFUNCTION_} :: _x expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x);

    // param: _y, type: Float64
    if (!is_numeric(_y)) show_error($"{_GMFUNCTION_} :: _y expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __box2d_body_to_local(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __Box2DVec2_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

/**
 * @param {Real} _body
 * @param {Real} _x
 * @param {Real} _y
 * @returns {Struct.Box2DVec2}
 */
function box2d_body_point_velocity(_body, _x, _y)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _body, type: Float64
    if (!is_numeric(_body)) show_error($"{_GMFUNCTION_} :: _body expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _body);

    // param: _x, type: Float64
    if (!is_numeric(_x)) show_error($"{_GMFUNCTION_} :: _x expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x);

    // param: _y, type: Float64
    if (!is_numeric(_y)) show_error($"{_GMFUNCTION_} :: _y expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __box2d_body_point_velocity(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __Box2DVec2_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

/**
 * @param {Real} _body
 * @returns {Struct.Box2DRect}
 */
function box2d_body_get_bounds(_body)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __box2d_body_get_bounds(_body, buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __Box2DRect_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

/**
 * @param {Real} _body
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_body_read_shapes(_body, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _body, type: Float64
    if (!is_numeric(_body)) show_error($"{_GMFUNCTION_} :: _body expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _body);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_body_read_shapes(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _body
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_body_read_joints(_body, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _body, type: Float64
    if (!is_numeric(_body)) show_error($"{_GMFUNCTION_} :: _body expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _body);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_body_read_joints(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _body
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_body_read_contacts(_body, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _body, type: Float64
    if (!is_numeric(_body)) show_error($"{_GMFUNCTION_} :: _body expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _body);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_body_read_contacts(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Struct.Box2DShapeDef} _def
 * @returns {Real}
 */
function box2d_shape_def_create(_def)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _def, type: struct Box2DShapeDef
    if (_def.__uid != 2219873048) show_error($"{_GMFUNCTION_} :: _def expected Box2DShapeDef", true);
    __Box2DShapeDef_encode(_def, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);

    var __return_value__ = __box2d_shape_def_create(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function box2d_shape_def_destroy (no wrapper is required)


// Skipping function box2d_shape_create_circle (no wrapper is required)


// Skipping function box2d_shape_create_capsule (no wrapper is required)


// Skipping function box2d_shape_create_box (no wrapper is required)


/**
 * @param {Real} _body
 * @param {Real} _definition
 * @param {Id.Buffer} _points
 * @param {Real} _offset
 * @param {Real} _count
 * @param {Real} _radius
 * @returns {Real}
 */
function box2d_shape_create_polygon(_body, _definition, _points, _offset, _count, _radius)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _body, type: Float64
    if (!is_numeric(_body)) show_error($"{_GMFUNCTION_} :: _body expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _body);

    // param: _definition, type: Int32
    if (!is_numeric(_definition)) show_error($"{_GMFUNCTION_} :: _definition expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _definition);

    // param: _points, type: Buffer
    if (!buffer_exists(_points)) show_error($"{_GMFUNCTION_} :: _points expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_points), buffer_get_size(_points));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    // param: _count, type: Int32
    if (!is_numeric(_count)) show_error($"{_GMFUNCTION_} :: _count expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _count);

    // param: _radius, type: Float64
    if (!is_numeric(_radius)) show_error($"{_GMFUNCTION_} :: _radius expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _radius);

    var __return_value__ = __box2d_shape_create_polygon(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function box2d_shape_create_segment (no wrapper is required)


// Skipping function box2d_shape_create_chain_segment (no wrapper is required)


// Skipping function box2d_shape_destroy (no wrapper is required)


// Skipping function box2d_shape_get (no wrapper is required)


// Skipping function box2d_shape_set (no wrapper is required)


// Skipping function box2d_shape_set_filter (no wrapper is required)


// Skipping function box2d_shape_set_one_way (no wrapper is required)


// Skipping function box2d_shape_set_circle (no wrapper is required)


// Skipping function box2d_shape_set_capsule (no wrapper is required)


// Skipping function box2d_shape_set_box (no wrapper is required)


/**
 * @param {Real} _shape
 * @param {Id.Buffer} _points
 * @param {Real} _offset
 * @param {Real} _count
 * @param {Real} _radius
 * @returns {Real}
 */
function box2d_shape_set_polygon(_shape, _points, _offset, _count, _radius)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _shape, type: Float64
    if (!is_numeric(_shape)) show_error($"{_GMFUNCTION_} :: _shape expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _shape);

    // param: _points, type: Buffer
    if (!buffer_exists(_points)) show_error($"{_GMFUNCTION_} :: _points expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_points), buffer_get_size(_points));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    // param: _count, type: Int32
    if (!is_numeric(_count)) show_error($"{_GMFUNCTION_} :: _count expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _count);

    // param: _radius, type: Float64
    if (!is_numeric(_radius)) show_error($"{_GMFUNCTION_} :: _radius expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _radius);

    var __return_value__ = __box2d_shape_set_polygon(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function box2d_shape_set_segment (no wrapper is required)


/**
 * @param {Real} _shape
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_shape_read_geometry(_shape, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _shape, type: Float64
    if (!is_numeric(_shape)) show_error($"{_GMFUNCTION_} :: _shape expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _shape);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_shape_read_geometry(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function box2d_shape_test_point (no wrapper is required)


/**
 * @param {Real} _shape
 * @param {Real} _x1
 * @param {Real} _y1
 * @param {Real} _x2
 * @param {Real} _y2
 * @returns {Struct.Box2DHit}
 */
function box2d_shape_cast_ray(_shape, _x1, _y1, _x2, _y2)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _shape, type: Float64
    if (!is_numeric(_shape)) show_error($"{_GMFUNCTION_} :: _shape expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _shape);

    // param: _x1, type: Float64
    if (!is_numeric(_x1)) show_error($"{_GMFUNCTION_} :: _x1 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x1);

    // param: _y1, type: Float64
    if (!is_numeric(_y1)) show_error($"{_GMFUNCTION_} :: _y1 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y1);

    // param: _x2, type: Float64
    if (!is_numeric(_x2)) show_error($"{_GMFUNCTION_} :: _x2 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x2);

    // param: _y2, type: Float64
    if (!is_numeric(_y2)) show_error($"{_GMFUNCTION_} :: _y2 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y2);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __box2d_shape_cast_ray(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __Box2DHit_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

/**
 * @param {Real} _shape
 * @param {Real} _x
 * @param {Real} _y
 * @returns {Struct.Box2DVec2}
 */
function box2d_shape_closest_point(_shape, _x, _y)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _shape, type: Float64
    if (!is_numeric(_shape)) show_error($"{_GMFUNCTION_} :: _shape expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _shape);

    // param: _x, type: Float64
    if (!is_numeric(_x)) show_error($"{_GMFUNCTION_} :: _x expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x);

    // param: _y, type: Float64
    if (!is_numeric(_y)) show_error($"{_GMFUNCTION_} :: _y expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __box2d_shape_closest_point(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __Box2DVec2_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

/**
 * @param {Real} _shape
 * @returns {Struct.Box2DRect}
 */
function box2d_shape_get_bounds(_shape)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __box2d_shape_get_bounds(_shape, buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __Box2DRect_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

// Skipping function box2d_shape_apply_wind (no wrapper is required)


/**
 * @param {Real} _shape
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_shape_read_contacts(_shape, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _shape, type: Float64
    if (!is_numeric(_shape)) show_error($"{_GMFUNCTION_} :: _shape expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _shape);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_shape_read_contacts(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _shape
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_shape_read_overlaps(_shape, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _shape, type: Float64
    if (!is_numeric(_shape)) show_error($"{_GMFUNCTION_} :: _shape expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _shape);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_shape_read_overlaps(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function box2d_shape_distance (no wrapper is required)


/**
 * @param {Real} _contact
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_contact_read(_contact, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _contact, type: Float64
    if (!is_numeric(_contact)) show_error($"{_GMFUNCTION_} :: _contact expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _contact);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_contact_read(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _body
 * @param {Real} _definition
 * @param {Id.Buffer} _points
 * @param {Real} _offset
 * @param {Real} _count
 * @param {Bool} _loop
 * @returns {Real}
 */
function box2d_chain_create(_body, _definition, _points, _offset, _count, _loop)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _body, type: Float64
    if (!is_numeric(_body)) show_error($"{_GMFUNCTION_} :: _body expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _body);

    // param: _definition, type: Int32
    if (!is_numeric(_definition)) show_error($"{_GMFUNCTION_} :: _definition expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _definition);

    // param: _points, type: Buffer
    if (!buffer_exists(_points)) show_error($"{_GMFUNCTION_} :: _points expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_points), buffer_get_size(_points));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    // param: _count, type: Int32
    if (!is_numeric(_count)) show_error($"{_GMFUNCTION_} :: _count expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _count);

    // param: _loop, type: Bool
    if (!is_bool(_loop)) show_error($"{_GMFUNCTION_} :: _loop expected bool", true);
    buffer_write(__args_buffer__, buffer_bool, _loop);

    var __return_value__ = __box2d_chain_create(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function box2d_chain_destroy (no wrapper is required)


// Skipping function box2d_chain_count (no wrapper is required)


/**
 * @param {Real} _chain
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_chain_read_segments(_chain, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _chain, type: Float64
    if (!is_numeric(_chain)) show_error($"{_GMFUNCTION_} :: _chain expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _chain);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_chain_read_segments(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function box2d_chain_set_material (no wrapper is required)


/**
 * @param {Struct.Box2DJointDef} _def
 * @returns {Real}
 */
function box2d_joint_create_def(_def)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _def, type: struct Box2DJointDef
    if (_def.__uid != 2511935247) show_error($"{_GMFUNCTION_} :: _def expected Box2DJointDef", true);
    __Box2DJointDef_encode(_def, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);

    var __return_value__ = __box2d_joint_create_def(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function box2d_joint_create_distance (no wrapper is required)


// Skipping function box2d_joint_create_revolute (no wrapper is required)


// Skipping function box2d_joint_create_prismatic (no wrapper is required)


// Skipping function box2d_joint_create_wheel (no wrapper is required)


// Skipping function box2d_joint_create_weld (no wrapper is required)


// Skipping function box2d_joint_create_motor (no wrapper is required)


// Skipping function box2d_joint_create_filter (no wrapper is required)


// Skipping function box2d_joint_destroy (no wrapper is required)


// Skipping function box2d_joint_get (no wrapper is required)


// Skipping function box2d_joint_set (no wrapper is required)


// Skipping function box2d_joint_set_limits (no wrapper is required)


// Skipping function box2d_joint_set_frame_a (no wrapper is required)


// Skipping function box2d_joint_set_frame_b (no wrapper is required)


// Skipping function box2d_joint_wake (no wrapper is required)


/**
 * @param {Real} _world
 * @param {Struct.Box2DCharacterDef} _def
 * @returns {Real}
 */
function box2d_character_create(_world, _def)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _def, type: struct Box2DCharacterDef
    if (_def.__uid != 1817482946) show_error($"{_GMFUNCTION_} :: _def expected Box2DCharacterDef", true);
    __Box2DCharacterDef_encode(_def, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);

    var __return_value__ = __box2d_character_create(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function box2d_character_destroy (no wrapper is required)


// Skipping function box2d_character_update (no wrapper is required)


// Skipping function box2d_character_jump (no wrapper is required)


// Skipping function box2d_character_cut_jump (no wrapper is required)


// Skipping function box2d_character_drop (no wrapper is required)


// Skipping function box2d_character_move (no wrapper is required)


// Skipping function box2d_character_teleport (no wrapper is required)


// Skipping function box2d_character_get (no wrapper is required)


// Skipping function box2d_character_set (no wrapper is required)


// Skipping function box2d_world_cast_mover (no wrapper is required)


/**
 * @param {Real} _world
 * @param {Real} _x1
 * @param {Real} _y1
 * @param {Real} _x2
 * @param {Real} _y2
 * @param {Real} _radius
 * @param {Real} _category
 * @param {Real} _mask
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Real}
 */
function box2d_world_collide_mover(_world, _x1, _y1, _x2, _y2, _radius, _category, _mask, _buffer, _offset)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _world, type: Float64
    if (!is_numeric(_world)) show_error($"{_GMFUNCTION_} :: _world expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _world);

    // param: _x1, type: Float64
    if (!is_numeric(_x1)) show_error($"{_GMFUNCTION_} :: _x1 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x1);

    // param: _y1, type: Float64
    if (!is_numeric(_y1)) show_error($"{_GMFUNCTION_} :: _y1 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y1);

    // param: _x2, type: Float64
    if (!is_numeric(_x2)) show_error($"{_GMFUNCTION_} :: _x2 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x2);

    // param: _y2, type: Float64
    if (!is_numeric(_y2)) show_error($"{_GMFUNCTION_} :: _y2 expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y2);

    // param: _radius, type: Float64
    if (!is_numeric(_radius)) show_error($"{_GMFUNCTION_} :: _radius expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _radius);

    // param: _category, type: Float64
    if (!is_numeric(_category)) show_error($"{_GMFUNCTION_} :: _category expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _category);

    // param: _mask, type: Float64
    if (!is_numeric(_mask)) show_error($"{_GMFUNCTION_} :: _mask expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _mask);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    var __return_value__ = __box2d_world_collide_mover(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _dx
 * @param {Real} _dy
 * @param {Id.Buffer} _planes
 * @param {Real} _offset
 * @param {Real} _count
 * @returns {Struct.Box2DVec2}
 */
function box2d_solve_planes(_dx, _dy, _planes, _offset, _count)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _dx, type: Float64
    if (!is_numeric(_dx)) show_error($"{_GMFUNCTION_} :: _dx expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _dx);

    // param: _dy, type: Float64
    if (!is_numeric(_dy)) show_error($"{_GMFUNCTION_} :: _dy expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _dy);

    // param: _planes, type: Buffer
    if (!buffer_exists(_planes)) show_error($"{_GMFUNCTION_} :: _planes expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_planes), buffer_get_size(_planes));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    // param: _count, type: Int32
    if (!is_numeric(_count)) show_error($"{_GMFUNCTION_} :: _count expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _count);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __box2d_solve_planes(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __Box2DVec2_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

/**
 * @param {Real} _x
 * @param {Real} _y
 * @param {Id.Buffer} _planes
 * @param {Real} _offset
 * @param {Real} _count
 * @returns {Struct.Box2DVec2}
 */
function box2d_clip_vector(_x, _y, _planes, _offset, _count)
{
    var __available__ = __GMBox2D3_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _x, type: Float64
    if (!is_numeric(_x)) show_error($"{_GMFUNCTION_} :: _x expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _x);

    // param: _y, type: Float64
    if (!is_numeric(_y)) show_error($"{_GMFUNCTION_} :: _y expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _y);

    // param: _planes, type: Buffer
    if (!buffer_exists(_planes)) show_error($"{_GMFUNCTION_} :: _planes expected Id.Buffer", true);
    __GMBox2D3_queue_buffer(buffer_get_address(_planes), buffer_get_size(_planes));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    // param: _count, type: Int32
    if (!is_numeric(_count)) show_error($"{_GMFUNCTION_} :: _count expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _count);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __box2d_clip_vector(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __Box2DVec2_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

/// @ignore
function __GMBox2D3_get_decoders()
{
    static __decoders__ = [
        __Box2DWorldDef_decode,
        __Box2DBodyDef_decode,
        __Box2DShapeDef_decode,
        __Box2DJointDef_decode,
        __Box2DCharacterDef_decode,
        __Box2DHit_decode,
        __Box2DVec2_decode,
        __Box2DRect_decode,
        __Box2DReplayInfo_decode,
        __Box2DProfile_decode
    ];
    return __decoders__;
}
/// @ignore
function __GMBox2D3_is_available()
{
    static __available__ = extension_exists("GMBox2D3");
    return __available__;
}
// #####################################################################
// # Exports
// #####################################################################

#export Box2DError, Box2DKind, Box2DBodyType, Box2DShapeType, Box2DJointType, Box2DMix, Box2DEvent, Box2DDebug, Box2DWorldParam, Box2DBodyParam, Box2DShapeParam, Box2DJointParam, Box2DCharacterParam, Box2DWorldDef, Box2DBodyDef, Box2DShapeDef, Box2DJointDef, Box2DCharacterDef, Box2DHit, Box2DVec2, Box2DRect, Box2DReplayInfo, Box2DProfile, box2d_world_create_def, box2d_world_read_moves, box2d_world_read_moves_ext, box2d_world_read_events, box2d_world_get_bounds, box2d_world_get_profile, box2d_world_cast_ray, box2d_world_cast_ray_all, box2d_world_cast_rays, box2d_world_cast_circle, box2d_world_cast_capsule, box2d_world_cast_box, box2d_world_cast_polygon, box2d_world_overlap_point, box2d_world_overlap_rect, box2d_world_overlap_circle, box2d_world_overlap_capsule, box2d_world_overlap_box, box2d_world_overlap_polygon, box2d_debug_read_triangles, box2d_debug_read_lines, box2d_world_read_quads, box2d_world_snapshot_save, box2d_world_snapshot_restore, box2d_world_create_from_snapshot, box2d_world_record_save, box2d_replay_create, box2d_replay_get_info, box2d_body_create_def, box2d_body_to_world, box2d_body_to_local, box2d_body_point_velocity, box2d_body_get_bounds, box2d_body_read_shapes, box2d_body_read_joints, box2d_body_read_contacts, box2d_shape_def_create, box2d_shape_create_polygon, box2d_shape_set_polygon, box2d_shape_read_geometry, box2d_shape_cast_ray, box2d_shape_closest_point, box2d_shape_get_bounds, box2d_shape_read_contacts, box2d_shape_read_overlaps, box2d_contact_read, box2d_chain_create, box2d_chain_read_segments, box2d_joint_create_def, box2d_character_create, box2d_world_collide_mover, box2d_solve_planes, box2d_clip_vector
