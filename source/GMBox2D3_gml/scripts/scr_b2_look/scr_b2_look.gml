// The look of the demo: every body is a toy with round edges, lit by lamps, in front of a plaster wall. The extension writes one quad for each
// body (box2d_world_read_quads), so thousands of bodies are still one draw call. Nothing in here is needed to use the extension.

enum LookKind { Clay = 1, Metal = 2, Glow = 3, Wood = 4, Jelly = 5, Ball = 6, Wheel = 7 }

#macro LOOK_CORAL #e8604c
#macro LOOK_AMBER #f2a93b
#macro LOOK_TEAL #2fa39a
#macro LOOK_CREAM #efe0c2
#macro LOOK_BLUE #3f6fc4
#macro LOOK_PLUM #8a4fa0
#macro LOOK_STEEL #aab4c4
#macro LOOK_OAK #b9824f

/// One of the look's toy colours
function look_colour(_i)
{
    static _all = [LOOK_CORAL, LOOK_AMBER, LOOK_TEAL, LOOK_CREAM, LOOK_BLUE, LOOK_PLUM];
    return _all[_i mod 6];
}

/// Gives a body its look: a box, capsule or ball of this size around its origin. _round: 0 sharp to 1 a ball or capsule
function look_body(_body, _w, _h, _round, _kind, _colour, _ox = 0, _oy = 0)
{
    var _cw = round(_w * 4), _ch = round(_h * 4);
    box2d_body_set_quad(_body, _cw / 4 + 8, _ch / 4 + 8, _cw / 8 + 4 - _ox, _ch / 8 + 4 - _oy, _cw * 2, _ch * 2, _cw * 2 + 1, _ch * 2 + 1, _colour, (_kind * 32 + round(clamp(_round, 0, 1) * 31)) / 255);
}

