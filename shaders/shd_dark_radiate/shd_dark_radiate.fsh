varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform float u_radius;   // 0.0 to 1.0+
uniform float u_softness; // Edge feathering (e.g., 0.15)
uniform float u_time;

float hash(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453123);
}

float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    float a = hash(i);
    float b = hash(i + vec2(1.0, 0.0));
    float c = hash(i + vec2(0.0, 1.0));
    float d = hash(i + vec2(1.0, 1.0));
    return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}

void main() {
    // Center UVs at (0,0), with edges at -1 and +1
    vec2 uv = (v_vTexcoord - 0.5) * 2.0;
    float dist = length(uv);

    // Creeping, irregular edge using layered noise
    float n = noise(uv * 4.0 + u_time * 0.5);
    float d = dist - (n - 0.5) * 0.25;

    float alpha = 1.0 - smoothstep(u_radius - u_softness, u_radius, d);
    gl_FragColor = v_vColour;
    gl_FragColor.a = gl_FragColor.a * alpha;
}