// Small shared pieces of the demo. The scenes are in scr_b2_scenes: each one is a short, separate example.

#macro DEMO_W 1280
#macro DEMO_H 720

/// Ground, as most scenes start: a static body with a wide box whose top is at y
function demo_ground(_world, _y, _color = #3b4a5a)
{
    var _def = demo_material(0.7, 0, _color);
    var _ground = box2d_body_create(_world, Box2DBodyType.Static, DEMO_W / 2, _y, 0);
    box2d_shape_create_box(_ground, _def, 6000, 400, 0, 200, 0, 0);
    box2d_shape_def_destroy(_def);
    return _ground;
}

/// A shape definition with the values the scenes change most
function demo_material(_friction, _bounce, _color, _density = 1)
{
    var _d = new Box2DShapeDef();
    _d.friction = _friction;
    _d.restitution = _bounce;
    _d.color = _color;
    _d.density = _density;
    return box2d_shape_def_create(_d);
}

/// A dynamic box
function demo_box(_world, _def, _x, _y, _w, _h, _angle = 0)
{
    var _body = box2d_body_create(_world, Box2DBodyType.Dynamic, _x, _y, _angle);
    box2d_shape_create_box(_body, _def, _w, _h, 0, 0, 0, 0);
    return _body;
}

/// Lets the player pick a body up with the mouse: a motor joint with a spring pulls it to the pointer
function DemoMouse(_world) constructor
{
    world = _world;
    anchor = box2d_body_create(_world, Box2DBodyType.Static, 0, 0, 0);
    joint = 0;

    static step = function(_mx, _my)
    {
        if (mouse_check_button_pressed(mb_left))
        {
            var _b = box2d_scratch(64 * 16);
            var _n = box2d_world_overlap_circle(world, _mx, _my, 4, 1, -1, _b, 0);
            for (var _i = 0; _i < _n; _i++)
            {
                var _body = box2d_shape_get(buffer_peek(_b, _i * 16, buffer_f64), Box2DShapeParam.Body);
                if (box2d_body_get(_body, Box2DBodyParam.Type) != Box2DBodyType.Dynamic) continue;
                box2d_body_set_transform(anchor, _mx, _my, 0);
                var _mass = box2d_body_get(_body, Box2DBodyParam.Mass);
                var _local = box2d_body_to_local(_body, _mx, _my);
                var _d = new Box2DJointDef();
                _d.type = Box2DJointType.Motor;
                _d.body_a = anchor;
                _d.body_b = _body;
                _d.local_bx = _local.x;
                _d.local_by = _local.y;
                _d.linear_hertz = 7;
                _d.linear_damping = 1;
                _d.max_spring_force = _mass * 12000;
                joint = box2d_joint_create_def(_d);
                break;
            }
        }
        if (!box2d_is_valid(joint)) joint = 0;
        if (joint != 0)
        {
            box2d_body_set_transform(anchor, _mx, _my, 0);
            box2d_joint_wake(joint);
            if (!mouse_check_button(mb_left)) { box2d_joint_destroy(joint); joint = 0; }
        }
    };
}

/// Text helper: lines of a HUD
function demo_text(_x, _y, _text, _color = c_white, _scale = 1)
{
    draw_set_color(c_black);
    draw_set_alpha(0.5);
    draw_text_transformed(_x + 1, _y + 1, _text, _scale, _scale, 0);
    draw_set_alpha(1);
    draw_set_color(_color);
    draw_text_transformed(_x, _y, _text, _scale, _scale, 0);
    draw_set_color(c_white);
}
