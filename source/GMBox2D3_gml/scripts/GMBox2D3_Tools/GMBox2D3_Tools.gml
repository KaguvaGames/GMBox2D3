// GMBox2D3 helpers written in GML. Part of the extension: copy this script with GMBox2D3_API and ExtensionCore_api.
//
// Nothing here is needed to use the extension, but it covers what almost every game does: moving instances to their
// bodies, reading events, shapes from arrays, and drawing. Every helper that reads records shares one buffer that grows
// by itself (box2d_scratch), so nothing is created or freed while the game runs.

/// @func box2d_is_ready()
/// @desc true when the extension can be used. Always true, except in a browser without WebAssembly SIMD (before 2023),
///       and for a moment at the start of the few browsers that compile it in the background.
/// @returns {Bool}
function box2d_is_ready()
{
    return extension_exists("GMBox2D3") && box2d_get_version() != "";
}

/// @func box2d_scratch(size)
/// @desc A buffer of at least `size` bytes for the read functions, shared by all of them: use what you read before the
///       next helper runs. Don't delete it, and ask for it again each time: it is replaced when it has to grow.
/// @param {Real} size bytes
/// @returns {Id.Buffer}
function box2d_scratch(_size)
{
    static _buffer = -1;
    if (_buffer == -1 || buffer_get_size(_buffer) < _size)
    {
        if (_buffer != -1) buffer_delete(_buffer);
        var _n = max(4096, _size + (_size >> 1));
        _buffer = buffer_create(_n, buffer_fixed, 1);
        buffer_fill(_buffer, 0, buffer_u8, 0, _n); // the extension's writes don't move GameMaker's "used size": make it all of it
    }
    return _buffer;
}

// ---------------------------------------------------------------------------------------------------------------------
// Moving instances
// ---------------------------------------------------------------------------------------------------------------------

/// @func box2d_world_sync(world)
/// @desc Moves the instances to their bodies: for every body that moved, sets x, y and image_angle of the instance whose
///       id is the body's Box2DBodyParam.User. Call it after box2d_world_update or box2d_world_step.
/// @param {Real} world
/// @returns {Real} how many bodies moved
function box2d_world_sync(_world)
{
    var _n = box2d_world_count_moves(_world);
    if (_n == 0) return 0;
    var _b = box2d_scratch(_n * 16);
    _n = box2d_world_read_moves(_world, _b, 0);
    buffer_seek(_b, buffer_seek_start, 0);
    repeat (_n)
    {
        var _id = buffer_read(_b, buffer_s32), _x = buffer_read(_b, buffer_f32), _y = buffer_read(_b, buffer_f32), _angle = buffer_read(_b, buffer_f32);
        // instance ids start at 100000 (smaller numbers would mean a whole object); destroyed instances are skipped by `with`
        if (_id >= 100000) with (_id)
        {
            x = _x;
            y = _y;
            image_angle = _angle;
        }
    }
    return _n;
}

/// @func box2d_world_each_move(world, callback)
/// @desc Calls callback(user, x, y, angle) for every body that moved: for games that keep structs instead of instances.
/// @param {Real} world
/// @param {Function} callback
/// @returns {Real} how many bodies moved
function box2d_world_each_move(_world, _callback)
{
    var _n = box2d_world_count_moves(_world);
    if (_n == 0) return 0;
    var _b = buffer_create(_n * 16, buffer_fixed, 1); // its own buffer: the callback may use the shared one
    _n = box2d_world_read_moves(_world, _b, 0);
    for (var _i = 0; _i < _n; _i++)
    {
        var _o = _i * 16;
        _callback(buffer_peek(_b, _o, buffer_s32), buffer_peek(_b, _o + 4, buffer_f32), buffer_peek(_b, _o + 8, buffer_f32), buffer_peek(_b, _o + 12, buffer_f32));
    }
    buffer_delete(_b);
    return _n;
}

