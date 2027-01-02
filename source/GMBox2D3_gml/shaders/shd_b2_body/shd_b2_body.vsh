// The look: one quad for each body. The texture coordinates carry no picture but the size of the body: 2 * (size * 4), and 1 more on the
// far side. The colour's alpha carries the material and how round it is: (material * 32 + roundness) / 255
attribute vec3 in_Position;
attribute vec4 in_Colour;
attribute vec2 in_TextureCoord;
varying vec2 v_place; // in the world
varying vec2 v_local; // from the body's centre, turned with it
varying vec2 v_half;
varying vec3 v_color;
varying vec2 v_kind;  // material, roundness 0 to 1
varying vec2 v_turn;  // the pixel shader finds the turn of the body with it
void main()
{
    vec2 code = floor(in_TextureCoord * 0.5 + 0.25), far = in_TextureCoord - 2.0 * code;
    v_half = code * 0.125;
    v_local = (far - 0.5) * (code * 0.25 + 8.0) * step(0.5, code.x);
    v_place = in_Position.xy;
    v_turn = vec2(dot(v_place, v_local), v_place.y * v_local.x - v_place.x * v_local.y);
    v_color = in_Colour.rgb;
    float a = floor(in_Colour.a * 255.0 + 0.5), m = floor(a / 32.0);
    v_kind = vec2(m, (a - m * 32.0) / 31.0);
    gl_Position = gm_Matrices[MATRIX_WORLD_VIEW_PROJECTION] * vec4(in_Position, 1.0);
}
