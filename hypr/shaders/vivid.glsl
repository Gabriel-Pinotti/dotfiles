#version 300 es
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
out vec4 fragColor;

// Ajuste aqui os valores:
const float SATURATION = 1.8;  // 1.0 = normal, >1 = mais saturado
const float CONTRAST   = 1.08; // 1.0 = normal, >1 = mais contraste
const float BRIGHTNESS = 0.0;  // 0.0 = sem alteração (soma ao resultado)

void main() {
    vec4 pixel = texture(tex, v_texcoord);
    vec3 color = pixel.rgb;

    // Saturação
    vec3 luma_weights = vec3(0.2126, 0.7152, 0.0722);
    float gray = dot(color, luma_weights);
    color = mix(vec3(gray), color, SATURATION);

    // Contraste (pivotado em 0.5)
    color = (color - 0.5) * CONTRAST + 0.5 + BRIGHTNESS;

    fragColor = vec4(clamp(color, 0.0, 1.0), pixel.a);
}
