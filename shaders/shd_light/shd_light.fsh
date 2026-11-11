//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
varying vec2 v_vScreenPos;
uniform vec4 u_fLightPositionRadius;

void main()
{
    vec2 vect = vec2(v_vScreenPos.x - u_fLightPositionRadius.x, v_vScreenPos.y - u_fLightPositionRadius.y);
    float dist = sqrt(vect.x*vect.x + vect.y*vect.y);
    
    if (dist < u_fLightPositionRadius.z) {
        gl_FragColor = texture2D(gm_BaseTexture, v_vTexcoord);
        if (gl_FragColor.a <= 0.1) gl_FragColor = mix(gl_FragColor, v_vColour, 1.0);
        gl_FragColor = mix(gl_FragColor, vec4(0.0, 0.0, 0.0, 1.0), dist/u_fLightPositionRadius.z);
    }
    else gl_FragColor = vec4(0.0, 0.0, 0.0, 1.0);
    
    gl_FragColor.a *= 1.0;
}