/// @func box2d_world_update_with(world, seconds, before_step)
/// @desc box2d_world_update for games with their own logic per fixed step (forces, characters, platforms): calls
///       before_step(seconds_of_the_step) before every step. Runs the same at any frame rate.
/// @param {Real} world
/// @param {Real} seconds real time since the last call: delta_time / 1000000
/// @param {Function} before_step
/// @returns {Real} steps run
function box2d_world_update_with(_world, _seconds, _before_step)
{
    var _dt = 1 / box2d_world_get(_world, Box2DWorldParam.FixedHz);
    var _n = box2d_world_update_begin(_world, _seconds);
    repeat (_n)
    {
        _before_step(_dt);
        box2d_world_update_step(_world);
    }
    return _n;
}

// ---------------------------------------------------------------------------------------------------------------------
// Events and query results
// ---------------------------------------------------------------------------------------------------------------------

/// @func box2d_world_each_event(world, kinds, callback)
/// @desc Calls callback(event) for every event of the last step or update. `event` is one struct used again for every
///       event: kind (Box2DEvent), step, a, b (shapes, or the joint / body), contact, user_a, user_b (of the bodies),
///       px, py, nx, ny (where and the direction from a to b), hit_speed. The callback may create and destroy things.
/// @param {Real} world
/// @param {Real} kinds Box2DEvent values added together
/// @param {Function} callback
/// @returns {Real} how many events
function box2d_world_each_event(_world, _kinds, _callback)
{
    static _event = { kind: 0, step: 0, a: 0, b: 0, contact: 0, user_a: 0, user_b: 0, px: 0, py: 0, nx: 0, ny: 0, hit_speed: 0 };
    var _n = box2d_world_count_events(_world, _kinds);
    if (_n == 0) return 0;
    var _b = buffer_create(_n * 64, buffer_fixed, 1);
    _n = box2d_world_read_events(_world, _kinds, _b, 0);
    for (var _i = 0; _i < _n; _i++)
    {
        var _o = _i * 64;
        _event.kind = buffer_peek(_b, _o, buffer_s32);
        _event.step = buffer_peek(_b, _o + 4, buffer_s32);
        _event.a = buffer_peek(_b, _o + 8, buffer_f64);
        _event.b = buffer_peek(_b, _o + 16, buffer_f64);
        _event.contact = buffer_peek(_b, _o + 24, buffer_f64);
        _event.user_a = buffer_peek(_b, _o + 32, buffer_s32);
        _event.user_b = buffer_peek(_b, _o + 36, buffer_s32);
        _event.px = buffer_peek(_b, _o + 40, buffer_f32);
        _event.py = buffer_peek(_b, _o + 44, buffer_f32);
        _event.nx = buffer_peek(_b, _o + 48, buffer_f32);
        _event.ny = buffer_peek(_b, _o + 52, buffer_f32);
        _event.hit_speed = buffer_peek(_b, _o + 56, buffer_f32);
        _callback(_event);
    }
    buffer_delete(_b);
    return _n;
}

/// @func box2d_hits_to_array(buffer, count)
/// @desc Hit records (box2d_world_cast_*) as an array of structs: shape, px, py, nx, ny, fraction, user.
/// @param {Id.Buffer} buffer
/// @param {Real} count what the cast function returned
/// @returns {Array<Struct>}
function box2d_hits_to_array(_buffer, _count)
{
    var _list = array_create(_count);
    for (var _i = 0; _i < _count; _i++)
    {
        var _o = _i * 32;
        _list[_i] = {
            shape: buffer_peek(_buffer, _o, buffer_f64),
            px: buffer_peek(_buffer, _o + 8, buffer_f32),
            py: buffer_peek(_buffer, _o + 12, buffer_f32),
            nx: buffer_peek(_buffer, _o + 16, buffer_f32),
            ny: buffer_peek(_buffer, _o + 20, buffer_f32),
            fraction: buffer_peek(_buffer, _o + 24, buffer_f32),
            user: buffer_peek(_buffer, _o + 28, buffer_s32)
        };
    }
    return _list;
}

