// The autotest: calls every function of GMBox2D3 and checks what it did. Returns { passed, failed, lines }.
// Hashes of whole simulations are compared with the values written here, so Windows, macOS, Android, iOS and HTML5 must
// all compute the same bits.

function b2_tests_run()
{
    global.b2t = { passed: 0, failed: 0, lines: [], part: "" };
    var _parts = [["general", b2t_general], ["worlds", b2t_worlds], ["bodies", b2t_bodies], ["shapes", b2t_shapes], ["chains", b2t_chains],
        ["events", b2t_events], ["queries", b2t_queries], ["joints", b2t_joints], ["character", b2t_character], ["mover pieces", b2t_mover],
        ["drawing", b2t_drawing], ["snapshots", b2t_snapshots], ["recordings", b2t_recordings], ["helpers", b2t_helpers], ["repeatable", b2t_repeatable], ["shaders", b2t_shaders]];
    for (var _i = 0; _i < array_length(_parts); _i++)
    {
        global.b2t.part = _parts[_i][0];
        var _before = global.b2t.passed + global.b2t.failed, _bad = global.b2t.failed, _t = get_timer();
        var _f = _parts[_i][1];
        _f();
        box2d_destroy_all();
        b2t_log($"{global.b2t.part}: {global.b2t.passed + global.b2t.failed - _before} checks, {global.b2t.failed - _bad} failed, {(get_timer() - _t) div 1000} ms");
    }
    return global.b2t;
}

function b2t_log(_line) { array_push(global.b2t.lines, _line); show_debug_message("B2: " + _line); }

function b2t_ok(_good, _what)
{
    if (_good) { global.b2t.passed++; return true; }
    global.b2t.failed++;
    b2t_log($"  FAILED {global.b2t.part}: {_what}   [{box2d_last_error()}]");
    return false;
}

function b2t_near(_value, _expected, _error, _what) { return b2t_ok(is_numeric(_value) && abs(_value - _expected) <= _error, $"{_what}: {_value}, expected {_expected}"); }

/// Expects Box2DError
function b2t_code(_code, _expected, _what) { return b2t_ok(_code == _expected, $"{_what}: code {_code}, expected {_expected}"); }

/// A world with ground at y = 400, and a box on it
function b2t_world() { return box2d_world_create(0, 320, 32); }
function b2t_ground(_w, _def = 0) { var _g = box2d_body_create(_w, Box2DBodyType.Static, 0, 400, 0); box2d_shape_create_box(_g, _def, 4000, 40, 0, 20, 0, 0); return _g; }
function b2t_steps(_w, _n) { repeat (_n) box2d_world_step(_w, 1 / 60, 4); }

/// A phone's graphics driver can refuse what a computer's takes: the picture is then wrong without any other error
function b2t_shaders()
{
    var _list = [shd_b2_block, shd_b2_blur, shd_b2_body, shd_b2_final, shd_b2_march, shd_b2_wall];
    for (var _i = 0; _i < array_length(_list); _i++) b2t_ok(shader_is_compiled(_list[_i]), "the shader " + string(_list[_i]) + " compiles");
}

function b2t_general()
{
    b2t_ok(box2d_is_ready(), "ready");
    b2t_ok(string_pos("Box2D 3.2.0", box2d_get_version()) > 0, "version " + box2d_get_version());
    var _w = b2t_world(), _b = box2d_body_create(_w, Box2DBodyType.Dynamic, 0, 0, 0);
    b2t_ok(box2d_is_valid(_w) && box2d_is_valid(_b), "valid handles");
    b2t_ok(box2d_handle_kind(_w) == Box2DKind.World && box2d_handle_kind(_b) == Box2DKind.Body, "kinds");
    b2t_ok(!box2d_is_valid(0) && !box2d_is_valid(-1) && !box2d_is_valid(1.5) && !box2d_is_valid(123456789012) && !box2d_is_valid(infinity) && !box2d_is_valid(NaN), "numbers that are no handles");
    b2t_code(box2d_body_set_velocity(_w, 1, 1), Box2DError.InvalidHandle, "a world is not a body");
    b2t_ok(box2d_last_error_code() == Box2DError.InvalidHandle && box2d_last_error() != "", "last error");
    b2t_code(box2d_body_set_velocity(_b, NaN, 0), Box2DError.InvalidArgument, "NaN");
    b2t_code(box2d_body_set_velocity(_b, 1, 0), Box2DError.Ok, "fine");
    b2t_ok(box2d_last_error_code() == Box2DError.Ok && box2d_last_error() == "", "error cleared");
    box2d_body_destroy(_b);
    var _c = box2d_body_create(_w, Box2DBodyType.Dynamic, 0, 0, 0);
    b2t_ok(!box2d_is_valid(_b) && _c != _b && box2d_is_valid(_c), "a handle is never used again");
    b2t_ok(box2d_body_get_x(_b) == 0 && box2d_last_error_code() == Box2DError.InvalidHandle, "reading a destroyed body");
    var _many = [];
    repeat (200) { var _x = b2t_world(); if (_x == 0) break; array_push(_many, _x); }
    b2t_ok(array_length(_many) == 127 && box2d_last_error_code() == Box2DError.LimitReached, $"128 worlds at most ({array_length(_many)} + 1)");
    box2d_destroy_all();
    b2t_ok(!box2d_is_valid(_w) && b2t_world() > 0, "destroy all");
}

function b2t_worlds()
{
    var _d = new Box2DWorldDef();
    _d.gravity_x = 10; _d.gravity_y = 500; _d.pixels_per_metre = 50; _d.fixed_hz = 120; _d.sub_steps = 3; _d.max_steps = 5; _d.workers = 2; _d.sleeping = false;
    _d.continuous = false; _d.restitution_threshold = 30; _d.hit_event_threshold = 40; _d.contact_hertz = 25; _d.contact_damping = 8; _d.contact_push_speed = 100;
    _d.max_linear_speed = 5000; _d.body_capacity = 100; _d.shape_capacity = 100; _d.contact_capacity = 100;
    var _w = box2d_world_create_def(_d);
    b2t_ok(_w > 0, "create_def");
    var _expected = [[Box2DWorldParam.GravityX, 10], [Box2DWorldParam.GravityY, 500], [Box2DWorldParam.PixelsPerMetre, 50], [Box2DWorldParam.FixedHz, 120], [Box2DWorldParam.SubSteps, 3],
        [Box2DWorldParam.MaxSteps, 5], [Box2DWorldParam.Sleeping, 0], [Box2DWorldParam.Continuous, 0], [Box2DWorldParam.RestitutionThreshold, 30], [Box2DWorldParam.HitEventThreshold, 40],
        [Box2DWorldParam.ContactHertz, 25], [Box2DWorldParam.ContactDamping, 8], [Box2DWorldParam.ContactPushSpeed, 100], [Box2DWorldParam.MaxLinearSpeed, 5000], [Box2DWorldParam.WarmStarting, 1]];
    for (var _i = 0; _i < array_length(_expected); _i++) b2t_near(box2d_world_get(_w, _expected[_i][0]), _expected[_i][1], 0.01, $"world param {_expected[_i][0]}");
    b2t_ok(box2d_world_get(_w, Box2DWorldParam.Workers) == (os_browser == browser_not_a_browser ? 2 : 1), "workers");
    for (var _p = 0; _p <= Box2DWorldParam.StepMs; _p++) { box2d_world_get(_w, _p); if (box2d_last_error_code() != 0) b2t_ok(false, $"reading world param {_p}"); }
    var _set = [[Box2DWorldParam.GravityX, 0], [Box2DWorldParam.GravityY, 320], [Box2DWorldParam.FixedHz, 60], [Box2DWorldParam.SubSteps, 4], [Box2DWorldParam.MaxSteps, 8], [Box2DWorldParam.Sleeping, 1], [Box2DWorldParam.Continuous, 1],
        [Box2DWorldParam.RestitutionThreshold, 20], [Box2DWorldParam.HitEventThreshold, 10], [Box2DWorldParam.ContactHertz, 30], [Box2DWorldParam.ContactDamping, 10], [Box2DWorldParam.ContactPushSpeed, 150],
        [Box2DWorldParam.MaxLinearSpeed, 9000], [Box2DWorldParam.FrictionMix, Box2DMix.Average], [Box2DWorldParam.RestitutionMix, Box2DMix.Multiply], [Box2DWorldParam.Workers, 1]];
    for (var _i = 0; _i < array_length(_set); _i++)
    {
        b2t_code(box2d_world_set(_w, _set[_i][0], _set[_i][1]), 0, $"set world param {_set[_i][0]}");
        b2t_near(box2d_world_get(_w, _set[_i][0]), _set[_i][1], 0.01, $"world param {_set[_i][0]} after set");
    }
    b2t_ok(box2d_world_set(_w, Box2DWorldParam.Steps, 1) != 0 && box2d_world_set(_w, 999, 1) != 0, "read only and unknown params");
    b2t_ok(box2d_world_create(0, 0, 0) == 0 && box2d_last_error_code() == Box2DError.InvalidArgument, "0 pixels per metre");
    box2d_world_destroy(_w);
    b2t_ok(!box2d_is_valid(_w), "destroyed");

    // one second of free fall at 320 pixels / s^2
    _w = b2t_world();
    var _b = box2d_body_create(_w, Box2DBodyType.Dynamic, 0, 0, 0);
    box2d_shape_create_circle(_b, 0, 0, 0, 16);
    b2t_steps(_w, 60);
    b2t_near(box2d_body_get_velocity_y(_b), 320, 0.1, "speed after 1 s");
    b2t_near(box2d_body_get_y(_b), 160, 2, "fall after 1 s");
    b2t_near(box2d_world_get(_w, Box2DWorldParam.Time), 1, 0.0001, "time");
    b2t_ok(box2d_world_get(_w, Box2DWorldParam.Steps) == 60, "steps");
    var _r = box2d_world_get_bounds(_w);
    b2t_ok(_r.x1 <= -16 && _r.x2 >= 16 && _r.y1 < 160 && _r.y2 > 160, "bounds");
    var _p = box2d_world_get_profile(_w);
    b2t_ok(_p.step >= 0 && _p.solve >= 0 && _p.sensors >= 0, "profile");

    // real time in fixed steps, and how far between two steps
    b2t_ok(box2d_world_update(_w, 1 / 30) == 2, "update runs 2 steps");
    b2t_ok(box2d_world_update(_w, 1 / 120) == 0, "update keeps half a step");
    b2t_near(box2d_world_get(_w, Box2DWorldParam.Alpha), 0.5, 0.001, "alpha");
    b2t_ok(box2d_world_update(_w, 1 / 120) == 1, "then runs it");
    b2t_ok(box2d_world_update(_w, 10) == 8, "at most MaxSteps");
    var _n = box2d_world_update_begin(_w, 1 / 30);
    b2t_ok(_n == 2, "update_begin");
    repeat (_n) b2t_code(box2d_world_update_step(_w), 0, "update_step");
    b2t_ok(box2d_world_count_moves(_w) == 1, "one body moved");

    // explosion
    var _y0 = box2d_body_get_y(_b);
    box2d_body_set_transform(_b, 100, 0, 0);
    box2d_body_set_velocity(_b, 0, 0);
    b2t_code(box2d_world_explode(_w, 50, 0, 100, 10, 5, -1), 0, "explode");
    b2t_ok(box2d_body_get_velocity_x(_b) > 10, $"pushed away ({box2d_body_get_velocity_x(_b)})");
    b2t_code(box2d_world_rebuild_static_tree(_w), 0, "rebuild");
    b2t_ok(string_length(box2d_world_get_hash(_w)) == 16, "hash");
}

