#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
#else
precision mediump float;
#endif
// The look: bodies as toys of clay, metal, wood, jelly or light, with round edges, lit by up to three lamps
varying vec2 v_place;
varying vec2 v_local;
varying vec2 v_half;
varying vec3 v_color;
varying vec2 v_kind;
varying vec2 v_turn;
// distance to the edge of a rounded box (below 0: inside), and the way out
vec3 edge(vec2 p, vec2 h, float r)
{
    vec2 q = abs(p) - h + r, o = max(q, 0.0), s = vec2(p.x < 0.0 ? -1.0 : 1.0, p.y < 0.0 ? -1.0 : 1.0);
    float l = length(o);
    vec2 g = l > 0.0001 ? o / l : (q.x > q.y ? vec2(1.0, 0.0) : vec2(0.0, 1.0));
    return vec3(l + min(max(q.x, q.y), 0.0) - r, g * s);
}
uniform sampler2D u_light;   // how much of each lamp arrives: red, green, blue
uniform vec4 u_view;         // the camera: x, y, 1 / width, 1 / height
uniform vec4 u_lamp[3];      // x, y, height above the picture, power
uniform vec3 u_tone[3];      // colour of each lamp
uniform float u_lift;
uniform vec3 u_dark;         // the light that is everywhere
uniform float u_pixel;       // size of a pixel in the world
float hash(vec2 p) { return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453); }
float noise(vec2 p)
{
    vec2 i = floor(p), f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    return mix(mix(hash(i), hash(i + vec2(1.0, 0.0)), f.x), mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), f.x), f.y);
}
void main()
{
    float low = min(v_half.x, v_half.y), m = floor(v_kind.x + 0.5); // rounded: some graphics give 2.9999 between corners that all say 3
    bool fill = v_half.x < 0.01;
    vec3 e = fill ? vec3(-100.0, 0.0, 0.0) : edge(v_local, v_half, v_kind.y * low);
    float pixel = max(u_pixel, 0.0001), cover = clamp(0.5 - e.x / pixel, 0.0, 1.0);
    if (cover <= 0.0) discard;
    // which way the body is turned: how its own coordinates change along the world's. Without dFdx, which the Android emulator refuses in
    // GameMaker: v_turn is mixed between the corners, and how far it is from the same product made here is the cosine and sine
    vec2 turn = v_turn - vec2(dot(v_place, v_local), v_place.y * v_local.x - v_place.x * v_local.y);
    turn /= max(length(turn), 0.0001);
    vec2 dx = vec2(turn.x, -turn.y), dy = turn.yx;
    bool ball = v_kind.y > 0.99 && abs(v_half.x - v_half.y) < 0.6;
    float width = ball ? low : min(low * (v_kind.y > 0.99 ? 1.0 : 0.62), 11.0), t = clamp(1.0 + e.x / width, 0.0, 1.0);
    vec2 lean = fill ? vec2(0.0) : vec2(dot(dx, e.yz), dot(dy, e.yz)) * (ball ? t : t * t * 0.86);
    vec3 n = vec3(lean, sqrt(max(0.02, 1.0 - dot(lean, lean)))), base = pow(v_color, vec3(2.2));
    float shine = 24.0, spec = 0.16;
    if (m == 2.0)
    {
        // metal shows the room: dark floor, a bright line at the horizon, the cool ceiling
        float up = -n.y + 0.10 * sin(n.x * 3.0);
        base *= mix(0.22, 0.85, smoothstep(-0.12, 0.02, up)) + 0.55 * exp(-pow((up - 0.05) * 7.0, 2.0)) - 0.35 * smoothstep(0.25, 0.9, up);
        spec = 2.2;
        shine = 60.0;
    }
    if (m == 4.0)
    {
        vec2 q = v_half.x > v_half.y ? v_local : v_local.yx;
        float grain = noise(vec2(q.x * 0.035 + v_half.x, q.y * 0.55 + v_half.y * 3.0) + noise(q * 0.03) * 1.6);
        base *= 0.62 + 0.62 * grain;
        spec = 0.09;
    }
    if (m == 6.0) { float two = v_local.x * v_local.y; base = mix(base, vec3(0.86, 0.80, 0.68), smoothstep(-pixel, pixel, (two < 0.0 ? 1.0 : -1.0) * min(abs(v_local.x), abs(v_local.y)))); spec = 0.45; shine = 60.0; }
    if (m == 7.0)
    {
        float r = length(v_local) / low, hub = smoothstep(0.60, 0.57, r);
        float a = atan(v_local.y, v_local.x) * 5.0 / 6.2832, spoke = abs(fract(a) - 0.5);
        base = mix(vec3(0.018, 0.019, 0.024), mix(vec3(0.03), base, smoothstep(0.16, 0.22, spoke) + smoothstep(0.24, 0.2, r)), hub);
        lean = vec2(dot(dx, e.yz), dot(dy, e.yz)) * smoothstep(0.62, 1.0, r) * 0.9;
        n = vec3(lean, sqrt(max(0.02, 1.0 - dot(lean, lean))));
        spec = 0.3;
    }
    if (m == 5.0) { spec = 0.9; shine = 80.0; }

    vec3 c = base * u_dark * u_lift * (0.75 - 0.45 * n.y);
    for (int i = 0; i < 3; i++)
    {
        vec3 to = vec3(u_lamp[i].xy - v_place, u_lamp[i].z);
        float far = length(to), power = u_lamp[i].w * 90000.0 / (90000.0 + far * far);
        vec3 l = to / far;
        vec2 at = (v_place - u_view.xy) * u_view.zw, ahead = (v_place + normalize(to.xy + 0.001) * 13.0 - u_view.xy) * u_view.zw;
        vec3 here3 = texture2D(u_light, at).rgb, ahead3 = texture2D(u_light, ahead).rgb;
        float here = i == 0 ? max(here3.r, ahead3.r) : (i == 1 ? max(here3.g, ahead3.g) : max(here3.b, ahead3.b));
        float lit = max(0.0, dot(n, l));
        vec3 h = normalize(l + vec3(0.0, 0.0, 1.0));
        c += u_tone[i] * power * here * (base * (lit + (m == 5.0 ? 0.55 * t : 0.0)) + spec * pow(max(0.0, dot(n, h)), shine) * (m == 2.0 ? base * 1.5 + 0.12 : vec3(0.6)));
    }
    c += vec3(0.05, 0.09, 0.17) * pow(1.0 - n.z, 1.6) * max(0.0, 0.4 - n.y); // a cool edge from the window above
    if (m == 3.0) c = base * (2.6 + 1.2 * (1.0 - t)) + vec3(0.10) * (1.0 - t);
    c = c / (c + 0.72) * 1.42;
    gl_FragColor = vec4(pow(clamp(c, 0.0, 1.0), vec3(1.0 / 2.2)), cover * (m == 5.0 ? 0.84 + 0.16 * t : 1.0));
}
