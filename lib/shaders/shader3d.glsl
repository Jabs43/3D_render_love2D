// Vert Shader
#ifdef VERTEX 
uniform mat4 projectionMatrix; // 
uniform mat4 viewMatrix;


#endif


// Frag Shader
#ifdef PIXEL
#define NUM_LIGHTS 32

struct Light {
    vec3 position;
    vec3 diffuse;
    float power;
};

extern Light lights[NUM_LIGHTS];
extern int num_lights;

extern vec3 fragNormal;
extern vec3 fragPos;


vec4 effect(vec4 color, Image tex, vec2 texture_coords, vec2 screen_coords){
    // 'color' is the current color set by love.graphics.setColor
    // 'texture' is the current texture (if any)
    // 'texture_coords' are the UV coords for the current pixel
    // 'screen_coords' are teh screen-space coordinates of the current pixel

    vec3 diffuse = vec3(0);
    float trans;

    for(int i = 0; i < num_lights; i++){
        Light light = lights[i];
        vec3 lightDir = normalize(light.position - fragPos);

        // Lambertian diffuse 
        float diff = max(dot(fragNormal, lightDir), 0.0);

        float dist = length(light.position - fragPos);
        diffuse += light.diffuse * diff * light.power;
        trans = diff;
    }

    diffuse = clamp(diffuse, 0.0, 1.0);
    return color * vec4(diffuse, 1.0);
}
#endif