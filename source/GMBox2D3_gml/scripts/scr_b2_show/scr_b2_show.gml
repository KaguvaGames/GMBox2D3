// The page Pour: thousands of balls pour into a box, twice. The first time nobody knows where a ball will end. The second time every ball already has
// the colour of the place where it ended the first time, and the pile becomes a picture. It works because a GMBox2D3 world does exactly the
// same every time, on every device: the same balls, in the same order, with the same steps.

#macro POUR_LAST 860 // steps until everything lies still

function ScenePour() : DemoScene() constructor
{
    title = "The same pour, twice";
    help = "Click: explosion    R: again";
    own_steps = true;     // the controller leaves the steps to this scene
    quick = false;        // true: as many steps in a frame as fit in 30 ms (tests)
    film = obj_b2_app.show != "" || obj_b2_app.film_name == "pour";
    frame = 0;            // for GMBOX2D3_FILM=pour
    film_from = 90;
    film_length = 930;
    small = os_browser != browser_not_a_browser || os_type == os_android || os_type == os_ios;
    size = small ? 8.4 : 5.35;
    count = small ? 3700 : 9200;
    colours = array_create(count, #dfe8f2);
    balls = [];
    round_number = 1;
    steps = 0;
    late = 0;
    busy = 0;
    settled = false;      // the picture is there
    back = -1;

    // the picture, as colours that GML can read
    picture = buffer_create(256 * 256 * 4, buffer_fixed, 1);
    var _s = surface_create(256, 256), _blend = gpu_get_blendenable();
    surface_set_target(_s);
    gpu_set_blendenable(false);
    draw_sprite(spr_b2_picture, 0, sprite_get_xoffset(spr_b2_picture), sprite_get_yoffset(spr_b2_picture));
    gpu_set_blendenable(_blend);
    surface_reset_target();
    buffer_get_surface(picture, _s, 0);
    surface_free(_s);

    /// An empty box with two mixers
    static start = function()
    {
        if (world != 0) box2d_world_destroy(world);
        var _d = new Box2DWorldDef();
        _d.gravity_y = 1100;
        _d.pixels_per_metre = 24;
        _d.workers = small ? 2 : 6;
        world = box2d_world_create_def(_d);
        mouse.world = world;
        mouse.anchor = box2d_body_create(world, Box2DBodyType.Static, 0, 0, 0);
        mouse.joint = 0;
        balls = [];
        steps = 0;
        late = 0;
        var _wall = demo_material(0.3, 0.1, #2b3550), _box = box2d_body_create(world, Box2DBodyType.Static, 0, 0, 0);
        box2d_shape_create_box(_box, _wall, 1400, 60, 640, 742, 0, 0);
        box2d_shape_create_box(_box, _wall, 60, 3000, -22, -780, 0, 0);
        box2d_shape_create_box(_box, _wall, 60, 3000, 1302, -780, 0, 0);
        mixers = [];
        for (var _i = 0; _i < 3; _i++)
        {
            var _m = box2d_body_create(world, Box2DBodyType.Kinematic, 270 + _i * 370, _i == 1 ? 330 : 430, _i * 40);
            box2d_shape_create_box(_m, _wall, 250, 14, 0, 0, 0, 5);
            box2d_shape_create_box(_m, _wall, 14, 250, 0, 0, 0, 5);
            box2d_body_set_angular_velocity(_m, _i == 1 ? -150 : 150);
            array_push(mixers, _m);
        }
        box2d_shape_def_destroy(_wall);
        bead = demo_material(0.25, 0.15, -1);
    };

    /// One step of 1/60 s, with the balls that are due. Nothing in here may depend on the clock
    static one = function()
    {
        var _n = small ? 7 : 17, _have = array_length(balls);
        for (var _i = 0; _i < _n && _have < count; _i++)
        {
            var _spout = _have mod 3, _r = size * (0.86 + 0.28 * frac(_have * 0.618034));
            var _x = 270 + _spout * 370 + 120 * dsin(steps * (1.7 + _spout * 0.4)) + (_i / _n - 0.5) * 130;
            var _b = box2d_body_create(world, Box2DBodyType.Dynamic, _x, -30 - (_i mod 3) * 12, 0);
            box2d_shape_create_circle(_b, bead, 0, 0, _r);
            box2d_body_set_velocity(_b, 60 * dcos(steps * 2.3 + _spout * 120), 520);
            box2d_body_set_sprite(_b, spr_b2_bead, 0, _r / 31, _r / 31, colours[_have]);
            array_push(balls, _b);
            _have++;
        }
        if (steps == 470) { for (var _i = 0; _i < 3; _i++) box2d_body_destroy(mixers[_i]); mixers = []; }
        box2d_world_step(world, 1 / 60, 4);
        steps++;
    };

    /// Every ball gets the colour of the picture where it lies
    static learn = function()
    {
        var _n = array_length(balls), _tops = array_create(_n), _xs = array_create(_n), _ys = array_create(_n);
        for (var _i = 0; _i < _n; _i++) { _xs[_i] = box2d_body_get_x(balls[_i]); _ys[_i] = box2d_body_get_y(balls[_i]); _tops[_i] = _ys[_i]; }
        array_sort(_tops, true);
        var _top = _tops[_n div 100], _high = 712 - _top;
        for (var _i = 0; _i < _n; _i++)
        {
            var _u = clamp(floor((_xs[_i] - 8) / 1264 * 256), 0, 255), _v = clamp(floor((_ys[_i] - _top) / _high * 256), 0, 255);
            colours[_i] = buffer_peek(picture, (_v * 256 + _u) * 4, buffer_u32) & 0xffffff;
        }
    };

    static explode = function(_x, _y, _power)
    {
        box2d_world_explode(world, _x, _y, 260, 160, _power, -1);
    };

    static step = function()
    {
        if (keyboard_check_pressed(ord("R"))) { start(); settled = false; }
        if (settled && mouse_check_button_pressed(mb_left) && mouse_y > 44) explode(mouse_x, mouse_y, 25);
        // real time in steps of 1/60 s; the first round goes as fast as the device can
        var _start = get_timer(), _n = 1;
        late = min(late + delta_time / 1000000 * 60, 3);
        if (film) _n = 1;
        else if (quick) _n = 1000;
        else if (round_number == 1) _n = 4;
        else _n = floor(late);
        for (var _i = 0; _i < _n; _i++)
        {
            one();
            late = max(0, late - 1);
            if (steps == POUR_LAST)
            {
                if (round_number == 1) { learn(); round_number = 2; start(); } else settled = true;
                break;
            }
            if (get_timer() - _start > 30000) break;
        }
        if (_n > 0) busy = lerp(busy, (get_timer() - _start) / 1000 / max(1, _i), 0.1);
        if (film && round_number == 2 && steps == POUR_LAST + 100) { explode(330, 730, 26); explode(950, 730, 26); }
        if (film && round_number == 2 && steps == POUR_LAST + 128) explode(640, 740, 40);
    };

    static draw = function()
    {
        draw_rectangle_color(0, 0, DEMO_W, DEMO_H, #0b1024, #0b1024, #2a3866, #2a3866, false);
        for (var _i = 0; _i < array_length(mixers); _i++)
        {
            var _mx = box2d_body_get_x(mixers[_i]), _my = box2d_body_get_y(mixers[_i]), _a = box2d_body_get_angle(mixers[_i]);
            draw_sprite_ext(spr_b2_box, 0, _mx, _my, 260 / 32, 24 / 32, _a, #55658f, 1);
            draw_sprite_ext(spr_b2_box, 0, _mx, _my, 24 / 32, 260 / 32, _a, #55658f, 1);
        }
        gpu_set_texfilter(true);
        gpu_set_tex_mip_enable(mip_on);
        box2d_world_draw_sprites(world, sprite_get_texture(spr_b2_bead, 0), 0, -100, DEMO_W, DEMO_H);
        gpu_set_tex_mip_enable(mip_off);
        gpu_set_texfilter(false);
    };

    static gui = function()
    {
        demo_text(24, 112, round_number == 1 ? "First pour: every ball is white, and its place at the end is written down" : (settled ? "Every ball knew its colour before it fell" : "Second pour: every ball has the colour of the place where it will end"), #ffd166);
    };

    static clean = function() { box2d_world_destroy(world); buffer_delete(picture); };
    mixers = [];
    start();
    if (film) { while (steps < POUR_LAST) one(); learn(); round_number = 2; start(); }
}
