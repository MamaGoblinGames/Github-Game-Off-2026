varying vec2 v_vTexcoord;
varying vec4 v_vColour;
varying vec2 v_vScreenPos;
uniform vec4 u_fLightPositionRadius;
uniform vec4 u_fShadowColour;

void main()
{
    vec2 vect = vec2(v_vScreenPos.x - u_fLightPositionRadius.x, v_vScreenPos.y - u_fLightPositionRadius.y);
    float dist = sqrt(vect.x*vect.x + vect.y*vect.y);
    
    if (dist < u_fLightPositionRadius.z) {
        gl_FragColor = texture2D(gm_BaseTexture, v_vTexcoord);
        if (gl_FragColor.a <= 0.1) gl_FragColor = v_vColour;
        gl_FragColor = mix(gl_FragColor, u_fShadowColour, dist/u_fLightPositionRadius.z);
    }
    else gl_FragColor = u_fShadowColour;
    
    gl_FragColor.a *= 1.0;
}
