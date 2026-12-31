/// The demo's controller: picks a scene, updates its world in fixed steps, draws it, and runs the autotest
#macro PAGE_POUR 10
#macro PAGE_TESTS 11
#macro PAGE_BENCH 12
scene_list = [SceneWreck, SceneDrum, SceneDolls, SceneDrive, SceneJoints, SceneJelly, SceneUndo, SceneRays, SceneWind, SceneHero, ScenePour];
page_names = ["Wreck", "3,000", "Ragdolls", "Car", "Joints", "Jelly", "Undo", "Rays", "Wind", "Hero", "Pour", "Tests", "Speed"]; // keys 1 to 9, 0, and Tab for the next one
page = -1;
show = os_browser == browser_not_a_browser ? environment_get_variable("GMBOX2D3_SHOW") : ""; // the film of the page Pour: pictures in the folder show
film_frames = 0;
// films of the scenes with the look: GMBOX2D3_FILM=wreck+rays saves their pictures in the folder show, raw (1920x1080, four bytes a pixel);
// with -q after a name only every 30th, as PNG
films = { wreck: SceneWreck, rays: SceneRays, drum: SceneDrum, dolls: SceneDolls, drive: SceneDrive, undo: SceneUndo, jelly: SceneJelly, wind: SceneWind, joints: SceneJoints, hero: SceneHero, pour: ScenePour };
film_list = os_browser == browser_not_a_browser && environment_get_variable("GMBOX2D3_FILM") != "" ? string_split(environment_get_variable("GMBOX2D3_FILM"), "+") : [];
film_quick = false;
film_name = "";
next_film = function()
{
    if (scene != undefined) scene.clean();
    scene = undefined;
    if (array_length(film_list) == 0) { game_end(); return; }
    film_name = array_shift(film_list);
    film_quick = string_ends_with(film_name, "-q");
    film_name = string_replace(film_name, "-q", "");
    random_set_seed(7);
    var _make = films[$ film_name];
    scene = new _make();
    scene.film = true;
};
// GMBOX2D3_LIVE=drum: plays a scene as in the game for 15 seconds and writes how fast it really was to gmbox2d3_live.txt
live = os_browser == browser_not_a_browser ? environment_get_variable("GMBOX2D3_LIVE") : "";
live_time = 0;
live_frames = 0;
live_step = 0;
live_slow = 0;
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
    if (_page < array_length(scene_list)) { var _make = scene_list[_page]; scene = new _make(); if (_page == PAGE_POUR) scene.quick = autotest; else scene.film = autotest; } // the autotest drives the scenes as the film does
    else if (_page == PAGE_TESTS) { if (tests == undefined) tests = b2_tests_run(); }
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
auto_order = [PAGE_TESTS, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, PAGE_POUR, PAGE_BENCH];
auto_failed = 0;
random_set_seed(1);
if (show != "" || array_length(film_list) > 0) surface_resize(application_surface, 1920, 1080);
if (array_length(film_list) > 0) next_film();
else if (live != "") { page = 0; var _make = films[$ live]; scene = new _make(); }
else if (!autotest) open_page(show != "" ? PAGE_POUR : 0);
bench_lines = [];
var _w = box2d_world_create(0, 0, 32);
simd = box2d_world_get(_w, Box2DWorldParam.Simd);
box2d_world_destroy(_w);