/// @func box2d_overlaps_to_array(buffer, count)
/// @desc Overlap records (box2d_world_overlap_*, box2d_shape_read_overlaps) as an array of structs: shape, user.
/// @param {Id.Buffer} buffer
/// @param {Real} count what the overlap function returned
/// @returns {Array<Struct>}
function box2d_overlaps_to_array(_buffer, _count)
{
    var _list = array_create(_count);
    for (var _i = 0; _i < _count; _i++)
    {
        _list[_i] = { shape: buffer_peek(_buffer, _i * 16, buffer_f64), user: buffer_peek(_buffer, _i * 16 + 8, buffer_s32) };
    }
    return _list;
}

/// @func box2d_points(points)
/// @desc Writes [x0, y0, x1, y1, ...] into the shared buffer (box2d_scratch) as the f32 pairs the extension reads.
/// @param {Array<Real>} points
/// @returns {Id.Buffer}
function box2d_points(_points)
{
    var _n = array_length(_points);
    var _b = box2d_scratch(max(4, _n * 4));
    buffer_seek(_b, buffer_seek_start, 0);
    for (var _i = 0; _i < _n; _i++) buffer_write(_b, buffer_f32, _points[_i]);
    return _b;
}

// ---------------------------------------------------------------------------------------------------------------------
// Shapes from arrays
// ---------------------------------------------------------------------------------------------------------------------

/// @func box2d_shape_create_polygon_array(body, definition, points, [radius])
/// @desc A convex polygon from [x0, y0, x1, y1, ...], 3 to 8 points in any order.
/// @param {Real} body
/// @param {Real} definition 0 = defaults
/// @param {Array<Real>} points
/// @param {Real} [radius] rounded corners
/// @returns {Real} shape
function box2d_shape_create_polygon_array(_body, _definition, _points, _radius = 0)
{
    return box2d_shape_create_polygon(_body, _definition, box2d_points(_points), 0, array_length(_points) div 2, _radius);
}

/// @func box2d_chain_create_array(body, definition, points, loop)
/// @desc A chain from [x0, y0, x1, y1, ...]: ground from left to right, closed loops clockwise on screen.
/// @param {Real} body
/// @param {Real} definition 0 = defaults
/// @param {Array<Real>} points
/// @param {Bool} loop
/// @returns {Real} chain
function box2d_chain_create_array(_body, _definition, _points, _loop)
{
    return box2d_chain_create(_body, _definition, box2d_points(_points), 0, array_length(_points) div 2, _loop);
}

// ---------------------------------------------------------------------------------------------------------------------
// Drawing
// ---------------------------------------------------------------------------------------------------------------------

/// @ignore
function __box2d_format_color()
{
    static _format = undefined;
    if (_format == undefined)
    {
        vertex_format_begin();
        vertex_format_add_position();
        vertex_format_add_color();
        _format = vertex_format_end();
    }
    return _format;
}

/// @ignore
function __box2d_format_quad()
{
    static _format = undefined;
    if (_format == undefined)
    {
        vertex_format_begin();
        vertex_format_add_position_3d();
        vertex_format_add_color();
        vertex_format_add_texcoord();
        _format = vertex_format_end();
    }
    return _format;
}

/// @ignore
function __box2d_submit(_buffer, _count, _format, _primitive, _texture)
{
    if (_count <= 0) return;
    var _v = vertex_create_buffer_from_buffer_ext(_buffer, _format, 0, _count);
    vertex_submit(_v, _primitive, _texture);
    vertex_delete_buffer(_v);
}

