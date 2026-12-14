// The scenes of the demo. A scene has: title, help, world, and the functions before_step(dt) (once per fixed step),
// step() (once per frame), draw(), gui(). The controller (obj_b2_app) updates the world between them.

/// What every scene shares
function DemoScene(_gravity = 900) constructor
{
    title = "";
    help = "";
    world = 0;
    flags = Box2DDebug.Shapes | Box2DDebug.Interpolated;
    cam_x = DEMO_W / 2;
    cam_y = DEMO_H / 2;
    var _d = new Box2DWorldDef();
    _d.gravity_y = _gravity;
    _d.pixels_per_metre = 48;
    _d.workers = 4; // 1 on HTML5, whatever you ask for
    world = box2d_world_create_def(_d);
    mouse = new DemoMouse(world);

    static before_step = function(_dt) {};
    static step = function() {};
    static draw = function() { box2d_world_draw(world, flags, cam_x - DEMO_W / 2, cam_y - DEMO_H / 2, cam_x + DEMO_W / 2, cam_y + DEMO_H / 2); };
    static gui = function() {};
    static clean = function() { box2d_world_destroy(world); };
}

/// Stacking: a pyramid drawn with one vertex buffer (no instances), and balls to knock it over
function SceneStack() : DemoScene() constructor
{
    title = "Stacking";
    help = "Space: ball    Up / Down: size    B: explosion at the mouse";
    rows = 30;

    static build = function()
    {
        demo_ground(world, 660);
        var _def = demo_material(0.6, 0, -1);
        for (var _r = 0; _r < rows; _r++)
            for (var _i = 0; _i < rows - _r; _i++)
            {
                var _body = demo_box(world, _def, 640 + (_i - (rows - _r - 1) / 2) * 20.5, 660 - 10 - _r * 20, 20, 20);
                box2d_body_set_sprite(_body, spr_b2_box, 0, 20 / 32, 20 / 32, make_color_hsv((_r * 7) mod 255, 120, 240));
            }
        box2d_shape_def_destroy(_def);
    };
    build();

    static shoot = function()
    {
        var _def = demo_material(0.5, 0.2, -1, 4);
        var _ball = box2d_body_create(world, Box2DBodyType.Dynamic, -40, 520, 0);
        box2d_shape_create_circle(_ball, _def, 0, 0, 24);
        box2d_body_set(_ball, Box2DBodyParam.Bullet, 1);
        box2d_body_set_velocity(_ball, 1500, -250);
        box2d_body_set_sprite(_ball, spr_b2_ball, 0, 48 / 64, 48 / 64, c_orange);
        box2d_shape_def_destroy(_def);
    };

    static step = function()
    {
        if (keyboard_check_pressed(vk_space)) shoot();
        if (keyboard_check_pressed(ord("B"))) box2d_world_explode(world, mouse_x, mouse_y, 60, 100, 12, -1);
        var _change = keyboard_check_pressed(vk_up) - keyboard_check_pressed(vk_down);
        if (_change != 0)
        {
            rows = clamp(rows + _change * 5, 5, 60);
            clean();
            world = box2d_world_create(0, 900, 48);
            mouse = new DemoMouse(world);
            build();
        }
    };

    static draw = function()
    {
        draw_set_color(#3b4a5a);
        draw_rectangle(0, 660, DEMO_W, DEMO_H, false);
        draw_set_color(c_white);
        box2d_world_draw_sprites(world, sprite_get_texture(spr_b2_box, 0), 0, 0, DEMO_W, DEMO_H);
    };
}

/// A ragdoll of 11 capsules and 10 hinges with limits and a little friction. Sizes from the human of Box2D's samples
function demo_ragdoll(_world, _x, _y, _size, _group)
{
    static _shirt = [ #e07a5f, #81b29a, #f2cc8f, #7a9cc6, #b07aa1];
    static _skin = [ #f2d3b3, #d9a77f, #a86f4a, #7a4a30];
    // name, parent, centre y, half length, radius, joint y, lower, upper, friction  (metres, y up, angles in degrees)
    static _bones = [
        [-1, 0.95, 0.02, 0.095, 0, 0, 0, 0, 0],             // 0 hip
        [0, 1.2, 0.135, 0.09, 1.0, -45, 0, 0.5, 1],         // 1 torso
        [1, 1.475, 0.038, 0.075, 1.4, -54, 18, 0.25, 2],    // 2 head
        [0, 0.775, 0.125, 0.06, 0.9, -9, 72, 1, 0],         // 3 upper legs
        [3, 0.475, 0.14, 0.045, 0.625, -90, -4, 0.5, 0],
        [0, 0.775, 0.125, 0.06, 0.9, -9, 72, 1, 0],
        [5, 0.475, 0.14, 0.045, 0.625, -90, -4, 0.5, 0],
        [1, 1.225, 0.125, 0.035, 1.35, -18, 144, 0.5, 1],   // 7 upper arms
        [7, 0.975, 0.125, 0.03, 1.1, 5, 100, 0.1, 2],
        [1, 1.225, 0.125, 0.035, 1.35, -18, 144, 0.5, 1],
        [9, 0.975, 0.125, 0.03, 1.1, 5, 100, 0.1, 2]];
    var _bodies = [];
    var _colors = [ #4a5a78, _shirt[_group mod 5], _skin[_group mod 4]];
    for (var _i = 0; _i < array_length(_bones); _i++)
    {
        var _b = _bones[_i];
        var _d = new Box2DShapeDef();
        _d.friction = 0.4;
        _d.group = -_group - 1; // the parts of one ragdoll pass through each other
        _d.color = _colors[_b[8]];
        var _def = box2d_shape_def_create(_d);
        var _body = box2d_body_create(_world, Box2DBodyType.Dynamic, _x, _y - _b[1] * _size, 0);
        box2d_shape_create_capsule(_body, _def, 0, -_b[2] * _size, 0, _b[2] * _size, _b[3] * _size);
        box2d_shape_def_destroy(_def);
        array_push(_bodies, _body);
        if (_b[0] < 0) continue;
        var _j = new Box2DJointDef();
        _j.type = Box2DJointType.Revolute;
        _j.body_a = _bodies[_b[0]];
        _j.body_b = _body;
        _j.x = _x;
        _j.y = _y - _b[4] * _size;
        _j.lower_limit = _b[5];
        _j.upper_limit = _b[6];
        _j.enable_motor = true; // speed 0 and a small torque: joint friction
        _j.motor_speed = 0;
        _j.max_motor_torque = _b[7] * 0.03 * 10 * _size * 48 * box2d_body_get(_body, Box2DBodyParam.Mass);
        _j.spring_hertz = 1;
        _j.spring_damping = 0.5;
        box2d_joint_create_def(_j);
    }
    return _bodies;
}

/// Ragdolls falling down stairs
function SceneRagdoll() : DemoScene() constructor
{
    title = "Ragdolls";
    help = "Drag them with the mouse    Space: one more    B: explosion at the mouse";
    count = 0;
    demo_ground(world, 660);
    var _def = demo_material(0.6, 0, #52677d);
    var _steps = box2d_body_create(world, Box2DBodyType.Static, 0, 0, 0);
    for (var _i = 0; _i < 8; _i++) box2d_shape_create_box(_steps, _def, 110, 40, 120 + _i * 90, 280 + _i * 50, 0, 0);
    for (var _i = 0; _i < 5; _i++) box2d_shape_create_circle(_steps, _def, 760 + _i * 100, 200 + (_i mod 2) * 110, 18);
    box2d_shape_create_box(_steps, _def, 20, 900, -10, 300, 0, 0);
    box2d_shape_create_box(_steps, _def, 20, 900, 1290, 300, 0, 0);
    box2d_shape_def_destroy(_def);
    static add = function() { demo_ragdoll(world, 120 + (count * 271) mod 1040, 170 - (count mod 3) * 60, 110, count); count++; };
    repeat (10) add();

    static step = function()
    {
        if (keyboard_check_pressed(vk_space) && count < 60) add();
        if (keyboard_check_pressed(ord("B"))) box2d_world_explode(world, mouse_x, mouse_y, 60, 120, 14, -1);
    };
}

/// A car with suspension on chain terrain, a bridge and a seesaw
function SceneCar() : DemoScene() constructor
{
    title = "Car";
    help = "Left / Right (or A / D): drive    Space: brake    R: put it back";
    auto_drive = false;

    // the ground: one smooth chain. Ghost points at both ends guide the first and last segment
    points = [-400, 200, -300, 500];
    for (var _x = -200; _x <= 1000; _x += 50) array_push(points, _x, 560 - 40 * sin(_x / 170) - 20 * sin(_x / 71));
    array_push(points, 1100, 560, 1500, 560, 1500, 800, 1900, 800, 1900, 560);
    for (var _x = 2000; _x <= 5000; _x += 50) array_push(points, _x, 560 - 50 * sin((_x - 2000) / 190) - (_x - 2000) * 0.03);
    array_push(points, 5050, 100, 5060, 0);
    ground = box2d_body_create(world, Box2DBodyType.Static, 0, 0, 0);
    var _def = demo_material(0.9, 0, #5d7052);
    box2d_chain_create_array(ground, _def, points, false);
    box2d_shape_def_destroy(_def);

    // bridge over the gap
    _def = demo_material(0.7, 0, #a98467, 2);
    var _last = ground;
    for (var _i = 0; _i < 16; _i++)
    {
        var _plank = box2d_body_create(world, Box2DBodyType.Dynamic, 1512.5 + _i * 25, 565, 0);
        box2d_shape_create_capsule(_plank, _def, -12.5, 0, 12.5, 0, 5);
        box2d_joint_create_revolute(_last, _plank, 1500 + _i * 25, 565);
        _last = _plank;
    }
    box2d_joint_create_revolute(_last, ground, 1900, 565);
    box2d_shape_def_destroy(_def);
    // light crates, for the car to drive through
    _def = demo_material(0.4, 0, #a98467, 0.15);
    for (var _i = 0; _i < 6; _i++) demo_box(world, _def, 1300 + (_i mod 2) * 34, 540 - (_i div 2) * 32, 30, 30);
    box2d_shape_def_destroy(_def);

    // the car
    _def = demo_material(0.4, 0, #d1495b, 1);
    car = box2d_body_create(world, Box2DBodyType.Dynamic, 100, 440, 0);
    box2d_shape_create_polygon_array(car, _def, [-72, 14, 72, 14, 70, -6, 30, -14, 8, -36, -46, -36, -66, -10], 3);
    box2d_shape_def_destroy(_def);
    _def = demo_material(1.6, 0, #2f2f38, 1.5);
    wheels = [];
    for (var _i = 0; _i < 2; _i++)
    {
        var _wx = 100 + (_i == 0 ? -44 : 44);
        var _d = new Box2DBodyDef();
        _d.type = Box2DBodyType.Dynamic;
        _d.x = _wx;
        _d.y = 462;
        _d.allow_fast_rotation = true;
        var _wheel = box2d_body_create_def(world, _d);
        box2d_shape_create_circle(_wheel, _def, 0, 0, 19);
        var _j = new Box2DJointDef();
        _j.type = Box2DJointType.Wheel;
        _j.body_a = car;
        _j.body_b = _wheel;
        _j.x = _wx;
        _j.y = 462;
        _j.axis = 90;
        _j.spring_hertz = 5;
        _j.spring_damping = 0.7;
        _j.lower_limit = -14;
        _j.upper_limit = 14;
        _j.enable_motor = true;
        _j.motor_speed = 0;
        _j.max_motor_torque = 60000;
        array_push(wheels, box2d_joint_create_def(_j));
    }
    box2d_shape_def_destroy(_def);

    static before_step = function(_dt)
    {
        var _throttle = (keyboard_check(vk_right) || keyboard_check(ord("D")) || auto_drive) - (keyboard_check(vk_left) || keyboard_check(ord("A")));
        for (var _i = 0; _i < 2; _i++)
        {
            // angles are counter-clockwise, so wheels that roll to the right turn the negative way
            box2d_joint_set(wheels[_i], Box2DJointParam.MotorSpeed, keyboard_check(vk_space) ? 0 : -_throttle * 2400);
            box2d_joint_set(wheels[_i], Box2DJointParam.MaxMotorTorque, keyboard_check(vk_space) ? 200000 : (_throttle != 0 ? 60000 : 4000));
        }
        if (_throttle != 0) box2d_joint_wake(wheels[0]);
    };

    static step = function()
    {
        if (keyboard_check_pressed(ord("R"))) reset = true;
        cam_x = lerp(cam_x, max(DEMO_W / 2, box2d_body_get_x(car) + 200), 0.1);
    };
    static draw = function()
    {
        // the ground under the chain
        draw_set_color(#2c3a2e);
        draw_primitive_begin(pr_trianglestrip);
        for (var _i = 2; _i < array_length(points) - 2; _i += 2) { draw_vertex(points[_i], points[_i + 1]); draw_vertex(points[_i], 1200); }
        draw_primitive_end();
        draw_set_color(c_white);
        box2d_world_draw(world, flags, cam_x - DEMO_W / 2, 0, cam_x + DEMO_W / 2, DEMO_H);
    };
    static gui = function()
    {
        var _v = point_distance(0, 0, box2d_body_get_velocity_x(car), box2d_body_get_velocity_y(car)) / 48 * 3.6;
        demo_text(24, 120, $"{round(_v)} km/h");
    };
    reset = false;
}

/// Hanging chains, a wrecking ball, a rope and a soft ring
function SceneChains() : DemoScene() constructor
{
    title = "Chains and joints";
    help = "Drag anything with the mouse    Space: swing the wrecking ball again";
    var _ground = demo_ground(world, 660);
    var _metal = demo_material(0.4, 0.1, #9aa5b1, 3), _wood = demo_material(0.6, 0, #b08968);

    // hanging chains
    for (var _c = 0; _c < 4; _c++)
    {
        var _last = _ground;
        for (var _i = 0; _i < 14; _i++)
        {
            var _link = box2d_body_create(world, Box2DBodyType.Dynamic, 80 + _c * 60, 142 + _i * 24, 0);
            box2d_shape_create_capsule(_link, _metal, 0, -9, 0, 9, 4);
            box2d_body_set(_link, Box2DBodyParam.AngularDamping, 0.3);
            box2d_joint_create_revolute(_last, _link, 80 + _c * 60, 130 + _i * 24);
            _last = _link;
        }
    }

    // wrecking ball on a chain, with a rope (a distance joint with a limit) that keeps the chain from stretching
    ball = 0;
    var _last = _ground;
    for (var _i = 0; _i < 12; _i++)
    {
        var _link = box2d_body_create(world, Box2DBodyType.Dynamic, 662 - _i * 24, 100, 0);
        box2d_shape_create_capsule(_link, _metal, -9, 0, 9, 0, 4);
        box2d_joint_create_revolute(_last, _link, 674 - _i * 24, 100);
        _last = _link;
    }
    ball = box2d_body_create(world, Box2DBodyType.Dynamic, 352, 100, 0);
    box2d_shape_create_circle(ball, _metal, 0, 0, 34);
    box2d_joint_create_revolute(_last, ball, 386, 100);
    var _rope = new Box2DJointDef();
    _rope.type = Box2DJointType.Distance;
    _rope.body_a = _ground;
    _rope.body_b = ball;
    _rope.x = 674;
    _rope.y = 100;
    _rope.x2 = 352;
    _rope.y2 = 100;
    _rope.enable_spring = true; // hertz 0: loose until the limit
    _rope.spring_hertz = 0;
    _rope.lower_limit = 0;
    _rope.upper_limit = 324;
    box2d_joint_create_def(_rope);
    for (var _r = 0; _r < 9; _r++) for (var _i = 0; _i < 4; _i++) demo_box(world, _wood, 800 + _i * 32, 644 - _r * 32, 31, 31);

    // a soft ring: welds with springs
    var _ring = [];
    for (var _i = 0; _i < 20; _i++)
    {
        var _a = _i * 18;
        var _part = box2d_body_create(world, Box2DBodyType.Dynamic, 1120 + lengthdir_x(70, _a), 300 + lengthdir_y(70, _a), _a + 90);
        box2d_shape_create_capsule(_part, _wood, -9, 0, 9, 0, 8);
        array_push(_ring, _part);
    }
    for (var _i = 0; _i < 20; _i++)
    {
        var _a = _i * 18 + 9;
        var _d = new Box2DJointDef();
        _d.type = Box2DJointType.Weld;
        _d.body_a = _ring[_i];
        _d.body_b = _ring[(_i + 1) mod 20];
        _d.x = 1120 + lengthdir_x(70, _a);
        _d.y = 300 + lengthdir_y(70, _a);
        _d.angular_hertz = 18;
        _d.angular_damping = 0.4;
        box2d_joint_create_def(_d);
    }
    box2d_shape_def_destroy(_metal);
    box2d_shape_def_destroy(_wood);
    flags = Box2DDebug.Shapes | Box2DDebug.Joints | Box2DDebug.Interpolated;

    static step = function()
    {
        if (keyboard_check_pressed(vk_space)) box2d_body_apply_impulse_center(ball, -900 * box2d_body_get(ball, Box2DBodyParam.Mass), 0, true);
    };
}

/// A platformer: character, one-way platforms, slopes, steps, a moving platform, a lift, crates, and coins as sensors
function ScenePlatformer() : DemoScene(1200) constructor
{
    title = "Platformer character";
    help = "Arrows or A / D: walk    Up, W or Space: jump (hold for higher)    Down or S: drop through thin platforms";
    throttle = 0;
    bot = false;
    coins = 0;
    time = 0;
    var _ground = demo_material(0.8, 0, #4d5d6c), _thin = demo_material(0.8, 0, #c9a227), _wood = demo_material(0.6, 0, #b08968);
    var _level = box2d_body_create(world, Box2DBodyType.Static, 0, 0, 0);
    box2d_shape_create_box(_level, _ground, 3400, 80, 1600, 700, 0, 0);
    box2d_shape_create_box(_level, _ground, 40, 900, -40, 300, 0, 0);
    box2d_shape_create_box(_level, _ground, 40, 900, 3240, 300, 0, 0);
    // steps, then a slope
    for (var _i = 0; _i < 5; _i++) box2d_shape_create_box(_level, _ground, 40, 16 * (_i + 1), 420 + _i * 40, 660 - 8 * (_i + 1), 0, 0);
    box2d_shape_create_polygon_array(_level, _ground, [600, 580, 700, 580, 860, 660, 600, 660]);
    // thin platforms: solid only from above
    for (var _i = 0; _i < 3; _i++) box2d_shape_set_one_way(box2d_shape_create_box(_level, _thin, 150, 12, 1000 + _i * 40, 570 - _i * 95, 0, 0), 0, -1);
    // crates
    for (var _i = 0; _i < 6; _i++) demo_box(world, _wood, 1320 + (_i mod 3) * 42, 640 - (_i div 3) * 41, 40, 40);
    // a platform that goes sideways and a lift: kinematic bodies
    mover = box2d_body_create(world, Box2DBodyType.Kinematic, 1700, 520, 0);
    box2d_shape_create_box(mover, _thin, 160, 16, 0, 0, 0, 0);
    lift = box2d_body_create(world, Box2DBodyType.Kinematic, 2300, 640, 0);
    box2d_shape_create_box(lift, _thin, 140, 16, 0, 0, 0, 0);
    box2d_shape_create_box(_level, _ground, 400, 24, 2600, 330, 0, 0);
    // coins: sensors that see the player's sensor-event shape
    var _d = new Box2DShapeDef();
    _d.sensor = true;
    _d.color = #ffd166;
    _d.category = 4;
    var _coin = box2d_shape_def_create(_d);
    coin_list = [];
    for (var _i = 0; _i < 12; _i++)
    {
        var _c = box2d_body_create(world, Box2DBodyType.Static, 200 + _i * 230, (_i mod 3 == 1) ? 520 : 610, 0);
        box2d_shape_create_circle(_c, _coin, 0, 0, 10);
        array_push(coin_list, _c);
    }
    box2d_shape_def_destroy(_ground);
    box2d_shape_def_destroy(_thin);
    box2d_shape_def_destroy(_wood);
    box2d_shape_def_destroy(_coin);

    var _c = new Box2DCharacterDef();
    _c.x = 120;
    _c.y = 560;
    _c.radius = 13;
    _c.height = 62;
    _c.max_speed = 300;
    _c.jump_speed = 620;
    _c.gravity = 1700;
    _c.max_fall_speed = 1100;
    _c.step_height = 18;
    hero = box2d_character_create(world, _c);
    flags = Box2DDebug.Shapes | Box2DDebug.Characters | Box2DDebug.Interpolated;

    static before_step = function(_dt)
    {
        time += _dt;
        // platforms are moved by velocity, so they carry what stands on them
        box2d_body_set_target(mover, 1800 + 160 * sin(time), 520, 0, _dt, true);
        box2d_body_set_target(lift, 2300, 490 + 150 * cos(time * 0.8), 0, _dt, true);
        box2d_character_update(hero, _dt, throttle);
    };

    static step = function()
    {
        throttle = (keyboard_check(vk_right) || keyboard_check(ord("D"))) - (keyboard_check(vk_left) || keyboard_check(ord("A")));
        if (bot)
        {
            throttle = 1;
            if (box2d_character_get(hero, Box2DCharacterParam.WallRight)) box2d_character_jump(hero);
        }
        if (keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W")) || keyboard_check_pressed(vk_space)) box2d_character_jump(hero);
        if (keyboard_check_released(vk_up) || keyboard_check_released(ord("W")) || keyboard_check_released(vk_space)) box2d_character_cut_jump(hero, 0.45);
        if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) box2d_character_drop(hero, 0.25);
        var _x = box2d_character_get(hero, Box2DCharacterParam.X), _y = box2d_character_get(hero, Box2DCharacterParam.Y);
        // the character is no body, so it looks for coins itself
        var _b = box2d_scratch(32 * 16);
        var _n = box2d_world_overlap_capsule(world, _x, _y - 18, _x, _y + 18, 13, 1, 4, _b, 0);
        for (var _i = 0; _i < _n; _i++)
        {
            box2d_body_destroy(box2d_shape_get(buffer_peek(_b, _i * 16, buffer_f64), Box2DShapeParam.Body));
            coins++;
        }
        cam_x = lerp(cam_x, clamp(_x + 120, DEMO_W / 2, 3240 - DEMO_W / 2), 0.1);
    };

    static gui = function()
    {
        demo_text(24, 120, $"Coins {coins} / 12");
        demo_text(24, 144, box2d_character_get(hero, Box2DCharacterParam.OnGround) ? "on the ground" : "in the air", #9fb3c8);
    };
}