function b2t_bodies()
{
    var _w = b2t_world();
    var _angles = [0, 30, 45, 90, 180, 270, -90, 359, 123.456];
    for (var _i = 0; _i < array_length(_angles); _i++)
    {
        var _a = box2d_body_create(_w, Box2DBodyType.Static, 10, 20, _angles[_i]);
        b2t_near(angle_difference(box2d_body_get_angle(_a), _angles[_i]), 0, 0.0001, $"angle {_angles[_i]}");
        // the same direction as GameMaker's: a point to the right goes where lengthdir says
        var _p = box2d_body_to_world(_a, 100, 0);
        b2t_ok(abs(_p.x - 10 - lengthdir_x(100, _angles[_i])) < 0.01 && abs(_p.y - 20 - lengthdir_y(100, _angles[_i])) < 0.01, $"direction of {_angles[_i]}");
        _p = box2d_body_to_local(_a, _p.x, _p.y);
        b2t_ok(abs(_p.x - 100) < 0.01 && abs(_p.y) < 0.01, "to_local");
    }
    var _d = new Box2DBodyDef();
    _d.type = Box2DBodyType.Dynamic; _d.x = 50; _d.y = 60; _d.angle = 15; _d.velocity_x = 70; _d.velocity_y = -80; _d.angular_velocity = 90; _d.linear_damping = 0.1; _d.angular_damping = 0.2;
    _d.gravity_scale = 0.5; _d.sleep_threshold = 3; _d.allow_sleep = false; _d.awake = true; _d.enabled = true; _d.bullet = true; _d.lock_x = false; _d.lock_y = true; _d.lock_angle = false;
    _d.allow_fast_rotation = true; _d.contact_recycling = true; _d.user = 1234; _d.name = "hero";
    var _b = box2d_body_create_def(_w, _d);
    b2t_ok(_b > 0, "create_def");
    b2t_ok(box2d_shape_create_box(_b, 0, 32, 64, 0, 0, 0, 0) > 0, "box");
    var _expected = [[Box2DBodyParam.Type, 2], [Box2DBodyParam.User, 1234], [Box2DBodyParam.LinearDamping, 0.1], [Box2DBodyParam.AngularDamping, 0.2], [Box2DBodyParam.GravityScale, 0.5], [Box2DBodyParam.Awake, 1],
        [Box2DBodyParam.Enabled, 1], [Box2DBodyParam.Bullet, 1], [Box2DBodyParam.AllowSleep, 0], [Box2DBodyParam.SleepThreshold, 3], [Box2DBodyParam.LockX, 0], [Box2DBodyParam.LockY, 1], [Box2DBodyParam.LockAngle, 0],
        [Box2DBodyParam.Mass, 2], [Box2DBodyParam.CenterX, 50], [Box2DBodyParam.CenterY, 60], [Box2DBodyParam.World, _w], [Box2DBodyParam.ShapeCount, 1], [Box2DBodyParam.JointCount, 0]];
    for (var _i = 0; _i < array_length(_expected); _i++) b2t_near(box2d_body_get(_b, _expected[_i][0]), _expected[_i][1], 0.001, $"body param {_expected[_i][0]}");
    b2t_near(box2d_body_get(_b, Box2DBodyParam.Inertia), 2 * (32 * 32 + 64 * 64) / 12, 2, "inertia");
    b2t_ok(box2d_body_get_x(_b) == 50 && box2d_body_get_y(_b) == 60, "position");
    b2t_near(box2d_body_get_velocity_x(_b), 70, 0.001, "velocity x");
    b2t_near(box2d_body_get_velocity_y(_b), -80, 0.001, "velocity y");
    b2t_near(box2d_body_get_angular_velocity(_b), 90, 0.001, "angular velocity");
    b2t_ok(box2d_body_get_name(_b) == "hero", "name");
    b2t_code(box2d_body_set_name(_b, "ñu"), 0, "set name");
    b2t_ok(box2d_body_get_name(_b) == "ñu", "name with ñ: " + box2d_body_get_name(_b));
    for (var _p = 0; _p <= Box2DBodyParam.ContactCapacity; _p++)
    {
        if (_p == Box2DBodyParam.ContactEvents || _p == Box2DBodyParam.HitEvents) continue;
        box2d_body_get(_b, _p);
        if (box2d_last_error_code() != 0) b2t_ok(false, $"reading body param {_p}");
    }
    var _set = [[Box2DBodyParam.User, -4], [Box2DBodyParam.LinearDamping, 0], [Box2DBodyParam.AngularDamping, 0], [Box2DBodyParam.GravityScale, 0], [Box2DBodyParam.Bullet, 0], [Box2DBodyParam.AllowSleep, 1], [Box2DBodyParam.SleepThreshold, 2],
        [Box2DBodyParam.SafetyFactor, 0.2], [Box2DBodyParam.LockY, 0], [Box2DBodyParam.LockAngle, 1], [Box2DBodyParam.LockAngle, 0], [Box2DBodyParam.ContactRecycling, 0], [Box2DBodyParam.Awake, 0], [Box2DBodyParam.Awake, 1],
        [Box2DBodyParam.Enabled, 0], [Box2DBodyParam.Enabled, 1], [Box2DBodyParam.Type, 1], [Box2DBodyParam.Type, 2]];
    for (var _i = 0; _i < array_length(_set); _i++)
    {
        b2t_code(box2d_body_set(_b, _set[_i][0], _set[_i][1]), 0, $"set body param {_set[_i][0]}");
        b2t_near(box2d_body_get(_b, _set[_i][0]), _set[_i][1], 0.001, $"body param {_set[_i][0]} after set");
    }
    b2t_code(box2d_body_set(_b, Box2DBodyParam.ContactEvents, 1), 0, "contact events");
    b2t_code(box2d_body_set(_b, Box2DBodyParam.HitEvents, 1), 0, "hit events");

    // forces: impulse = mass * speed
    var _m = box2d_body_get(_b, Box2DBodyParam.Mass), _inertia = box2d_body_get(_b, Box2DBodyParam.Inertia);
    var _still = function(_body) { box2d_body_set_velocity(_body, 0, 0); box2d_body_set_angular_velocity(_body, 0); box2d_body_set_transform(_body, 0, 0, 0); };
    _still(_b);
    box2d_body_apply_impulse_center(_b, _m * 100, 0, true);
    b2t_near(box2d_body_get_velocity_x(_b), 100, 0.01, "impulse");
    box2d_body_apply_impulse(_b, 0, _m * 10, 10, 0, true);
    b2t_near(box2d_body_get_velocity_y(_b), 10, 0.01, "impulse at a point");
    b2t_near(box2d_body_get_angular_velocity(_b), -radtodeg(_m * 10 * 10 / _inertia), 0.01, "and its spin: down on the right is clockwise");
    var _v = box2d_body_point_velocity(_b, 10, 0);
    b2t_near(_v.y, 10 + _m * 10 * 100 / _inertia, 0.01, "velocity of a point");
    _still(_b);
    box2d_body_apply_angular_impulse(_b, _inertia * 2, true);
    b2t_near(box2d_body_get_angular_velocity(_b), radtodeg(2), 0.01, "angular impulse");
    _still(_b);
    box2d_body_apply_force_center(_b, _m * 600, 0, true);
    box2d_body_apply_force(_b, 0, _m * 60, 0, 0, true);
    box2d_body_apply_torque(_b, _inertia * 6, true);
    box2d_world_step(_w, 1 / 60, 4);
    b2t_near(box2d_body_get_velocity_x(_b), 10, 0.01, "force for one step");
    b2t_near(box2d_body_get_velocity_y(_b), 1, 0.01, "force at a point");
    b2t_near(box2d_body_get_angular_velocity(_b), radtodeg(0.1), 0.05, "torque");
    _still(_b);
    box2d_body_apply_force_center(_b, _m * 600, 0, true);
    b2t_code(box2d_body_clear_forces(_b), 0, "clear forces");
    box2d_world_step(_w, 1 / 60, 4);
    b2t_near(box2d_body_get_velocity_x(_b), 0, 0.0001, "cleared");
    b2t_code(box2d_body_set_mass(_b, 10, 5, 0, 5000), 0, "set mass");
    b2t_ok(box2d_body_get(_b, Box2DBodyParam.Mass) == 10 && abs(box2d_body_get(_b, Box2DBodyParam.LocalCenterX) - 5) < 0.001 && abs(box2d_body_get(_b, Box2DBodyParam.Inertia) - 5000) < 1, "mass data");
    b2t_code(box2d_body_update_mass(_b), 0, "update mass");
    b2t_near(box2d_body_get(_b, Box2DBodyParam.Mass), _m, 0.001, "mass from the shapes");
    var _r = box2d_body_get_bounds(_b);
    b2t_ok(_r.x2 - _r.x1 >= 32 && _r.y2 - _r.y1 >= 64, "bounds");

    // a platform moved by target
    var _k = box2d_body_create(_w, Box2DBodyType.Kinematic, 0, 0, 0);
    for (var _i = 1; _i <= 30; _i++) { box2d_body_set_target(_k, _i * 2, _i, _i, 1 / 60, true); box2d_world_step(_w, 1 / 60, 4); }
    b2t_near(box2d_body_get_x(_k), 60, 0.01, "target x");
    b2t_near(box2d_body_get_y(_k), 30, 0.01, "target y");
    b2t_near(box2d_body_get_angle(_k), 30, 0.05, "target angle");
    b2t_code(box2d_body_wake_touching(_b), 0, "wake touching");
    var _s = box2d_scratch(64);
    b2t_ok(box2d_body_read_shapes(_b, _s, 0) == 1 && box2d_shape_get(buffer_peek(_s, 0, buffer_f64), Box2DShapeParam.Body) == _b, "read shapes");
    b2t_ok(box2d_body_read_joints(_b, _s, 0) == 0 && box2d_body_read_contacts(_b, _s, 0) == 0, "no joints, no contacts");
}

