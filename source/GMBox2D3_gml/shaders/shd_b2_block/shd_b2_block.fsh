#ifdef GL_OES_standard_derivatives
#extension GL_OES_standard_derivatives : enable
#endif
#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
#else
precision mediump float;
#endif
// The look: what stands in the way of the light
varying vec2 v_place;
varying vec2 v_local;
varying vec2 v_half;
varying vec3 v_color;
varying vec2 v_kind;
// distance to the edge of a rounded box (below 0: inside), and the way out
vec3 edge(vec2 p, vec2 h, float r)
{
    vec2 q = abs(p) - h + r, o = max(q, 0.0), s = vec2(p.x < 0.0 ? -1.0 : 1.0, p.y < 0.0 ? -1.0 : 1.0);
    float l = length(o);
    vec2 g = l > 0.0001 ? o / l : (q.x > q.y ? vec2(1.0, 0.0) : vec2(0.0, 1.0));
    return vec3(l + min(max(q.x, q.y), 0.0) - r, g * s);
}
void main()
{
    if (v_kind.x == 3.0) discard; // what glows casts no shadow
    float d = v_half.x < 0.01 ? -1.0 : edge(v_local, v_half, v_kind.y * min(v_half.x, v_half.y)).x;
    float a = clamp(0.5 - d, 0.0, 1.0) * (v_kind.x == 5.0 ? 0.35 : 1.0);
    gl_FragColor = vec4(a, a, a, a);
}
