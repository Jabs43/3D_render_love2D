// Frag Shader
#ifdef PIXEL

extern vec3 light_position; // Sent from CPU
extern vec3 fragNormal;     // Sent from CPU
//extern vec3 fragPos;        // sent from CPU
extern vec2 iResolution;    // sent from CPU

vec4 effect(vec4 color, Image tex, vec2 texture_coords, vec2 screen_coords){
    // 'color' is the current colour set by love.graphics.setColor
    // 'texture' is the current texture (if any)
    // 'texture_coords' are the UV coords for the current pixel
    // 'screen_coords' are teh screen-space coordinates of the current pixel

    vec2 uv = (screen_coords.xy * 2.0 - iResolution.xy) / iResolution.y;

    // Initialization
    vec3 ro = vec3(0, 0, -3);           // Ray origin
    vec3 rd = normalize(vec3(uv, 1));   // Ray dir
    vec3 diffuse = vec3(0);             // Ray colour

    float t = 0.; // Total distance travelled

    for(int i = 0; i < 100; i++) {
        vec3 p = ro + rd * t; // Position along the ray

        float d = length(light_position.xy - uv); // Current distance to the scene

        t += d; // "March" the ray

        if(d < .001) break; // Early stop if close enough 
        if(t > 100.) break; // Early stop if too far
    }

    diffuse = vec3(t * .05); // Colour based on distance
    return color * vec4(diffuse, 1.0);
}
#endif