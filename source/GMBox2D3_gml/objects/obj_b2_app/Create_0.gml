/// The demo's controller: picks a scene, updates its world in fixed steps, draws it, and runs the autotest
scene_list = [SceneStack, SceneRagdoll, SceneCar, SceneChains, ScenePlatformer];
page_names = ["1 Stacking", "2 Ragdolls", "3 Car", "4 Chains", "5 Platformer", "6 Tests", "7 Benchmark", "8 Pour"];
page = -1;
show = os_browser == browser_not_a_browser ? environment_get_variable("GMBOX2D3_SHOW") : ""; // the film of page 8: pictures in the folder show
film_frames = 0;
scene = undefined;
bench = undefined;
tests = undefined;
camera = camera_create_view(0, 0, DEMO_W, DEMO_H);
view_enabled = true;
view_visible[0] = true;
view_camera[0] = camera;
view_wport[0] = DEMO_W;
view_hport[0] = DEMO_H;
draw_set_font(-1);
physics_world_create(1 / BENCH_PPM); // only for the benchmark: GameMaker's own physics
physics_world_gravity(0, 10);
physics_world_update_speed(60);
physics_pause_enable(true);
step_ms = 0;

open_page = function(_page)
{
    if (scene != undefined) scene.clean();
    scene = undefined;
    bench = undefined;
    page = _page;
    if (_page < array_length(scene_list)) { var _make = scene_list[_page]; scene = new _make(); }
    else if (_page == 7) { scene = new ScenePour(); scene.quick = autotest; }
    else if (_page == 5) { if (tests == undefined) tests = b2_tests_run(); }
    else { bench = new B2Bench(autotest && os_browser == browser_not_a_browser ? 3 : 2); bench.shoot = autotest; }
};

// Unattended run: GMBOX2D3_AUTOTEST=1, the argument -autotest, ?autotest=1 in a browser, or the
// included file gmbox2d3_run_autotest.txt (phones: tools/windows/b2_apk.ps1 -Autotest adds it). Tests, then every scene with a
// picture, then the benchmark, then the log file, and the game ends
autotest = os_browser == browser_not_a_browser && environment_get_variable("GMBOX2D3_AUTOTEST") != "";
for (var _i = 0; _i <= parameter_count(); _i++) if (string_pos("autotest", parameter_string(_i)) > 0) autotest = true;
if (os_browser == browser_not_a_browser && file_exists("gmbox2d3_run_autotest.txt")) autotest = true;
auto_page = -1;
auto_frame = 0;
auto_order = [5, 0, 1, 2, 3, 4, 7, 6];
auto_failed = 0;
random_set_seed(1);
if (show != "") surface_resize(application_surface, 1920, 1080);
if (!autotest) open_page(7);
bench_lines = [];
var _w = box2d_world_create(0, 0, 32);
simd = box2d_world_get(_w, Box2DWorldParam.Simd);
box2d_world_destroy(_w);
