// What is painted on the wall of each scene. All of it is drawn from simple shapes (LookMural), no pictures

/// A city in the evening, behind the wrecking ball
function wall_city(_look)
{
    var _m = _look.mural;
    _look.paint = #e08a5c;
    _m.sheet(0.75);
    _m.fade(-900, -500, 3200, 760, #6a4a9c, #e8698a, 0.2);
    _m.fade(-900, 260, 3200, 420, #e8698a, #ffc06a, 0.2);
    _m.disc(860, 420, 128, #ffe2a0, 0.34);
    for (var _i = 0; _i < 5; _i++) _m.cloud(180 + (_i * 337) mod 1000, 130 + (_i * 83) mod 190, 0.9 + (_i mod 3) * 0.25, #f08a98, 0.3);
    for (var _k = 0; _k < 3; _k++)
    {
        _m.sheet(0.6 - _k * 0.2);
        var _c = [ #b0628c, #7c4a86, #4e3a76][_k], _lit = [ #d98aa0, #f0a06c, #ffc466][_k], _x = -700;
        for (var _i = 0; _x < 2100; _i++)
        {
            var _w = 74 + ((_i * 53 + _k * 31) mod 70), _h = [330, 230, 130][_k] + ((_i * 97 + _k * 41) mod [190, 150, 110][_k]), _y = 668 - _h;
            _m.rect(_x, _y, _w, _h + 60, _c, 0.42 + _k * 0.1);
            if (_i mod 3 == 0) _m.rect(_x + _w * 0.3, _y - 24, _w * 0.4, 26, _c, 0.42 + _k * 0.1);
            if (_i mod 4 == 1) _m.rect(_x + _w / 2 - 2, _y - 46, 4, 48, _c, 0.42 + _k * 0.1);
            for (var _wy = _y + 16; _wy < 650; _wy += 24) for (var _wx = _x + 11; _wx < _x + _w - 14; _wx += 18) if (((_wx * 7 + _wy * 3) div 5) mod 4 == 0) _m.rect(_wx, _wy, 8, 12, _lit, _k == 2 ? 0.96 : 0.4);
            _x += _w + 6;
        }
    }
}

/// Large pale tiles and pipes: a quiet wall for coloured shadows
function wall_tiles(_look)
{
    var _m = _look.mural;
    _look.paint = #8d8494;
    _m.sheet(0);
    for (var _y = -2; _y < 9; _y++) for (var _x = -2; _x < 15; _x++)
    {
        _m.rect(_x * 110 + 3, _y * 110 + 3, 104, 104, merge_colour(#c4bccb, #b0a8bc, ((_x * 5 + _y * 3) mod 4) / 3), 0.42);
        if ((_x * 3 + _y * 5) mod 11 == 0) { _m.ring(_x * 110 + 55, _y * 110 + 55, 26, 36, #9d94aa, 0.6); _m.disc(_x * 110 + 55, _y * 110 + 55, 15, #9d94aa, 0.6); }
    }
}

/// A factory: gears and pipes in green
function wall_factory(_look)
{
    var _m = _look.mural;
    _look.paint = #2f6b66;
    _m.sheet(0);
    for (var _x = -240; _x < 1500; _x += 160)
    {
        _m.rect(_x + 3, -300, 154, 1400, #35756f, 0.38);
        for (var _y = -80; _y < 800; _y += 110) { _m.disc(_x + 16, _y, 5, #4a8d84, 0.55); _m.disc(_x + 144, _y, 5, #4a8d84, 0.55); }
    }
    static _gears = [[120, 150, 128, 14, #c98a3a], [1168, 560, 150, 16, #c96a48], [1130, 226, 92, 12, #3f938a], [90, 470, 100, 12, #3f938a], [230, 668, 84, 10, #c98a3a]];
    for (var _i = 0; _i < 5; _i++)
    {
        var _g = _gears[_i];
        _m.gear(_g[0], _g[1], _g[2], _g[3], merge_colour(_g[4], #2f6b66, 0.25), 0.62);
        _m.disc(_g[0], _g[1], _g[2] * 0.66, #2c625e, 0.4);
        for (var _k = 0; _k < 5; _k++) _m.line(_g[0], _g[1], _g[0] + dcos(_k * 72 + _i * 20) * _g[2] * 0.7, _g[1] + dsin(_k * 72 + _i * 20) * _g[2] * 0.7, _g[2] * 0.13, merge_colour(_g[4], #2f6b66, 0.25), 0.62);
        _m.disc(_g[0], _g[1], _g[2] * 0.2, #e8d2a0, 0.72);
    }
}

/// An arcade: rays, stars and rings in violet and pink
function wall_arcade(_look)
{
    var _m = _look.mural;
    _look.paint = #6a3f96;
    _m.sheet(0.25);
    for (var _i = 0; _i < 18; _i++) { var _a = _i * 20; _m.tri(640, 380, 640 + dcos(_a) * 1500, 380 + dsin(_a) * 1500, 640 + dcos(_a + 10) * 1500, 380 + dsin(_a + 10) * 1500, #8a4aa6, 0.38); }
    _m.ring(640, 380, 236, 268, #e86aa0, 0.52);
    _m.disc(640, 380, 206, #563385, 0.44);
    _m.star(640, 384, 176, #b8742c, 0.62);
    _m.star(640, 384, 118, #c98a3a, 0.7);
    _m.sheet(0.1);
    for (var _i = 0; _i < 16; _i++) _m.star(40 + (_i * 317) mod 1240, 40 + (_i * 211) mod 620, 20 + (_i * 7) mod 18, [ #4fc4d8, #e86aa0, #f2b23c][_i mod 3], 0.55, _i * 31);
}

/// Mountains, pines and a moon
function wall_night(_look)
{
    var _m = _look.mural;
    _look.paint = #2c3f7a;
    _m.sheet(1);
    _m.fade(-400, -300, 2000, 520, #1d2a66, #3b4f9c, 0.2);
    _m.fade(-400, 220, 2000, 420, #3b4f9c, #8a6ab4, 0.2);
    for (var _i = 0; _i < 60; _i++) _m.disc(-60 + (_i * 379) mod 1100, -40 + (_i * 173) mod 330, 1.2 + (_i mod 3) * 0.6, #ffffff, 1);
    _m.disc(600, 96, 34, #ffe6b0, 0.95);
    _m.sheet(0.85);
    for (var _i = 0; _i < 14; _i++)
    {
        var _x = -300 + _i * 190, _h = 210 + (_i * 71) mod 130;
        _m.tri(_x, 440, _x + 170, 440 - _h, _x + 340, 440, #4a56a6, 0.4);
        _m.tri(_x + 170 - 44, 440 - _h * 0.74, _x + 170, 440 - _h, _x + 170 + 44, 440 - _h * 0.74, #b8c4ee, 0.46);
    }
    _m.rect(-600, 438, 4000, 900, #4a56a6, 0.4);
    _m.sheet(0.6);
    _m.hills(-300, 3600, 440, 50, 900, 1500, #36498c, 0.5, 40);
    _m.sheet(0.35);
    for (var _i = 0; _i < 60; _i++) for (var _k = 0; _k < 3; _k++)
    {
        var _x = -240 + _i * 84 + (_i * 37) mod 40, _s = 0.8 + ((_i * 29) mod 10) / 14;
        _m.tri(_x - (46 - _k * 11) * _s, 560 - _k * 44 * _s, _x, 560 - (_k * 44 + 74) * _s, _x + (46 - _k * 11) * _s, 560 - _k * 44 * _s, #2a5a78, 0.6);
    }
    _m.hills(-300, 5200, 560, 16, 500, 1500, #2a5a78, 0.6);
}

/// A wall clock; its hands are drawn by the scene, so they can run back
function wall_clock(_look)
{
    var _m = _look.mural;
    _look.paint = #3f8f86;
    _m.sheet(0.2);
    for (var _x = -200; _x < 1500; _x += 92) _m.rect(_x, -300, 46, 1300, #4a9e92, 0.36);
    _m.disc(640, 300, 236, #d9803e, 0.56);
    _m.disc(640, 300, 208, #c79f6c, 0.42);
    for (var _i = 0; _i < 12; _i++) _m.line(640 + dcos(_i * 30) * 168, 300 + dsin(_i * 30) * 168, 640 + dcos(_i * 30) * 192, 300 + dsin(_i * 30) * 192, _i mod 3 ? 7 : 14, #35506a, 0.55);
}

/// A sweet shop: large checks, scallops and lollipops
function wall_sweets(_look)
{
    var _m = _look.mural;
    _look.paint = #e08aa4;
    _m.sheet(0);
    for (var _y = -3; _y < 10; _y++) for (var _x = -3; _x < 17; _x++) if ((_x + _y) mod 2 == 0) _m.rect(_x * 90, _y * 90, 90, 90, #e8a0b0, 0.36);
    static _pops = [[170, 540, 66, #e8506a], [640, 270, 96, #48b8b0], [1090, 560, 72, #f2a93b], [420, 500, 46, #8a68c8], [890, 190, 52, #e8506a]];
    for (var _i = 0; _i < 5; _i++)
    {
        var _p = _pops[_i];
        _m.rect(_p[0] - 5, _p[1], 10, 900, #fff2e0, 0.5);
        _m.disc(_p[0], _p[1], _p[2], _p[3], 0.6);
        for (var _k = 0; _k < 3; _k++) _m.ring(_p[0], _p[1], _p[2] * (0.18 + _k * 0.28), _p[2] * (0.30 + _k * 0.28), #fff2e0, 0.68);
    }
    for (var _x = -90; _x < 1500; _x += 60) { _m.rect(_x, -400, 60, 470, (_x div 60) mod 2 ? #e8506a : #fff2e0, 0.6); _m.disc(_x + 30, 70, 30, (_x div 60) mod 2 ? #e8506a : #fff2e0, 0.6); }
}

/// A blue sky with clouds, hills and windmills. The wings are drawn by the scene
function wall_sky(_look)
{
    var _m = _look.mural;
    _look.paint = #6fb8e8;
    _m.sheet(0.6);
    _m.fade(-400, -300, 2400, 700, #4a9ae0, #a8dcf0, 0.2);
    _m.fade(-400, 400, 2400, 500, #a8dcf0, #fff0c8, 0.2);
    for (var _i = 0; _i < 7; _i++) _m.cloud(40 + _i * 220, 190 + (_i * 97) mod 190, 0.8 + ((_i * 3) mod 5) * 0.16, #f6fbff, 0.44);
    _m.sheet(0.4);
    _m.hills(-300, 1800, 520, 46, 700, 1200, #8fc87a, 0.46, 30);
    _m.sheet(0.15);
    static _mills = [[250, 420, 1], [1010, 400, 1.15]];
    for (var _i = 0; _i < 2; _i++) { var _p = _mills[_i], _s = _p[2]; _m.four(_p[0] - 16 * _s, _p[1], _p[0] + 16 * _s, _p[1], _p[0] + 34 * _s, 660, _p[0] - 34 * _s, 660, #fff2dc, 0.55); _m.tri(_p[0] - 24 * _s, _p[1] + 2, _p[0], _p[1] - 34 * _s, _p[0] + 24 * _s, _p[1] + 2, #d8604c, 0.62); }
    _m.hills(-300, 1800, 610, 26, 520, 1200, #5fae62, 0.56, 80);
}

/// A workshop: a board with holes and the outlines of tools
function wall_tools(_look)
{
    var _m = _look.mural, _c = #c0a070;
    _look.paint = #96683a;
    _m.sheet(0);
    for (var _y = 14; _y < 720; _y += 34) for (var _x = -20; _x < 1320; _x += 34) _m.disc(_x, _y, 4, #7c5426, 0.1);
    // spanner, saw, hammer, screwdriver, square, ruler
    _m.line(690, 120, 690, 300, 20, _c, 0.46); _m.ring(690, 104, 14, 32, _c, 0.46); _m.ring(690, 314, 11, 25, _c, 0.46);
    _m.four(40, 420, 330, 396, 330, 452, 40, 440, _c, 0.46); _m.ring(368, 424, 16, 38, #cf6a44, 0.52);
    for (var _i = 0; _i < 14; _i++) _m.tri(48 + _i * 20, 441, 68 + _i * 20, 442, 58 + _i * 20, 456, _c, 0.46);
    _m.line(530, 430, 530, 640, 16, #cf6a44, 0.5); _m.rect(484, 404, 92, 36, _c, 0.5);
    _m.line(930, 420, 930, 500, 26, #3f8f86, 0.52); _m.line(930, 500, 930, 620, 9, _c, 0.46);
    _m.line(960, 40, 960, 190, 24, _c, 0.46); _m.line(948, 52, 1080, 52, 24, _c, 0.46);
    _m.rect(1010, 390, 230, 40, _c, 0.46);
    for (var _i = 0; _i < 11; _i++) _m.rect(1022 + _i * 20, 390, 3, _i mod 5 == 0 ? 24 : 14, #7c5426, 0.3);
}

/// Green hills and round trees behind the platform character
function wall_meadow(_look)
{
    var _m = _look.mural;
    _look.paint = #8fd4c8;
    _m.sheet(0.9);
    _m.fade(-400, -500, 2400, 700, #3a8cc4, #78c4d0, 0.2);
    _m.fade(-400, 200, 2400, 600, #78c4d0, #e8c890, 0.2);
    _m.disc(560, 190, 62, #fff2b8, 0.96);
    for (var _i = 0; _i < 6; _i++) _m.cloud(-20 + _i * 210, 90 + (_i * 83) mod 170, 0.7 + (_i mod 3) * 0.2, #fbfff8, 0.42);
    _m.sheet(0.65);
    _m.hills(-300, 2400, 480, 90, 760, 1200, #8ccf9a, 0.44, 20);
    _m.sheet(0.4);
    _m.hills(-300, 3000, 560, 56, 520, 1200, #58b07a, 0.52, 70);
    _m.sheet(0.2);
    for (var _i = 0; _i < 26; _i++)
    {
        var _x = -120 + _i * 150 + (_i * 53) mod 70, _s = 0.7 + ((_i * 31) mod 10) / 16;
        _m.rect(_x - 7 * _s, 660 - 120 * _s, 14 * _s, 130 * _s, #8a5a3c, 0.55);
        _m.disc(_x, 660 - 150 * _s, 52 * _s, #3a9668, 0.62);
        _m.disc(_x - 12 * _s, 660 - 164 * _s, 28 * _s, #58b27c, 0.7);
    }
    _m.hills(-300, 4000, 650, 10, 300, 1200, #3a9668, 0.6);
}
