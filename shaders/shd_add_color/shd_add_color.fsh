varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform vec4 u_fShadowColour;

void main()
{
    gl_FragColor = v_vColour * texture2D(gm_BaseTexture, v_vTexcoord) + u_fShadowColour;
}