/// @func box2d_world_draw(world, [flags], [x1], [y1], [x2], [y2])
/// @desc Draws the physics of everything inside a rectangle, for debugging or for simple games. Call it in a Draw event.
/// @param {Real} world
/// @param {Real} [flags] Box2DDebug values added together
/// @param {Real} [x1] default: the whole world
/// @param {Real} [y1]
/// @param {Real} [x2]
/// @param {Real} [y2]
function box2d_world_draw(_world, _flags = Box2DDebug.Standard, _x1 = -1000000, _y1 = -1000000, _x2 = 1000000, _y2 = 1000000)
{
    var _triangles = box2d_world_debug_build(_world, _flags, _x1, _y1, _x2, _y2);
    var _lines = box2d_debug_count_lines();
    var _b = box2d_scratch(max(_triangles, _lines) * 12);
    if (_triangles > 0)
    {
        box2d_debug_read_triangles(_b, 0);
        __box2d_submit(_b, _triangles, __box2d_format_color(), pr_trianglelist, -1);
    }
    if (_lines > 0)
    {
        box2d_debug_read_lines(_b, 0);
        __box2d_submit(_b, _lines, __box2d_format_color(), pr_linelist, -1);
    }
}

/// @func box2d_body_set_sprite(body, sprite, subimg, [xscale], [yscale], [color], [alpha])
/// @desc Gives a body a picture for box2d_world_draw_sprites, with the origin of the sprite on the origin of the body.
/// @param {Real} body
/// @param {Asset.GMSprite} sprite
/// @param {Real} subimg
/// @param {Real} [xscale]
/// @param {Real} [yscale]
/// @param {Constant.Color} [color]
/// @param {Real} [alpha]
/// @returns {Real} Box2DError
function box2d_body_set_sprite(_body, _sprite, _subimg, _xscale = 1, _yscale = 1, _color = c_white, _alpha = 1)
{
    var _uv = sprite_get_uvs(_sprite, _subimg);
    // a texture page holds the sprite without its empty border: _uv[4..7] say where the rest begins and how much is left
    var _w = sprite_get_width(_sprite), _h = sprite_get_height(_sprite);
    return box2d_body_set_quad(_body, _w * _uv[6] * _xscale, _h * _uv[7] * _yscale,
        (sprite_get_xoffset(_sprite) - _uv[4]) * _xscale, (sprite_get_yoffset(_sprite) - _uv[5]) * _yscale,
        _uv[0], _uv[1], _uv[2], _uv[3], _color, _alpha);
}

/// @func box2d_world_draw_sprites(world, texture, [x1], [y1], [x2], [y2])
/// @desc Draws every body with a picture (box2d_body_set_sprite) in one draw call, without any instance: the fastest way
///       to show thousands of bodies. The pictures must be on the same texture page.
/// @param {Real} world
/// @param {Pointer.Texture} texture sprite_get_texture(sprite, subimg)
/// @param {Real} [x1] only bodies near this rectangle. Default: all
/// @param {Real} [y1]
/// @param {Real} [x2]
/// @param {Real} [y2]
/// @returns {Real} vertices drawn
function box2d_world_draw_sprites(_world, _texture, _x1 = -1000000, _y1 = -1000000, _x2 = 1000000, _y2 = 1000000)
{
    var _max = box2d_world_count_quads(_world) * 6;
    if (_max == 0) return 0;
    var _b = box2d_scratch(_max * 24);
    var _n = box2d_world_read_quads(_world, _b, 0, 0, _x1, _y1, _x2, _y2);
    __box2d_submit(_b, _n, __box2d_format_quad(), pr_trianglelist, _texture);
    return _n;
}

// HTML5: bytes the extension writes don't move the used size of the shared buffer for returned structs, and GameMaker
// refuses to read past it there. Filling it once at the start makes the used size the whole size
if (os_browser != browser_not_a_browser && extension_exists("GMBox2D3"))
{
    var _b2_ret = __ext_core_get_ret_buffer();
    buffer_fill(_b2_ret, 0, buffer_u8, 0, buffer_get_size(_b2_ret));
}
