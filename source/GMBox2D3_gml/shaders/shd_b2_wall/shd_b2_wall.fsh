#ifdef GL_OES_standard_derivatives
#extension GL_OES_standard_derivatives : enable
#endif
#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
#else
precision mediump float;
#endif
// The look: the plaster wall behind everything, with the lamps' light, the bodies' shadows and the dark close to them
uniform sampler2D u_near;    // the bodies, blurred
uniform vec4 u_view;         // the camera: x, y, width, height
uniform vec4 u_lamp[3];
uniform vec3 u_tone[3];
uniform vec3 u_dark;
uniform sampler2D u_mural;   // the painting: its colour, and how high the wall is there (1: it shines)
uniform vec2 u_dot;
varying vec2 v_uv;
varying vec4 v_color;
float hash(vec2 p) { return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453); }
float noise(vec2 p)
{
    vec2 i = floor(p), f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    return mix(mix(hash(i), hash(i + vec2(1.0, 0.0)), f.x), mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), f.x), f.y);
}
float plaster(vec2 p) { return noise(p * 0.012) * 0.5 + noise(p * 0.05 + 7.0) * 0.25 + noise(p * 0.31) * 0.13 + noise(p * vec2(0.9, 0.7)) * 0.08; }
void main()
{
    vec2 place = u_view.xy + v_uv * u_view.zw;
    float h = plaster(place);
    vec4 ml = texture2D(u_mural, v_uv - vec2(u_dot.x, 0.0)), mr = texture2D(u_mural, v_uv + vec2(u_dot.x, 0.0)), mu = texture2D(u_mural, v_uv - vec2(0.0, u_dot.y)), md = texture2D(u_mural, v_uv + vec2(0.0, u_dot.y));
    vec4 paint = (ml + mr + mu + md) * 0.25;
    vec2 cut = min(vec2(ml.a, mu.a), 0.8) - min(vec2(mr.a, md.a), 0.8);
    vec3 n = normalize(vec3(vec2(h - plaster(place + vec2(1.5, 0.0)), h - plaster(place + vec2(0.0, 1.5))) + cut * 1.6, 0.46)), base = pow(paint.rgb, vec3(2.2)) * (0.72 + 0.5 * h);
    vec3 shade = texture2D(gm_BaseTexture, v_uv).rgb, c = base * u_dark * (1.25 - 0.55 * v_uv.y);
    for (int i = 0; i < 3; i++)
    {
        vec3 to = vec3(u_lamp[i].xy - place, u_lamp[i].z);
        float far = length(to), power = u_lamp[i].w * 90000.0 / (90000.0 + far * far), here = i == 0 ? shade.r : (i == 1 ? shade.g : shade.b);
        c += base * u_tone[i] * power * here * max(0.0, dot(n, to / far)) * 1.25;
        c += u_tone[i] * power * here * 0.030 * u_lamp[i].z / far;                     // a little dust in the air
    }
    c += pow(paint.rgb, vec3(2.2)) * smoothstep(0.84, 1.0, paint.a) * 1.3;
    c *= 1.0 - 0.62 * texture2D(u_near, clamp(v_uv - vec2(0.0, 5.0) / u_view.zw, 0.0, 1.0)).r;
    c = c / (c + 0.72) * 1.42;
    gl_FragColor = vec4(pow(clamp(c, 0.0, 1.0), vec3(1.0 / 2.2)), 1.0);
}
