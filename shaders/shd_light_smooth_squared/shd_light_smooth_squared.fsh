varying vec2 v_vTexcoord;
varying vec4 v_vColour;
varying vec2 v_vScreenPos;
uniform vec4 u_fLightPositionRadius;
uniform vec4 u_fShadowColour;

void main()
{
    float dist = distance(v_vScreenPos, u_fLightPositionRadius.xy);
    float t = clamp(dist / max(u_fLightPositionRadius.z, 0.0001), 0.0, 1.0);
    t = smoothstep(0.0, 1.0, t);
    t = t * t;
    
    gl_FragColor = texture2D(gm_BaseTexture, v_vTexcoord);
    if (gl_FragColor.a <= 0.1) gl_FragColor = v_vColour;
    gl_FragColor = mix(gl_FragColor, u_fShadowColour, t);
}
