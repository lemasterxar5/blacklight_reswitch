#version 460
// banjo-dk ubo=0x6 ssbo=0x0 tex=0 texb=0:4:388,1:0:384
#ifndef SPIRV_CROSS_CONSTANT_ID_990
#define SPIRV_CROSS_CONSTANT_ID_990 0u
#endif
const uint g_ult7e3 = SPIRV_CROSS_CONSTANT_ID_990;
#ifndef SPIRV_CROSS_CONSTANT_ID_977
#define SPIRV_CROSS_CONSTANT_ID_977 0u
#endif
const bool g_vivaKill = SPIRV_CROSS_CONSTANT_ID_977 != 0u;
#ifndef SPIRV_CROSS_CONSTANT_ID_950
#define SPIRV_CROSS_CONSTANT_ID_950 0u
#endif
const uint g_sasrtConv0 = SPIRV_CROSS_CONSTANT_ID_950;
const bool g_sasrtConvKnown0 = (g_sasrtConv0 >> 15u) != 0u;
#ifndef SPIRV_CROSS_CONSTANT_ID_951
#define SPIRV_CROSS_CONSTANT_ID_951 0u
#endif
const uint g_sasrtConv1 = SPIRV_CROSS_CONSTANT_ID_951;
const bool g_sasrtConvKnown1 = (g_sasrtConv1 >> 15u) != 0u;
#ifndef SPIRV_CROSS_CONSTANT_ID_926
#define SPIRV_CROSS_CONSTANT_ID_926 0u
#endif
const uint g_sasrtPlainFetch = SPIRV_CROSS_CONSTANT_ID_926;
#ifndef SPIRV_CROSS_CONSTANT_ID_909
#define SPIRV_CROSS_CONSTANT_ID_909 0u
#define DK_EARLY_Z 0
#else
#define DK_EARLY_Z 1
#endif
#if DK_EARLY_Z
layout(early_fragment_tests) in;
#endif
layout(binding = 0) uniform sampler2D dk_tex_b0;
layout(binding = 1) uniform sampler2D dk_tex_b1;
#if defined(GL_EXT_control_flow_attributes)
#extension GL_EXT_control_flow_attributes : require
#define SPIRV_CROSS_FLATTEN [[flatten]]
#define SPIRV_CROSS_BRANCH [[dont_flatten]]
#define SPIRV_CROSS_UNROLL [[unroll]]
#define SPIRV_CROSS_LOOP [[dont_unroll]]
#else
#define SPIRV_CROSS_FLATTEN
#define SPIRV_CROSS_BRANCH
#define SPIRV_CROSS_UNROLL
#define SPIRV_CROSS_LOOP
#endif

#ifndef SPIRV_CROSS_CONSTANT_ID_900
#define SPIRV_CROSS_CONSTANT_ID_900 0u
#endif
const uint g_banjoBlendSkip = SPIRV_CROSS_CONSTANT_ID_900;
#ifndef SPIRV_CROSS_CONSTANT_ID_901
#define SPIRV_CROSS_CONSTANT_ID_901 0u
#endif
const uint g_banjoOutputTrim = SPIRV_CROSS_CONSTANT_ID_901;
#ifndef SPIRV_CROSS_CONSTANT_ID_902
#define SPIRV_CROSS_CONSTANT_ID_902 0u
#endif
const uint g_banjoTrimPoison = SPIRV_CROSS_CONSTANT_ID_902;
#ifndef SPIRV_CROSS_CONSTANT_ID_924
#define SPIRV_CROSS_CONSTANT_ID_924 0u
#endif
const uint g_banjoTargetGamma = SPIRV_CROSS_CONSTANT_ID_924;
#ifndef SPIRV_CROSS_CONSTANT_ID_925
#define SPIRV_CROSS_CONSTANT_ID_925 0u
#endif
const uint g_banjoTargetBias = SPIRV_CROSS_CONSTANT_ID_925;
#ifndef SPIRV_CROSS_CONSTANT_ID_927
#define SPIRV_CROSS_CONSTANT_ID_927 0u
#endif
const uint g_banjoTargetBiasRgb = SPIRV_CROSS_CONSTANT_ID_927;
const bool _92 = (g_banjoBlendSkip == 1u);
const bool _94 = (g_banjoBlendSkip == 2u);
const bool _95 = (g_banjoTargetBiasRgb != 0u);
const bool _96 = (g_banjoTrimPoison != 0u);
vec4 _118;
float _119;
vec4 _120;