function b2t_shapes()
{
    var _w = b2t_world();
    var _d = new Box2DShapeDef();
    _d.density = 2; _d.friction = 0.3; _d.restitution = 0.4; _d.rolling_resistance = 0.05; _d.tangent_speed = 32; _d.material = 7; _d.color = c_red; _d.category = 2; _d.mask = 5; _d.group = -3;
    _d.contact_events = true; _d.hit_events = true; _d.sensor_events = true; _d.user = 99;
    var _def = box2d_shape_def_create(_d);
    b2t_ok(_def > 0, "shape def");
    var _b = box2d_body_create(_w, Box2DBodyType.Dynamic, 100, 100, 0);
    var _s = box2d_shape_create_circle(_b, _def, 0, 0, 16);
    var _expected = [[Box2DShapeParam.Type, Box2DShapeType.Circle], [Box2DShapeParam.Body, _b], [Box2DShapeParam.Chain, 0], [Box2DShapeParam.Sensor, 0], [Box2DShapeParam.User, 99], [Box2DShapeParam.Density, 2], [Box2DShapeParam.Friction, 0.3],
        [Box2DShapeParam.Restitution, 0.4], [Box2DShapeParam.RollingResistance, 0.05], [Box2DShapeParam.TangentSpeed, 32], [Box2DShapeParam.Material, 7], [Box2DShapeParam.Color, c_red], [Box2DShapeParam.Category, 2], [Box2DShapeParam.Mask, 5],
        [Box2DShapeParam.Group, -3], [Box2DShapeParam.ContactEvents, 1], [Box2DShapeParam.HitEvents, 1], [Box2DShapeParam.SensorEvents, 1]];
    for (var _i = 0; _i < array_length(_expected); _i++) b2t_near(box2d_shape_get(_s, _expected[_i][0]), _expected[_i][1], 0.001, $"shape param {_expected[_i][0]}");
    b2t_near(box2d_body_get(_b, Box2DBodyParam.Mass), 2 * pi * 0.25, 0.001, "mass of the circle");
    var _set = [[Box2DShapeParam.User, 5], [Box2DShapeParam.Density, 1], [Box2DShapeParam.Friction, 0.9], [Box2DShapeParam.Restitution, 0], [Box2DShapeParam.RollingResistance, 0], [Box2DShapeParam.TangentSpeed, 0], [Box2DShapeParam.Material, 3],
        [Box2DShapeParam.Color, c_black], [Box2DShapeParam.Category, 1], [Box2DShapeParam.Mask, -1], [Box2DShapeParam.Group, 0], [Box2DShapeParam.ContactEvents, 0], [Box2DShapeParam.HitEvents, 0], [Box2DShapeParam.SensorEvents, 0]];
    for (var _i = 0; _i < array_length(_set); _i++)
    {
        b2t_code(box2d_shape_set(_s, _set[_i][0], _set[_i][1]), 0, $"set shape param {_set[_i][0]}");
        b2t_near(box2d_shape_get(_s, _set[_i][0]), _set[_i][1], 0.001, $"shape param {_set[_i][0]} after set");
    }
    b2t_code(box2d_shape_set_filter(_s, 8, 16, 4), 0, "filter");
    b2t_ok(box2d_shape_get(_s, Box2DShapeParam.Category) == 8 && box2d_shape_get(_s, Box2DShapeParam.Mask) == 16 && box2d_shape_get(_s, Box2DShapeParam.Group) == 4, "filter values");
    b2t_code(box2d_shape_def_destroy(_def), 0, "def destroy");
    b2t_ok(box2d_shape_create_circle(_b, _def, 0, 0, 16) == 0, "a destroyed definition");

    var _list = [
        ["capsule", box2d_shape_create_capsule(_b, 0, -10, 0, 10, 0, 8), Box2DShapeType.Capsule, 2],
        ["box", box2d_shape_create_box(_b, 0, 40, 20, 5, 0, 30, 2), Box2DShapeType.Polygon, 4],
        ["polygon", box2d_shape_create_polygon_array(_b, 0, [0, -20, 20, 10, -20, 10]), Box2DShapeType.Polygon, 3],
        ["segment", box2d_shape_create_segment(_b, 0, -30, 0, 30, 0), Box2DShapeType.Segment, 2],
        ["chain segment", box2d_shape_create_chain_segment(_b, 0, -50, 0, -30, 0, 30, 0, 50, 0), Box2DShapeType.ChainSegment, 2],
        ["circle", _s, Box2DShapeType.Circle, 1]];
    var _g = box2d_scratch(256);
    for (var _i = 0; _i < array_length(_list); _i++)
    {
        var _h = _list[_i][1];
        b2t_ok(_h > 0 && box2d_shape_get(_h, Box2DShapeParam.Type) == _list[_i][2], _list[_i][0]);
        b2t_ok(box2d_shape_read_geometry(_h, _g, 0) == _list[_i][3], $"points of the {_list[_i][0]}");
        var _r = box2d_shape_get_bounds(_h);
        b2t_ok(_r.x2 > _r.x1, $"bounds of the {_list[_i][0]}");
    }
    b2t_ok(box2d_shape_create_polygon_array(_b, 0, [0, 0, 10, 0]) == 0, "a polygon of 2 points");
    b2t_ok(box2d_shape_create_circle(_b, 0, 0, 0, -5) == 0, "a negative radius");
    b2t_code(box2d_shape_set_circle(_s, 0, 0, 20), 0, "to circle");
    b2t_code(box2d_shape_set_capsule(_s, 0, -10, 0, 10, 10), 0, "to capsule");
    b2t_code(box2d_shape_set_box(_s, 30, 30, 0, 0, 0, 0), 0, "to box");
    box2d_shape_read_geometry(_s, _g, 0);
    b2t_ok(abs(abs(buffer_peek(_g, 0, buffer_f32)) - 15) < 0.001, "geometry of the box");
    b2t_code(box2d_shape_set_polygon(_s, box2d_points([0, -10, 10, 10, -10, 10]), 0, 3, 0), 0, "to polygon");
    b2t_code(box2d_shape_set_segment(_s, -10, 0, 10, 0), 0, "to segment");
    b2t_code(box2d_shape_set_box(_s, 32, 32, 0, 0, 0, 0), 0, "to box again");
    b2t_ok(box2d_shape_test_point(_s, 110, 110) && !box2d_shape_test_point(_s, 120, 100), "test point");
    var _hit = box2d_shape_cast_ray(_s, 0, 100, 200, 100);
    b2t_ok(_hit.hit && abs(_hit.x - 84) < 0.01 && abs(_hit.normal_x + 1) < 0.001, "ray against a shape");
    var _p = box2d_shape_closest_point(_s, 100, 0);
    b2t_ok(abs(_p.x - 100) < 0.01 && abs(_p.y - 84) < 0.01, "closest point");
    var _b2 = box2d_body_create(_w, Box2DBodyType.Dynamic, 200, 100, 0), _s2 = box2d_shape_create_circle(_b2, 0, 0, 0, 10);
    b2t_near(box2d_shape_distance(_s, _s2), 74, 0.05, "distance");
    box2d_body_set(_b2, Box2DBodyParam.GravityScale, 0);
    repeat (30) { box2d_shape_apply_wind(_s2, 300, 0, 1, 0, true); box2d_world_step(_w, 1 / 60, 4); }
    b2t_ok(box2d_body_get_velocity_x(_b2) > 1, "wind");
    var _n = box2d_body_get(_b, Box2DBodyParam.ShapeCount);
    b2t_code(box2d_shape_destroy(_list[0][1], true), 0, "destroy");
    b2t_ok(!box2d_is_valid(_list[0][1]) && box2d_body_get(_b, Box2DBodyParam.ShapeCount) == _n - 1, "one less");

    // conveyor belt, and bounce
    _d = new Box2DShapeDef(); _d.tangent_speed = 64; _d.friction = 0.9;
    _def = box2d_shape_def_create(_d);
    b2t_ground(_w, _def);
    var _box = box2d_body_create(_w, Box2DBodyType.Dynamic, 600, 384, 0);
    box2d_shape_create_box(_box, 0, 32, 32, 0, 0, 0, 0);
    b2t_steps(_w, 120);
    b2t_near(abs(box2d_body_get_velocity_x(_box)), 64, 2, "conveyor belt");
}