function Look() constructor
{
    small = os_browser != browser_not_a_browser || os_type == os_android || os_type == os_ios;
    x = 0;              // the camera: its left upper corner and its width in the world
    y = 0;
    wide = DEMO_W;
    paint = #a58c7e;    // the wall
    mural = new LookMural(); // what is painted on it
    hands = [];
    lift = 1;           // how much of the light that is everywhere the bodies get
    dark = [0.11, 0.155, 0.29];
    glow = 0.85;
    corners = 0.42;
    time = 0;
    lamps = [];         // { x, y, z, bright, tone }
    light = undefined;  // a function that draws the light itself (rays): instead of the march
    parts = buffer_create(4096, buffer_grow, 1); // what isn't one quad of a body
    count = 0;
    front = buffer_create(4096, buffer_grow, 1); // sparks and other things that shine, in front of everything
    shining = 0;
    pictures = [-1, -1, -1, -1, -1, -1, -1, -1];

    static lamp = function(_x, _y, _z, _power, _colour)
    {
        var _l = { x: _x, y: _y, z: _z, bright: _power, tone: [power(color_get_red(_colour) / 255, 2.2), power(color_get_green(_colour) / 255, 2.2), power(color_get_blue(_colour) / 255, 2.2)] };
        array_push(lamps, _l);
        return _l;
    };

    static __corner = function(_b, _x, _y, _colour, _u, _v)
    {
        buffer_write(_b, buffer_f32, _x);
        buffer_write(_b, buffer_f32, _y);
        buffer_write(_b, buffer_f32, 0);
        buffer_write(_b, buffer_u32, _colour);
        buffer_write(_b, buffer_f32, _u);
        buffer_write(_b, buffer_f32, _v);
    };

    static __quad = function(_b, _x, _y, _w, _h, _round, _kind, _colour, _angle)
    {
        var _cw = round(_w * 4), _ch = round(_h * 4), _hw = _cw / 8 + 4, _hh = _ch / 8 + 4, _c = dcos(_angle), _s = -dsin(_angle);
        var _code = _colour | (round(_kind * 32 + clamp(_round, 0, 1) * 31) << 24), _u = _cw * 2, _v = _ch * 2;
        var _ax = _c * _hw, _ay = _s * _hw, _bx = -_s * _hh, _by = _c * _hh;
        __corner(_b, _x - _ax - _bx, _y - _ay - _by, _code, _u, _v);
        __corner(_b, _x + _ax - _bx, _y + _ay - _by, _code, _u + 1, _v);
        __corner(_b, _x + _ax + _bx, _y + _ay + _by, _code, _u + 1, _v + 1);
        __corner(_b, _x - _ax - _bx, _y - _ay - _by, _code, _u, _v);
        __corner(_b, _x + _ax + _bx, _y + _ay + _by, _code, _u + 1, _v + 1);
        __corner(_b, _x - _ax + _bx, _y - _ay + _by, _code, _u, _v + 1);
    };

    /// A shape that isn't a body of its own. Call it in the scene's parts()
    static part = function(_x, _y, _w, _h, _round, _kind, _colour, _angle = 0) { __quad(parts, _x, _y, _w, _h, _round, _kind, _colour, _angle); count += 6; };

    /// A part that sits on a body and turns with it
    static on_body = function(_body, _x, _y, _w, _h, _round, _kind, _colour, _angle = 0)
    {
        var _a = box2d_body_get_angle(_body), _c = dcos(_a), _s = dsin(_a);
        part(box2d_body_get_x(_body) + _c * _x + _s * _y, box2d_body_get_y(_body) - _s * _x + _c * _y, _w, _h, _round, _kind, _colour, _a + _angle);
    };

    /// A rod from here to there
    static rod = function(_x1, _y1, _x2, _y2, _thick, _kind, _colour) { part((_x1 + _x2) / 2, (_y1 + _y2) / 2, point_distance(_x1, _y1, _x2, _y2) + _thick, _thick, 1, _kind, _colour, point_direction(_x1, _y1, _x2, _y2)); };

    /// Ground below a line of points [x0, y0, x1, y1, ...], down to _bottom
    static ground = function(_points, _bottom, _colour)
    {
        var _code = _colour | (LookKind.Clay * 32) << 24;
        for (var _i = 0; _i < array_length(_points) - 2; _i += 2)
        {
            var _x1 = _points[_i], _y1 = _points[_i + 1], _x2 = _points[_i + 2], _y2 = _points[_i + 3];
            if (_x2 < x - 20 || _x1 > x + wide + 20) continue;
            __corner(parts, _x1, _y1, _code, 0, 0); __corner(parts, _x2, _y2, _code, 0, 0); __corner(parts, _x2, _bottom, _code, 0, 0);
            __corner(parts, _x1, _y1, _code, 0, 0); __corner(parts, _x2, _bottom, _code, 0, 0); __corner(parts, _x1, _bottom, _code, 0, 0);
            count += 6;
        }
    };

    /// One flat triangle
    static wedge = function(_x1, _y1, _x2, _y2, _x3, _y3, _kind, _colour)
    {
        var _code = _colour | (_kind * 32) << 24;
        __corner(parts, _x1, _y1, _code, 0, 0);
        __corner(parts, _x2, _y2, _code, 0, 0);
        __corner(parts, _x3, _y3, _code, 0, 0);
        count += 3;
    };

    /// A painted line that moves on the wall, such as the hand of a clock
    static hand = function(_x1, _y1, _x2, _y2, _thick, _colour) { array_push(hands, [_x1, _y1, _x2, _y2, _thick, _colour]); };

    /// Something small that shines, in front of everything: a spark, a dot, a line
    static shine = function(_x, _y, _w, _h, _colour, _angle = 0) { __quad(front, _x, _y, _w, _h, 1, LookKind.Glow, _colour, _angle); shining += 6; };
    static shine_line = function(_x1, _y1, _x2, _y2, _thick, _colour) { shine((_x1 + _x2) / 2, (_y1 + _y2) / 2, point_distance(_x1, _y1, _x2, _y2) + _thick, _thick, _colour, point_direction(_x1, _y1, _x2, _y2)); };

    static picture = function(_i, _w, _h)
    {
        if (surface_exists(pictures[_i]) && surface_get_width(pictures[_i]) != _w) surface_free(pictures[_i]);
        if (!surface_exists(pictures[_i])) pictures[_i] = surface_create(_w, _h);
        return pictures[_i];
    };

    /// Where a point of the screen is in the world
    static world_x = function(_x) { return x + _x * wide / DEMO_W; };
    static world_y = function(_y) { return y + _y * wide / DEMO_W; };

    static __see = function(_w) { var _s = _w / wide; matrix_set(matrix_world, matrix_build(-x * _s, -y * _s, 0, 0, 0, 0, _s, _s, 1)); };
    static __lamps = function(_shader, _picture)
    {
        var _at = array_create(12, 0), _tone = array_create(9, 0), _tall = wide * DEMO_H / DEMO_W;
        for (var _i = 0; _i < min(3, array_length(lamps)); _i++)
        {
            var _l = lamps[_i];
            _at[_i * 4] = _picture ? (_l.x - x) / wide : _l.x;
            _at[_i * 4 + 1] = _picture ? (_l.y - y) / _tall : _l.y;
            _at[_i * 4 + 2] = _picture ? 1 : _l.z;
            _at[_i * 4 + 3] = _l.bright;
            array_copy(_tone, _i * 3, _l.tone, 0, 3);
        }
        for (var _i = array_length(lamps); _i < 3; _i++) if (!_picture) _at[_i * 4 + 2] = 100;
        shader_set_uniform_f_array(shader_get_uniform(_shader, "u_lamp"), _at);
        if (!_picture) { shader_set_uniform_f_array(shader_get_uniform(_shader, "u_tone"), _tone); shader_set_uniform_f_array(shader_get_uniform(_shader, "u_dark"), dark); }
    };
    static __blur = function(_from, _to, _w, _h, _shine)
    {
        for (var _i = 0; _i < 2; _i++)
        {
            surface_set_target(picture(_i ? _to : 6 - _shine * 2, _w, _h));
            shader_set(shd_b2_blur);
            shader_set_uniform_f(shader_get_uniform(shd_b2_blur, "u_step"), _i ? 0 : 1 / _w, _i ? 1 / _h : 0, (!_i && _shine) ? 1 : 0);
            draw_surface_stretched(_i ? pictures[6 - _shine * 2] : _from, 0, 0, _w, _h);
            shader_reset();
            surface_reset_target();
        }
    };

    /// Draws the world. In a Draw event with the camera at 0, 0
    static draw = function(_world, _depths = 1)
    {
        var _w = surface_get_width(application_surface), _h = surface_get_height(application_surface), _tall = wide * _h / _w, _format = __box2d_format_quad();
        time += 1 / 60;
        // one list of triangles: the parts first, then the bodies
        var _max = box2d_world_count_quads(_world) * 144, _b = box2d_scratch(_max + count * 24 + 24), _v = -1, _f = -1;
        if (count > 0) buffer_copy(parts, 0, count * 24, _b, 0);
        var _n = count + (_max > 0 ? box2d_world_read_quads(_world, _b, count * 24, 0, x - 40, y - 40, x + wide + 40, y + _tall + 40) : 0);
        if (_n > 0) _v = vertex_create_buffer_from_buffer_ext(_b, _format, 0, _n);
        if (shining > 0) _f = vertex_create_buffer_from_buffer_ext(front, _format, 0, shining);
        buffer_seek(parts, buffer_seek_start, 0);
        buffer_seek(front, buffer_seek_start, 0);
        count = 0;
        shining = 0;
        var _tex = gpu_get_texfilter(), _hw = _w div 2, _hh = _h div 2, _one = matrix_build_identity();
        gpu_set_texfilter(true);

        // what stands in the light
        surface_set_target(picture(0, _hw, _hh));
        draw_clear_alpha(c_black, 0);
        __see(_hw);
        shader_set(shd_b2_block);
        if (_v != -1) vertex_submit(_v, pr_trianglelist, -1);
        shader_reset();
        matrix_set(matrix_world, _one);
        surface_reset_target();

        // where the light arrives
        surface_set_target(picture(1, _hw, _hh));
        draw_clear(c_black);
        gpu_set_blendenable(false);
        if (light != undefined) { __see(_hw); gpu_set_blendenable(true); gpu_set_blendmode(bm_add); light(); gpu_set_blendmode(bm_normal); matrix_set(matrix_world, _one); }
        else
        {
            shader_set(shd_b2_march);
            __lamps(shd_b2_march, true);
            shader_set_uniform_f(shader_get_uniform(shd_b2_march, "u_size"), wide, _tall);
            draw_surface(pictures[0], 0, 0);
            shader_reset();
        }
        gpu_set_blendenable(false);
        surface_reset_target();
        __blur(pictures[1], 2, small ? _w div 4 : _hw, small ? _h div 4 : _hh, 0);
        __blur(pictures[0], 3, _w div 8, _h div 8, 0);

        // the painting
        mural.finish();
        surface_set_target(picture(7, _w, _h));
        draw_clear_alpha(paint, 0.3);
        for (var _i = 0; _i < array_length(mural.layers); _i++)
        {
            var _m = mural.layers[_i], _s = _w / wide;
            matrix_set(matrix_world, matrix_build(-x * (1 - _m.far) * _s, -y * (1 - _m.far) * _s, 0, 0, 0, 0, _s, _s, 1));
            vertex_submit(_m.list, pr_trianglelist, -1);
        }
        if (array_length(hands) > 0)
        {
            __see(_w);
            draw_set_alpha(0.62);
            for (var _i = 0; _i < array_length(hands); _i++) { var _h1 = hands[_i]; draw_line_width_colour(_h1[0], _h1[1], _h1[2], _h1[3], _h1[4], _h1[5], _h1[5]); }
            draw_set_alpha(1);
            hands = [];
        }
        matrix_set(matrix_world, _one);
        surface_reset_target();

        // the wall and the bodies
        surface_set_target(picture(5, _w, _h));
        shader_set(shd_b2_wall);
        __lamps(shd_b2_wall, false);
        shader_set_uniform_f(shader_get_uniform(shd_b2_wall, "u_view"), x, y, wide, _tall);
        shader_set_uniform_f(shader_get_uniform(shd_b2_wall, "u_dot"), 1 / _w, 1 / _h);
        texture_set_stage(shader_get_sampler_index(shd_b2_wall, "u_mural"), surface_get_texture(pictures[7]));
        texture_set_stage(shader_get_sampler_index(shd_b2_wall, "u_near"), surface_get_texture(pictures[3]));
        draw_surface_stretched(pictures[2], 0, 0, _w, _h);
        shader_reset();
        gpu_set_blendenable(true);
        __see(_w);
        shader_set(shd_b2_body);
        __lamps(shd_b2_body, false);
        shader_set_uniform_f(shader_get_uniform(shd_b2_body, "u_lift"), lift);
        shader_set_uniform_f(shader_get_uniform(shd_b2_body, "u_view"), x, y, 1 / wide, 1 / _tall);
        shader_set_uniform_f(shader_get_uniform(shd_b2_body, "u_pixel"), wide / _w);
        texture_set_stage(shader_get_sampler_index(shd_b2_body, "u_light"), surface_get_texture(pictures[2]));
        if (_v != -1) vertex_submit(_v, pr_trianglelist, -1);
        if (_f != -1) vertex_submit(_f, pr_trianglelist, -1);
        shader_reset();
        matrix_set(matrix_world, _one);
        surface_reset_target();
        if (_v != -1) vertex_delete_buffer(_v);
        if (_f != -1) vertex_delete_buffer(_f);

        // the glow, and all of it on the screen
        gpu_set_blendenable(false);
        __blur(pictures[5], 3, _w div 4, _h div 4, 1);
        shader_set(shd_b2_final);
        shader_set_uniform_f(shader_get_uniform(shd_b2_final, "u_set"), glow, time, corners, 0);
        texture_set_stage(shader_get_sampler_index(shd_b2_final, "u_glow"), surface_get_texture(pictures[3]));
        draw_surface_stretched(pictures[5], 0, 0, DEMO_W, DEMO_H);
        shader_reset();
        gpu_set_blendenable(true);
        gpu_set_texfilter(_tex);
    };

    static clean = function()
    {
        for (var _i = 0; _i < array_length(pictures); _i++) if (surface_exists(pictures[_i])) surface_free(pictures[_i]);
        mural.clean();
        buffer_delete(parts);
        buffer_delete(front);
    };
}