layout(binding = 1, std140) uniform type_ConstantBuffer_RenutUboFloat
{
    vec4 v[256];
} g_UboPixel;

layout(binding = 2, std140) uniform type_ConstantBuffer_RenutUboShared
{
    uvec4 v[97];
} g_UboShared;


layout(location = 0) in vec4 in_var_TEXCOORD0;
layout(location = 1) in vec4 in_var_TEXCOORD1;
layout(location = 2) in vec4 in_var_TEXCOORD2;
layout(location = 16) centroid in vec4 in_var_COLOR0;
layout(location = 17) centroid in vec4 in_var_COLOR1;
layout(location = 0) out vec4 out_var_SV_Target0;

#ifndef SPIRV_CROSS_CONSTANT_ID_903
#define SPIRV_CROSS_CONSTANT_ID_903 0u
#endif
const uint g_banjoAlphaFunc = SPIRV_CROSS_CONSTANT_ID_903;
#define DK_ALPHA_FUNC ((g_banjoAlphaFunc != 0u) ? (g_banjoAlphaFunc - 1u) : g_UboShared.v[34u].w)
#ifndef SPIRV_CROSS_CONSTANT_ID_906
#define SPIRV_CROSS_CONSTANT_ID_906 0u
#endif
const uint g_banjoPsZeroIn = SPIRV_CROSS_CONSTANT_ID_906;
#define DK_IN_in_var_TEXCOORD0 (((g_banjoPsZeroIn & 1u) != 0u) ? vec4(0.0) : in_var_TEXCOORD0)
#define DK_IN_in_var_TEXCOORD1 (((g_banjoPsZeroIn & 2u) != 0u) ? vec4(0.0) : in_var_TEXCOORD1)
#define DK_IN_in_var_TEXCOORD2 (((g_banjoPsZeroIn & 4u) != 0u) ? vec4(0.0) : in_var_TEXCOORD2)
#define DK_IN_in_var_COLOR0 (((g_banjoPsZeroIn & 65536u) != 0u) ? vec4(0.0) : in_var_COLOR0)
#define DK_IN_in_var_COLOR1 (((g_banjoPsZeroIn & 131072u) != 0u) ? vec4(0.0) : in_var_COLOR1)
float dk_sel(bool c, float a, float b) { return mix(b, a, c); }
vec2 dk_sel(bool c, vec2 a, vec2 b) { return mix(b, a, bvec2(c)); }
vec3 dk_sel(bool c, vec3 a, vec3 b) { return mix(b, a, bvec3(c)); }
vec4 dk_sel(bool c, vec4 a, vec4 b) { return mix(b, a, bvec4(c)); }
int dk_sel(bool c, int a, int b) { return mix(b, a, c); }
ivec2 dk_sel(bool c, ivec2 a, ivec2 b) { return mix(b, a, bvec2(c)); }
ivec3 dk_sel(bool c, ivec3 a, ivec3 b) { return mix(b, a, bvec3(c)); }
ivec4 dk_sel(bool c, ivec4 a, ivec4 b) { return mix(b, a, bvec4(c)); }
uint dk_sel(bool c, uint a, uint b) { return mix(b, a, c); }
uvec2 dk_sel(bool c, uvec2 a, uvec2 b) { return mix(b, a, bvec2(c)); }
uvec3 dk_sel(bool c, uvec3 a, uvec3 b) { return mix(b, a, bvec3(c)); }
uvec4 dk_sel(bool c, uvec4 a, uvec4 b) { return mix(b, a, bvec4(c)); }
bool dk_sel(bool c, bool a, bool b) { return mix(b, a, c); }
bvec2 dk_sel(bool c, bvec2 a, bvec2 b) { return mix(b, a, bvec2(c)); }
bvec3 dk_sel(bool c, bvec3 a, bvec3 b) { return mix(b, a, bvec3(c)); }
bvec4 dk_sel(bool c, bvec4 a, bvec4 b) { return mix(b, a, bvec4(c)); }
bool dk_alpha_pass(uint f, float a, float r)
{
    // D3D compare functions are a mask: 1 less, 2 equal, 4 greater (0 never, 7 always); with a NaN only
    // not-equal (5) and always (7) pass.
    uint m = mix(mix(mix(5u, 2u, a == r), 4u, a > r), 1u, a < r);
    return mix((f & m) != 0u, (f & 5u) == 5u, m == 5u);
}
#ifndef SPIRV_CROSS_CONSTANT_ID_910
#define SPIRV_CROSS_CONSTANT_ID_910 0u
#endif
const uint g_banjoGpr32 = SPIRV_CROSS_CONSTANT_ID_910;
vec4 dk_clamp7e3(vec4 c)
{
    c = mix(c, vec4(0.0), isnan(c));
    return vec4(clamp(c.xyz, vec3(0.0), vec3(31.875)), clamp(c.w, 0.0, 1.0));
}

