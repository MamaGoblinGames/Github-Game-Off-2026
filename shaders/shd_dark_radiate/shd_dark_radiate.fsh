varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform float u_radius;   // 0.0 to 0.9+
uniform float u_softness; // Edge feathering
uniform float u_time;

float hash(vec2 p) {
    // Wrap coordinates to avoid sin() precision breakdown
    p = mod(p, 289.0);
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453123);
}

float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);

    // Quintic interpolation removes grid-line seams
    vec2 u = f * f * f * (f * (f * 6.0 - 15.0) + 10.0);

    float a = hash(i);
    float b = hash(i + vec2(1.0, 0.0));
    float c = hash(i + vec2(0.0, 1.0));
    float d = hash(i + vec2(1.0, 1.0));

    return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
}

void main() {
    vec2 uv = (v_vTexcoord - 0.5) * 2.0;
    float dist = length(uv);

    float t = mod(u_time, 100.0);

    // Layer two rotated octaves so no edge aligns with the X/Y grid
    mat2 rot = mat2(0.80, -0.60, 0.60, 0.80);
    float n1 = noise(uv * 3.0 + vec2(t * 0.4, -t * 0.2));
    float n2 = noise(rot * uv * 6.0 - vec2(t * 0.3, t * 0.5));
    float n  = n1 * 0.65 + n2 * 0.35;

    float d = dist - (n - 0.5) * 0.22;

    float alpha = 1.0 - smoothstep(u_radius - u_softness, u_radius, d);
    float edge_fade = 1.0 - smoothstep(0.65, 0.95, dist);
    alpha *= edge_fade;

    //gl_FragColor = vec4(0.0, 0.0, 0.0, alpha * v_vColour.a);
    gl_FragColor = v_vColour;
    gl_FragColor.a = gl_FragColor.a * alpha;
}