/// Sparks: small, bright, gone soon. add() where bodies hit, draw() in the scene's parts()
function LookSparks() constructor
{
    list = [];
    static add = function(_x, _y, _n, _speed, _colour)
    {
        repeat (min(_n, 700 - array_length(list)))
        {
            var _a = random(360), _s = _speed * (0.25 + random(0.75));
            array_push(list, { x: _x, y: _y, vx: lengthdir_x(_s, _a), vy: lengthdir_y(_s, _a) - _speed * 0.3, t: 0, life: 0.25 + random(0.55), colour: _colour });
        }
    };
    static step = function(_dt)
    {
        for (var _i = array_length(list) - 1; _i >= 0; _i--)
        {
            var _p = list[_i];
            _p.t += _dt;
            if (_p.t > _p.life) { list[_i] = list[array_length(list) - 1]; array_pop(list); continue; }
            _p.vy += 700 * _dt;
            _p.vx *= 1 - 1.5 * _dt;
            _p.x += _p.vx * _dt;
            _p.y += _p.vy * _dt;
        }
    };
    static draw = function(_look)
    {
        for (var _i = 0; _i < array_length(list); _i++)
        {
            var _p = list[_i], _k = 1 - _p.t / _p.life;
            _look.shine(_p.x, _p.y, 2 + point_distance(0, 0, _p.vx, _p.vy) * 0.022 * _k, 0.8 + 1.7 * _k, _p.colour, point_direction(0, 0, _p.vx, _p.vy));
        }
    };
}

