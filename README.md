# GMBox2D3

![9,200 balls that fell into a picture, in the demo](docs/pour.jpg)

[Box2D v3](https://github.com/erincatto/box2d) (3.2.0) for GameMaker. Every function starts with `box2d_`. One API on
Windows, macOS, Linux, Android, iOS and HTML5 (the same C++ compiled to WebAssembly).

- Worlds, bodies, circles, capsules, boxes, polygons, segments and smooth chains; materials, filters, sensors.
- Every joint of Box2D: distance, revolute, prismatic, wheel, weld, motor, filter, mover and pogo.
- Contact, hit, sensor, joint and sleep events, read in one call.
- Ray and shape casts, overlap queries, explosions, wind, one-way platforms.
- A platform character: steps, slopes, moving and one-way platforms, coyote time, jump buffer, pushing.
- Every moved body in one buffer call, and drawing thousands of bodies in one draw call.
- Fixed steps with interpolation: the game plays the same at 30, 60 or 120 fps.
- The same results bit for bit on every platform tested so far; snapshots (rollback, undo, saves), recordings and replays.

## When to use it

**A good choice for:**

- 2D games with hundreds of moving bodies: 1,500 tumbling boxes took 3.4 ms a frame, against 32.7 ms built in, on our Windows PC.
- Physics that must save, load, rewind or replay, such as undo, replays and rollback online play.
- Platform games that need slopes, steps, moving platforms and one-way platforms together with physics.

**Better with something else:**

- A few physics objects: GameMaker's built-in physics is enough, and you set it up in the object editor without an extension.
- Simple platform or top-down movement: place_meeting or move_and_collide does it with no physics engine.
- A finished game tuned with the built-in physics: bodies move and rest a little differently here, so you would tune it again.

## Status

| Platform | Built | Verified |
|---|---|---|
| Windows x64 | yes (MSVC 2022, no warnings) | autotest **PASS**, 476 checks, Windows 11 laptop, runtime 2024.14.4.268 (2027-01-01) |
| macOS (x86_64 + arm64) | yes (strict warnings, none) | autotest **PASS**, 476 checks, Mac mini M1, runtime 2024.14.4.268 (2027-01-01) |
| HTML5 | yes (WebAssembly, 187 KB gzipped) | autotest **PASS**, 476 checks, in headless Edge (Firefox and Safari not tried) (2027-01-01) |
| Android (arm64-v8a, armeabi-v7a, x86_64) | yes (NDK r27c, 16 KB page aligned) | autotest **PASS**, 476 checks, Android 15 emulator (arm64-v8a) (2027-01-01) |
| Pixel 9 (real phone, Android 17) | the Android build | autotest **PASS**, 470 checks, both hashes match (2026-12-22) |
| iOS (device + simulator) | yes (xcframework) | not run in the simulator (the iOS 27 simulator refuses games of GameMaker 2024.14) |
| iPhone 13 (real phone) | the iOS build | autotest **PASS**, 470 checks (2026-12-12) |
| Linux x64 | yes (clang, no warnings; Ubuntu 22.04 or newer, glibc 2.34) | autotest **PASS**, 470 checks, Ubuntu 24.04 in a virtual machine, runtime 2024.14.4.268 |

The 6 newest checks are that every shader of the demo compiles. Linux, the Pixel 9 and the iPhone 13 ran before they were added.

The two hashes of whole simulations in the autotest are the same on Windows (AVX2), macOS (NEON), Linux, Android
(arm64: emulator and Pixel 9) and HTML5 (WebAssembly SIMD). The iPhone run passed, but its hashes were not recorded.

Never tried: armeabi-v7a and x86_64 Android devices, Firefox and Safari.

HTML5 needs WebAssembly SIMD: Chrome and Edge 91, Firefox 89, Safari 16.4 or newer. The project must use WebGL
(`WebGL: Required` in the HTML5 options), as any GameMaker web game should.

## Speed against GameMaker's physics

The same boxes, masses, friction, gravity and 60 steps a second, in the same game, alternating, with sleeping off.
Milliseconds a frame (median), including moving the instances. "No instances" draws with `box2d_world_draw_sprites`
instead, and includes building its vertices.

| Scene | Machine | GameMaker | GMBox2D3 | 4 workers | No instances |
|---|---|---|---|---|---|
| Pyramid, 465 boxes | Mac mini M1 | 1.66 | 0.24 (6.8x) | 0.23 (7.1x) | 0.10 (16.6x) |
| | Windows, i7-7700HQ | 3.30 | 0.62 (5.3x) | 0.59 (5.6x) | 0.30 (10.9x) |
| Mixer, 500 boxes | Mac mini M1 | 1.39 | 0.36 (3.8x) | 0.31 (4.5x) | 0.21 (6.7x) |
| | Windows, i7-7700HQ | 3.38 | 0.91 (3.7x) | 0.79 (4.3x) | 0.55 (6.1x) |
| Mixer, 1500 boxes | Mac mini M1 | 11.33 | 1.17 (9.7x) | 0.85 (13.3x) | 0.70 (16.2x) |
| | Windows, i7-7700HQ | 32.72 | 3.43 (9.5x) | 2.65 (12.4x) | 2.14 (15.3x) |

A second Windows run, with other work on that PC, gave 4.3x, 3.9x and 11.7x in the GMBox2D3 column. On HTML5 the only run
was on a badly overloaded laptop: 5.7x, 4.8x and 21x faster than GameMaker's JavaScript physics. Linux ran in a busy virtual machine without
a graphics card: 3.3x, 3.1x and 7.6x. The Android emulator (on the same
Mac mini, while it was busy) gave 2.8x, 2.7x and 8.1x. Trust the direction there, not the figures.

The two engines don't behave exactly alike. GameMaker's keeps a gap of about 0.35 px between boxes, so its pyramid of 30
rows ends 11 px taller; GMBox2D3's sinks 2 px. Boxes in the mixer moved at similar mean speeds (Mac: 137 against 139 px/s;
Windows: 164 against 136).

