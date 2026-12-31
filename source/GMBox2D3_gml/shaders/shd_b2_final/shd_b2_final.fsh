#ifdef GL_OES_standard_derivatives
#extension GL_OES_standard_derivatives : enable
#endif
#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
#else
precision mediump float;
#endif
// The look: the picture, its glow, darker corners and a little grain against bands
uniform sampler2D u_glow;
uniform vec4 u_set; // power of the glow, time, corners, -
varying vec2 v_uv;
varying vec4 v_color;
void main()
{
    vec3 c = texture2D(gm_BaseTexture, v_uv).rgb, g = texture2D(u_glow, v_uv).rgb;
    c = 1.0 - (1.0 - c) * (1.0 - clamp(g * u_set.x, 0.0, 1.0));
    vec2 q = v_uv - 0.5;
    c *= 1.0 - u_set.z * smoothstep(0.18, 0.62, dot(q, q) * 1.35);
    c += (fract(sin(dot(v_uv + fract(u_set.y), vec2(12.9898, 78.233))) * 43758.5453) - 0.5) * 0.012;
    gl_FragColor = vec4(c, 1.0);
}