function b2t_chains()
{
    var _w = b2t_world(), _g = box2d_body_create(_w, Box2DBodyType.Static, 0, 0, 0);
    var _c = box2d_chain_create_array(_g, 0, [-100, 300, 0, 400, 200, 400, 400, 400, 600, 400, 700, 300], false);
    b2t_ok(_c > 0 && box2d_handle_kind(_c) == Box2DKind.Chain, "open chain");
    var _n = box2d_chain_count(_c);
    b2t_ok(_n == 3, $"segments without the guides: {_n}");
    var _b = box2d_scratch(256);
    b2t_ok(box2d_chain_read_segments(_c, _b, 0) == _n, "read segments");
    var _seg = buffer_peek(_b, 0, buffer_f64);
    b2t_ok(box2d_shape_get(_seg, Box2DShapeParam.Chain) == _c && box2d_shape_get(_seg, Box2DShapeParam.Type) == Box2DShapeType.ChainSegment, "a segment knows its chain");
    b2t_code(box2d_chain_set_material(_c, -1, 0.5, 0.1, 0, 0, 3), 0, "material of all");
    b2t_near(box2d_shape_get(_seg, Box2DShapeParam.Friction), 0.5, 0.001, "its friction");
    b2t_code(box2d_chain_set_material(_c, 1, 0.2, 0.1, 0, 0, 3), 0, "material of one");
    b2t_ok(box2d_chain_set_material(_c, 9, 0.2, 0.1, 0, 0, 3) != 0, "no segment 9");
    // a ball rests on it from above, and passes from below
    var _ball = box2d_body_create(_w, Box2DBodyType.Dynamic, 300, 350, 0);
    box2d_shape_create_circle(_ball, 0, 0, 0, 10);
    b2t_steps(_w, 120);
    b2t_near(box2d_body_get_y(_ball), 390, 0.5, "a ball on the chain");
    var _below = box2d_body_create(_w, Box2DBodyType.Dynamic, 100, 450, 0);
    box2d_shape_create_circle(_below, 0, 0, 0, 10);
    box2d_body_set_velocity(_below, 0, -300);
    b2t_steps(_w, 20);
    b2t_ok(box2d_body_get_y(_below) < 390, "one-sided");
    b2t_code(box2d_chain_destroy(_c), 0, "destroy");
    b2t_ok(!box2d_is_valid(_c) && !box2d_is_valid(_seg), "gone");
    _c = box2d_chain_create_array(_g, 0, [0, 0, 100, 0, 100, 100, 0, 100], true);
    b2t_ok(box2d_chain_count(_c) == 4, "a loop has as many segments as points");
    b2t_ok(box2d_chain_create_array(_g, 0, [0, 0, 100, 0, 100, 100], false) == 0, "3 points are too few");
}

