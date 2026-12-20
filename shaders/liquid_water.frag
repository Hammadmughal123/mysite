#version 460 core
#include <flutter/runtime_effect.glsl>

uniform vec2 uSize;
uniform float uTime;
uniform vec2 uMouse;
uniform float uScroll;
uniform float uScrollVel;
// 8 expanding concentric water ripple rings: xy = norm pos, z = age (sec), w = strength
uniform vec4 uRipple0;
uniform vec4 uRipple1;
uniform vec4 uRipple2;
uniform vec4 uRipple3;
uniform vec4 uRipple4;
uniform vec4 uRipple5;
uniform vec4 uRipple6;
uniform vec4 uRipple7;
uniform vec2 uTexSize;
uniform sampler2D uBgTex;

out vec4 fragColor;

// Restrained, silk-smooth concentric water ripple packet
void evalRipple(vec2 p, float aspect, vec4 r, inout float h, inout vec2 grad) {
  if (r.w <= 0.004 || r.z <= 0.0) return;
  vec2 center = (r.xy - 0.5) * vec2(aspect, 1.0);
  vec2 d = p - center;
  float dist = length(d);

  float waveSpeed = 0.41;
  float radius = r.z * waveSpeed;
  float delta = dist - radius;
  float envelope = exp(-delta * delta * 36.0) * exp(-r.z * 1.28) * r.w;
  if (envelope < 0.001) return;

  float freq = 35.0;
  float phase = delta * freq;
  float wave = (sin(phase) + 0.22 * sin(phase * 1.8 - 0.6)) * envelope;
  float dWave = (cos(phase) * freq + 0.22 * cos(phase * 1.8 - 0.6) * freq * 1.8
                 - 2.0 * delta * 36.0 * (sin(phase) + 0.22 * sin(phase * 1.8 - 0.6))) * envelope;

  vec2 dir = d / max(dist, 0.0005);
  h += wave * 0.048;
  grad += dir * dWave * 0.0060;
}

// Calm, executive-grade dark ocean surface swell
float ambientWave(vec2 p, float t, float scrollVel) {
  float h = 0.0;
  h += sin(p.x * 4.0 + t * 0.85 + sin(p.y * 2.2 - t * 0.50)) * 0.22;
  h += sin(p.y * 4.8 - t * 0.95 + p.x * 1.6) * 0.18;
  h += cos((p.x * 2.8 - p.y * 3.6) + t * 1.05) * 0.12;
  float sv = clamp(scrollVel, -1.0, 1.0);
  h += sin(p.y * 12.5 - t * 4.0 * sign(sv + 0.0001) + p.x * 2.2) * abs(sv) * 0.26;
  return h;
}

vec2 coverUV(vec2 uv, vec2 viewSize, vec2 texSize) {
  float viewAspect = viewSize.x / max(viewSize.y, 1.0);
  float texAspect = texSize.x / max(texSize.y, 1.0);
  vec2 scale = vec2(1.0);
  if (viewAspect > texAspect) {
    scale.y = texAspect / viewAspect;
  } else {
    scale.x = viewAspect / texAspect;
  }
  return (uv - 0.5) * scale + 0.5;
}