How it was measured: GameMaker runs its physics between the Step and End Step events, so the benchmark times that gap
and subtracts the same gap for the same instances without physics. GMBox2D3 is the time of `box2d_world_step` plus
`box2d_world_sync`. "Pyramid" is a standing stack; "mixer" is a box full of loose boxes whose gravity turns, so nothing
rests. GMBox2D3 uses 4 sub-steps, GameMaker its default iterations. These are VM builds; YYC was not measured. Run it
yourself: the page Speed of the demo.

More workers only pay off in big scenes: at about 500 boxes they gain little, and one run was slower with 4 than with 1.

## Quick start

```gml
// Create: gravity in pixels / s^2, and how many pixels are a metre
world = box2d_world_create(0, 1000, 50);

var _ground = box2d_body_create(world, Box2DBodyType.Static, 640, 700, 0);
box2d_shape_create_box(_ground, 0, 1280, 40, 0, 0, 0, 0);      // body, definition (0 = defaults), size, centre, angle, rounding

with (obj_crate)
{
    body = box2d_body_create(other.world, Box2DBodyType.Dynamic, x, y, image_angle);
    box2d_shape_create_box(body, 0, sprite_width, sprite_height, 0, 0, 0, 0);
    box2d_body_set(body, Box2DBodyParam.User, id);             // box2d_world_sync moves this instance
}

// Step
box2d_world_update(world, delta_time / 1000000);               // real time, in fixed steps of 1/60
box2d_world_sync(world);                                       // x, y and image_angle of every instance that moved

// Draw: see the physics
box2d_world_draw(world);

// Clean Up
box2d_world_destroy(world);
```

Materials, filters and events come from a definition, which any number of shapes can share:

```gml
var _d = new Box2DShapeDef();
_d.friction = 0.2;
_d.restitution = 0.5;
_d.hit_events = true;
ice = box2d_shape_def_create(_d);
box2d_shape_create_circle(body, ice, 0, 0, 16);

// after the update
box2d_world_each_event(world, Box2DEvent.ContactHit, function(_e)
{
    audio_play_sound_at(snd_hit, _e.px, _e.py, 0, 100, 800, 1, false, 1, clamp(_e.hit_speed / 600, 0, 1));
});
```

A platform character:

