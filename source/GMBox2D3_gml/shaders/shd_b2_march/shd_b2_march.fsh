#ifdef GL_OES_standard_derivatives
#extension GL_OES_standard_derivatives : enable
#endif
#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
#else
precision mediump float;
#endif
// The look: walks from every point to the lamps and adds up what stands in the way. Long, soft shadows of every body
uniform vec4 u_lamp[3];   // x, y in the picture (0 to 1), 1 / 0: is there, -
uniform vec2 u_size;      // of the picture in the world
varying vec2 v_uv;
varying vec4 v_color;
void main()
{
    vec3 all = vec3(0.0);
    float start = fract(52.9829189 * fract(dot(floor(v_uv * u_size), vec2(0.06711056, 0.00583715))));
    for (int i = 0; i < 3; i++)
    {
        if (u_lamp[i].z < 0.5) continue;
        vec2 way = (u_lamp[i].xy - v_uv) / 56.0;
        float bit = length(way * u_size), sum = 0.0;
        for (int k = 0; k < 56; k++)
        {
            vec2 p = v_uv + way * (float(k) + start);
            vec2 in_picture = step(vec2(0.0), p) * step(p, vec2(1.0));
            sum += texture2D(gm_BaseTexture, p).r * in_picture.x * in_picture.y * (1.0 - 0.45 * float(k) / 56.0);
        }
        float light = exp(-sum * bit * 0.034);
        if (i == 0) all.r = light; else if (i == 1) all.g = light; else all.b = light;
    }
    gl_FragColor = vec4(all, 1.0);
}
