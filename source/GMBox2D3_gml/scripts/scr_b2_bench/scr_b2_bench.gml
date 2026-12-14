// GMBox2D3 against GameMaker's built-in physics: the same scene, the same sizes, masses, friction and gravity, 60 steps
// a second, and the same instances to move.
//
//   built-in   one instance per body with a physics fixture. GameMaker runs the physics between the Step and the End
//              Step event, so the controller measures that gap. The same gap with the same instances and no physics
//              (the control) is subtracted.
//   GMBox2D3   the time of box2d_world_step plus box2d_world_sync (which moves the instances).
//   no instances: the step plus building the vertices of every body (box2d_world_read_quads).
//
// Runs alternate (A B C D, A B C D...) so a machine that gets busy or hot hurts everyone the same.

enum BENCH { Builtin, Sync, Workers, Quads, Control }
#macro BENCH_NAMES ["built-in physics", "GMBox2D3", "GMBox2D3, 4 workers", "GMBox2D3, no instances", "control"]
#macro BENCH_PPM 32
#macro BENCH_WARM 60
#macro BENCH_FRAMES 120

function B2Bench(_rounds = 2) constructor
{
    scenes = [["pyramid, 465 boxes", 0, 30], ["mixer, 500 boxes", 1, 500], ["mixer, 1500 boxes", 1, 1500]];
    engines = [BENCH.Builtin, BENCH.Sync, BENCH.Workers, BENCH.Quads, BENCH.Control];
    runs = [];
    for (var _s = 0; _s < array_length(scenes); _s++)
        for (var _r = 0; _r < _rounds; _r++)
            for (var _e = 0; _e < array_length(engines); _e++)
                if (engines[_e] != BENCH.Workers || os_browser == browser_not_a_browser) array_push(runs, [_s, engines[_e]]);
    samples = {}; // "scene_engine" -> milliseconds of every frame
    index = -1;
    frame = 0;
    step_end = 0;
    world = 0;
    turns = 0; // the mixer: gravity goes around once in 4 seconds, so the pile never rests
    top = noone;
    top_y = 0;
    fall = [0, 0];
    drift = [0, 0];
    asleep_builtin = 0;
    done = false;
    lines = [];
    frame_time = 0;
    shots = {};
    shoot = false; // pictures of every scene and engine, to see that they are the same scene
    buffer = buffer_create(24 * 6 * 2000, buffer_fixed, 1);

    static name = function(_scene, _engine) { return $"s{_scene}e{_engine}"; };

    /// positions of the boxes: [x, y, x, y, ...], their size, and the walls [x, y, w, h]
    static layout = function(_kind, _n)
    {
        var _p = [];
        if (_kind == 0)
        {
            for (var _r = 0; _r < _n; _r++) for (var _i = 0; _i < _n - _r; _i++) array_push(_p, 640 + (_i - (_n - _r - 1) / 2) * 21, 660 - 10 - _r * 20);
            return { boxes: _p, size: 20, walls: [[640, 680, 2000, 40]], turns: 0 };
        }
        var _size = _n > 1000 ? 10 : 16, _cols = floor(520 / (_size + 2));
        for (var _i = 0; _i < _n; _i++) array_push(_p, 640 + (_i mod _cols - (_cols - 1) / 2) * (_size + 2), 620 - (_i div _cols) * (_size + 2));
        return { boxes: _p, size: _size, walls: [[640, 670, 640, 60], [640, 50, 640, 60], [950, 360, 60, 680], [330, 360, 60, 680]], turns: 1 };
    };

    static fixture = function(_who, _w, _h, _ox, _oy, _density)
    {
        var _f = physics_fixture_create();
        physics_fixture_set_box_shape(_f, _w / 2, _h / 2);
        physics_fixture_set_density(_f, _density);
        physics_fixture_set_friction(_f, 0.6);
        physics_fixture_set_restitution(_f, 0);
        physics_fixture_set_collision_group(_f, 1); // everything collides
        physics_fixture_set_linear_damping(_f, 0);
        physics_fixture_set_angular_damping(_f, 0);
        physics_fixture_bind_ext(_f, _who, _ox, _oy);
        physics_fixture_delete(_f);
    };

    static start = function()
    {
        var _scene = scenes[runs[index][0]], _engine = runs[index][1], _l = layout(_scene[1], _scene[2]), _n = array_length(_l.boxes) div 2;
        frame = 0;
        times = [];
        count = _n;
        turns = _l.turns;
        var _with_instances = _engine != BENCH.Quads;
        if (_engine == BENCH.Builtin)
        {
            physics_pause_enable(false);
            physics_world_gravity(0, 10);
            for (var _i = 0; _i < array_length(_l.walls); _i++)
            {
                var _w = _l.walls[_i], _wall = instance_create_depth(_w[0], _w[1], 0, obj_b2_builtin);
                _wall.visible = false;
                fixture(_wall, _w[2], _w[3], 0, 0, 0);
            }
        }
        else if (_engine != BENCH.Control)
        {
            var _d = new Box2DWorldDef();
            _d.gravity_y = 320;
            _d.pixels_per_metre = BENCH_PPM;
            _d.workers = _engine == BENCH.Workers ? 4 : 1;
            _d.sleeping = false; // compare the solvers: a pile asleep costs nothing in either engine (asleep_builtin counts GameMaker's)
            world = box2d_world_create_def(_d);
            var _b = box2d_body_create(world, Box2DBodyType.Static, 0, 0, 0);
            for (var _i = 0; _i < array_length(_l.walls); _i++) box2d_shape_create_box(_b, 0, _l.walls[_i][2], _l.walls[_i][3], _l.walls[_i][0], _l.walls[_i][1], 0, 0);
        }
        for (var _i = 0; _i < _n; _i++)
        {
            var _x = _l.boxes[_i * 2], _y = _l.boxes[_i * 2 + 1], _who = noone;
            if (_with_instances)
            {
                _who = instance_create_depth(_x, _y, 0, _engine == BENCH.Builtin ? obj_b2_builtin : obj_b2_box);
                _who.visible = os_browser == browser_not_a_browser || !shoot; // headless browsers draw very slowly
                _who.image_xscale = _l.size / 32;
                _who.image_yscale = _l.size / 32;
            }
            if (_engine == BENCH.Builtin) fixture(_who, _l.size, _l.size, 0, 0, 1);
            else if (_engine != BENCH.Control)
            {
                var _inst = _who;
                _who = box2d_body_create(world, Box2DBodyType.Dynamic, _x, _y, 0);
                box2d_shape_create_box(_who, 0, _l.size, _l.size, 0, 0, 0, 0);
                if (_with_instances) box2d_body_set(_who, Box2DBodyParam.User, _inst);
                else box2d_body_set_sprite(_who, spr_b2_box, 0, _l.size / 32, _l.size / 32);
            }
            top = _who;
            top_y = _y;
        }
    };

    static stop = function()
    {
        var _run = runs[index], _key = name(_run[0], _run[1]);
        if (_run[1] == BENCH.Builtin) with (obj_b2_builtin) if (phy_dynamic && phy_sleeping) other.asleep_builtin++;
        if (_run[0] == 0 && _run[1] == BENCH.Builtin) drift[0] = top.phy_position_y - top_y;
        if (_run[0] == 0 && _run[1] == BENCH.Sync) drift[1] = box2d_body_get_y(top) - top_y;
        if (_run[0] == 1 && _run[1] == BENCH.Builtin) fall[0] = builtin_speed();
        if (_run[0] == 1 && _run[1] == BENCH.Sync) { var _v = 0, _m = box2d_scratch(count * 32 + 64), _n = box2d_world_read_moves_ext(world, _m, 0); for (var _i = 0; _i < _n; _i++) _v += point_distance(0, 0, buffer_peek(_m, _i * 32 + 24, buffer_f32), buffer_peek(_m, _i * 32 + 28, buffer_f32)); fall[1] = _v / max(1, _n); }
        samples[$ _key] = array_concat(samples[$ _key] ?? [], times);
        instance_destroy(obj_b2_builtin);
        instance_destroy(obj_b2_box);
        if (world != 0) box2d_world_destroy(world);
        world = 0;
    };

    /// mean speed of the boxes, pixels / s: both engines should move things alike
    static builtin_speed = function()
    {
        var _v = 0, _n = 0;
        with (obj_b2_builtin) if (phy_dynamic) { _v += point_distance(0, 0, phy_linear_velocity_x, phy_linear_velocity_y); _n++; }
        return _v / max(1, _n);
    };

    /// Call it in the Step event, last
    static on_step = function()
    {
        if (done) return;
        if (index < 0 || frame >= BENCH_WARM + BENCH_FRAMES)
        {
            if (index >= 0) stop();
            index++;
            if (index >= array_length(runs)) { finish(); return; }
            start();
        }
        frame++;
        if (frame == BENCH_WARM + BENCH_FRAMES && index < array_length(engines) * array_length(scenes) * 3 && os_browser == browser_not_a_browser && !variable_struct_exists(shots, name(runs[index][0], runs[index][1])) && shoot)
        {
            shots[$ name(runs[index][0], runs[index][1])] = true;
            screen_save(game_save_id + $"gmbox2d3_autotest_bench_{name(runs[index][0], runs[index][1])}.png");
        }
        var _engine = runs[index][1];
        if (turns != 0)
        {
            var _a = 270 + frame * 1.5;
            if (_engine == BENCH.Builtin) physics_world_gravity(lengthdir_x(10, _a), lengthdir_y(10, _a));
            if (world != 0) { box2d_world_set(world, Box2DWorldParam.GravityX, lengthdir_x(320, _a)); box2d_world_set(world, Box2DWorldParam.GravityY, lengthdir_y(320, _a)); }
        }
        frame_time = -1;
        if (world != 0)
        {
            var _t = get_timer();
            box2d_world_step(world, 1 / 60, 4);
            if (_engine == BENCH.Quads) box2d_world_read_quads(world, buffer, 0, 0, 0, 0, DEMO_W, DEMO_H);
            else box2d_world_sync(world);
            frame_time = (get_timer() - _t) / 1000;
        }
        step_end = get_timer();
    };

    /// Call it in the End Step event, first
    static on_end_step = function()
    {
        if (done || index < 0) return;
        if (frame_time < 0) frame_time = (get_timer() - step_end) / 1000;
        if (frame > BENCH_WARM) array_push(times, frame_time);
    };

    static stats = function(_list)
    {
        array_sort(_list, true);
        var _n = array_length(_list), _sum = 0;
        for (var _i = 0; _i < _n; _i++) _sum += _list[_i];
        return [_list[_n div 2], _list[floor(_n * 0.95)], _sum / _n];
    };

    static finish = function()
    {
        done = true;
        buffer_delete(buffer);
        var _names = BENCH_NAMES;
        for (var _s = 0; _s < array_length(scenes); _s++)
        {
            var _control = stats(samples[$ name(_s, BENCH.Control)])[0], _base = 0;
            for (var _e = 0; _e < array_length(engines); _e++)
            {
                var _list = samples[$ name(_s, engines[_e])];
                if (_list == undefined) continue;
                var _t = stats(_list), _median = _t[0], _p95 = _t[1];
                if (engines[_e] == BENCH.Builtin) { _median -= _control; _p95 -= _control; _base = _median; }
                var _ratio = (engines[_e] == BENCH.Control || engines[_e] == BENCH.Builtin) ? "" : $"   {string_format(_base / max(0.001, _median), 1, 1)}x";
                array_push(lines, $"{scenes[_s][0]}: {_names[engines[_e]]}: median {string_format(_median, 1, 3)} ms, 95% {string_format(_p95, 1, 3)} ms{_ratio}");
            }
        }
        array_push(lines, $"top box of the pyramid after 3 s: built-in {string_format(drift[0], 1, 2)} px, GMBox2D3 {string_format(drift[1], 1, 2)} px (the built-in engine keeps a gap between boxes)");
        array_push(lines, $"mean speed in the mixer: built-in {string_format(fall[0], 1, 1)} px/s, GMBox2D3 {string_format(fall[1], 1, 1)} px/s");
        array_push(lines, $"GameMaker's bodies asleep at the end of its runs: {asleep_builtin}");
        for (var _i = 0; _i < array_length(lines); _i++) show_debug_message("B2: BENCH " + lines[_i]);
    };

    static draw = function()
    {
        if (!done) { demo_text(24, 120, $"run {index + 1} of {array_length(runs)}: {scenes[runs[max(0, index)][0]][0]}, {array_get(BENCH_NAMES, runs[max(0, index)][1])}"); return; }
        for (var _i = 0; _i < array_length(lines); _i++) demo_text(24, 120 + _i * 24, lines[_i]);
    };
}