void main() {
  vec2 fragCoord = FlutterFragCoord().xy;
  vec2 uv = fragCoord / max(uSize, vec2(1.0));
  float aspect = uSize.x / max(uSize.y, 1.0);

  vec2 p = (uv - 0.5) * vec2(aspect, 1.0);
  float t = uTime * 0.56;
  float sv = clamp(uScrollVel, -1.2, 1.2);
  float speed = abs(sv);

  // 1. Accumulate all 8 live concentric water ripples
  float rippleH = 0.0;
  vec2 rippleGrad = vec2(0.0);
  evalRipple(p, aspect, uRipple0, rippleH, rippleGrad);
  evalRipple(p, aspect, uRipple1, rippleH, rippleGrad);
  evalRipple(p, aspect, uRipple2, rippleH, rippleGrad);
  evalRipple(p, aspect, uRipple3, rippleH, rippleGrad);
  evalRipple(p, aspect, uRipple4, rippleH, rippleGrad);
  evalRipple(p, aspect, uRipple5, rippleH, rippleGrad);
  evalRipple(p, aspect, uRipple6, rippleH, rippleGrad);
  evalRipple(p, aspect, uRipple7, rippleH, rippleGrad);

  // 2. Calm water surface normal
  vec2 ambCoord = p + vec2(0.0, uScroll * 1.25);
  float eps = 0.018;
  float aC = ambientWave(ambCoord, t, sv);
  float aX = ambientWave(ambCoord + vec2(eps, 0.0), t, sv);
  float aY = ambientWave(ambCoord + vec2(0.0, eps), t, sv);
  vec2 ambGrad = vec2(aX - aC, aY - aC) / eps;

  vec2 totalGrad = ambGrad * 0.018 + rippleGrad * 1.02;
  vec3 normal = normalize(vec3(-totalGrad.x * 2.05, -totalGrad.y * 2.05, 1.0));

  // 3. Balanced, silky refraction of dark ocean seabed
  vec2 baseUV = coverUV(uv, uSize, max(uTexSize, vec2(1.0)));
  vec2 parallaxUV = (baseUV - 0.5) * 0.89 + 0.5;
  parallaxUV.y += (uScroll - 0.5) * 0.062;
  parallaxUV += vec2(sin(t * 0.18) * 0.0032, cos(t * 0.15) * 0.0032);

  vec2 refractOffset = totalGrad * 0.082;
  float rippleEnergy = clamp(length(rippleGrad) * 2.3, 0.0, 1.0);
  float chroma = 0.0012 + rippleEnergy * 0.0038 + speed * 0.0018;

  vec2 uvR = clamp(parallaxUV + refractOffset + vec2(chroma, -chroma * 0.4), 0.002, 0.998);
  vec2 uvG = clamp(parallaxUV + refractOffset, 0.002, 0.998);
  vec2 uvB = clamp(parallaxUV + refractOffset - vec2(chroma, chroma * 0.4), 0.002, 0.998);

  vec3 seabedCol = vec3(
    texture(uBgTex, uvR).r,
    texture(uBgTex, uvG).g,
    texture(uBgTex, uvB).b
  );

  // 4. Clean, senior-grade midnight navy ocean grading (never competes with foreground UI)
  float depth = clamp(uv.y * 0.65 + uScroll * 0.45, 0.0, 1.0);
  vec3 nightOceanTint = mix(vec3(0.010, 0.036, 0.076), vec3(0.004, 0.012, 0.030), depth);
  vec3 col = mix(seabedCol * vec3(0.28, 0.40, 0.54), nightOceanTint, 0.52);

  // 5. Balanced moonlit specular highlight on ripples
  vec3 lightDir1 = normalize(vec3(0.28, -0.52, 0.80));
  vec3 lightDir2 = normalize(vec3(-0.36, 0.34, 0.87));
  vec3 viewDir = vec3(0.0, 0.0, 1.0);

  vec3 halfVec1 = normalize(lightDir1 + viewDir);
  vec3 halfVec2 = normalize(lightDir2 + viewDir);
  float spec1 = pow(max(dot(normal, halfVec1), 0.0), 42.0);
  float spec2 = pow(max(dot(normal, halfVec2), 0.0), 24.0);
  float fresnel = pow(1.0 - max(dot(normal, viewDir), 0.0), 3.2);
  float diff = clamp(dot(normal, lightDir1) - 0.77, -0.17, 0.22);

  float moonPath = exp(-pow(p.x * 1.42, 2.0)) * smoothstep(1.0, 0.0, uv.y) * 0.13;
  col += vec3(0.07, 0.25, 0.42) * moonPath;

  col += vec3(0.05, 0.16, 0.28) * diff * 0.45;
  col += vec3(0.52, 0.86, 1.0) * spec1 * (0.40 + rippleEnergy * 0.56);
  col += vec3(0.16, 0.58, 0.86) * spec2 * (0.15 + rippleEnergy * 0.22);
  col += vec3(0.14, 0.56, 0.82) * fresnel * (0.34 + rippleEnergy * 0.48 + speed * 0.22);

  // Clean dark-ocean vignette for razor-sharp typography contrast
  float vig = smoothstep(1.52, 0.26, length((uv - 0.5) * vec2(1.06, 1.0)));
  col *= mix(0.52, 1.0, vig);

  fragColor = vec4(clamp(col, 0.0, 1.0), 1.0);
}