```gml
// Create
var _c = new Box2DCharacterDef();
_c.x = x;
_c.y = y;
_c.radius = 12;
_c.height = 60;
hero = box2d_character_create(world, _c);

// Step: the character and your forces run once per fixed step, before it
if (keyboard_check_pressed(vk_space)) box2d_character_jump(hero);
if (keyboard_check_released(vk_space)) box2d_character_cut_jump(hero, 0.5);
box2d_world_update_with(world, delta_time / 1000000, function(_dt)
{
    box2d_character_update(hero, _dt, keyboard_check(vk_right) - keyboard_check(vk_left));
});
x = box2d_character_get(hero, Box2DCharacterParam.RenderX);
y = box2d_character_get(hero, Box2DCharacterParam.RenderY);
```

## Things to know

- **Units.** Positions and speeds are pixels and pixels per second, y points down, and angles are GameMaker degrees
  (counter-clockwise, like `image_angle`). Mass is kilograms, density kg per square metre. Impulse = mass × speed change.
- **Pixels per metre** matters: Box2D works best when moving things are 0.1 to 10 metres. With 32 to 64 pixels per
  metre a 32 pixel crate is fine. Gravity of 10 m/s² is then `10 * pixels_per_metre`; games often want 2 to 3 times that.
- **Handles and errors.** Everything is a number above 0, and a handle is never used again after its thing is
  destroyed: `box2d_is_valid(handle)`. Functions that create return 0 on failure; functions that change return a
  `Box2DError` (0 = Ok). `box2d_last_error()` says in words what went wrong. Nothing crashes on a wrong handle.
- **Fixed steps.** `box2d_world_update` keeps the time that doesn't fill a step and interpolates what
  `box2d_world_sync` and the drawing read. Put forces and characters in `box2d_world_update_with`, not in the Step
  event, or they will depend on the frame rate. `box2d_body_get_x` is the real position, not the interpolated one.
- **Moving platforms** are kinematic bodies moved by `box2d_body_set_target` or a velocity, so they carry what stands on
  them. `box2d_body_set_transform` teleports.
- **Sensors** report overlaps when both shapes have `sensor_events` (on by default only for the sensor itself). Rays,
  casts and characters pass through sensors; overlap queries find them.
- **A character is not a body.** It collides with the world and pushes bodies, but makes no contact or sensor events:
  use an overlap query for pick-ups, as the demo does. It floats `step_height` above the ground, which is how it climbs steps.
- **Chains** are one-sided: ground from left to right, closed loops clockwise on screen. The first and last points of
  an open chain are only guides, so it needs at least 4.
- **Buffers.** The read functions write records into your buffer and return how many. If it is too small you get as
  many as fit, and `box2d_last_error_code()` is `BufferTooSmall`. Bytes written by an extension don't move a buffer's
  used size: use `buffer_peek` / `buffer_read`, and fill a new buffer once before `buffer_save` or `buffer_copy`.
- **Same results everywhere** need the same calls in the same order with the same numbers. GameMaker's own `sin` or
  `random` may differ between platforms, so for lockstep games send the numbers. `box2d_world_get_hash` compares two machines.
- **Snapshots** only load in the same version of the extension. **Recordings** of a 64-bit device replay on 64-bit
  devices only, and those of a browser in browsers and on 32-bit devices.
- **Threads.** `Box2DWorldDef.workers` (1 to 32, always 1 on HTML5) sets the most a world can use.

Every function is described in [docs/extgen_docs.js](docs/extgen_docs.js) and, with every enum and struct, in
[spec.gmidl](source/GMBox2D3_gml/extensions/GMBox2D3/source/spec.gmidl). Copy these scripts with the extension:
`GMBox2D3_API`, `ExtensionCore_api`, `ExtensionCore_exports` and
[GMBox2D3_Tools](source/GMBox2D3_gml/scripts/GMBox2D3_Tools/GMBox2D3_Tools.gml) (`box2d_world_sync`, `box2d_world_draw`,
`box2d_world_each_event`, `box2d_world_update_with`, shapes from arrays, sprites), plus the `ExtensionCore` extension.

## Demo

[source/GMBox2D3_gml/GMBox2D3.yyp](source/GMBox2D3_gml/GMBox2D3.yyp): thirteen pages, with the buttons at the top, the keys 1 to 9 and 0, or Tab for the next one.
Every scene can be played with a mouse, a finger or the keyboard.