// =====================================================================================================================
// ps_1589F7235E8D9A9B, hand-written (prototype-nx, 2026-11-29). run30: the costliest pixel shader, 2.72 ms a frame in
// one blended draw at 1152x640 (the particle batch: smoke, fire, dust). What the game's shader does:
//   - two taps of the particle atlas (b0) at TEXCOORD1.xy and TEXCOORD0.xy, blended by TEXCOORD1.z (frame blending);
//   - the scene depth (b1, .x) at TEXCOORD2.xy made linear, 1 / ((1 - c0.x) - d) clamped to +-shared[83].w, times
//     c0.y; minus the particle's depth (TEXCOORD0.z), times TEXCOORD1.w, saturated and squared: the soft-particle fade;
//   - colour: COLOR0 times the atlas alpha; lerp toward COLOR1.rgb by alpha * COLOR1.w; times the fade;
//     alpha: the fade times atlas alpha times COLOR0.a; then the alpha test and Renut's render-target tail.
// The fetch conversions (Xenos formats Renut's textures do not have: 24-bit float depth, signed) are the same code as
// the translation's, written once. Same math, same order, so the same pixels.
// Faster: the fade (one fetch) is worked out first. With Renut's blend skip (a pixel whose blended result is the
// destination, alpha <= 0 or all <= 0 per g_banjoBlendSkip) a zero fade is such a pixel whatever the atlas holds, so it
// is discarded before the two atlas fetches. The translated shader computes everything and discards it at the end.
// =====================================================================================================================
float hs_conv1(float v, bool f24, bool snorm)
{
    float c = clamp(v, 0.0, 1.0);
    bool a = c >= 0.3764705955982208251953125;
    bool b = c >= 0.752941191196441650390625;
    bool d = c >= 0.2509804069995880126953125;
    float s = dk_sel(a, (dk_sel(b, 0.0078125, 0.00390625)), (dk_sel(d, 0.001953125, 0.0009765625)));
    float m = ((c * 261120.0) * s) + (dk_sel(a, (dk_sel(b, (-1024.0), (-256.0))), (dk_sel(d, (-64.0), 0.0))));
    return dk_sel(f24, ((m + trunc(m * s)) * 0.000977517105638980865478515625), (dk_sel(snorm, ((v * 2.0) - 1.0), v)));
}
// word: the fetch constant's sampler word (shared[24]); e: the exponent bias; plain: Renut's plain-fetch bit.
vec4 hs_conv4(vec4 t, uint word, int e, bool plain)
{
    uint hi = (word >> 16u) & 15u;
    uint lo = (word >> 13u) & 7u;
    bool use = ((((hi | lo) == 0u) ? (e != 0) : true)) && !plain;
    SPIRV_CROSS_BRANCH
    if (use)
    {
        return vec4(hs_conv1(t.x, (hi & 1u) != 0u, (lo & 1u) != 0u), hs_conv1(t.y, (hi & 2u) != 0u, (lo & 2u) != 0u),
                    hs_conv1(t.z, (hi & 4u) != 0u, (lo & 4u) != 0u), hs_conv1(t.w, (hi & 8u) != 0u, false))
               * exp2(float(e));
    }
    return t;
}
float hs_conv1x(vec4 t, uint word, int e, bool plain)
{
    uint hi = (word >> 16u) & 15u;
    uint lo = (word >> 13u) & 7u;
    bool use = ((((hi | lo) == 0u) ? (e != 0) : true)) && !plain;
    SPIRV_CROSS_BRANCH
    if (use)
    {
        return hs_conv1(t.x, (hi & 1u) != 0u, (lo & 1u) != 0u) * exp2(float(e));
    }
    return t.x;
}
bool hs_alpha_ok(float a)
{
    float r = uintBitsToFloat(g_UboShared.v[34u].z);
    return (g_banjoAlphaFunc != 0u) ? (dk_sel((DK_ALPHA_FUNC == 0u), false, (dk_sel((DK_ALPHA_FUNC == 1u), (a < r), (dk_sel((DK_ALPHA_FUNC == 2u), (a == r), (dk_sel((DK_ALPHA_FUNC == 3u), (a <= r), (dk_sel((DK_ALPHA_FUNC == 4u), (a > r), (dk_sel((DK_ALPHA_FUNC == 5u), (a != r), (dk_sel((DK_ALPHA_FUNC == 6u), (a >= r), true)))))))))))))) : dk_alpha_pass(g_UboShared.v[34u].w, a, r);
}