/// The painting on the wall, in layers. Every shape has a height: the wall is cut or raised there, so the lamps draw its edges. A height of 1 shines
function LookMural() constructor
{
    layers = []; // { far, list }: far 0 stays on the wall, 1 goes with the camera (far away)
    __b = -1;
    __n = 0;
    __deep = 0;
    static sheet = function(_depth)
    {
        finish();
        __deep = _depth;
        __b = buffer_create(4096, buffer_grow, 1);
        __n = 0;
    };
    static finish = function()
    {
        if (__b != -1 && __n > 0)
        {
            var _v = vertex_create_buffer_from_buffer_ext(__b, __box2d_format_color(), 0, __n);
            vertex_freeze(_v);
            array_push(layers, { far: __deep, list: _v });
        }
        if (__b != -1) buffer_delete(__b);
        __b = -1;
    };
    static point = function(_x, _y, _c, _h)
    {
        buffer_write(__b, buffer_f32, _x);
        buffer_write(__b, buffer_f32, _y);
        buffer_write(__b, buffer_u32, _c | (round(_h * 255) << 24));
        __n++;
    };
    static tri = function(_x1, _y1, _x2, _y2, _x3, _y3, _c, _h = 0.5) { point(_x1, _y1, _c, _h); point(_x2, _y2, _c, _h); point(_x3, _y3, _c, _h); };
    static four = function(_x1, _y1, _x2, _y2, _x3, _y3, _x4, _y4, _c, _h = 0.5) { tri(_x1, _y1, _x2, _y2, _x3, _y3, _c, _h); tri(_x1, _y1, _x3, _y3, _x4, _y4, _c, _h); };
    static rect = function(_x, _y, _w, _t, _c, _h = 0.5) { four(_x, _y, _x + _w, _y, _x + _w, _y + _t, _x, _y + _t, _c, _h); };
    /// From one colour above to another below
    static fade = function(_x, _y, _w, _t, _c1, _c2, _h = 0.3)
    {
        point(_x, _y, _c1, _h); point(_x + _w, _y, _c1, _h); point(_x + _w, _y + _t, _c2, _h);
        point(_x, _y, _c1, _h); point(_x + _w, _y + _t, _c2, _h); point(_x, _y + _t, _c2, _h);
    };
    static disc = function(_x, _y, _r, _c, _h = 0.5) { ring(_x, _y, 0, _r, _c, _h); };
    static ring = function(_x, _y, _r1, _r2, _c, _h = 0.5)
    {
        for (var _i = 0; _i < 48; _i++)
        {
            var _a = _i * 7.5, _b = _a + 7.5;
            four(_x + dcos(_a) * _r1, _y + dsin(_a) * _r1, _x + dcos(_a) * _r2, _y + dsin(_a) * _r2, _x + dcos(_b) * _r2, _y + dsin(_b) * _r2, _x + dcos(_b) * _r1, _y + dsin(_b) * _r1, _c, _h);
        }
    };
    static line = function(_x1, _y1, _x2, _y2, _t, _c, _h = 0.5)
    {
        var _l = max(0.001, point_distance(_x1, _y1, _x2, _y2)), _nx = (_y1 - _y2) / _l * _t / 2, _ny = (_x2 - _x1) / _l * _t / 2;
        four(_x1 + _nx, _y1 + _ny, _x2 + _nx, _y2 + _ny, _x2 - _nx, _y2 - _ny, _x1 - _nx, _y1 - _ny, _c, _h);
    };
    static gear = function(_x, _y, _r, _teeth, _c, _h = 0.5, _turn = 0)
    {
        disc(_x, _y, _r, _c, _h);
        for (var _i = 0; _i < _teeth; _i++) { var _a = _turn + _i * 360 / _teeth; line(_x + dcos(_a) * _r * 0.9, _y + dsin(_a) * _r * 0.9, _x + dcos(_a) * _r * 1.16, _y + dsin(_a) * _r * 1.16, _r * 3.0 / _teeth, _c, _h); }
    };
    static star = function(_x, _y, _r, _c, _h = 0.5, _turn = -90)
    {
        for (var _i = 0; _i < 10; _i++)
        {
            var _a = _turn + _i * 36, _k = _i mod 2 ? 0.45 : 1, _m = _i mod 2 ? 1 : 0.45;
            tri(_x, _y, _x + dcos(_a) * _r * _k, _y + dsin(_a) * _r * _k, _x + dcos(_a + 36) * _r * _m, _y + dsin(_a + 36) * _r * _m, _c, _h);
        }
    };
    /// Hills: the ground below a wavy line
    static hills = function(_x1, _x2, _y, _high, _long, _bottom, _c, _h, _from = 0)
    {
        for (var _x = _x1; _x < _x2; _x += 16)
        {
            var _a = _y - _high * (0.6 * dsin(_from + _x * 360 / _long) + 0.4 * dsin(_from * 2 + _x * 360 / _long * 2.3)), _n = _x + 16, _b = _y - _high * (0.6 * dsin(_from + _n * 360 / _long) + 0.4 * dsin(_from * 2 + _n * 360 / _long * 2.3));
            four(_x, _a, _n, _b, _n, _bottom, _x, _bottom, _c, _h);
        }
    };
    static cloud = function(_x, _y, _s, _c, _h = 0.6) { disc(_x - 46 * _s, _y, 30 * _s, _c, _h); disc(_x, _y - 18 * _s, 42 * _s, _c, _h); disc(_x + 50 * _s, _y - 2 * _s, 32 * _s, _c, _h); rect(_x - 46 * _s, _y, 96 * _s, 30 * _s, _c, _h); };
    static clean = function()
    {
        finish();
        for (var _i = 0; _i < array_length(layers); _i++) vertex_delete_buffer(layers[_i].list);
        layers = [];
    };
}