function b2t_events()
{
    var _w = b2t_world(), _d = new Box2DShapeDef();
    _d.contact_events = true; _d.hit_events = true; _d.sensor_events = true;
    var _def = box2d_shape_def_create(_d);
    b2t_ground(_w);
    var _box = box2d_body_create(_w, Box2DBodyType.Dynamic, 100, 200, 0);
    box2d_body_set(_box, Box2DBodyParam.User, 77);
    var _shape = box2d_shape_create_box(_box, _def, 32, 32, 0, 0, 0, 0);
    _d = new Box2DShapeDef(); _d.sensor = true;
    var _sensor_def = box2d_shape_def_create(_d);
    var _zone = box2d_body_create(_w, Box2DBodyType.Static, 100, 300, 0);
    var _sensor = box2d_shape_create_box(_zone, _sensor_def, 100, 20, 0, 0, 0, 0);
    global.b2t_seen = array_create(65, 0);
    global.b2t_contact = 0;
    var _inside = 0, _b = box2d_scratch(4096);
    repeat (400)
    {
        box2d_world_step(_w, 1 / 60, 4);
        if (box2d_shape_read_overlaps(_sensor, box2d_scratch(4096), 0) == 1) _inside++;
        box2d_world_each_event(_w, Box2DEvent.All, function(_e)
        {
            global.b2t_seen[_e.kind]++;
            if (_e.kind == Box2DEvent.ContactBegin) { global.b2t_contact = _e.contact; b2t_near(_e.py, 400, 3, "where it touched"); b2t_near(abs(_e.ny), 1, 0.01, "normal"); }
            if (_e.kind == Box2DEvent.ContactHit) b2t_ok(_e.hit_speed > 200, "how fast it hit");
            if (_e.kind == Box2DEvent.SensorBegin) b2t_ok(_e.user_b == 77, "who entered the sensor");
        });
    }
    b2t_ok(global.b2t_seen[Box2DEvent.ContactBegin] >= 1, "contact begin");
    b2t_ok(global.b2t_seen[Box2DEvent.ContactHit] >= 1, "contact hit");
    b2t_ok(global.b2t_seen[Box2DEvent.SensorBegin] == 1 && global.b2t_seen[Box2DEvent.SensorEnd] == 1, "sensor begin and end");
    b2t_ok(_inside > 3, "read overlaps");
    b2t_ok(global.b2t_seen[Box2DEvent.BodySleep] == 1 && box2d_world_get(_w, Box2DWorldParam.AwakeBodyCount) == 0, "asleep");
    b2t_ok(box2d_body_read_contacts(_box, _b, 0) == 1 && box2d_shape_read_contacts(_shape, _b, 0) == 1, "read contacts");
    b2t_ok(box2d_contact_read(global.b2t_contact, _b, 0) == 1 && box2d_handle_kind(global.b2t_contact) == Box2DKind.Contact, "contact of the event");
    // what the records say: f64 contact, shape a, shape b; the weight is on it
    b2t_ok(buffer_peek(_b, 0, buffer_f64) == global.b2t_contact, "contact record");
    box2d_body_destroy(_box);
    box2d_world_step(_w, 1 / 60, 4);
    b2t_ok(box2d_world_count_events(_w, Box2DEvent.ContactEnd) == 1, "end event of a destroyed shape");
    b2t_ok(box2d_world_read_events(_w, Box2DEvent.ContactEnd, _b, 0) == 1 && buffer_peek(_b, 0, buffer_s32) == Box2DEvent.ContactEnd, "read events");
    b2t_ok(!box2d_is_valid(global.b2t_contact), "the contact is gone");
    // events of every step of an update
    var _ball = box2d_body_create(_w, Box2DBodyType.Dynamic, 300, 389, 0);
    box2d_shape_create_circle(_ball, _def, 0, 0, 10);
    box2d_world_update(_w, 5 / 60);
    b2t_ok(box2d_world_count_events(_w, Box2DEvent.ContactBegin) == 1, "events of an update");
    // too small a buffer says so
    repeat (10) { var _x = box2d_body_create(_w, Box2DBodyType.Dynamic, 500 + irandom(0), 100, 0); box2d_shape_create_circle(_x, 0, 0, 0, 5); }
    box2d_world_step(_w, 1 / 60, 4);
    var _small = buffer_create(40, buffer_fixed, 1);
    b2t_ok(box2d_world_read_moves(_w, _small, 0) == 2 && box2d_last_error_code() == Box2DError.BufferTooSmall, "a buffer for 2 records gets 2");
    buffer_delete(_small);
    // one-way platform
    var _p = box2d_body_create(_w, Box2DBodyType.Static, 1000, 300, 0), _ps = box2d_shape_create_box(_p, 0, 200, 20, 0, 0, 0, 0);
    b2t_code(box2d_shape_set_one_way(_ps, 0, -1), 0, "one way");
    var _up = box2d_body_create(_w, Box2DBodyType.Dynamic, 1000, 370, 0), _top = 999;
    box2d_shape_create_box(_up, 0, 20, 20, 0, 0, 0, 0);
    box2d_body_set_velocity(_up, 0, -330);
    repeat (300) { box2d_world_step(_w, 1 / 60, 4); _top = min(_top, box2d_body_get_y(_up)); }
    b2t_ok(_top < 260, "jumps up through it");
    b2t_near(box2d_body_get_y(_up), 280, 0.5, "and lands on it");
}

function b2t_queries()
{
    var _w = b2t_world();
    b2t_ground(_w);
    var _bodies = [];
    for (var _i = 0; _i < 3; _i++)
    {
        var _x = box2d_body_create(_w, Box2DBodyType.Static, 100 + _i * 100, 100, 0);
        box2d_body_set(_x, Box2DBodyParam.User, 10 + _i);
        box2d_shape_create_box(_x, 0, 20, 20, 0, 0, 0, 0);
        array_push(_bodies, _x);
    }
    var _b = box2d_scratch(4096);
    var _h = box2d_world_cast_ray(_w, 0, 100, 500, 100, 1, -1);
    b2t_ok(_h.hit && _h.user == 10 && _h.body == _bodies[0] && box2d_is_valid(_h.shape), "ray");
    b2t_near(_h.x, 90, 0.01, "ray x");
    b2t_near(_h.normal_x, -1, 0.001, "ray normal");
    b2t_near(_h.fraction, 0.18, 0.0001, "ray fraction");
    b2t_ok(!box2d_world_cast_ray(_w, 0, 50, 500, 50, 1, -1).hit, "ray that misses");
    b2t_ok(!box2d_world_cast_ray(_w, 0, 100, 500, 100, 1, 2).hit, "ray with another mask");
    var _n = box2d_world_cast_ray_all(_w, 0, 100, 500, 100, 1, -1, _b, 0), _l = box2d_hits_to_array(_b, _n);
    b2t_ok(_n == 3 && _l[0].user == 10 && _l[2].user == 12 && _l[1].fraction < _l[2].fraction, "every hit in order");
    var _rays = box2d_points([100, 0, 100, 200, 150, 0, 150, 200, 200, 0, 200, 200]), _out = buffer_create(96, buffer_fixed, 1);
    buffer_fill(_out, 0, buffer_u8, 0, 96);
    b2t_ok(box2d_world_cast_rays(_w, _rays, 0, 3, 1, -1, _out, 0) == 2, "3 rays, 2 hits");
    b2t_ok(buffer_peek(_out, 28, buffer_s32) == 10 && buffer_peek(_out, 32, buffer_f64) == 0 && buffer_peek(_out, 92, buffer_s32) == 11, "one record per ray");
    buffer_delete(_out);
    _b = box2d_scratch(4096);
    b2t_ok(box2d_world_cast_circle(_w, 0, 100, 5, 500, 0, 1, -1, _b, 0) == 3, "cast circle");
    b2t_near(buffer_peek(_b, 24, buffer_f32), 85 / 500, 0.002, "its fraction");
    b2t_ok(box2d_world_cast_capsule(_w, 0, 95, 0, 105, 5, 500, 0, 1, -1, _b, 0) == 3, "cast capsule");
    b2t_ok(box2d_world_cast_box(_w, 0, 100, 10, 10, 45, 500, 0, 1, -1, _b, 0) == 3, "cast box");
    var _poly = buffer_create(32, buffer_fixed, 1), _t = [-5, 95, 5, 95, 0, 105];
    for (var _i = 0; _i < 6; _i++) buffer_write(_poly, buffer_f32, _t[_i]);
    b2t_ok(box2d_world_cast_polygon(_w, _poly, 0, 3, 0, 500, 0, 1, -1, _b, 0) == 3, "cast polygon");
    b2t_ok(box2d_world_overlap_point(_w, 105, 105, 1, -1, _b, 0) == 1 && buffer_peek(_b, 8, buffer_s32) == 10, "overlap point");
    b2t_ok(box2d_world_overlap_point(_w, 150, 100, 1, -1, _b, 0) == 0, "nothing there");
    b2t_ok(box2d_world_overlap_rect(_w, 80, 80, 220, 120, 1, -1, _b, 0) == 2, "overlap rect");
    b2t_ok(box2d_world_overlap_circle(_w, 150, 100, 41, 1, -1, _b, 0) == 2 && box2d_world_overlap_circle(_w, 150, 100, 39, 1, -1, _b, 0) == 0, "overlap circle");
    b2t_ok(array_length(box2d_overlaps_to_array(_b, box2d_world_overlap_capsule(_w, 100, 80, 300, 80, 11, 1, -1, _b, 0))) == 3, "overlap capsule");
    b2t_ok(box2d_world_overlap_box(_w, 150, 100, 82, 10, 0, 1, -1, _b, 0) == 2 && box2d_world_overlap_box(_w, 150, 100, 82, 10, 90, 1, -1, _b, 0) == 0, "overlap box");
    buffer_seek(_poly, buffer_seek_start, 0);
    _t = [95, 60, 105, 60, 100, 95];
    for (var _i = 0; _i < 6; _i++) buffer_write(_poly, buffer_f32, _t[_i]);
    b2t_ok(box2d_world_overlap_polygon(_w, _poly, 0, 3, 0, 1, -1, _b, 0) == 1, "overlap polygon");
    buffer_delete(_poly);
}