void main()
{
    vec4 tc0 = DK_IN_in_var_TEXCOORD0;
    vec4 tc1 = DK_IN_in_var_TEXCOORD1;
    // Soft-particle fade from the scene depth.
    int e0 = g_sasrtConvKnown0 ? (int(g_sasrtConv0 << 19u) >> 26) : (int(g_UboShared.v[0u].x << 6u) >> 26);
    float depth = hs_conv1x(texture(dk_tex_b1, DK_IN_in_var_TEXCOORD2.xy), g_UboShared.v[24u].x, e0,
                            ((g_sasrtPlainFetch >> 0u) & 1u) != 0u);
    float lim = uintBitsToFloat(g_UboShared.v[83u].w);
    float fade = clamp(((clamp(1.0 / ((1.0 - g_UboPixel.v[0u].x) - depth), -lim, lim) * g_UboPixel.v[0u].y) - tc0.z) * tc1.w,
                       0.0, 1.0);
    float fade2 = fade * fade;
    if ((_92 || _94) && fade2 == 0.0)
    {
        discard;
    }
    // The particle atlas, two frames blended.
    int e1 = g_sasrtConvKnown1 ? (int(g_sasrtConv1 << 19u) >> 26) : (int(g_UboShared.v[0u].y << 6u) >> 26);
    bool plain1 = ((g_sasrtPlainFetch >> 1u) & 1u) != 0u;
    vec4 a = hs_conv4(texture(dk_tex_b0, tc1.xy), g_UboShared.v[24u].y, e1, plain1);
    vec4 b = hs_conv4(texture(dk_tex_b0, tc0.xy), g_UboShared.v[24u].y, e1, plain1);
    vec4 atlas = ((a.wxyz - b.wxyz) * tc1.zzzz) + b.wxyz;   // .x alpha, .yzw rgb
    vec4 c0 = atlas.xxxx * DK_IN_in_var_COLOR0;
    float alpha = fade2 * c0.w;
    if (!hs_alpha_ok(alpha))
    {
        discard;
    }
    vec4 c1 = DK_IN_in_var_COLOR1;
    float k = c0.w * c1.w;
    vec3 rgb = c0.xyz * atlas.yzw;
    vec4 col = vec4(fade2 * ((vec3(k) * (c1.xyz - rgb)) + rgb), alpha);
    bool skip = _92 ? (alpha <= 0.0 && !any(isnan(col.xyz))) : false;
    if (!skip && _94)
    {
        skip = all(lessThanEqual(col, vec4(0.0)));
    }
    if (skip)
    {
        discard;
    }
    // Renut's render-target tail (exponent bias, 7e3 gamma, output trim), as every translated shader has it.
    uint tb = g_banjoTargetBias & 63u;
    bool biased = tb != 0u;
    float scale = biased ? pow(2.0, float(int(tb << 26u) >> 26)) : 1.0;
    if (biased && _95)
    {
        col.xyz *= scale;
    }
    if ((g_banjoTargetGamma & 1u) != 0u)
    {
        vec3 g = clamp(col.xyz, vec3(0.0), vec3(1.0)) * 1024.0;
        col.xyz = mix(mix(mix(g, (g + vec3(64.0)) * vec3(0.5), greaterThanEqual(g, vec3(64.0))), (g + vec3(256.0)) * vec3(0.25), greaterThanEqual(g, vec3(128.0))), (g + vec3(1024.0)) * vec3(0.125), greaterThanEqual(g, vec3(512.0))) * vec3(0.0039215688593685626983642578125);
    }
    if (biased)
    {
        col.w = clamp(col.w * scale, 0.0, 1.0);
    }
    out_var_SV_Target0 = mix(col, vec4(dk_sel(_96, 60000.0, 0.0)), bvec4((g_banjoOutputTrim & 1u) != 0u, (g_banjoOutputTrim & 2u) != 0u, (g_banjoOutputTrim & 4u) != 0u, (g_banjoOutputTrim & 8u) != 0u));
    if (((g_ult7e3 >> 0u) & 1u) != 0u) { out_var_SV_Target0 = dk_clamp7e3(out_var_SV_Target0); }
}