- **Wreck**: a wrecking ball on a chain and a brick house. Sparks come from the hit events.
- **3,000**: 3,000 bodies in a turning drum (900 on phones and in browsers), drawn with one vertex buffer.
- **Ragdolls**: they fall through pegs that light up when they are touched (contact events).
- **Car**: wheel joints with springs, hills made of one chain shape, a bridge of hinged planks.
- **Joints**: small machines, one for each kind of joint.
- **Jelly**: soft bodies made of small pieces with springs between them.
- **Undo**: an explosion, and time that runs back with a snapshot for every step.
- **Rays**: three lamps whose light is made of 2,700 ray casts a frame.
- **Wind**: ribbons and leaves in gusts.
- **Hero**: the platform character with steps, slopes, one-way platforms, moving platforms and coins.
- **Pour**: below. **Tests** and **Speed**: the self-test and the benchmark.

The scenes are drawn by `scr_b2_look`: one quad for each body from `box2d_world_read_quads`, and shaders for the material, the shadows and the light.
`GMBOX2D3_FILM=wreck+rays` plays scenes by themselves, one step for each picture, and saves every picture; `-q` after a name saves every 30th. `GMBOX2D3_LIVE=drum` plays a scene for 15 seconds as in the game and writes its real speed to `gmbox2d3_live.txt`.

**The same pour, twice:** 9,200 balls fall through three mixers and pile up. Then the same pour runs again, and every ball has the colour of the
place where it ended the first time: the pile becomes a picture. It works because a world gives the same results every time, bit for bit.
`GMBOX2D3_SHOW=1` saves it as pictures, 30 for each second, in the folder `show` of the save folder.

`GMBOX2D3_AUTOTEST=1`, the argument `-autotest`, or `?autotest=1` in a browser runs the self-test, every scene and the
benchmark, writes `gmbox2d3_autotest_log.txt` and pictures to the save folder, and quits. The log ends with
`RESULT=PASS` or `RESULT=FAIL`. The self-test calls all 154 functions.

- Windows: `tools/windows/b2_task.ps1` (a one-time task in the logged-in desktop session).
- macOS: `bash tools/mac/b2_run_mac.sh` on the Mac.
- Android: `tools/windows/b2_apk.ps1 -Autotest` makes an APK that starts it by itself; read `B2:` lines with `adb logcat`.
- HTML5: `bash tools/web/run_web.sh` (Igor, then headless Edge).
- Native code alone, in seconds: `tools/native_test/run_mac.sh`; the WebAssembly file alone: `node tools/web/node_test.mjs`.

## Building

extgen makes the glue code. Edit `tools/make_spec.py` (it writes `spec.gmidl`) and `source/src/native`, then run
`tools/mac/extgen.sh`. Box2D is vendored in `source/third_party/box2d` (commit in `VERSION.txt`).

- Windows: `tools/windows/b2_build.ps1` (preset `win-x64-release`).
- macOS: preset `macos-release` (universal).
- Android: `tools/windows/b2_android.ps1 -Root <repo> -Ndk <NDK r27+>`.
- iOS: `tools/mac/b2_ios_build.sh` on the Mac (xcframework, then the demo app for the simulator, unsigned).
- HTML5: `tools/web/build_wasm.sh` (emsdk 4.0.15 on the Mac), which makes `GMBox2D3.js`. `tools/web/make_web.py --yy`
  puts that file back into `GMBox2D3.yy` after extgen (`extgen.sh` does it).
- Linux: `tools/linux/b2_build.sh` (preset `linux-clang-x64-release`, inside Ubuntu 22.04 so it loads there too).

Floating point options are part of the API: without `-ffp-contract=off` ARM builds stop matching the others.
`gmb2_character.cpp` works around a bug of Box2D 3.2.0: `b2World_CollideMover` returns its contact point in the body's
frame instead of the mover's. Check both when updating Box2D.

## Support

GMBox2D3 is free, also in games that you sell (see the licence). If it helps your game, you can support Kaguva
on Ko-fi: https://ko-fi.com/kaguva. Tips pay for new extensions and test devices. They are never required.

## Licences

GMBox2D3: free to use, also in games you sell. Your game's credits must say "Uses GMBox2D3 by Kaguva". See [LICENSE](LICENSE).
Box2D: MIT, Copyright (c) 2022 Erin Catto. See [LICENSE](LICENSE): a game that ships the extension must
include Box2D's notice.