function b2t_joints()
{
    var _w = b2t_world();
    var _pair = function(_world, _x)
    {
        var _a = box2d_body_create(_world, Box2DBodyType.Static, _x, 100, 0), _b = box2d_body_create(_world, Box2DBodyType.Dynamic, _x + 100, 100, 0);
        box2d_shape_create_box(_b, 0, 40, 10, 0, 0, 0, 0);
        return [_a, _b];
    };
    var _types = [Box2DJointType.Distance, Box2DJointType.Revolute, Box2DJointType.Prismatic, Box2DJointType.Wheel, Box2DJointType.Weld, Box2DJointType.Motor, Box2DJointType.Filter], _made = [], _p;
    _p = _pair(_w, 0); array_push(_made, box2d_joint_create_distance(_p[0], _p[1], 0, 100, 100, 100));
    _p = _pair(_w, 300); array_push(_made, box2d_joint_create_revolute(_p[0], _p[1], 300, 100));
    _p = _pair(_w, 600); array_push(_made, box2d_joint_create_prismatic(_p[0], _p[1], 600, 100, 0));
    _p = _pair(_w, 900); array_push(_made, box2d_joint_create_wheel(_p[0], _p[1], 1000, 100, 90));
    _p = _pair(_w, 1200); array_push(_made, box2d_joint_create_weld(_p[0], _p[1], 1200, 100));
    _p = _pair(_w, 1500); array_push(_made, box2d_joint_create_motor(_p[0], _p[1]));
    _p = _pair(_w, 1800); array_push(_made, box2d_joint_create_filter(_p[0], _p[1]));
    for (var _i = 0; _i < array_length(_made); _i++)
    {
        b2t_ok(_made[_i] > 0 && box2d_joint_get(_made[_i], Box2DJointParam.Type) == _types[_i], $"joint of type {_types[_i]}");
        b2t_ok(box2d_handle_kind(box2d_joint_get(_made[_i], Box2DJointParam.BodyA)) == Box2DKind.Body, "its body");
        // every parameter either works or says it is not supported
        for (var _q = 0; _q <= Box2DJointParam.Impulse; _q++)
        {
            box2d_joint_get(_made[_i], _q);
            var _c = box2d_last_error_code();
            if (_c != 0 && _c != Box2DError.NotSupported) b2t_ok(false, $"joint type {_types[_i]} param {_q}");
        }
    }
    box2d_joint_set_limits(_made[1], -30, 10);
    b2t_near(box2d_joint_get(_made[1], Box2DJointParam.LowerLimit), -30, 0.001, "lower limit");
    b2t_near(box2d_joint_get(_made[1], Box2DJointParam.UpperLimit), 10, 0.001, "upper limit");
    box2d_joint_set_limits(_made[2], -50, 20);
    box2d_joint_set(_made[2], Box2DJointParam.EnableMotor, 1);
    box2d_joint_set(_made[2], Box2DJointParam.MaxMotorForce, 500);
    box2d_joint_set(_made[2], Box2DJointParam.MotorSpeed, 100);
    b2t_steps(_w, 240);
    b2t_near(point_distance(0, 100, box2d_body_get_x(box2d_joint_get(_made[0], Box2DJointParam.BodyB)), box2d_body_get_y(box2d_joint_get(_made[0], Box2DJointParam.BodyB))), 100, 0.5, "distance kept");
    b2t_near(box2d_joint_get(_made[0], Box2DJointParam.CurrentLength), 100, 0.5, "current length");
    b2t_near(box2d_joint_get(_made[1], Box2DJointParam.Angle), -30, 1, "hinge at its limit");
    b2t_near(box2d_joint_get(_made[2], Box2DJointParam.Translation), 20, 0.5, "slider at its limit");
    b2t_near(box2d_body_get_y(box2d_joint_get(_made[4], Box2DJointParam.BodyB)), 100, 1, "weld holds");
    b2t_ok(box2d_body_get_y(box2d_joint_get(_made[6], Box2DJointParam.BodyB)) > 500, "filter joint holds nothing");
    b2t_ok(abs(box2d_joint_get(_made[4], Box2DJointParam.ForceY)) > 1, "weld force");
    b2t_code(box2d_joint_set(_made[1], Box2DJointParam.Translation, 1), Box2DError.NotSupported, "a hinge has no translation");
    b2t_code(box2d_joint_set(_made[1], Box2DJointParam.User, 5), 0, "user");
    b2t_ok(box2d_joint_get(_made[1], Box2DJointParam.User) == 5, "user value");
    b2t_code(box2d_joint_set_frame_a(_made[1], 10, 0, 0), 0, "frame a");
    b2t_code(box2d_joint_set_frame_b(_made[1], -90, 0, 0), 0, "frame b");
    b2t_code(box2d_joint_wake(_made[1]), 0, "wake");
    // a hinge with motor: degrees per second, counter-clockwise
    var _d = new Box2DJointDef();
    var _wheel = box2d_body_create(_w, Box2DBodyType.Dynamic, 2100, 100, 0), _hub = box2d_body_create(_w, Box2DBodyType.Static, 2100, 100, 0);
    box2d_shape_create_circle(_wheel, 0, 0, 0, 20);
    _d.type = Box2DJointType.Revolute; _d.body_a = _hub; _d.body_b = _wheel; _d.x = 2100; _d.y = 100; _d.motor_speed = 90; _d.max_motor_torque = 1000000; _d.user = 3;
    var _j = box2d_joint_create_def(_d);
    b2t_ok(_j > 0 && box2d_joint_get(_j, Box2DJointParam.EnableMotor) == 1 && box2d_joint_get(_j, Box2DJointParam.User) == 3, "joint def");
    b2t_steps(_w, 60);
    b2t_near(box2d_body_get_angular_velocity(_wheel), 90, 0.5, "motor speed");
    b2t_near(box2d_joint_get(_j, Box2DJointParam.Speed), 90, 0.5, "joint speed");
    // spring to a target angle
    box2d_joint_set(_j, Box2DJointParam.EnableMotor, 0);
    box2d_joint_set(_j, Box2DJointParam.EnableSpring, 1);
    box2d_joint_set(_j, Box2DJointParam.SpringHertz, 5);
    box2d_joint_set(_j, Box2DJointParam.SpringDamping, 1);
    box2d_joint_set(_j, Box2DJointParam.Target, 45);
    b2t_steps(_w, 180);
    b2t_near(box2d_joint_get(_j, Box2DJointParam.Angle), 45, 0.5, "spring to 45 degrees");
    // threshold event
    box2d_joint_set(_made[4], Box2DJointParam.ForceThreshold, 1);
    box2d_joint_wake(_made[4]);
    box2d_world_step(_w, 1 / 60, 4);
    b2t_ok(box2d_world_count_events(_w, Box2DEvent.Joint) >= 1, "joint event");
    // mover and pogo: only through the definition
    var _kinds = [Box2DJointType.Mover, Box2DJointType.Pogo];
    for (var _i = 0; _i < 2; _i++)
    {
        _p = _pair(_w, 2400 + _i * 300);
        _d = new Box2DJointDef();
        _d.type = _kinds[_i]; _d.body_a = _p[0]; _d.body_b = _p[1]; _d.x = 2400 + _i * 300; _d.y = 100; _d.x2 = 2500 + _i * 300; _d.y2 = 100; _d.velocity_x = 50; _d.max_force_x = 1000; _d.max_force_y = 1000;
        _d.spring_hertz = 5; _d.spring_damping = 0.8; _d.normal_x = 0; _d.normal_y = -1;
        _j = box2d_joint_create_def(_d);
        b2t_ok(_j > 0 && box2d_joint_get(_j, Box2DJointParam.Type) == _kinds[_i], $"joint of type {_kinds[_i]}");
        for (var _q = 0; _q <= Box2DJointParam.Impulse; _q++)
        {
            box2d_joint_get(_j, _q);
            var _c = box2d_last_error_code();
            if (_c != 0 && _c != Box2DError.NotSupported) b2t_ok(false, $"joint type {_kinds[_i]} param {_q}");
        }
        b2t_steps(_w, 10);
    }
    _d = new Box2DJointDef();
    _d.type = Box2DJointType.Weld;
    b2t_ok(box2d_joint_create_def(_d) == 0, "a joint without bodies");
    b2t_code(box2d_joint_destroy(_made[4]), 0, "destroy");
    b2t_ok(!box2d_is_valid(_made[4]), "gone");
    var _a = box2d_joint_get(_made[1], Box2DJointParam.BodyA), _buffer = box2d_scratch(64);
    b2t_ok(box2d_body_read_joints(_a, _buffer, 0) == 1 && buffer_peek(_buffer, 0, buffer_f64) == _made[1], "joints of a body");
    box2d_body_destroy(_a);
    b2t_ok(!box2d_is_valid(_made[1]), "a joint goes with its body");
}

