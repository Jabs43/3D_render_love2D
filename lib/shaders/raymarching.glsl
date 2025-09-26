// Frag Shader
#ifdef PIXEL

//extern vec3 fragPos;        // sent from CPU
extern vec2 iResolution;    // sent from CPU

float scene(vec3 p){
    // A unit sphere at the origin 
    return length(p) - 1.0;
}

vec4 effect(vec4 color, Image tex, vec2 texture_coords, vec2 screen_coords){
    // 'color' is the current colour set by love.graphics.setColor
    // 'texture' is the current texture (if any)
    // 'texture_coords' are the UV coords for the current pixel
    // 'screen_coords' are teh screen-space coordinates of the current pixel

    vec2 uv = (screen_coords.xy * 2.0 - iResolution.xy) / iResolution.y;

    // Initialization
    vec3 ro = vec3(0, 0, -3);           // Ray origin
    vec3 rd = normalize(vec3(uv, 1));   // Ray dir

    float t = 0.0; // Total distance travelled
    float d = 0.0;

    // Raymarch loop
    for(int i = 0; i < 80; i++) {
        vec3 p = ro + rd * t; // Position along the ray
        d = scene(p);
        if(d < .001) break; // Hit 
        t += d; // "March" the ray
        if(t > 100.) break; // Too far
    }
    // Simple shading: near = bright, far = dark
    float shade = exp(-0.2 * t);
    vec3 diffuse = vec3(shade); // Colour based on distance
    return color * vec4(diffuse, 1.0);
}
#endif