if (show != "" || film_name != "") exit;
display_set_gui_size(DEMO_W, DEMO_H);
// page buttons
for (var _i = 0; _i < array_length(page_names); _i++)
{
    var _wide = DEMO_W / array_length(page_names), _x = _i * _wide;
    draw_set_color(_i == page ? #2f6f8f : #26313d);
    draw_rectangle(_x + 2, 4, _x + _wide - 3, 40, false);
    demo_text(_x + 12, 13, page_names[_i]);
}
if (scene != undefined)
{
    demo_text(24, 56, scene.title, c_white, 1.4);
    demo_text(24, 88, scene.help, #9fb3c8);
    scene.gui();
    demo_text(24, DEMO_H - 34, $"{box2d_world_get(scene.world, Box2DWorldParam.BodyCount)} bodies, {box2d_world_get(scene.world, Box2DWorldParam.AwakeBodyCount)} awake, {box2d_world_get(scene.world, Box2DWorldParam.ContactCount)} contacts, {box2d_world_get(scene.world, Box2DWorldParam.JointCount)} joints    {string_format(step_ms, 1, 2)} ms a frame    {fps} fps", #9fb3c8);
}
if (page == PAGE_TESTS && tests != undefined)
{
    demo_text(24, 60, $"{tests.passed} passed, {tests.failed} failed", tests.failed == 0 ? #81b29a : #e07a5f, 1.4);
    for (var _i = 0; _i < min(26, array_length(tests.lines)); _i++) demo_text(24, 100 + _i * 22, tests.lines[_i], #c9d6e2);
}
if (bench != undefined) { demo_text(24, 60, "GMBox2D3 and GameMaker's physics, the same scene", c_white, 1.4); bench.draw(); }