function b2t_character()
{
    var _w = b2t_world(), _d = new Box2DCharacterDef();
    b2t_ground(_w);
    _d.x = 200; _d.y = 300; _d.radius = 10; _d.height = 50; _d.max_speed = 190; _d.jump_speed = 320; _d.gravity = 960; _d.step_height = 12; _d.max_fall_speed = 800; _d.coyote_time = 0.1; _d.jump_buffer = 0.1;
    var _c = box2d_character_create(_w, _d);
    b2t_ok(_c > 0 && box2d_handle_kind(_c) == Box2DKind.Character, "create");
    var _run = function(_world, _who, _n, _throttle) { repeat (_n) { box2d_character_update(_who, 1 / 60, _throttle); box2d_world_step(_world, 1 / 60, 4); } };
    var _get = box2d_character_get;
    _run(_w, _c, 120, 0);
    var _rest = 400 - 12 - 25;
    b2t_ok(box2d_character_get(_c, Box2DCharacterParam.OnGround) == 1, "on the ground");
    b2t_near(box2d_character_get(_c, Box2DCharacterParam.Y), _rest, 1, "floats a step above it");
    b2t_near(box2d_character_get(_c, Box2DCharacterParam.GroundNormalY), -1, 0.001, "ground normal");
    b2t_ok(box2d_handle_kind(box2d_character_get(_c, Box2DCharacterParam.GroundBody)) == Box2DKind.Body, "ground body");
    for (var _p = 0; _p <= Box2DCharacterParam.Height; _p++) { box2d_character_get(_c, _p); if (box2d_last_error_code() != 0) b2t_ok(false, $"character param {_p}"); }
    _run(_w, _c, 60, 1);
    b2t_near(box2d_character_get(_c, Box2DCharacterParam.VelocityX), 190, 1, "full speed");
    _run(_w, _c, 60, 0);
    b2t_near(box2d_character_get(_c, Box2DCharacterParam.VelocityX), 0, 0.5, "stops");
    b2t_ok(box2d_character_jump(_c), "jump");
    var _top = 999;
    repeat (80) { _run(_w, _c, 1, 0); _top = min(_top, box2d_character_get(_c, Box2DCharacterParam.Y)); }
    b2t_near(_top, _rest - 320 * 320 / 960 / 2, 4, "height of the jump");
    box2d_character_jump(_c); _run(_w, _c, 3, 0);
    b2t_code(box2d_character_cut_jump(_c, 0.4), 0, "cut jump");
    b2t_ok(!box2d_character_jump(_c), "no jump in the air: kept in the buffer");
    var _low = 999;
    repeat (12) { _run(_w, _c, 1, 0); _low = min(_low, box2d_character_get(_c, Box2DCharacterParam.Y)); }
    b2t_ok(_low > _top + 10, "a short hop");
    _run(_w, _c, 60, 0);
    // steps, a slope, a wall
    var _level = box2d_body_create(_w, Box2DBodyType.Static, 0, 0, 0);
    for (var _i = 0; _i < 4; _i++) box2d_shape_create_box(_level, 0, 60, 10 * (_i + 1), 600 + _i * 60, 400 - 5 * (_i + 1), 0, 0);
    box2d_shape_create_box(_level, 0, 20, 300, 860, 300, 0, 0);
    box2d_character_teleport(_c, 520, _rest);
    _run(_w, _c, 180, 1);
    b2t_ok(box2d_character_get(_c, Box2DCharacterParam.WallRight) == 1 && box2d_character_get(_c, Box2DCharacterParam.WallLeft) == 0, "a wall on its right");
    b2t_near(box2d_character_get(_c, Box2DCharacterParam.X), 850 - 10, 0.5, "stops at the wall");
    box2d_character_teleport(_c, 780, _rest - 40);
    _run(_w, _c, 60, 0);
    b2t_near(box2d_character_get(_c, Box2DCharacterParam.Y), _rest - 40, 1, "on the last step");
    // one-way platform: up through it, then drop
    var _thin = box2d_body_create(_w, Box2DBodyType.Static, 1200, 320, 0);
    box2d_shape_set_one_way(box2d_shape_create_box(_thin, 0, 200, 10, 0, 0, 0, 0), 0, -1);
    b2t_code(box2d_character_set(_c, Box2DCharacterParam.JumpSpeed, 560), 0, "set jump speed");
    box2d_character_teleport(_c, 1200, _rest);
    _run(_w, _c, 20, 0);
    box2d_character_jump(_c);
    _run(_w, _c, 120, 0);
    b2t_near(box2d_character_get(_c, Box2DCharacterParam.Y), 315 - 12 - 25, 1, "on a one-way platform");
    b2t_ok(box2d_character_get(_c, Box2DCharacterParam.GroundBody) == _thin, "stands on it");
    b2t_code(box2d_character_drop(_c, 0.3), 0, "drop");
    _run(_w, _c, 90, 0);
    b2t_near(box2d_character_get(_c, Box2DCharacterParam.Y), _rest, 1, "dropped through it");
    // carried by a platform
    var _m = box2d_body_create(_w, Box2DBodyType.Kinematic, 1600, 300, 0);
    box2d_shape_create_box(_m, 0, 200, 10, 0, 0, 0, 0);
    box2d_character_teleport(_c, 1600, 240);
    _run(_w, _c, 60, 0);
    box2d_body_set_velocity(_m, 80, -20);
    _run(_w, _c, 120, 0);
    b2t_near(box2d_character_get(_c, Box2DCharacterParam.X) - box2d_body_get_x(_m), 0, 3, "carried by a platform");
    // pushes a crate
    var _crate = box2d_body_create(_w, Box2DBodyType.Dynamic, 2000, 384, 0);
    box2d_shape_create_box(_crate, 0, 30, 30, 0, 0, 0, 0);
    box2d_character_teleport(_c, 1940, _rest);
    _run(_w, _c, 90, 1);
    b2t_ok(box2d_body_get_x(_crate) > 2010, $"pushes a crate ({box2d_body_get_x(_crate)})");
    // top-down sliding
    box2d_character_teleport(_c, 820, 300);
    b2t_ok(box2d_character_move(_c, 100, 30) >= 1, "move touches the wall");
    b2t_near(box2d_character_get(_c, Box2DCharacterParam.X), 840, 0.5, "and slides");
    b2t_near(box2d_character_get(_c, Box2DCharacterParam.Y), 330, 1, "along it");
    b2t_ok(box2d_character_set(_c, Box2DCharacterParam.Radius, 4) != 0, "the radius is read only");
    b2t_code(box2d_character_destroy(_c), 0, "destroy");
    b2t_ok(!box2d_is_valid(_c), "gone");
}

function b2t_mover()
{
    var _w = b2t_world();
    b2t_ground(_w);
    b2t_near(box2d_world_cast_mover(_w, 0, 300, 0, 340, 10, 0, 100, 1, -1), 0.5, 0.01, "cast mover");
    b2t_near(box2d_world_cast_mover(_w, 0, 300, 0, 340, 10, 0, -100, 1, -1), 1, 0.0001, "free way");
    var _b = box2d_scratch(1024);
    var _n = box2d_world_collide_mover(_w, 0, 355, 0, 395, 10, 1, -1, _b, 0);
    b2t_ok(_n == 1, "collide mover");
    b2t_near(buffer_peek(_b, 12, buffer_f32), -1, 0.001, "plane normal");
    b2t_near(buffer_peek(_b, 24, buffer_f32), 400, 1, "plane point in the world");
    var _v = box2d_solve_planes(0, 20, _b, 0, _n);
    b2t_ok(_v.y <= -4.5 && _v.y > -7, $"solve planes pushes it out ({_v.y})");
    _v = box2d_clip_vector(30, 20, _b, 0, _n);
    b2t_ok(abs(_v.x - 30) < 0.01 && abs(_v.y) < 0.01, "clip vector");
}

function b2t_drawing()
{
    var _w = b2t_world();
    b2t_ground(_w);
    var _x = box2d_body_create(_w, Box2DBodyType.Dynamic, 100, 100, 0);
    box2d_shape_create_box(_x, 0, 32, 32, 0, 0, 0, 0);
    var _t = box2d_world_debug_build(_w, Box2DDebug.Standard, -2000, -2000, 2000, 2000), _l = box2d_debug_count_lines();
    b2t_ok(_t >= 12 && _t mod 3 == 0 && _l >= 16 && _l mod 2 == 0, $"debug build: {_t} triangle vertices, {_l} line vertices");
    var _b = box2d_scratch(max(_t, _l) * 12);
    b2t_ok(box2d_debug_read_triangles(_b, 0) == _t && box2d_debug_read_lines(_b, 0) == _l, "read them");
    b2t_ok(box2d_world_debug_build(_w, Box2DDebug.Standard, 5000, 5000, 5100, 5100) == 0, "nothing outside the rectangle");
    for (var _f = 1; _f <= 4096; _f *= 2) { box2d_world_debug_build(_w, _f, -2000, -2000, 2000, 2000); if (box2d_last_error_code() != 0) b2t_ok(false, $"debug flag {_f}"); }
    b2t_code(box2d_body_set_quad(_x, 32, 32, 16, 16, 0, 0, 1, 1, c_red, 1), 0, "set quad");
    b2t_ok(box2d_world_count_quads(_w) == 1, "count quads");
    _b = box2d_scratch(144);
    b2t_ok(box2d_world_read_quads(_w, _b, 0, 5, 0, 0, 200, 200) == 6, "read quads");
    b2t_ok(buffer_peek(_b, 0, buffer_f32) == 84 && buffer_peek(_b, 4, buffer_f32) == 84 && buffer_peek(_b, 8, buffer_f32) == 5 && buffer_peek(_b, 12, buffer_u32) == 0xFF0000FF, "first vertex");
    b2t_code(box2d_body_set_sprite(_x, spr_b2_box, 0), 0, "set sprite");
    b2t_code(box2d_body_clear_quad(_x), 0, "clear quad");
    b2t_ok(box2d_world_count_quads(_w) == 0, "no quads");
}

