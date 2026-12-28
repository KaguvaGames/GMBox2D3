/// @desc Pages, the world, the autotest
if (!autotest)
{
    for (var _i = 0; _i < array_length(page_names); _i++)
        if (keyboard_check_pressed(ord(string(_i + 1)))) open_page(_i);
    if (mouse_check_button_pressed(mb_left) && device_mouse_y_to_gui(0) < 44) open_page(clamp(device_mouse_x_to_gui(0) div (DEMO_W / 8), 0, 7));
}
else
{
    auto_frame++;
    if (auto_page < 0 && auto_frame < 30) exit; // let the window appear
    var _length = auto_page < 0 ? 0 : (auto_order[auto_page] == 6 ? 100000 : 260);
    if (auto_page >= 0 && auto_order[auto_page] == 5) _length = 20;
    if (page == 7) _length = scene.settled ? 0 : 6000; // until the picture is there
    if (scene != undefined)
    {
        if (page == 0 && auto_frame == 60) scene.shoot();
        if (page == 2) scene.auto_drive = true;
        if (page == 4) scene.bot = true;
        if (page == 7 ? scene.settled : auto_frame == 150)
        {
            show_debug_message($"B2: shot {page_names[page]}");
            if (os_browser == browser_not_a_browser) screen_save(game_save_id + $"gmbox2d3_autotest_{page + 1}.png");
        }
    }
    if (bench != undefined && bench.done) _length = 0;
    if (auto_page < 0 || auto_frame > _length)
    {
        auto_page++;
        auto_frame = 0;
        if (auto_page < array_length(auto_order)) open_page(auto_order[auto_page]);
        else
        {
            var _text = $"{box2d_get_version()} on os {os_type}, browser {os_browser}, SIMD {simd}\n";
            for (var _i = 0; _i < array_length(tests.lines); _i++) _text += tests.lines[_i] + "\n";
            for (var _i = 0; _i < array_length(bench_lines); _i++) _text += "BENCH " + bench_lines[_i] + "\n";
            _text += $"{tests.passed} passed, {tests.failed} failed\nRESULT={tests.failed == 0 ? "PASS" : "FAIL"}\n";
            show_debug_message($"B2: {tests.passed} passed, {tests.failed} failed RESULT={tests.failed == 0 ? "PASS" : "FAIL"}");
            if (os_browser == browser_not_a_browser)
            {
                var _f = file_text_open_write("gmbox2d3_autotest_log.txt");
                file_text_write_string(_f, _text);
                file_text_close(_f);
            }
            autotest = false;
            if (os_browser == browser_not_a_browser) game_end();
            exit;
        }
    }
}

if (scene != undefined)
{
    scene.step();
    scene.mouse.step(mouse_x, mouse_y);
    if (variable_struct_exists(scene, "reset") && scene.reset) { open_page(page); exit; }
    var _t = get_timer();
    if (variable_struct_exists(scene, "own_steps")) step_ms = scene.busy;
    else
    {
    // real time in fixed steps: the same game at 30, 60 or 120 fps
    box2d_world_update_with(scene.world, delta_time / 1000000, method(scene, function(_dt) { before_step(_dt); }));
    step_ms = lerp(step_ms, (get_timer() - _t) / 1000, 0.1);
    }
    camera_set_view_pos(camera, round(scene.cam_x - DEMO_W / 2), round(scene.cam_y - DEMO_H / 2));
}
else camera_set_view_pos(camera, 0, 0);

// last in the Step event: GameMaker's own physics runs right after it
if (bench != undefined) { bench.on_step(); bench_lines = bench.lines; }
if (show != "" && ++film_frames > 1110) game_end();
