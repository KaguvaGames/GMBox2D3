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
        look_body(_body, _b[3] * _size * 2, (_b[2] + _b[3]) * _size * 2, 1, LookKind.Clay, _colors[_b[8]]);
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

// ---------------------------------------------------------------------------------------------------------------------
// Scenes with the look of scr_b2_look. film: the scene plays by itself for a video, from frame film_from, film_length frames
// ---------------------------------------------------------------------------------------------------------------------

function LookScene(_gravity = 900) : DemoScene(_gravity) constructor
{
    look = new Look();
    sparks = new LookSparks();
    frame = 0;
    film = false;
    film_from = 0;
    film_length = 540;
    static parts = function() {};
    static wall_parts = function() {}; // what moves on the wall: look.hand()
    static after_step = function(_dt) {};
    static draw = function() { sparks.draw(look); parts(); wall_parts(); look.draw(world); };
    static clean = function() { look.clean(); box2d_world_destroy(world); };

    /// The film's camera: from [x, y, width] to [x, y, width], softly, in so many frames. Playing: all of the scene
    static fly = function(_from, _to, _frames, _all = [0, 0, DEMO_W])
    {
        var _k = 0.5 - 0.5 * cos(pi * clamp((frame - film_from) / _frames, 0, 1));
        look.x = film ? lerp(_from[0], _to[0], _k) : _all[0];
        look.y = film ? lerp(_from[1], _to[1], _k) : _all[1];
        look.wide = film ? lerp(_from[2], _to[2], _k) : _all[2];
    };

    /// A floor whose top is at _y
    static floor_at = function(_y, _colour = #3a3f5c)
    {
        var _b = box2d_body_create(world, Box2DBodyType.Static, DEMO_W / 2, _y + 200, 0), _d = demo_material(0.7, 0, -1);
        box2d_shape_create_box(_b, _d, 4000, 400, 0, 0, 0, 0);
        box2d_shape_def_destroy(_d);
        look_body(_b, 4000, 400, 0.02, LookKind.Clay, _colour);
        return _b;
    };
    static box = function(_def, _x, _y, _w, _h, _kind, _colour, _round = 0.25, _angle = 0)
    {
        var _b = box2d_body_create(world, Box2DBodyType.Dynamic, _x, _y, _angle);
        box2d_shape_create_box(_b, _def, _w, _h, 0, 0, 0, 0);
        look_body(_b, _w, _h, _round, _kind, _colour);
        return _b;
    };
    static ball_at = function(_def, _x, _y, _r, _kind, _colour)
    {
        var _b = box2d_body_create(world, Box2DBodyType.Dynamic, _x, _y, 0);
        box2d_shape_create_circle(_b, _def, 0, 0, _r);
        look_body(_b, _r * 2, _r * 2, 1, _kind, _colour);
        return _b;
    };
}

/// A wrecking ball on a chain, and a house whose windows are lit. Sparks where the hits are hard (contact hit events)
function SceneWreck() : LookScene(900) constructor
{
    title = "Wrecking ball";
    help = "Drag anything    Space: pull the ball back    R: build it again";
    film_from = 8;
    film_length = 430;
    look.lamp(290, 150, 210, 4.8, #ffa850);
    look.lamp(1240, -20, 330, 2.6, #ff7aa8);
    look.dark = [0.20, 0.16, 0.34];
    wall_city(look);
    floor_at(660, #4a3560);
    var _brick = new Box2DShapeDef();
    _brick.friction = 0.6;
    _brick.density = 0.7;
    _brick.hit_events = true;
    var _d = box2d_shape_def_create(_brick);
    // four floors of bricks with lit windows, and a roof that gets narrower
    var _w = 36, _h = 18, _cols = 10, _left = 640;
    for (var _r = 0; _r < 30; _r++)
    {
        var _floor = _r mod 6, _roof = _r >= 24, _in = _roof ? _r - 24 : 0, _odd = _roof ? false : (_floor == 1 || _floor == 5), _n = _cols + _odd - _in, _y = 660 - _h / 2 - _r * _h;
        for (var _i = 0; _i < _n; _i++)
        {
            var _half = _odd && (_i == 0 || _i == _n - 1), _bx = _left + (_i + 0.5 - (_odd ? 0.5 : 0) + _in / 2) * _w, _pane = !_roof && (_floor == 2 || _floor == 3) && _i mod 3 == 1 && _i < 9;
            if (_half) _bx += _i == 0 ? _w / 4 : -_w / 4;
            if (_pane) { if (_floor == 2) box(_d, _bx, _y - _h / 2, _w - 0.4, _h * 2, LookKind.Glow, #ff9d2e, 0.12); continue; }
            box(_d, _bx, _y, (_half ? _w / 2 : _w) - 0.4, _h, LookKind.Clay, _roof ? LOOK_TEAL : (_floor == 5 ? LOOK_CREAM : ((_r + _i * 3) mod 5 == 0 ? #cf5440 : LOOK_CORAL)), 0.3);
        }
    }
    box2d_shape_def_destroy(_d);
    // the chain and its ball
    px = 510;
    py = 60;
    var _metal = demo_material(0.4, 0.05, -1, 3), _heavy = new Box2DShapeDef(), _hook = box2d_body_create(world, Box2DBodyType.Static, px, py, 0), _last = _hook;
    _heavy.density = 9;
    _heavy.hit_events = true;
    for (var _i = 0; _i < 15; _i++)
    {
        var _link = box2d_body_create(world, Box2DBodyType.Dynamic, px - 13 - _i * 26, py, 0);
        box2d_shape_create_capsule(_link, _metal, -10, 0, 10, 0, 4);
        box2d_body_set(_link, Box2DBodyParam.AngularDamping, 0.4);
        look_body(_link, 30, _i mod 2 ? 7 : 11, 1, LookKind.Metal, LOOK_STEEL);
        box2d_joint_create_revolute(_last, _link, px - _i * 26, py);
        _last = _link;
    }
    var _hd = box2d_shape_def_create(_heavy);
    ball = ball_at(_hd, px - 15 * 26 - 40, py, 44, LookKind.Metal, #8f9bb3);
    box2d_shape_def_destroy(_hd);
    box2d_shape_def_destroy(_metal);
    box2d_joint_create_revolute(_last, ball, px - 15 * 26, py);
    var _rope = new Box2DJointDef();
    _rope.type = Box2DJointType.Distance;
    _rope.body_a = _hook;
    _rope.body_b = ball;
    _rope.x = px;
    _rope.y = py;
    _rope.x2 = px - 15 * 26 - 40;
    _rope.y2 = py;
    _rope.enable_spring = true; // hertz 0: loose until the limit
    _rope.spring_hertz = 0;
    _rope.enable_limit = true;
    _rope.lower_limit = 0;
    _rope.upper_limit = 15 * 26 + 41;
    box2d_joint_create_def(_rope);

    static after_step = function(_dt)
    {
        box2d_world_each_event(world, Box2DEvent.ContactHit, function(_e) { if (_e.hit_speed > 230) sparks.add(_e.px, _e.py, clamp(_e.hit_speed / 90, 1, 9), min(_e.hit_speed * 0.8, 520), choose(#ffd58a, #ffb04a, #ff8a3a)); });
    };
    static step = function()
    {
        if (keyboard_check_pressed(vk_space)) box2d_body_apply_impulse_center(ball, -900 * box2d_body_get(ball, Box2DBodyParam.Mass), 0, true);
        if (keyboard_check_pressed(ord("R"))) reset = true;
        if (film && frame == 150) box2d_body_apply_impulse_center(ball, -900 * box2d_body_get(ball, Box2DBodyParam.Mass), 0, true); // as Space does
        fly([-10, 36, 1130], [236, 88, 1030], 200);
    };
    static parts = function()
    {
        // the crane's arm
        look.part(px - 300, py - 34, 1000, 22, 0.4, LookKind.Metal, LOOK_AMBER);
        look.rod(290, py - 24, 290, 128, 4, LookKind.Metal, #4a5063);
        look.shine(290, 146, 30, 30, #ffb765);
        look.part(px, py - 12, 34, 44, 0.5, LookKind.Metal, #5a6379);
        look.part(px, py, 16, 16, 1, LookKind.Metal, LOOK_CREAM);
    };
    reset = false;
}

/// Three swinging lamps that light the room with real rays: 3 x 900 a frame in one call each (box2d_world_cast_rays)
function SceneRays() : LookScene(260) constructor
{
    title = "Light made of rays";
    help = "Drag anything    Space: more toys    R: again";
    film_from = 150;
    film_length = 540;
    look.dark = [0.07, 0.085, 0.18];
    look.lift = 3;
    wall_tiles(look);
    look.glow = 1;
    count = 900;
    lanterns = [look.lamp(0, 0, 150, 2.5, #ffa64a), look.lamp(0, 0, 150, 2.0, #2fd8d0), look.lamp(0, 0, 150, 2.4, #ff4f9a)];
    rays = buffer_create(count * 16, buffer_fixed, 1);
    hits = buffer_create(count * 32, buffer_fixed, 1);
    buffer_fill(hits, 0, buffer_u8, 0, count * 32);
    fans = [buffer_create(count * 36, buffer_fixed, 1), buffer_create(count * 36, buffer_fixed, 1), buffer_create(count * 36, buffer_fixed, 1)];
    ends = [[], [], []];
    look.light = method(self, function()
    {
        for (var _i = 0; _i < 3; _i++)
        {
            var _v = vertex_create_buffer_from_buffer_ext(fans[_i], __box2d_format_color(), 0, count * 3);
            vertex_submit(_v, pr_trianglelist, -1);
            vertex_delete_buffer(_v);
        }
    });
    floor_at(684, #59607e);
    mills = [];
    var _d = demo_material(0.4, 0.3, -1);
    for (var _i = 0; _i < 2; _i++)
    {
        var _m = box2d_body_create(world, Box2DBodyType.Kinematic, 410 + _i * 460, 500, _i * 30);
        box2d_shape_create_box(_m, _d, 210, 16, 0, 0, 0, 7);
        box2d_shape_create_box(_m, _d, 16, 210, 0, 0, 0, 7);
        box2d_body_set_angular_velocity(_m, _i == 1 ? -50 : 50);
        array_push(mills, _m);
    }
    // the lamps hang on ropes (distance joints). The rays leave them out: category 2
    var _glass = new Box2DShapeDef();
    _glass.category = 2;
    _glass.density = 3;
    _glass.restitution = 0.3;
    var _g = box2d_shape_def_create(_glass), _top = box2d_body_create(world, Box2DBodyType.Static, 0, 0, 0);
    bulbs = [];
    ropes = [[230, 210], [640, 290], [1050, 210]]; // where each hangs, and how long
    for (var _i = 0; _i < 3; _i++)
    {
        var _a = [-60, 52, 64][_i], _bx = ropes[_i][0] + ropes[_i][1] * dsin(_a), _by = -20 + ropes[_i][1] * dcos(_a), _b = box2d_body_create(world, Box2DBodyType.Dynamic, _bx, _by, 0);
        box2d_shape_create_circle(_b, _g, 0, 0, 26);
        box2d_joint_create_distance(_top, _b, ropes[_i][0], -20, _bx, _by);
        array_push(bulbs, _b);
    }
    box2d_shape_def_destroy(_g);
    box2d_shape_def_destroy(_d);
    toys = [];
    static toy = function(_x, _y)
    {
        var _i = array_length(toys), _t = _i mod 4, _s = 17 + (_i * 7) mod 14, _c = look_colour(_i), _b;
        if (_t == 0) _b = ball_at(def, _x, _y, _s, LookKind.Ball, _c);
        else if (_t == 1) _b = box(def, _x, _y, _s * 1.9, _s * 1.9, LookKind.Wood, LOOK_OAK, 0.22, _i * 37);
        else if (_t == 2) _b = box(def, _x, _y, _s * 3.2, _s, LookKind.Clay, _c, 0.5, _i * 61);
        else _b = ball_at(def, _x, _y, _s * 0.8, LookKind.Metal, LOOK_STEEL);
        array_push(toys, _b);
    };
    def = demo_material(0.4, 0.45, -1);
    for (var _i = 0; _i < 64; _i++) toy(100 + (_i * 293) mod 1080, 580 - _i * 24);

    static step = function()
    {
        if (keyboard_check_pressed(vk_space)) repeat (8) toy(100 + random(1080), -40);
        if (keyboard_check_pressed(ord("R"))) reset = true;
        // what lies on the floor long enough falls again
        if (frame mod 9 == 0)
        {
            var _b = toys[(frame div 9) mod array_length(toys)];
            if (box2d_body_get_y(_b) > 610) { box2d_body_set_transform(_b, 100 + ((frame div 9) * 293) mod 1080, -50, frame); box2d_body_set_velocity(_b, 0, 60); box2d_body_set(_b, Box2DBodyParam.Awake, 1); }
        }
        for (var _i = 0; _i < 3; _i++)
        {
            lanterns[_i].x = box2d_body_get_x(bulbs[_i]);
            lanterns[_i].y = box2d_body_get_y(bulbs[_i]);
        }
        cast();
        fly([40, 96, 1080], [170, 108, 1050], film_length);
    };
    static before_step = function(_dt)
    {
        // a small push along the way they already go keeps the lamps swinging
        for (var _i = 0; _i < 3; _i++) box2d_body_apply_force_center(bulbs[_i], sign(box2d_body_get_velocity_x(bulbs[_i])) * 26 * box2d_body_get(bulbs[_i], Box2DBodyParam.Mass), 0, true);
    };
    /// Every ray, and the triangles of light between them
    static cast = function()
    {
        for (var _k = 0; _k < 3; _k++)
        {
            var _x = lanterns[_k].x, _y = lanterns[_k].y, _far = 1500, _f = fans[_k], _white = 0xff000000 | (0xff << (_k * 8)); // one channel of the light for each lantern
            buffer_seek(rays, buffer_seek_start, 0);
            for (var _i = 0; _i < count; _i++)
            {
                buffer_write(rays, buffer_f32, _x);
                buffer_write(rays, buffer_f32, _y);
                buffer_write(rays, buffer_f32, _x + _far * dcos(_i * 360 / count));
                buffer_write(rays, buffer_f32, _y + _far * dsin(_i * 360 / count));
            }
            box2d_world_cast_rays(world, rays, 0, count, 1, 1, hits, 0);
            buffer_seek(_f, buffer_seek_start, 0);
            var _list = [], _ax = 0, _ay = 0, _fx = 0, _fy = 0;
            for (var _i = 0; _i <= count; _i++)
            {
                var _px, _py;
                if (_i == count) { _px = _fx; _py = _fy; }
                else
                {
                    var _o = _i * 32, _hit = buffer_peek(hits, _o, buffer_f64) != 0;
                    _px = _hit ? buffer_peek(hits, _o + 8, buffer_f32) : _x + _far * dcos(_i * 360 / count);
                    _py = _hit ? buffer_peek(hits, _o + 12, buffer_f32) : _y + _far * dsin(_i * 360 / count);
                    if (_i mod 12 == 0) array_push(_list, _px, _py);
                }
                if (_i == 0) { _fx = _px; _fy = _py; }
                else
                {
                    buffer_write(_f, buffer_f32, _x); buffer_write(_f, buffer_f32, _y); buffer_write(_f, buffer_u32, _white);
                    buffer_write(_f, buffer_f32, _ax); buffer_write(_f, buffer_f32, _ay); buffer_write(_f, buffer_u32, _white);
                    buffer_write(_f, buffer_f32, _px); buffer_write(_f, buffer_f32, _py); buffer_write(_f, buffer_u32, _white);
                }
                _ax = _px;
                _ay = _py;
            }
            ends[_k] = _list;
        }
    };
    static parts = function()
    {
        static _colours = [ #ffc47a, #6ff0e0, #ff7fb4];
        for (var _k = 0; _k < 3; _k++)
        {
            // each lamp in turn shows some of its rays for a second
            var _when = (frame - film_from) / 60 - _k * 1.2 - 0.6;
            if (_when > 0) _when = _when mod 7.2;
            if (_when > 0 && _when < 1) for (var _i = 0; _i < array_length(ends[_k]); _i += 2) look.shine_line(lanterns[_k].x, lanterns[_k].y, ends[_k][_i], ends[_k][_i + 1], 1.7 * dsin(_when * 180), _colours[_k]);
            look.rod(ropes[_k][0], -20, lanterns[_k].x, lanterns[_k].y, 3, LookKind.Metal, #4a5063);
            look.shine(lanterns[_k].x, lanterns[_k].y, 42, 42, _colours[_k]);
        }
        for (var _i = 0; _i < 2; _i++)
        {
            look.on_body(mills[_i], 0, 0, 210, 16, 1, LookKind.Metal, LOOK_AMBER);
            look.on_body(mills[_i], 0, 0, 16, 210, 1, LookKind.Metal, LOOK_AMBER);
            look.on_body(mills[_i], 0, 0, 24, 24, 1, LookKind.Metal, LOOK_CREAM);
        }
    };
    static clean = function()
    {
        look.clean();
        buffer_delete(rays);
        buffer_delete(hits);
        for (var _i = 0; _i < 3; _i++) buffer_delete(fans[_i]);
        box2d_world_destroy(world);
    };
    reset = false;
    step();
}

/// 3,000 pieces in a turning drum, drawn in one call. Five layers of colour that mix as it turns
function SceneDrum() : LookScene(700) constructor
{
    title = "3,000 bodies";
    help = "Left / Right: turn the drum    Drag anything    R: again";
    film_from = 200;
    film_length = 540;
    look.lamp(640, 372, 230, 5.2, #ffd08a);
    look.lamp(1330, -60, 330, 3.0, #6affd8);
    look.dark = [0.12, 0.26, 0.30];
    wall_factory(look);
    var _d = demo_material(0.5, 0.05, -1);
    drum = box2d_body_create(world, Box2DBodyType.Kinematic, 640, 372, 0);
    for (var _i = 0; _i < 40; _i++) box2d_shape_create_box(drum, _d, 72, 60, 370 * dcos(_i * 9), -370 * dsin(_i * 9), _i * 9 + 90, 0);
    for (var _i = 0; _i < 6; _i++) box2d_shape_create_box(drum, _d, 66, 14, 312 * dcos(_i * 60), -312 * dsin(_i * 60), _i * 60, 6);
    var _n = look.small ? 900 : 3000, _s = look.small ? 15 : 8.6;
    var _gap = _s * 1.12, _across = floor(322 / _gap), _i = 0;
    for (var _cell = 0; _cell < sqr(_across * 2 + 1) && _i < _n; _cell++)
    {
        // in rows from the bottom up, where the drum is
        var _x = 640 + (_cell mod (_across * 2 + 1) - _across) * _gap, _y = 372 + (_across - _cell div (_across * 2 + 1)) * _gap;
        if (point_distance(640, 372, _x, _y) > 322) continue;
        var _band = _i * 5 div _n, _kind = (_i * 7) mod 5;
        var _colour = [LOOK_PLUM, #ff7fa8, LOOK_AMBER, LOOK_CREAM, #38b8d8][_band];
        if (_kind < 3) box(_d, _x, _y, _s, _s, LookKind.Clay, _colour, 0.35);
        else ball_at(_d, _x, _y, _s * 0.5, LookKind.Clay, _colour);
        _i++;
    }
    box2d_shape_def_destroy(_d);
    static before_step = function(_dt)
    {
        var _hand = keyboard_check(vk_left) - keyboard_check(vk_right);
        box2d_body_set_angular_velocity(drum, _hand != 0 ? _hand * 70 : -34);
    };
    static step = function() { if (keyboard_check_pressed(ord("R"))) reset = true; fly([250, 250, 620], [58, 45, 1164], 420); };
    static parts = function()
    {
        for (var _i = 0; _i < 40; _i++) look.on_body(drum, 352 * dcos(_i * 9), -352 * dsin(_i * 9), 60, 24, 0.35, LookKind.Metal, _i mod 4 == 0 ? LOOK_AMBER : #7d879c, _i * 9 + 90);
        for (var _i = 0; _i < 6; _i++) look.on_body(drum, 312 * dcos(_i * 60), -312 * dsin(_i * 60), 66, 14, 1, LookKind.Metal, LOOK_AMBER, _i * 60);
        look.shine(640, 372, 26, 26, #ffc47a);
    };
    reset = false;
}

/// Ragdolls fall through pegs that light up when somebody hits them (contact begin events)
function SceneDolls() : LookScene(620) constructor
{
    title = "Ragdolls";
    help = "Drag them    Space: one more    B: explosion at the mouse";
    film_from = 95;
    film_length = 540;
    look.lamp(120, -30, 260, 4.4, #ffa0c0);
    look.lamp(1260, 200, 320, 3.0, #58d8ff);
    look.dark = [0.20, 0.13, 0.38];
    look.lift = 3.2;
    wall_arcade(look);
    added = 0;
    floor_at(690, #47307a);
    pegs = [];
    var _peg = new Box2DShapeDef();
    _peg.restitution = 0.55;
    _peg.contact_events = true;
    var _p = box2d_shape_def_create(_peg), _wall = box2d_body_create(world, Box2DBodyType.Static, 0, 0, 0), _w = demo_material(0.4, 0.2, -1);
    box2d_shape_create_box(_wall, _w, 60, 3000, -34, 0, 0, 0);
    box2d_shape_create_box(_wall, _w, 60, 3000, 1314, 0, 0, 0);
    for (var _r = 0; _r < 3; _r++) for (var _i = 0; _i < 5 - (_r mod 2); _i++)
    {
        var _b = box2d_body_create(world, Box2DBodyType.Static, 160 + _i * 240 + (_r mod 2) * 120, 190 + _r * 145, 0);
        box2d_shape_create_circle(_b, _p, 0, 0, 24);
        array_push(pegs, { body: _b, lit: 0, colour: look_colour(_i + _r * 2) });
        box2d_body_set(_b, Box2DBodyParam.User, array_length(pegs));
    }
    box2d_shape_def_destroy(_p);
    box2d_shape_def_destroy(_w);
    static add = function() { demo_ragdoll(world, 110 + (added * 397) mod 1060, -60 - (added mod 2) * 90, 172, added); added++; };
    repeat (3) add();
    static after_step = function(_dt)
    {
        box2d_world_each_event(world, Box2DEvent.ContactBegin, function(_e)
        {
            var _u = max(_e.user_a, _e.user_b);
            if (_u < 1 || _u > array_length(pegs)) return;
            var _g = pegs[_u - 1];
            if (_g.lit < 0.5) sparks.add(_e.px, _e.py, 8, 260, _g.colour);
            _g.lit = 1;
        });
        for (var _i = 0; _i < array_length(pegs); _i++) pegs[_i].lit = max(0, pegs[_i].lit - _dt * 1.6);
    };
    static step = function()
    {
        fly([40, 120, 1050], [200, 128, 1040], film_length);
        if (keyboard_check_pressed(vk_space) && added < 60) add();
        if (film && frame mod 28 == 0 && added < 22) add();
        if (keyboard_check_pressed(ord("B"))) box2d_world_explode(world, look.world_x(mouse_x), look.world_y(mouse_y), 60, 120, 14, -1);
    };
    static parts = function()
    {
        for (var _i = 0; _i < array_length(pegs); _i++)
        {
            var _g = pegs[_i], _x = box2d_body_get_x(_g.body), _y = box2d_body_get_y(_g.body);
            look.part(_x, _y, 50, 50, 1, LookKind.Metal, #6b7489);
            if (_g.lit > 0) look.shine(_x, _y, 34 * power(_g.lit, 0.3), 34 * power(_g.lit, 0.3), _g.colour);
            else look.part(_x, _y, 30, 30, 1, LookKind.Clay, _g.colour);
        }
    };
}

/// A night drive: wheel joints with springs, a chain as ground, a bridge of hinged planks. The headlamp lights what is really in front of it
function SceneDrive() : LookScene(900) constructor
{
    title = "Car";
    help = "Left / Right (or hold a side of the screen): drive    Space: brake    R: put it back";
    no_drag = true;
    film_from = 60;
    film_length = 600;
    wall_night(look);
    look.dark = [0.13, 0.17, 0.38];
    moon = look.lamp(0, -120, 420, 2.6, #a9c4ff);
    beam = look.lamp(0, 0, 90, 4.6, #ffcf8a);
    points = [-400, 200, -300, 500];
    for (var _x = -200; _x <= 1000; _x += 40) array_push(points, _x, 570 - 34 * sin(_x / 150) - 16 * sin(_x / 61));
    array_push(points, 1080, 560, 1500, 560, 1500, 900, 2000, 900, 2000, 560);
    for (var _x = 2080; _x <= 6000; _x += 40) array_push(points, _x, 560 - 62 * sin((_x - 2080) / 170) - 22 * sin((_x - 2080) / 67) - (_x - 2080) * 0.02);
    array_push(points, 6050, 100, 6060, 0);
    ground = box2d_body_create(world, Box2DBodyType.Static, 0, 0, 0);
    var _def = demo_material(0.9, 0, -1);
    box2d_chain_create_array(ground, _def, points, false);
    box2d_shape_def_destroy(_def);
    _def = demo_material(0.7, 0, -1, 2);
    var _last = ground;
    for (var _i = 0; _i < 20; _i++)
    {
        var _plank = box2d_body_create(world, Box2DBodyType.Dynamic, 1512.5 + _i * 25, 565, 0);
        box2d_shape_create_capsule(_plank, _def, -10, 0, 10, 0, 6);
        look_body(_plank, 25, 13, 0.5, LookKind.Wood, LOOK_OAK);
        box2d_joint_create_revolute(_last, _plank, 1500 + _i * 25, 565);
        _last = _plank;
    }
    box2d_joint_create_revolute(_last, ground, 2000, 565);
    box2d_shape_def_destroy(_def);
    _def = demo_material(0.4, 0, -1, 0.03);
    for (var _i = 0; _i < 15; _i++) { var _row = _i div 3, _at = _i mod 3; box(_def, 1230 + _at * 33, 543 - _row * 32, 32, 32, _i mod 4 == 3 ? LookKind.Clay : LookKind.Wood, _i mod 4 == 3 ? LOOK_CORAL : LOOK_OAK, 0.2); }
    box2d_shape_def_destroy(_def);
    // the car
    _def = demo_material(0.4, 0, -1, 0.7);
    car = box2d_body_create(world, Box2DBodyType.Dynamic, 100, 430, 0);
    var _low = demo_material(0.4, 0, -1, 4); // weight at the bottom keeps it on its wheels
    box2d_shape_create_box(car, _low, 130, 8, 6, 12, 0, 0);
    box2d_shape_def_destroy(_low);
    box2d_shape_create_polygon_array(car, _def, [-76, 14, 76, 14, 74, -8, 34, -16, 10, -42, -44, -42, -70, -12], 3);
    box2d_shape_def_destroy(_def);
    _def = demo_material(1.6, 0, -1, 1.5);
    wheels = [];
    for (var _i = 0; _i < 2; _i++)
    {
        var _wx = 100 + (_i == 0 ? -46 : 48), _d = new Box2DBodyDef();
        _d.type = Box2DBodyType.Dynamic;
        _d.x = _wx;
        _d.y = 454;
        _d.allow_fast_rotation = true;
        var _wheel = box2d_body_create_def(world, _d);
        box2d_shape_create_circle(_wheel, _def, 0, 0, 23);
        look_body(_wheel, 46, 46, 1, LookKind.Wheel, LOOK_CREAM);
        var _j = new Box2DJointDef();
        _j.type = Box2DJointType.Wheel;
        _j.body_a = car;
        _j.body_b = _wheel;
        _j.x = _wx;
        _j.y = 454;
        _j.axis = 90;
        _j.spring_hertz = 4;
        _j.spring_damping = 0.6;
        _j.lower_limit = -16;
        _j.upper_limit = 16;
        _j.enable_motor = true;
        _j.motor_speed = 0;
        _j.max_motor_torque = 70000;
        array_push(wheels, box2d_joint_create_def(_j));
    }
    box2d_shape_def_destroy(_def);

    static before_step = function(_dt)
    {
        var _throttle = (keyboard_check(vk_right) || keyboard_check(ord("D")) || film) - (keyboard_check(vk_left) || keyboard_check(ord("A")));
        if (!film && mouse_check_button(mb_left) && mouse_y > 60) _throttle = mouse_x > DEMO_W / 2 ? 1 : -1;
        for (var _i = 0; _i < 2; _i++)
        {
            box2d_joint_set(wheels[_i], Box2DJointParam.MotorSpeed, keyboard_check(vk_space) ? 0 : -_throttle * 1500);
            box2d_joint_set(wheels[_i], Box2DJointParam.MaxMotorTorque, keyboard_check(vk_space) ? 200000 : (_throttle != 0 ? 58000 : 4000));
        }
        if (_throttle != 0) box2d_joint_wake(wheels[0]);
    };
    static step = function()
    {
        if (keyboard_check_pressed(ord("R"))) reset = true;
        var _x = box2d_body_get_x(car), _y = box2d_body_get_y(car), _a = box2d_body_get_angle(car);
        look.wide = 800;
        look.x = lerp(look.x, max(-60, _x - 265), frame < 3 ? 1 : 0.09);
        look.y = lerp(look.y, _y - 285, frame < 3 ? 1 : 0.05);
        moon.x = look.x + 160;
        beam.x = _x + 92 * dcos(_a) - 2 * dsin(_a);
        beam.y = _y - 92 * dsin(_a) - 2 * dcos(_a);
    };
    static parts = function()
    {
        look.ground(points, 1300, #7d6a5c);
        for (var _i = 2; _i < array_length(points) - 4; _i += 2) if (points[_i + 2] > look.x - 60 && points[_i] < look.x + look.wide + 60) look.rod(points[_i], points[_i + 1] + 5, points[_i + 2], points[_i + 3] + 5, 10, LookKind.Clay, #5f9a6a);
        look.on_body(car, 0, 0, 156, 28, 0.6, LookKind.Clay, LOOK_CORAL);
        look.on_body(car, -18, -24, 84, 42, 0.5, LookKind.Clay, LOOK_CORAL);
        look.on_body(car, -35, -24, 30, 24, 0.35, LookKind.Metal, #8fb7d8);
        look.on_body(car, 1, -24, 30, 24, 0.35, LookKind.Metal, #8fb7d8);
        look.on_body(car, 0, 11, 164, 9, 1, LookKind.Metal, LOOK_STEEL);
        var _x = box2d_body_get_x(car), _y = box2d_body_get_y(car), _a = box2d_body_get_angle(car);
        look.shine(_x + 76 * dcos(_a) - 3 * dsin(_a), _y - 76 * dsin(_a) - 3 * dcos(_a), 13, 13, #ffd48a);
        look.shine(_x - 77 * dcos(_a) - 3 * dsin(_a), _y + 77 * dsin(_a) - 3 * dcos(_a), 7, 11, #ff3a2a);
    };
    reset = false;
}

/// An explosion, and time that runs back: a snapshot of the world for every step (box2d_world_snapshot_save / _restore)
function SceneUndo() : LookScene(800) constructor
{
    title = "Undo an explosion";
    help = "Click: explosion    Hold Z (or a second finger): time runs back";
    no_drag = true;
    film_from = 25;
    film_length = 385;
    look.lamp(200, 60, 240, 4.4, #ffd890);
    look.lamp(1180, 40, 300, 2.6, #8affc8);
    look.dark = [0.15, 0.27, 0.27];
    wall_clock(look);
    flash = look.lamp(0, 0, 90, 0, #ff9a4a);
    floor_at(650, #2c5560);
    var _d = demo_material(0.6, 0.05, -1, 0.8);
    // three towers of planks with balls on their tops
    for (var _t = 0; _t < 3; _t++)
    {
        var _x = 330 + _t * 310, _high = _t == 1 ? 9 : 6;
        for (var _r = 0; _r < _high; _r++)
        {
            for (var _i = -1; _i <= 1; _i++) box(_d, _x + _i * 62, 650 - 22 - _r * 56, 15, 44, LookKind.Clay, look_colour(_r + _t), 0.35);
            box(_d, _x, 650 - 50 - _r * 56, 158, 11.6, LookKind.Wood, LOOK_OAK, 0.4);
        }
        for (var _i = -1; _i <= 1; _i++) ball_at(_d, _x + _i * 48, 650 - _high * 56 - 18, 18, LookKind.Ball, look_colour(_t * 2 + _i + 1));
    }
    box2d_shape_def_destroy(_d);
    past = [];     // one buffer for each step
    back = false;
    hour = 0;      // the hands of the clock on the wall
    hang = false;  // time stands still
    start = 0;
    power_left = 0;
    static save = function()
    {
        var _size = box2d_world_snapshot_size(world), _b = buffer_create(_size, buffer_fixed, 1);
        box2d_world_snapshot_save(world, _b, 0);
        array_push(past, _b);
        if (array_length(past) > 420) { buffer_delete(past[0]); array_delete(past, 0, 1); }
    };
    static explode = function(_x, _y)
    {
        box2d_world_explode(world, _x, _y, 130, 260, 9, -1);
        flash.x = _x;
        flash.y = _y;
        power_left = 1;
        sparks.add(_x, _y, 160, 900, #ffb04a);
    };
    static step = function()
    {
        back = keyboard_check(ord("Z")) || device_mouse_check_button(1, mb_left);
        if (film)
        {
            // the towers stand, fly apart, hang in the air for a moment, and fly back until they stand again
            if (frame == 80) { start = array_length(past); explode(640, 610); }
            hang = frame > 200 && frame <= 232;
            back = frame > 232 && array_length(past) > start;
        }
        else if (mouse_check_button_pressed(mb_left) && mouse_y > 60) explode(look.world_x(mouse_x), look.world_y(mouse_y));
        fly([110, 78, 1060], [150, 104, 980], film_length);
        hour += hang ? 0 : (back ? (film ? -3 : -6) : 3);
        power_left = max(0, power_left - 0.045);
        flash.bright = 14 * power_left * power_left;
        look.lamps[0].tone = back ? [0.35, 0.62, 1] : [1, 0.51, 0.17];
    };
    /// The step that the controller made is replaced by the one before it
    static after_step = function(_dt)
    {
        if (!back && !hang) { save(); return; }
        if (!hang) repeat (film ? 1 : 2)
        {
            if (array_length(past) < 2) break;
            buffer_delete(array_pop(past));
        }
        var _b = past[array_length(past) - 1];
        box2d_world_snapshot_restore(world, _b, 0, buffer_get_size(_b));
    };
    static wall_parts = function()
    {
        // the wall behind the towers: the clock goes with the camera a little (layer 0.2)
        var _x = 640 + look.x * 0.2, _y = 300 + look.y * 0.2;
        look.hand(_x, _y, _x + dsin(hour / 12) * 104, _y - dcos(hour / 12) * 104, 15, #35506a);
        look.hand(_x, _y, _x + dsin(hour) * 160, _y - dcos(hour) * 160, 9, #d8503c);
        look.hand(_x, _y, _x + 0.1, _y, 26, #35506a);
    };
    static clean = function()
    {
        for (var _i = 0; _i < array_length(past); _i++) buffer_delete(past[_i]);
        look.clean();
        box2d_world_destroy(world);
    };
}

/// Soft bodies: rings of small pieces with springs between them (weld joints) and to their middle (distance joints)
function SceneJelly() : LookScene(700) constructor
{
    title = "Jelly";
    help = "Drag them    Space: one more    R: again";
    film_from = 20;
    film_length = 480;
    look.lamp(180, 40, 240, 3.0, #fff0d0);
    look.lamp(1180, 120, 300, 2.2, #ff9ac8);
    look.dark = [0.32, 0.22, 0.32];
    wall_sweets(look);
    floor_at(670, #a8486a);
    blobs = [];
    var _s = box2d_body_create(world, Box2DBodyType.Static, 0, 0, 0), _d = demo_material(0.35, 0.1, -1);
    shelf = [[250, 330, 420, -14], [1010, 330, 420, 14], [640, 520, 330, 0]];
    for (var _i = 0; _i < 3; _i++) box2d_shape_create_box(_s, _d, shelf[_i][2], 22, shelf[_i][0], shelf[_i][1], shelf[_i][3], 8);
    box2d_shape_create_box(_s, _d, 60, 3000, -34, 0, 0, 0);
    box2d_shape_create_box(_s, _d, 60, 3000, 1314, 0, 0, 0);
    box2d_shape_def_destroy(_d);
    static add = function(_x, _y, _r)
    {
        var _k = array_length(blobs), _n = 18, _list = [], _c = look_colour(_k * 5 + 2), _d = new Box2DShapeDef(), _thick = _r * 0.17;
        _d.friction = 0.5;
        _d.density = 0.6;
        _d.group = 0;
        var _def = box2d_shape_def_create(_d);
        for (var _i = 0; _i < _n; _i++)
        {
            var _a = _i * 360 / _n, _p = box2d_body_create(world, Box2DBodyType.Dynamic, _x + lengthdir_x(_r, _a), _y + lengthdir_y(_r, _a), _a + 90), _half = _r * dsin(180 / _n) * 0.98;
            box2d_shape_create_capsule(_p, _def, -_half, 0, _half, 0, _thick);
            array_push(_list, _p);
        }
        for (var _i = 0; _i < _n; _i++)
        {
            var _a = (_i + 0.5) * 360 / _n, _j = new Box2DJointDef();
            _j.type = Box2DJointType.Weld;
            _j.body_a = _list[_i];
            _j.body_b = _list[(_i + 1) mod _n];
            _j.x = _x + lengthdir_x(_r, _a);
            _j.y = _y + lengthdir_y(_r, _a);
            _j.angular_hertz = 9;
            _j.angular_damping = 0.25;
            box2d_joint_create_def(_j);
            // across: they keep it round
            if (_i < _n div 2)
            {
                _j = new Box2DJointDef();
                _j.type = Box2DJointType.Distance;
                _j.body_a = _list[_i];
                _j.body_b = _list[_i + _n div 2];
                _j.x = box2d_body_get_x(_list[_i]);
                _j.y = box2d_body_get_y(_list[_i]);
                _j.x2 = box2d_body_get_x(_list[_i + _n div 2]);
                _j.y2 = box2d_body_get_y(_list[_i + _n div 2]);
                _j.collide_connected = true;
                _j.spring_hertz = 3.2;
                _j.spring_damping = 0.18;
                box2d_joint_create_def(_j);
            }
        }
        box2d_shape_def_destroy(_def);
        array_push(blobs, { list: _list, colour: _c, r: _r, thick: _thick });
    };
    add(230, 60, 72);
    add(1050, -120, 84);
    static step = function()
    {
        fly([90, 40, 1100], [150, 92, 990], film_length);
        if (keyboard_check_pressed(vk_space) && array_length(blobs) < 20) add(200 + random(880), -100, 50 + random(40));
        if (film && frame mod 55 == 0 && array_length(blobs) < 10) add([1060, 240, 640][array_length(blobs) mod 3] + (array_length(blobs) * 37) mod 60, -120, 52 + (array_length(blobs) * 23) mod 38);
        if (keyboard_check_pressed(ord("R"))) reset = true;
    };
    static parts = function()
    {
        for (var _i = 0; _i < 3; _i++) look.part(shelf[_i][0], shelf[_i][1], shelf[_i][2], 22, 0.8, LookKind.Wood, LOOK_OAK, shelf[_i][3]);
        for (var _k = 0; _k < array_length(blobs); _k++)
        {
            var _g = blobs[_k], _n = array_length(_g.list), _cx = 0, _cy = 0, _xs = array_create(_n + 1), _ys = array_create(_n + 1);
            for (var _i = 0; _i < _n; _i++) { _xs[_i] = box2d_body_get_x(_g.list[_i]); _ys[_i] = box2d_body_get_y(_g.list[_i]); _cx += _xs[_i] / _n; _cy += _ys[_i] / _n; }
            _xs[_n] = _xs[0];
            _ys[_n] = _ys[0];
            for (var _i = 0; _i < _n; _i++) look.wedge(_cx, _cy, _xs[_i], _ys[_i], _xs[_i + 1], _ys[_i + 1], LookKind.Jelly, _g.colour);
            for (var _i = 0; _i < _n; _i++) look.rod(_xs[_i], _ys[_i], _xs[_i + 1], _ys[_i + 1], _g.thick * 2, LookKind.Clay, _g.colour);
            // a face
            var _a = point_direction(_cx, _cy, _xs[0], _ys[0]), _e = _g.r * 0.28;
            for (var _s = -1; _s <= 1; _s += 2)
            {
                var _ex = _cx + lengthdir_x(_e * _s, _a) + lengthdir_x(_g.r * 0.12, _a + 90), _ey = _cy + lengthdir_y(_e * _s, _a) + lengthdir_y(_g.r * 0.12, _a + 90);
                look.part(_ex, _ey, _g.r * 0.3, _g.r * 0.36, 1, LookKind.Clay, LOOK_CREAM, _a);
                look.part(_ex, _ey + _g.r * 0.03, _g.r * 0.15, _g.r * 0.18, 1, LookKind.Clay, #20222c, _a);
            }
        }
    };
    reset = false;
}

/// Ribbons and leaves in gusts of wind (box2d_shape_apply_wind on every piece)
function SceneWind() : LookScene(420) constructor
{
    title = "Wind";
    help = "The wind blows from the mouse's side    Drag anything";
    film_from = 60;
    film_length = 540;
    look.lamp(180, 90, 230, 3.0, #fff0c0);
    look.lamp(1200, 60, 300, 2.0, #b8e4ff);
    look.dark = [0.34, 0.42, 0.56];
    wall_sky(look);
    floor_at(684, #4f8f4c);
    pieces = [];
    var _d = demo_material(0.3, 0.05, -1, 0.25), _bar = box2d_body_create(world, Box2DBodyType.Static, 0, 0, 0);
    for (var _c = 0; _c < 21; _c++)
    {
        var _last = _bar, _x = 140 + _c * 50, _n = 11 + round(4 * dsin(_c * 27 + 20));
        for (var _i = 0; _i < _n; _i++)
        {
            var _b = box2d_body_create(world, Box2DBodyType.Dynamic, _x, 52 + _i * 27 + 13, 0);
            array_push(pieces, box2d_shape_create_box(_b, _d, 24, 25, 0, 0, 0, 0));
            look_body(_b, 36, 30, 0.22, LookKind.Clay, look_colour(_c * 5 + (_i div 3)));
            box2d_body_set(_b, Box2DBodyParam.AngularDamping, 1.2);
            box2d_shape_set(pieces[array_length(pieces) - 1], Box2DShapeParam.Group, -1);
            box2d_joint_create_revolute(_last, _b, _x, 52 + _i * 27);
            _last = _b;
        }
    }
    leaves = [];
    hung = array_length(pieces);
    for (var _i = 0; _i < 90; _i++)
    {
        var _b = box2d_body_create(world, Box2DBodyType.Dynamic, random(1280), 380 + random(290), random(360));
        array_push(pieces, box2d_shape_create_box(_b, _d, 20, 8, 0, 0, 0, 3));
        look_body(_b, 22, 10, 1, LookKind.Clay, [LOOK_AMBER, LOOK_CORAL, #c9772e][_i mod 3]);
        box2d_body_set(_b, Box2DBodyParam.GravityScale, 0.35);
        array_push(leaves, _b);
    }
    box2d_shape_def_destroy(_d);
    static before_step = function(_dt)
    {
        var _t = frame / 60, _side = film || !mouse_check_button(mb_right) ? 1 : -1;
        for (var _i = 0; _i < array_length(pieces); _i++)
        {
            var _b = box2d_shape_get(pieces[_i], Box2DShapeParam.Body), _x = box2d_body_get_x(_b), _y = box2d_body_get_y(_b);
            var _gust = 45 + 105 * max(0, dsin(_t * 95 - _x * 0.26)) + 20 * dsin(_t * 230 + _y);
            if (_i >= hung) _gust *= 2.2; // leaves
            box2d_shape_apply_wind(pieces[_i], _side * _gust, -40 * dsin(_t * 140 + _x * 0.5), 1, 0.6, true);
        }
        // leaves that leave come back on the other side
        for (var _i = 0; _i < array_length(leaves); _i++)
        {
            var _x = box2d_body_get_x(leaves[_i]);
            if (_x > 1330 || _x < -50) box2d_body_set_transform(leaves[_i], _x > 0 ? -40 : 1320, 330 + random(330), random(360));
        }
    };
    static step = function() { fly([60, 24, 1180], [130, 40, 1110], film_length); };
    static wall_parts = function()
    {
        // the wings of the windmills on the wall
        for (var _i = 0; _i < 2; _i++) for (var _k = 0; _k < 4; _k++)
        {
            var _s = _i ? 1.15 : 1, _x = (_i ? 1010 : 250) + look.x * 0.15, _y = (_i ? 400 : 420) + look.y * 0.15, _a = frame * 1.9 + _i * 30 + _k * 90;
            look.hand(_x, _y, _x + dcos(_a) * 96 * _s, _y + dsin(_a) * 96 * _s, 5, #8a5a3c);
            look.hand(_x + dcos(_a + 9) * 34 * _s, _y + dsin(_a + 9) * 34 * _s, _x + dcos(_a + 6) * 94 * _s, _y + dsin(_a + 6) * 94 * _s, 17, #fff6e6);
        }
    };
    static parts = function() { look.rod(100, 48, 1180, 48, 12, LookKind.Metal, LOOK_AMBER); };
}

/// A shelf of small machines, one for each kind of joint
function SceneJoints() : LookScene(900) constructor
{
    title = "Joints";
    help = "Drag anything";
    film_from = 30;
    film_length = 600;
    look.lamp(320, 20, 250, 4.0, #ffe0a0);
    look.lamp(1120, 60, 300, 2.8, #ffb070);
    look.dark = [0.22, 0.22, 0.30];
    wall_tools(look);
    bars = [];
    static fixed = function(_x, _y, _w, _h, _kind, _colour, _def = 0) { box2d_shape_create_box(wall, _def, _w, _h, _x, _y, 0, 0); array_push(bars, [_x, _y, _w, _h, _kind, _colour]); };
    wall = box2d_body_create(world, Box2DBodyType.Static, 0, 0, 0);
    // the shelves
    fixed(640, 352, 1240, 18, LookKind.Wood, LOOK_OAK);
    fixed(640, 690, 1240, 22, LookKind.Wood, LOOK_OAK);
    var _soft = demo_material(0.5, 0.2, -1), _steel = demo_material(0.1, 1, -1, 4), _grip = demo_material(1, 0, -1);

    // 1 revolute with a motor, a rod, and a piston in a prismatic joint
    crank = box2d_body_create(world, Box2DBodyType.Dynamic, 180, 262, 0);
    box2d_shape_create_circle(crank, _soft, 0, 0, 52);
    look_body(crank, 104, 104, 1, LookKind.Metal, LOOK_AMBER);
    var _j = new Box2DJointDef();
    _j.type = Box2DJointType.Revolute;
    _j.body_a = wall;
    _j.body_b = crank;
    _j.x = 180;
    _j.y = 262;
    _j.enable_motor = true;
    _j.motor_speed = -150;
    _j.max_motor_torque = 9000000;
    box2d_joint_create_def(_j);
    rod_body = box(_soft, 180, 158, 12, 130, LookKind.Metal, LOOK_STEEL, 1);
    box2d_shape_set(__first_shape(rod_body), Box2DShapeParam.Mask, 0);
    box2d_joint_create_revolute(crank, rod_body, 180, 220);
    piston = box(_soft, 180, 92, 86, 22, LookKind.Clay, LOOK_CORAL, 0.5);
    box2d_joint_create_revolute(rod_body, piston, 180, 96);
    box2d_joint_create_prismatic(wall, piston, 180, 92, 90);
    for (var _i = 0; _i < 3; _i++) ball_at(_soft, 156 + _i * 24, 60, 11, LookKind.Ball, look_colour(_i + 1));
    fixed(124, 70, 10, 130, LookKind.Metal, #6b7489, _soft);
    fixed(236, 70, 10, 130, LookKind.Metal, #6b7489, _soft);

    // 2 distance: Newton's cradle
    cradle = [];
    for (var _i = 0; _i < 5; _i++)
    {
        var _x = 430 + _i * 45, _a = _i == 0 ? -58 : 0, _b = ball_at(_steel, _x + 200 * dsin(_a), 90 + 200 * dcos(_a), 22, LookKind.Metal, LOOK_STEEL);
        box2d_body_set(_b, Box2DBodyParam.Bullet, 1);
        box2d_joint_create_distance(wall, _b, _x, 90, box2d_body_get_x(_b), box2d_body_get_y(_b));
        array_push(cradle, _b);
    }

    // 3 weld with a spring: a board that throws a ball
    board = wall;
    boards = [];
    for (var _i = 0; _i < 9; _i++)
    {
        var _b = box(_soft, 800 + _i * 20, 230, 20, 12, LookKind.Clay, _i mod 2 ? LOOK_TEAL : LOOK_CREAM, 0.3);
        _j = new Box2DJointDef();
        _j.type = Box2DJointType.Weld;
        _j.body_a = board;
        _j.body_b = _b;
        _j.x = 790 + _i * 20;
        _j.y = 230;
        _j.angular_hertz = 22;
        _j.angular_damping = 0.05;
        box2d_joint_create_def(_j);
        board = _b;
        array_push(boards, _b);
    }
    fixed(778, 288, 26, 116, LookKind.Metal, #6b7489, _soft);
    jumper = ball_at(_soft, 948, 90, 24, LookKind.Ball, LOOK_CORAL);

    // 4 motor joint: a tray that is pulled along a figure of eight, with what lies on it
    tray = box(_grip, 1130, 250, 130, 14, LookKind.Metal, LOOK_AMBER, 1);
    guide = box2d_body_create(world, Box2DBodyType.Kinematic, 1130, 250, 0);
    _j = new Box2DJointDef();
    _j.type = Box2DJointType.Motor;
    _j.body_a = guide;
    _j.body_b = tray;
    _j.linear_hertz = 8;
    _j.linear_damping = 1;
    _j.angular_hertz = 8;
    _j.angular_damping = 1;
    _j.max_spring_force = 90000000;
    _j.max_spring_torque = 900000000;
    box2d_joint_create_def(_j);
    box(_grip, 1110, 226, 34, 34, LookKind.Wood, LOOK_OAK, 0.2);
    box(_grip, 1148, 228, 28, 28, LookKind.Clay, LOOK_TEAL, 0.3);

    // 5 wheel: a truck with springs on rollers
    rollers = [];
    for (var _i = 0; _i < 9; _i++)
    {
        var _r = box2d_body_create(world, Box2DBodyType.Kinematic, 90 + _i * 46, 650 + (_i mod 2) * 7, 0);
        box2d_shape_create_circle(_r, _grip, 0, 0, 22);
        look_body(_r, 44, 44, 1, LookKind.Wheel, LOOK_AMBER);
        box2d_body_set_angular_velocity(_r, 420);
        array_push(rollers, _r);
    }
    truck = box(_soft, 270, 540, 190, 30, LookKind.Clay, LOOK_BLUE, 0.5);
    for (var _i = 0; _i < 3; _i++) box(_soft, 206 + _i * 40, 508, 34, 34, LookKind.Wood, LOOK_OAK, 0.2);
    for (var _i = 0; _i < 2; _i++)
    {
        var _w = ball_at(_grip, 206 + _i * 128, 576, 27, LookKind.Wheel, LOOK_CREAM);
        _j = new Box2DJointDef();
        _j.type = Box2DJointType.Wheel;
        _j.body_a = truck;
        _j.body_b = _w;
        _j.x = 206 + _i * 128;
        _j.y = 576;
        _j.axis = 90;
        _j.spring_hertz = 3.4;
        _j.spring_damping = 0.35;
        _j.lower_limit = -18;
        _j.upper_limit = 18;
        box2d_joint_create_def(_j);
    }
    _j = new Box2DJointDef(); // a rope to the wall keeps it on the rollers
    _j.type = Box2DJointType.Distance;
    _j.body_a = wall;
    _j.body_b = truck;
    _j.x = 40;
    _j.y = 470;
    _j.x2 = 180;
    _j.y2 = 540;
    _j.spring_hertz = 1.2;
    _j.spring_damping = 0.4;
    box2d_joint_create_def(_j);

    // 6 revolute with limits and a spring: flippers that keep a ball in the air
    flips = [];
    for (var _i = 0; _i < 2; _i++)
    {
        var _side = _i ? -1 : 1, _x = _i ? 848 : 632, _f = box(_soft, _x + _side * 48, 612, 104, 18, LookKind.Clay, LOOK_CORAL, 1);
        _j = new Box2DJointDef();
        _j.type = Box2DJointType.Revolute;
        _j.body_a = wall;
        _j.body_b = _f;
        _j.x = _x;
        _j.y = 612;
        _j.lower_limit = _i ? -32 : -24;
        _j.upper_limit = _i ? 24 : 32;
        _j.enable_motor = true;
        _j.motor_speed = 0;
        _j.max_motor_torque = 4000000;
        array_push(flips, box2d_joint_create_def(_j));
    }
    fixed(612, 500, 14, 270, LookKind.Metal, #6b7489, _soft);
    fixed(868, 500, 14, 270, LookKind.Metal, #6b7489, _soft);
    players = [];
    for (var _i = 0; _i < 4; _i++) array_push(players, ball_at(_soft, 665 + _i * 48, 420 + _i * 12, 17, LookKind.Ball, look_colour(_i)));

    // 7 prismatic with a motor: a lift
    lift = box(_grip, 1090, 640, 150, 16, LookKind.Metal, LOOK_AMBER, 1);
    _j = new Box2DJointDef();
    _j.type = Box2DJointType.Prismatic;
    _j.body_a = wall;
    _j.body_b = lift;
    _j.x = 1090;
    _j.y = 640;
    _j.axis = 90;
    _j.lower_limit = 0;
    _j.upper_limit = 215;
    _j.enable_motor = true;
    _j.motor_speed = 120;
    _j.max_motor_force = 90000000;
    lift_joint = box2d_joint_create_def(_j);
    for (var _i = 0; _i < 6; _i++) box(_grip, 1050 + (_i mod 3) * 38, 612 - (_i div 3) * 37, 36, 36, _i mod 2 ? LookKind.Clay : LookKind.Wood, _i mod 2 ? look_colour(_i) : LOOK_OAK, 0.25);
    fixed(1000, 520, 12, 310, LookKind.Metal, #6b7489, _soft);
    fixed(1180, 520, 12, 310, LookKind.Metal, #6b7489, _soft);
    box2d_shape_def_destroy(_soft);
    box2d_shape_def_destroy(_steel);
    box2d_shape_def_destroy(_grip);

    static __first_shape = function(_body)
    {
        var _b = box2d_scratch(64);
        box2d_body_read_shapes(_body, _b, 0);
        return buffer_peek(_b, 0, buffer_f64);
    };
    static step = function()
    {
        if (!film) return;
        // the film: close, along the upper shelf, down, back along the lower one, and all of it at the end
        static _way = [[0, 30, 4, 680], [130, 60, 4, 680], [270, 590, 10, 680], [390, 560, 322, 680], [530, 20, 322, 680], [630, 10, 6, 1262]];
        var _i = 0;
        while (_i < array_length(_way) - 2 && frame > _way[_i + 1][0]) _i++;
        var _a = _way[_i], _b = _way[_i + 1], _k = clamp((frame - _a[0]) / (_b[0] - _a[0]), 0, 1);
        _k = _k * _k * (3 - 2 * _k);
        look.x = lerp(_a[1], _b[1], _k);
        look.y = lerp(_a[2], _b[2], _k);
        look.wide = lerp(_a[3], _b[3], _k);
    };
    static before_step = function(_dt)
    {
        var _t = frame / 60;
        box2d_body_set_target(guide, 1130 + 60 * dsin(_t * 90), 250 + 30 * dsin(_t * 180), 0, _dt, true);
        for (var _i = 0; _i < 2; _i++) box2d_joint_set(flips[_i], Box2DJointParam.MotorSpeed, (_i ? -1 : 1) * (dsin(_t * 300 + _i * 90) > 0.5 ? 900 : -500));
        box2d_joint_set(lift_joint, Box2DJointParam.MotorSpeed, dsin(_t * 75) > 0 ? 130 : -130);
        box2d_joint_wake(lift_joint);
    };
    static parts = function()
    {
        for (var _i = 0; _i < array_length(bars); _i++) look.part(bars[_i][0], bars[_i][1], bars[_i][2], bars[_i][3], 0.4, bars[_i][4], bars[_i][5]);
        look.rod(420, 86, 620, 86, 10, LookKind.Metal, LOOK_AMBER);
        for (var _i = 0; _i < 5; _i++) look.rod(430 + _i * 45, 90, box2d_body_get_x(cradle[_i]), box2d_body_get_y(cradle[_i]), 2.4, LookKind.Metal, LOOK_CREAM);
    };
}

/// The platform character: steps, slopes, one-way platforms, moving platforms, coins as sensors
function SceneHero() : LookScene(1200) constructor
{
    title = "Platform character";
    help = "Arrows or A / D: walk    Up, W or Space: jump    Down: drop through    Touch: left side walks, right side jumps";
    no_drag = true;
    film_from = 10;
    film_length = 660;
    look.dark = [0.22, 0.29, 0.34];
    wall_meadow(look);
    look.lamp(0, 60, 300, 2.3, #fff0c0);
    look.lamp(0, 100, 320, 1.3, #a8f0ff);
    throttle = 0;
    coins = 0;
    clock = 0;
    walked = 0;
    face = 1;
    solid = [];
    level = box2d_body_create(world, Box2DBodyType.Static, 0, 0, 0);
    var _d = demo_material(0.8, 0, -1), _wood = demo_material(0.6, 0, -1, 0.4);
    static block = function(_def, _x, _y, _w, _h, _kind, _colour) { array_push(solid, [_x, _y, _w, _h, _kind, _colour]); return box2d_shape_create_box(level, _def, _w, _h, _x, _y, 0, 0); };
    block(_d, 1600, 740, 3600, 160, LookKind.Clay, #7a5a48);
    block(_d, -40, 300, 40, 900, LookKind.Clay, #7a5a48);
    block(_d, 3240, 300, 40, 900, LookKind.Clay, #7a5a48);
    for (var _i = 0; _i < 5; _i++) block(_d, 420 + _i * 40, 660 - 8 * (_i + 1), 40, 16 * (_i + 1), LookKind.Clay, LOOK_TEAL);
    slope = [600, 580, 700, 580, 860, 660];
    box2d_shape_create_polygon_array(level, _d, [600, 580, 700, 580, 860, 660, 600, 660]);
    for (var _i = 0; _i < 3; _i++) box2d_shape_set_one_way(block(_d, 1000 + _i * 130, 580 - _i * 85, 130, 14, LookKind.Wood, LOOK_OAK), 0, -1);
    for (var _i = 0; _i < 6; _i++) box(_wood, 1480 + (_i mod 3) * 42, 640 - (_i div 3) * 41, 40, 40, LookKind.Wood, LOOK_OAK, 0.2);
    mover = box2d_body_create(world, Box2DBodyType.Kinematic, 1800, 520, 0);
    box2d_shape_create_box(mover, _d, 160, 18, 0, 0, 0, 0);
    look_body(mover, 160, 18, 1, LookKind.Metal, LOOK_AMBER);
    lift = box2d_body_create(world, Box2DBodyType.Kinematic, 2300, 640, 0);
    box2d_shape_create_box(lift, _d, 140, 18, 0, 0, 0, 0);
    look_body(lift, 140, 18, 1, LookKind.Metal, LOOK_AMBER);
    block(_d, 2600, 330, 400, 26, LookKind.Clay, LOOK_TEAL);
    var _s = new Box2DShapeDef();
    _s.sensor = true;
    _s.category = 4;
    var _coin = box2d_shape_def_create(_s), _places = [[250, 610], [340, 610], [440, 580], [520, 545], [600, 520], [700, 520], [1000, 530], [1130, 445], [1260, 360], [1360, 330], [1720, 470], [1880, 470], [2300, 440], [2480, 280], [2600, 280], [2720, 280]];
    gold = [];
    for (var _i = 0; _i < array_length(_places); _i++)
    {
        var _b = box2d_body_create(world, Box2DBodyType.Static, _places[_i][0], _places[_i][1], 0);
        box2d_shape_create_circle(_b, _coin, 0, 0, 12);
        array_push(gold, { body: _b, x: _places[_i][0], y: _places[_i][1] });
    }
    total = array_length(gold);
    box2d_shape_def_destroy(_d);
    box2d_shape_def_destroy(_wood);
    box2d_shape_def_destroy(_coin);
    var _c = new Box2DCharacterDef();
    _c.x = 120;
    _c.y = 600;
    _c.radius = 18;
    _c.height = 66;
    _c.max_speed = 300;
    _c.jump_speed = 640;
    _c.gravity = 1700;
    _c.max_fall_speed = 1100;
    _c.step_height = 18;
    hero = box2d_character_create(world, _c);
    jumps = [905, 1000, 1130, 1290, 1610]; // the film: where it jumps

    static before_step = function(_dt)
    {
        clock += _dt;
        box2d_body_set_target(mover, 1810 + 150 * sin(clock * 0.9 - 1), 520, 0, _dt, true);
        box2d_body_set_target(lift, 2300, 490 + 150 * cos(clock * 0.8), 0, _dt, true);
        box2d_character_update(hero, _dt, throttle);
    };
    static step = function()
    {
        var _x = box2d_character_get(hero, Box2DCharacterParam.X), _y = box2d_character_get(hero, Box2DCharacterParam.Y), _jump = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W")) || keyboard_check_pressed(vk_space);
        throttle = (keyboard_check(vk_right) || keyboard_check(ord("D"))) - (keyboard_check(vk_left) || keyboard_check(ord("A")));
        for (var _i = 0; _i < 4 && !film; _i++) if (device_mouse_check_button(_i, mb_left) && device_mouse_y(_i) > 60)
        {
            if (device_mouse_x(_i) < DEMO_W / 2) throttle = device_mouse_x(_i) < DEMO_W / 4 ? -1 : 1;
            else if (device_mouse_check_button_pressed(_i, mb_left)) _jump = true;
        }
        if (film)
        {
            throttle = 1;
            if (array_length(jumps) > 0 && _x > jumps[0]) { _jump = true; array_shift(jumps); }
            if (box2d_character_get(hero, Box2DCharacterParam.WallRight)) _jump = true;
        }
        if (_jump) box2d_character_jump(hero);
        if (!film && (keyboard_check_released(vk_up) || keyboard_check_released(ord("W")) || keyboard_check_released(vk_space))) box2d_character_cut_jump(hero, 0.45);
        if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) box2d_character_drop(hero, 0.25);
        if (throttle != 0) face = throttle;
        walked += box2d_character_get(hero, Box2DCharacterParam.VelocityX) / 60;
        // the character is no body, so it looks for coins itself
        var _b = box2d_scratch(32 * 16), _n = box2d_world_overlap_capsule(world, _x, _y - 18, _x, _y + 18, 18, 1, 4, _b, 0), _got = [];
        for (var _i = 0; _i < _n; _i++) array_push(_got, box2d_shape_get(buffer_peek(_b, _i * 16, buffer_f64), Box2DShapeParam.Body));
        for (var _i = array_length(gold) - 1; _i >= 0; _i--) if (array_contains(_got, gold[_i].body))
        {
            sparks.add(gold[_i].x, gold[_i].y, 26, 320, #ffd166);
            box2d_body_destroy(gold[_i].body);
            array_delete(gold, _i, 1);
            coins++;
        }
        look.wide = 800;
        look.x = lerp(look.x, clamp(_x - 310, -20, 3260 - look.wide), frame < 3 ? 1 : 0.08);
        look.y = lerp(look.y, clamp(_y - 270, -60, 290), frame < 3 ? 1 : 0.06);
        look.lamps[0].x = look.x + 170;
        look.lamps[0].y = look.y + 30;
        look.lamps[1].x = look.x + look.wide + 40;
    };
    static parts = function()
    {
        look.ground(slope, 660, LOOK_TEAL);
        for (var _i = 0; _i < array_length(solid); _i++) look.part(solid[_i][0], solid[_i][1], solid[_i][2], solid[_i][3], 0.12, solid[_i][4], solid[_i][5]);
        for (var _i = 0; _i < array_length(gold); _i++) look.part(gold[_i].x, gold[_i].y + 3 * dsin(clock * 200 + _i * 50), 25 * max(0.2, abs(dcos(clock * 150 + _i * 30))), 25, 1, LookKind.Metal, #ffb820);
        // a small robot
        var _x = box2d_character_get(hero, Box2DCharacterParam.RenderX), _y = box2d_character_get(hero, Box2DCharacterParam.RenderY), _air = !box2d_character_get(hero, Box2DCharacterParam.OnGround), _vy = box2d_character_get(hero, Box2DCharacterParam.VelocityY);
        var _p = walked * 2.6, _tall = clamp(1 + abs(_vy) * 0.00022 * _air, 1, 1.2);
        for (var _i = -1; _i <= 1; _i += 2)
        {
            var _fx = _x + (_air ? _i * 9 - face * 3 : 13 * dcos(_p) * _i), _fy = _y + (_air ? 40 + _i * 3 : 44 - 8 * max(0, -dsin(_p) * _i));
            look.rod(_x + _i * 6, _y + 20, _fx - 2 * face, _fy, 8, LookKind.Metal, #8b94ab);
            look.part(_fx, _fy, 21, 13, 1, LookKind.Metal, #8b94ab);
        }
        look.part(_x, _y - 3 + 2 * abs(dsin(_p)) * !_air, 38 / _tall, 62 * _tall, 0.95, LookKind.Clay, LOOK_CORAL, -throttle * 5);
        look.part(_x + 5 * face, _y - 16, 27, 17, 1, LookKind.Clay, #20222c);
        look.shine(_x + (5 + 6) * face, _y - 16, 5, 8, #9ff0ff);
        look.shine(_x + (5 - 3) * face, _y - 16, 5, 8, #9ff0ff);
        look.rod(_x - 4 * face, _y - 34, _x - 7 * face, _y - 48, 3, LookKind.Metal, LOOK_STEEL);
        look.shine(_x - 7 * face, _y - 50, 8, 8, #ffb04a);
    };
    static gui = function() { demo_text(24, 120, $"Coins {coins} / {total}"); };
}