function b2t_snapshots()
{
    var _w = b2t_world();
    b2t_ground(_w);
    var _list = [];
    for (var _i = 0; _i < 10; _i++) { var _x = box2d_body_create(_w, Box2DBodyType.Dynamic, 100 + _i * 3, 380 - _i * 34, _i * 5); box2d_shape_create_box(_x, 0, 32, 32, 0, 0, 0, 0); array_push(_list, _x); }
    b2t_steps(_w, 20);
    var _size = box2d_world_snapshot_size(_w), _b = buffer_create(_size, buffer_fixed, 1);
    buffer_fill(_b, 0, buffer_u8, 0, _size);
    b2t_ok(box2d_world_snapshot_save(_w, _b, 0) == _size, $"save ({_size} bytes)");
    var _h = box2d_world_get_hash(_w);
    var _late = box2d_body_create(_w, Box2DBodyType.Dynamic, 0, 0, 0);
    box2d_body_destroy(_list[9]);
    b2t_steps(_w, 60);
    var _after = box2d_world_get_hash(_w);
    b2t_ok(_after != _h, "it went on");
    b2t_code(box2d_world_snapshot_restore(_w, _b, 0, _size), 0, "restore");
    b2t_ok(box2d_world_get_hash(_w) == _h, "the same state");
    b2t_ok(box2d_is_valid(_list[9]) && !box2d_is_valid(_late), "handles of that moment");
    // rollback: the same future
    b2t_steps(_w, 60);
    var _one = box2d_world_get_hash(_w);
    box2d_world_snapshot_restore(_w, _b, 0, _size);
    b2t_steps(_w, 60);
    b2t_ok(box2d_world_get_hash(_w) == _one, "the same future");
    var _copy = box2d_world_create_from_snapshot(_b, 0, _size);
    b2t_ok(_copy > 0 && _copy != _w && box2d_world_get_hash(_copy) == _h, "a copy of the world");
    b2t_steps(_copy, 60);
    b2t_ok(box2d_world_get_hash(_copy) == _one, "and its future");
    buffer_poke(_b, 200, buffer_u8, buffer_peek(_b, 200, buffer_u8) ^ 1);
    b2t_code(box2d_world_snapshot_restore(_w, _b, 0, _size), Box2DError.InvalidData, "a damaged snapshot");
    b2t_ok(box2d_is_valid(_w) && box2d_world_create_from_snapshot(_b, 0, 10) == 0, "a cut snapshot");
    buffer_delete(_b);
}

function b2t_recordings()
{
    var _w = b2t_world();
    b2t_ground(_w);
    b2t_code(box2d_world_record_start(_w), 0, "start");
    for (var _i = 0; _i < 5; _i++) { var _x = box2d_body_create(_w, Box2DBodyType.Dynamic, 100 + _i, 350 - _i * 40, 0); box2d_shape_create_box(_x, 0, 32, 32, 0, 0, 0, 0); }
    b2t_steps(_w, 50);
    var _size = box2d_world_record_stop(_w);
    b2t_ok(_size > 0, "stop");
    var _b = buffer_create(_size, buffer_fixed, 1);
    b2t_ok(box2d_world_record_save(_w, _b, 0) == _size, $"save ({_size} bytes)");
    var _r = box2d_replay_create(_b, 0, _size, 32), _n = 0;
    b2t_ok(_r > 0, "replay");
    while (_n < 100 && box2d_replay_step(_r)) _n++;
    var _info = box2d_replay_get_info(_r);
    b2t_ok(_n == 50 && _info.frame_count == 50 && _info.at_end && !_info.diverged, $"{_n} steps of {_info.frame_count}, the same as recorded");
    b2t_ok(box2d_world_get(_info.world, Box2DWorldParam.BodyCount) == 6, "the world of the replay");
    b2t_code(box2d_replay_seek(_r, 20), 0, "seek");
    b2t_ok(box2d_replay_get_info(_r).frame == 20, "frame 20");
    b2t_code(box2d_replay_destroy(_r), 0, "destroy");
    b2t_ok(!box2d_replay_step(_r), "gone");
    buffer_delete(_b);
}

function b2t_helpers()
{
    var _w = b2t_world(), _i1 = instance_create_depth(0, 0, 0, obj_b2_box), _i2 = instance_create_depth(0, 0, 0, obj_b2_box);
    var _a = box2d_body_create(_w, Box2DBodyType.Dynamic, 50, 60, 10), _b = box2d_body_create(_w, Box2DBodyType.Dynamic, 150, 60, 20);
    box2d_shape_create_circle(_a, 0, 0, 0, 10);
    box2d_shape_create_circle(_b, 0, 0, 0, 10);
    // an instance id is a reference in new runtimes: it must work as it is
    b2t_code(box2d_body_set(_a, Box2DBodyParam.User, _i1), 0, "an instance id as user");
    b2t_code(box2d_body_set(_b, Box2DBodyParam.User, _i2), 0, "the other");
    box2d_world_step(_w, 1 / 60, 4);
    with (_i1) instance_destroy();
    b2t_ok(box2d_world_sync(_w) == 2, "sync");
    b2t_near(_i2.x, 150, 0.01, "instance x");
    b2t_near(_i2.y, box2d_body_get_y(_b), 0.01, "instance y");
    b2t_near(_i2.image_angle, 20, 0.01, "instance angle");
    global.b2t_count = 0;
    b2t_ok(box2d_world_each_move(_w, function(_user, _x, _y, _angle) { global.b2t_count++; b2t_ok(_x == 50 || _x == 150, "move"); }) == 2 && global.b2t_count == 2, "each_move");
    var _m = box2d_scratch(64);
    b2t_ok(box2d_world_read_moves_ext(_w, _m, 0) == 2 && buffer_peek(_m, 16, buffer_f64) == _a && buffer_peek(_m, 28, buffer_f32) > 0, "moves with bodies and velocities");
    with (_i2) instance_destroy();
    // forces per fixed step: the same at any frame rate
    global.b2t_body = _a;
    var _n = 0;
    repeat (10) _n += box2d_world_update_with(_w, 1 / 30, function(_dt) { box2d_body_apply_force_center(global.b2t_body, 100, 0, true); });
    b2t_ok(_n == 20, $"update_with ran {_n} steps");
}

/// The scene whose hash every platform must reach
function b2t_hash_scene(_workers)
{
    var _d = new Box2DWorldDef();
    _d.workers = _workers;
    var _w = box2d_world_create_def(_d), _g = box2d_body_create(_w, Box2DBodyType.Static, 640, 700, 0);
    box2d_shape_create_box(_g, 0, 4000, 20, 0, 10, 0, 0);
    for (var _r = 0; _r < 20; _r++) for (var _i = 0; _i < 20 - _r; _i++) box2d_shape_create_box(box2d_body_create(_w, Box2DBodyType.Dynamic, 300 + _i * 33 + _r * 16.5, 700 - 16 - _r * 32.5, 0), 0, 32, 32, 0, 0, 0, 0);
    b2t_steps(_w, 300);
    return _w;
}

function b2t_repeatable()
{
    var _h = box2d_world_get_hash(b2t_hash_scene(1));
    b2t_log("HASH pyramid " + _h);
    b2t_ok(_h == "83b62582d07e00d3", "the pyramid is the same on every platform: " + _h);
    b2t_ok(box2d_world_get_hash(b2t_hash_scene(1)) == _h, "twice the same");
    b2t_ok(box2d_world_get_hash(b2t_hash_scene(4)) == _h, "the same with 4 workers");
    // a messy scene at 30, 60, 120 and 144 frames per second
    var _rates = [30, 60, 120, 144], _first = "";
    for (var _k = 0; _k < 4; _k++)
    {
        var _w = b2t_world();
        b2t_ground(_w);
        for (var _i = 0; _i < 40; _i++)
        {
            var _x = box2d_body_create(_w, Box2DBodyType.Dynamic, (_i mod 7) * 37, 300 - _i * 30, _i * 7);
            switch (_i mod 3)
            {
                case 0: box2d_shape_create_box(_x, 0, 30, 20, 0, 0, 0, 0); break;
                case 1: box2d_shape_create_circle(_x, 0, 0, 0, 12); break;
                case 2: box2d_shape_create_capsule(_x, 0, -10, 0, 10, 0, 8); break;
            }
        }
        repeat (_rates[_k] * 5) box2d_world_update(_w, 1 / _rates[_k]);
        var _hash = box2d_world_get_hash(_w);
        if (_k == 0) { _first = _hash; b2t_log("HASH mixed " + _hash); }
        b2t_ok(box2d_world_get(_w, Box2DWorldParam.Steps) == 300, $"{_rates[_k]} fps: 300 steps");
        b2t_ok(_hash == _first, $"{_rates[_k]} fps plays the same as 30");
    }
}
