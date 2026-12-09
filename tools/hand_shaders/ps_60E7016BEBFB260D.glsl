#version 460
// =====================================================================================================================
// ps_60E7016BEBFB260D, hand-written shadow footprint (prototype-nx, 2026-11-29). run30: 2.05 ms a frame, 40.8 draws (the world's lit surfaces).
// =====================================================================================================================
// banjo-dk ubo=0xe ssbo=0x0 tex=0 texb=0:8:392,1:280:408,2:0:384,3:0:384:2,4:4:388,5:20:404,6:16:400,7:12:396,8:0:65535 txq=0x100
#ifndef SPIRV_CROSS_CONSTANT_ID_990
#define SPIRV_CROSS_CONSTANT_ID_990 0u
#endif
const uint g_ult7e3 = SPIRV_CROSS_CONSTANT_ID_990;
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
#ifndef SPIRV_CROSS_CONSTANT_ID_952
#define SPIRV_CROSS_CONSTANT_ID_952 0u
#endif
const uint g_sasrtConv2 = SPIRV_CROSS_CONSTANT_ID_952;
const bool g_sasrtConvKnown2 = (g_sasrtConv2 >> 15u) != 0u;
#ifndef SPIRV_CROSS_CONSTANT_ID_953
#define SPIRV_CROSS_CONSTANT_ID_953 0u
#endif
const uint g_sasrtConv3 = SPIRV_CROSS_CONSTANT_ID_953;
const bool g_sasrtConvKnown3 = (g_sasrtConv3 >> 15u) != 0u;
#ifndef SPIRV_CROSS_CONSTANT_ID_954
#define SPIRV_CROSS_CONSTANT_ID_954 0u
#endif
const uint g_sasrtConv4 = SPIRV_CROSS_CONSTANT_ID_954;
const bool g_sasrtConvKnown4 = (g_sasrtConv4 >> 15u) != 0u;
#ifndef SPIRV_CROSS_CONSTANT_ID_955
#define SPIRV_CROSS_CONSTANT_ID_955 0u
#endif
const uint g_sasrtConv5 = SPIRV_CROSS_CONSTANT_ID_955;
const bool g_sasrtConvKnown5 = (g_sasrtConv5 >> 15u) != 0u;
#ifndef SPIRV_CROSS_CONSTANT_ID_972
#define SPIRV_CROSS_CONSTANT_ID_972 0u
#endif
const uint g_sasrtExp972 = SPIRV_CROSS_CONSTANT_ID_972;
#ifndef SPIRV_CROSS_CONSTANT_ID_975
#define SPIRV_CROSS_CONSTANT_ID_975 1u
#endif
const bool g_vivaRound = SPIRV_CROSS_CONSTANT_ID_975 != 0u;
#ifndef SPIRV_CROSS_CONSTANT_ID_926
#define SPIRV_CROSS_CONSTANT_ID_926 0u
#endif
const uint g_sasrtPlainFetch = SPIRV_CROSS_CONSTANT_ID_926;
const bool g_sasrtOneX = (g_sasrtPlainFetch >> 31u) != 0u;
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
layout(binding = 1) uniform samplerCube dk_tex_b1;
layout(binding = 2) uniform sampler2D dk_tex_b2;
layout(binding = 3) uniform sampler2D dk_tex_b3;
layout(binding = 4) uniform sampler2D dk_tex_b4;
layout(binding = 5) uniform sampler2D dk_tex_b5;
layout(binding = 6) uniform sampler2D dk_tex_b6;
layout(binding = 7) uniform sampler2D dk_tex_b7;
layout(binding = 8) uniform sampler2D dk_tex_b8;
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
const bool _153 = (g_banjoBlendSkip == 1u);
const bool _154 = (g_banjoBlendSkip == 2u);
const bool _155 = (g_banjoTargetBiasRgb != 0u);
const bool _156 = (g_banjoTrimPoison != 0u);
vec4 _184;
float _185;

layout(binding = 1, std140) uniform type_ConstantBuffer_RenutUboFloat
{
    vec4 v[256];
} g_UboPixel;

layout(binding = 2, std140) uniform type_ConstantBuffer_RenutUboShared
{
    uvec4 v[97];
} g_UboShared;


layout(location = 1) in vec4 in_var_TEXCOORD1;
layout(location = 2) in vec4 in_var_TEXCOORD2;
layout(location = 3) in vec4 in_var_TEXCOORD3;
layout(location = 4) in vec4 in_var_TEXCOORD4;
layout(location = 5) in vec4 in_var_TEXCOORD5;
layout(location = 6) in vec4 in_var_TEXCOORD6;
layout(location = 7) in vec4 in_var_TEXCOORD7;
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
#define DK_IN_in_var_TEXCOORD1 (((g_banjoPsZeroIn & 2u) != 0u) ? vec4(0.0) : in_var_TEXCOORD1)
#define DK_IN_in_var_TEXCOORD2 (((g_banjoPsZeroIn & 4u) != 0u) ? vec4(0.0) : in_var_TEXCOORD2)
#define DK_IN_in_var_TEXCOORD3 (((g_banjoPsZeroIn & 8u) != 0u) ? vec4(0.0) : in_var_TEXCOORD3)
#define DK_IN_in_var_TEXCOORD4 (((g_banjoPsZeroIn & 16u) != 0u) ? vec4(0.0) : in_var_TEXCOORD4)
#define DK_IN_in_var_TEXCOORD5 (((g_banjoPsZeroIn & 32u) != 0u) ? vec4(0.0) : in_var_TEXCOORD5)
#define DK_IN_in_var_TEXCOORD6 (((g_banjoPsZeroIn & 64u) != 0u) ? vec4(0.0) : in_var_TEXCOORD6)
#define DK_IN_in_var_TEXCOORD7 (((g_banjoPsZeroIn & 128u) != 0u) ? vec4(0.0) : in_var_TEXCOORD7)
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
#ifndef SPIRV_CROSS_CONSTANT_ID_908
#define SPIRV_CROSS_CONSTANT_ID_908 1u
#endif
const uint g_banjoTxq = SPIRV_CROSS_CONSTANT_ID_908;
layout(binding = 3, std140) uniform type_DkTexSize
{
    uvec4 v[64];
} g_UboTexSize;
bool g_dkTxqBad = false;
ivec2 dk_txq_check(ivec2 c, ivec2 q) { g_dkTxqBad = g_dkTxqBad || any(notEqual(c, q)); return q; }
ivec3 dk_txq_check(ivec3 c, ivec3 q) { g_dkTxqBad = g_dkTxqBad || any(notEqual(c, q)); return q; }
#ifndef SPIRV_CROSS_CONSTANT_ID_914
#define SPIRV_CROSS_CONSTANT_ID_914 0u
#endif
const uint g_banjoVsKillAnd = SPIRV_CROSS_CONSTANT_ID_914;
 layout(location = 30) in float dk_kill_v;
vec4 dk_clamp7e3(vec4 c)
{
    c = mix(c, vec4(0.0), isnan(c));
    return vec4(clamp(c.xyz, vec3(0.0), vec3(31.875)), clamp(c.w, 0.0, 1.0));
}

// prototype-nx (2026-11-29): the translation's fetch conversion for one channel (24-bit float depth, signed), written once.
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

void main()
{
    if (g_banjoVsKillAnd != 0u)
    {
        if (dk_kill_v >= 0.9999)
        {
            discard;
        }
    }
    vec4 _193 = DK_IN_in_var_TEXCOORD7;
    vec4 _199 = vec4(-0.5, 2.0, 1.5, g_UboPixel.v[252u].w);
    vec4 _217 = texture(dk_tex_b0, vec2(DK_IN_in_var_TEXCOORD6.w, DK_IN_in_var_TEXCOORD5.w).yx);
    uint _218 = g_UboShared.v[24u].z >> 16u;
    uint _219 = _218 & 15u;
    uint _220 = g_UboShared.v[24u].z >> 13u;
    uint _221 = _220 & 7u;
    int _224 = g_sasrtConvKnown2 ? (int(g_sasrtConv2 << 19u) >> 26) : (int(g_UboShared.v[0u].z << 6u) >> 26);
    bool _230;
    if ((_219 | _221) == 0u)
    {
        _230 = _224 != 0;
    }
    else
    {
        _230 = true;
    }
    _230 = _230 && ((g_sasrtPlainFetch >> 2u) & 1u) == 0u;
    vec4 _291;
    SPIRV_CROSS_BRANCH
    if (_230)
    {
        float _233 = _217.x;
        float _236 = clamp(_233, 0.0, 1.0);
        bool _237 = _236 >= 0.3764705955982208251953125;
        bool _238 = _236 >= 0.752941191196441650390625;
        bool _240 = _236 >= 0.2509804069995880126953125;
        float _242 = dk_sel(_237, (dk_sel(_238, 0.0078125, 0.00390625)), (dk_sel(_240, 0.001953125, 0.0009765625)));
        float _248 = ((_236 * 261120.0) * _242) + (dk_sel(_237, (dk_sel(_238, (-1024.0), (-256.0))), (dk_sel(_240, (-64.0), 0.0))));
        float _259 = _217.w;
        float _263 = clamp(_259, 0.0, 1.0);
        bool _264 = _263 >= 0.3764705955982208251953125;
        bool _265 = _263 >= 0.752941191196441650390625;
        bool _267 = _263 >= 0.2509804069995880126953125;
        float _269 = dk_sel(_264, (dk_sel(_265, 0.0078125, 0.00390625)), (dk_sel(_267, 0.001953125, 0.0009765625)));
        float _275 = ((_263 * 261120.0) * _269) + (dk_sel(_264, (dk_sel(_265, (-1024.0), (-256.0))), (dk_sel(_267, (-64.0), 0.0))));
        _291 = vec4(dk_sel(((_218 & 1u) != 0u), ((_248 + trunc(_248 * _242)) * 0.000977517105638980865478515625), (dk_sel(((_220 & 1u) != 0u), ((_233 * 2.0) - 1.0), _233))), _185, _185, dk_sel((((_219 >> 3u) & 1u) != 0u), ((_275 + trunc(_275 * _269)) * 0.000977517105638980865478515625), (dk_sel((((_221 >> 3u) & 1u) != 0u), ((_259 * 2.0) - 1.0), _259)))) * exp2(float(_224));
    }
    else
    {
        _291 = _217;
    }
    vec4 _292 = vec4(_291.x, _291.w, 0.0, vec4(0.0).w);
    vec4 _314;
    _314.x = g_UboPixel.v[29u].x * g_UboPixel.v[16u].x;
    float _319 = uintBitsToFloat(g_UboShared.v[83u].w);
    float _320 = -_319;
    vec4 _322;
    _322.x = clamp(inversesqrt(abs(dot(DK_IN_in_var_TEXCOORD5.zxy, DK_IN_in_var_TEXCOORD5.zxy))), _320, _319);
    vec4 _339 = (DK_IN_in_var_TEXCOORD1.xxxx * g_UboPixel.v[11u].zyxw) + ((DK_IN_in_var_TEXCOORD1.yyyy * g_UboPixel.v[12u].yxzw) + ((DK_IN_in_var_TEXCOORD1.zzzz * g_UboPixel.v[13u].yxwz) + (DK_IN_in_var_TEXCOORD1.wwww * g_UboPixel.v[14u].yxzw).xywz).xywz).zxyw;
    vec4 _362 = vec4(greaterThan(g_UboPixel.v[3u].wzyx, max(abs(g_UboPixel.v[1u].wzyx - _339.zzzz), abs(g_UboPixel.v[2u].wzyx - _339.yyyy) * g_UboPixel.v[10u].xxxx)));
    vec3 _395 = mix(mix(mix(mix(g_UboPixel.v[4u].yxz, g_UboPixel.v[5u].yxz, greaterThan(_362.www, vec3(0.0))).xyz, g_UboPixel.v[6u].yxz, greaterThan(_362.zzz, vec3(0.0))).xyz, g_UboPixel.v[7u].yxz, greaterThan(_362.yyy, vec3(0.0))).xyz, g_UboPixel.v[8u].yxz, greaterThan(_362.xxx, vec3(0.0)));
    vec4 _396 = vec4(_314.x, _395.x, _395.y, _395.z);
    vec2 _399 = _339.yz + _395.xy;
    vec2 _405 = _399.xy * _395.zz;
    float _409 = clamp(1.0 / _339.w, _320, _319);
    _292.z = _409;
    vec3 _413 = vec4(_396.x, _405.x, _405.y, _396.w).xyz * _292.yzz;
    vec4 _414 = vec4(_399.x, _413.x, _413.y, _413.z);
    vec4 _425 = textureLod(dk_tex_b1, (_322.xxx * DK_IN_in_var_TEXCOORD5.xyz).xyz, g_UboPixel.v[31u].x);
    uint _426 = g_UboShared.v[25u].z >> 16u;
    uint _427 = _426 & 15u;
    uint _428 = g_UboShared.v[25u].z >> 13u;
    uint _429 = _428 & 7u;
    int _432 = ((g_sasrtExp972 >> 7u) != 0u) ? (int(g_sasrtExp972 << 26u) >> 26) : (int(g_UboShared.v[17u].z << 6u) >> 26);
    bool _438;
    if ((_427 | _429) == 0u)
    {
        _438 = _432 != 0;
    }
    else
    {
        _438 = true;
    }
    _438 = _438 && ((g_sasrtPlainFetch >> 6u) & 1u) == 0u;
    vec4 _527;
    SPIRV_CROSS_BRANCH
    if (_438)
    {
        float _441 = _425.x;
        float _444 = clamp(_441, 0.0, 1.0);
        bool _445 = _444 >= 0.3764705955982208251953125;
        bool _446 = _444 >= 0.752941191196441650390625;
        bool _448 = _444 >= 0.2509804069995880126953125;
        float _450 = dk_sel(_445, (dk_sel(_446, 0.0078125, 0.00390625)), (dk_sel(_448, 0.001953125, 0.0009765625)));
        float _456 = ((_444 * 261120.0) * _450) + (dk_sel(_445, (dk_sel(_446, (-1024.0), (-256.0))), (dk_sel(_448, (-64.0), 0.0))));
        float _467 = _425.y;
        float _471 = clamp(_467, 0.0, 1.0);
        bool _472 = _471 >= 0.3764705955982208251953125;
        bool _473 = _471 >= 0.752941191196441650390625;
        bool _475 = _471 >= 0.2509804069995880126953125;
        float _477 = dk_sel(_472, (dk_sel(_473, 0.0078125, 0.00390625)), (dk_sel(_475, 0.001953125, 0.0009765625)));
        float _483 = ((_471 * 261120.0) * _477) + (dk_sel(_472, (dk_sel(_473, (-1024.0), (-256.0))), (dk_sel(_475, (-64.0), 0.0))));
        float _495 = _425.z;
        float _499 = clamp(_495, 0.0, 1.0);
        bool _500 = _499 >= 0.3764705955982208251953125;
        bool _501 = _499 >= 0.752941191196441650390625;
        bool _503 = _499 >= 0.2509804069995880126953125;
        float _505 = dk_sel(_500, (dk_sel(_501, 0.0078125, 0.00390625)), (dk_sel(_503, 0.001953125, 0.0009765625)));
        float _511 = ((_499 * 261120.0) * _505) + (dk_sel(_500, (dk_sel(_501, (-1024.0), (-256.0))), (dk_sel(_503, (-64.0), 0.0))));
        _527 = vec4(dk_sel(((_426 & 1u) != 0u), ((_456 + trunc(_456 * _450)) * 0.000977517105638980865478515625), (dk_sel(((_428 & 1u) != 0u), ((_441 * 2.0) - 1.0), _441))), dk_sel((((_427 >> 1u) & 1u) != 0u), ((_483 + trunc(_483 * _477)) * 0.000977517105638980865478515625), (dk_sel((((_429 >> 1u) & 1u) != 0u), ((_467 * 2.0) - 1.0), _467))), dk_sel((((_427 >> 2u) & 1u) != 0u), ((_511 + trunc(_511 * _505)) * 0.000977517105638980865478515625), (dk_sel((((_429 >> 2u) & 1u) != 0u), ((_495 * 2.0) - 1.0), _495))), _185) * exp2(float(_432));
    }
    else
    {
        _527 = _425;
    }
    vec4 _528 = vec4(_339.x, _527.x, _527.y, _527.z);
    vec2 _533 = _413.zy;
    uint _534 = g_UboShared.v[0u].x & 67108863u;
    uint _543 = g_sasrtOneX ? 0u : ((g_UboShared.v[0u].x >> 26u) & 7u);
    vec2 _558 = vec2(dk_sel((_543 == 1u), 0.666666686534881591796875, (dk_sel((_543 == 2u), 1.5, (dk_sel((_543 == 3u), 2.0, (dk_sel((_543 == 4u), (float(g_UboShared.v[84u].w & 65535u) / 720.0), (dk_sel((_543 == 5u), 4.0, (dk_sel((_543 == 6u), (float(g_UboShared.v[84u].w >> 16u) / 720.0), (dk_sel((_543 == 7u), 1.33333337306976318359375, 1.0))))))))))))));
    // ---- hand-written (prototype-nx 2026-11-29, tools/hand_shadow_taps.py): the soft-shadow footprint, 12 taps at the texel
    // size worked out once, issued together, then converted under one uniform branch per group (same values as the translation).
    vec2 hs_ts = vec2(uvec2(roundEven(vec2(uvec2(((g_banjoTxq == 1u) ? ivec2(g_UboTexSize.v[8u].xy) : ((g_banjoTxq == 2u) ? dk_txq_check(ivec2(g_UboTexSize.v[8u].xy), textureSize(dk_tex_b8, 0)) : textureSize(dk_tex_b8, 0))))) / _558)));
    vec4 _566 = texture(dk_tex_b2, _533 + (vec2(-1.5, -0.5) / hs_ts));
    vec4 _626 = texture(dk_tex_b2, _533 + (vec2(-1.5, 0.5) / hs_ts));
    vec4 _677 = texture(dk_tex_b2, _533 + (vec2(1.5, 0.5) / hs_ts));
    vec4 _729 = texture(dk_tex_b2, _533 + (vec2(1.5, -0.5) / hs_ts));
    vec4 _783 = texture(dk_tex_b3, _533 + (vec2(-0.5, 0.5) / hs_ts));
    vec4 _840 = texture(dk_tex_b3, _533 + (vec2(0.5) / hs_ts));
    vec4 _891 = texture(dk_tex_b2, _533 + (vec2(-0.5, 1.5) / hs_ts));
    vec4 _942 = texture(dk_tex_b2, _533 + (vec2(0.5, 1.5) / hs_ts));
    vec4 _994 = texture(dk_tex_b3, _533 + (vec2(-0.5) / hs_ts));
    vec4 _1045 = texture(dk_tex_b3, _533 + (vec2(0.5, -0.5) / hs_ts));
    vec4 _1096 = texture(dk_tex_b2, _533 + (vec2(-0.5, -1.5) / hs_ts));
    vec4 _1147 = texture(dk_tex_b2, _533 + (vec2(0.5, -1.5) / hs_ts));
    uint _567 = g_UboShared.v[24u].x >> 16u;
    uint _569 = g_UboShared.v[24u].x >> 13u;
    int _573 = g_sasrtConvKnown0 ? (int(g_sasrtConv0 << 19u) >> 26) : (int(g_UboShared.v[0u].x << 6u) >> 26);
    bool _575 = ((_567 & 15u) | (_569 & 7u)) == 0u;
    uint _784 = g_UboShared.v[24u].x >> 16u;
    uint _786 = g_UboShared.v[24u].x >> 13u;
    bool _789 = ((_784 & 15u) | (_786 & 7u)) == 0u;
    vec4 _612 = _566;
    vec4 _663 = _626;
    vec4 _714 = _677;
    vec4 _766 = _729;
    vec4 _826 = _783;
    vec4 _877 = _840;
    vec4 _928 = _891;
    vec4 _979 = _942;
    vec4 _1031 = _994;
    vec4 _1082 = _1045;
    vec4 _1133 = _1096;
    vec4 _1184 = _1147;
    SPIRV_CROSS_BRANCH
    if (((_575) ? (_573 != 0) : true) && ((g_sasrtPlainFetch >> 0u) & 1u) == 0u)
    {
        _612.x = hs_conv1(_566.x, ((_567 & 1u) != 0u), ((_569 & 1u) != 0u)) * exp2(float(_573));
        _663.x = hs_conv1(_626.x, ((_567 & 1u) != 0u), ((_569 & 1u) != 0u)) * exp2(float(_573));
        _714.x = hs_conv1(_677.x, ((_567 & 1u) != 0u), ((_569 & 1u) != 0u)) * exp2(float(_573));
        _766.x = hs_conv1(_729.x, ((_567 & 1u) != 0u), ((_569 & 1u) != 0u)) * exp2(float(_573));
        _928.x = hs_conv1(_891.x, ((_567 & 1u) != 0u), ((_569 & 1u) != 0u)) * exp2(float(_573));
        _979.x = hs_conv1(_942.x, ((_567 & 1u) != 0u), ((_569 & 1u) != 0u)) * exp2(float(_573));
        _1133.x = hs_conv1(_1096.x, ((_567 & 1u) != 0u), ((_569 & 1u) != 0u)) * exp2(float(_573));
        _1184.x = hs_conv1(_1147.x, ((_567 & 1u) != 0u), ((_569 & 1u) != 0u)) * exp2(float(_573));
    }
    SPIRV_CROSS_BRANCH
    if (((_789) ? (_573 != 0) : true) && (!g_vivaRound || ((g_sasrtPlainFetch >> 0u) & 1u) == 0u))
    {
        _826.x = hs_conv1(_783.x, ((_784 & 1u) != 0u), ((_786 & 1u) != 0u)) * exp2(float(_573));
        _877.x = hs_conv1(_840.x, ((_784 & 1u) != 0u), ((_786 & 1u) != 0u)) * exp2(float(_573));
        _1031.x = hs_conv1(_994.x, ((_784 & 1u) != 0u), ((_786 & 1u) != 0u)) * exp2(float(_573));
        _1082.x = hs_conv1(_1045.x, ((_784 & 1u) != 0u), ((_786 & 1u) != 0u)) * exp2(float(_573));
    }
    vec4 _716 = vec4(_612.x, _663.x, _714.x, 0.0);
    _716.w = _766.x;
    uint _769 = g_UboShared.v[24u].x + 2u;
    uint _1191 = g_UboShared.v[0u].y & 67108863u;
    vec4 _1197 = textureLod(dk_tex_b4, vec2(DK_IN_in_var_TEXCOORD6.w, DK_IN_in_var_TEXCOORD5.w).yx, g_UboPixel.v[28u].x);
    uint _1198 = g_UboShared.v[24u].y >> 16u;
    uint _1199 = _1198 & 15u;
    uint _1200 = g_UboShared.v[24u].y >> 13u;
    uint _1201 = _1200 & 7u;
    int _1204 = g_sasrtConvKnown1 ? (int(g_sasrtConv1 << 19u) >> 26) : (int(g_UboShared.v[0u].y << 6u) >> 26);
    bool _1206 = (_1199 | _1201) == 0u;
    bool _1210;
    if (_1206)
    {
        _1210 = _1204 != 0;
    }
    else
    {
        _1210 = true;
    }
    _1210 = _1210 && ((g_sasrtPlainFetch >> 1u) & 1u) == 0u;
    vec4 _1299;
    SPIRV_CROSS_BRANCH
    if (_1210)
    {
        float _1213 = _1197.x;
        float _1216 = clamp(_1213, 0.0, 1.0);
        bool _1217 = _1216 >= 0.3764705955982208251953125;
        bool _1218 = _1216 >= 0.752941191196441650390625;
        bool _1220 = _1216 >= 0.2509804069995880126953125;
        float _1222 = dk_sel(_1217, (dk_sel(_1218, 0.0078125, 0.00390625)), (dk_sel(_1220, 0.001953125, 0.0009765625)));
        float _1228 = ((_1216 * 261120.0) * _1222) + (dk_sel(_1217, (dk_sel(_1218, (-1024.0), (-256.0))), (dk_sel(_1220, (-64.0), 0.0))));
        float _1239 = _1197.y;
        float _1243 = clamp(_1239, 0.0, 1.0);
        bool _1244 = _1243 >= 0.3764705955982208251953125;
        bool _1245 = _1243 >= 0.752941191196441650390625;
        bool _1247 = _1243 >= 0.2509804069995880126953125;
        float _1249 = dk_sel(_1244, (dk_sel(_1245, 0.0078125, 0.00390625)), (dk_sel(_1247, 0.001953125, 0.0009765625)));
        float _1255 = ((_1243 * 261120.0) * _1249) + (dk_sel(_1244, (dk_sel(_1245, (-1024.0), (-256.0))), (dk_sel(_1247, (-64.0), 0.0))));
        float _1267 = _1197.z;
        float _1271 = clamp(_1267, 0.0, 1.0);
        bool _1272 = _1271 >= 0.3764705955982208251953125;
        bool _1273 = _1271 >= 0.752941191196441650390625;
        bool _1275 = _1271 >= 0.2509804069995880126953125;
        float _1277 = dk_sel(_1272, (dk_sel(_1273, 0.0078125, 0.00390625)), (dk_sel(_1275, 0.001953125, 0.0009765625)));
        float _1283 = ((_1271 * 261120.0) * _1277) + (dk_sel(_1272, (dk_sel(_1273, (-1024.0), (-256.0))), (dk_sel(_1275, (-64.0), 0.0))));
        _1299 = vec4(dk_sel(((_1198 & 1u) != 0u), ((_1228 + trunc(_1228 * _1222)) * 0.000977517105638980865478515625), (dk_sel(((_1200 & 1u) != 0u), ((_1213 * 2.0) - 1.0), _1213))), dk_sel((((_1199 >> 1u) & 1u) != 0u), ((_1255 + trunc(_1255 * _1249)) * 0.000977517105638980865478515625), (dk_sel((((_1201 >> 1u) & 1u) != 0u), ((_1239 * 2.0) - 1.0), _1239))), dk_sel((((_1199 >> 2u) & 1u) != 0u), ((_1283 + trunc(_1283 * _1277)) * 0.000977517105638980865478515625), (dk_sel((((_1201 >> 2u) & 1u) != 0u), ((_1267 * 2.0) - 1.0), _1267))), _185) * exp2(float(_1204));
    }
    else
    {
        _1299 = _1197;
    }
    vec4 _1310 = texture(dk_tex_b5, vec2(DK_IN_in_var_TEXCOORD6.w, DK_IN_in_var_TEXCOORD5.w).yx);
    uint _1311 = g_UboShared.v[25u].y >> 16u;
    uint _1312 = _1311 & 15u;
    uint _1313 = g_UboShared.v[25u].y >> 13u;
    uint _1314 = _1313 & 7u;
    int _1317 = g_sasrtConvKnown5 ? (int(g_sasrtConv5 << 19u) >> 26) : (int(g_UboShared.v[1u].y << 6u) >> 26);
    bool _1323;
    if ((_1312 | _1314) == 0u)
    {
        _1323 = _1317 != 0;
    }
    else
    {
        _1323 = true;
    }
    _1323 = _1323 && ((g_sasrtPlainFetch >> 5u) & 1u) == 0u;
    vec4 _1440;
    SPIRV_CROSS_BRANCH
    if (_1323)
    {
        float _1326 = _1310.x;
        float _1329 = clamp(_1326, 0.0, 1.0);
        bool _1330 = _1329 >= 0.3764705955982208251953125;
        bool _1331 = _1329 >= 0.752941191196441650390625;
        bool _1333 = _1329 >= 0.2509804069995880126953125;
        float _1335 = dk_sel(_1330, (dk_sel(_1331, 0.0078125, 0.00390625)), (dk_sel(_1333, 0.001953125, 0.0009765625)));
        float _1341 = ((_1329 * 261120.0) * _1335) + (dk_sel(_1330, (dk_sel(_1331, (-1024.0), (-256.0))), (dk_sel(_1333, (-64.0), 0.0))));
        float _1352 = _1310.y;
        float _1356 = clamp(_1352, 0.0, 1.0);
        bool _1357 = _1356 >= 0.3764705955982208251953125;
        bool _1358 = _1356 >= 0.752941191196441650390625;
        bool _1360 = _1356 >= 0.2509804069995880126953125;
        float _1362 = dk_sel(_1357, (dk_sel(_1358, 0.0078125, 0.00390625)), (dk_sel(_1360, 0.001953125, 0.0009765625)));
        float _1368 = ((_1356 * 261120.0) * _1362) + (dk_sel(_1357, (dk_sel(_1358, (-1024.0), (-256.0))), (dk_sel(_1360, (-64.0), 0.0))));
        float _1380 = _1310.z;
        float _1384 = clamp(_1380, 0.0, 1.0);
        bool _1385 = _1384 >= 0.3764705955982208251953125;
        bool _1386 = _1384 >= 0.752941191196441650390625;
        bool _1388 = _1384 >= 0.2509804069995880126953125;
        float _1390 = dk_sel(_1385, (dk_sel(_1386, 0.0078125, 0.00390625)), (dk_sel(_1388, 0.001953125, 0.0009765625)));
        float _1396 = ((_1384 * 261120.0) * _1390) + (dk_sel(_1385, (dk_sel(_1386, (-1024.0), (-256.0))), (dk_sel(_1388, (-64.0), 0.0))));
        float _1408 = _1310.w;
        float _1412 = clamp(_1408, 0.0, 1.0);
        bool _1413 = _1412 >= 0.3764705955982208251953125;
        bool _1414 = _1412 >= 0.752941191196441650390625;
        bool _1416 = _1412 >= 0.2509804069995880126953125;
        float _1418 = dk_sel(_1413, (dk_sel(_1414, 0.0078125, 0.00390625)), (dk_sel(_1416, 0.001953125, 0.0009765625)));
        float _1424 = ((_1412 * 261120.0) * _1418) + (dk_sel(_1413, (dk_sel(_1414, (-1024.0), (-256.0))), (dk_sel(_1416, (-64.0), 0.0))));
        vec4 _1439 = vec4(dk_sel(((_1311 & 1u) != 0u), ((_1341 + trunc(_1341 * _1335)) * 0.000977517105638980865478515625), (dk_sel(((_1313 & 1u) != 0u), ((_1326 * 2.0) - 1.0), _1326))), dk_sel((((_1312 >> 1u) & 1u) != 0u), ((_1368 + trunc(_1368 * _1362)) * 0.000977517105638980865478515625), (dk_sel((((_1314 >> 1u) & 1u) != 0u), ((_1352 * 2.0) - 1.0), _1352))), dk_sel((((_1312 >> 2u) & 1u) != 0u), ((_1396 + trunc(_1396 * _1390)) * 0.000977517105638980865478515625), (dk_sel((((_1314 >> 2u) & 1u) != 0u), ((_1380 * 2.0) - 1.0), _1380))), dk_sel((((_1312 >> 3u) & 1u) != 0u), ((_1424 + trunc(_1424 * _1418)) * 0.000977517105638980865478515625), (dk_sel((((_1314 >> 3u) & 1u) != 0u), ((_1408 * 2.0) - 1.0), _1408)))) * exp2(float(_1317));
        _1440 = _1439;
    }
    else
    {
        _1440 = _1310;
    }
    vec4 _1451 = texture(dk_tex_b6, vec2(DK_IN_in_var_TEXCOORD6.w, DK_IN_in_var_TEXCOORD5.w).yx);
    uint _1452 = g_UboShared.v[25u].x >> 16u;
    uint _1453 = _1452 & 15u;
    uint _1454 = g_UboShared.v[25u].x >> 13u;
    uint _1455 = _1454 & 7u;
    int _1458 = g_sasrtConvKnown4 ? (int(g_sasrtConv4 << 19u) >> 26) : (int(g_UboShared.v[1u].x << 6u) >> 26);
    bool _1464;
    if ((_1453 | _1455) == 0u)
    {
        _1464 = _1458 != 0;
    }
    else
    {
        _1464 = true;
    }
    _1464 = _1464 && ((g_sasrtPlainFetch >> 4u) & 1u) == 0u;
    vec4 _1553;
    SPIRV_CROSS_BRANCH
    if (_1464)
    {
        float _1467 = _1451.x;
        float _1470 = clamp(_1467, 0.0, 1.0);
        bool _1471 = _1470 >= 0.3764705955982208251953125;
        bool _1472 = _1470 >= 0.752941191196441650390625;
        bool _1474 = _1470 >= 0.2509804069995880126953125;
        float _1476 = dk_sel(_1471, (dk_sel(_1472, 0.0078125, 0.00390625)), (dk_sel(_1474, 0.001953125, 0.0009765625)));
        float _1482 = ((_1470 * 261120.0) * _1476) + (dk_sel(_1471, (dk_sel(_1472, (-1024.0), (-256.0))), (dk_sel(_1474, (-64.0), 0.0))));
        float _1493 = _1451.y;
        float _1497 = clamp(_1493, 0.0, 1.0);
        bool _1498 = _1497 >= 0.3764705955982208251953125;
        bool _1499 = _1497 >= 0.752941191196441650390625;
        bool _1501 = _1497 >= 0.2509804069995880126953125;
        float _1503 = dk_sel(_1498, (dk_sel(_1499, 0.0078125, 0.00390625)), (dk_sel(_1501, 0.001953125, 0.0009765625)));
        float _1509 = ((_1497 * 261120.0) * _1503) + (dk_sel(_1498, (dk_sel(_1499, (-1024.0), (-256.0))), (dk_sel(_1501, (-64.0), 0.0))));
        float _1521 = _1451.z;
        float _1525 = clamp(_1521, 0.0, 1.0);
        bool _1526 = _1525 >= 0.3764705955982208251953125;
        bool _1527 = _1525 >= 0.752941191196441650390625;
        bool _1529 = _1525 >= 0.2509804069995880126953125;
        float _1531 = dk_sel(_1526, (dk_sel(_1527, 0.0078125, 0.00390625)), (dk_sel(_1529, 0.001953125, 0.0009765625)));
        float _1537 = ((_1525 * 261120.0) * _1531) + (dk_sel(_1526, (dk_sel(_1527, (-1024.0), (-256.0))), (dk_sel(_1529, (-64.0), 0.0))));
        _1553 = vec4(dk_sel(((_1452 & 1u) != 0u), ((_1482 + trunc(_1482 * _1476)) * 0.000977517105638980865478515625), (dk_sel(((_1454 & 1u) != 0u), ((_1467 * 2.0) - 1.0), _1467))), dk_sel((((_1453 >> 1u) & 1u) != 0u), ((_1509 + trunc(_1509 * _1503)) * 0.000977517105638980865478515625), (dk_sel((((_1455 >> 1u) & 1u) != 0u), ((_1493 * 2.0) - 1.0), _1493))), dk_sel((((_1453 >> 2u) & 1u) != 0u), ((_1537 + trunc(_1537 * _1531)) * 0.000977517105638980865478515625), (dk_sel((((_1455 >> 2u) & 1u) != 0u), ((_1521 * 2.0) - 1.0), _1521))), _185) * exp2(float(_1458));
    }
    else
    {
        _1553 = _1451;
    }
    vec4 _1557 = texture(dk_tex_b4, vec2(DK_IN_in_var_TEXCOORD6.w, DK_IN_in_var_TEXCOORD5.w).yx);
    bool _1561;
    if (_1206)
    {
        _1561 = _1204 != 0;
    }
    else
    {
        _1561 = true;
    }
    _1561 = _1561 && ((g_sasrtPlainFetch >> 1u) & 1u) == 0u;
    vec4 _1678;
    SPIRV_CROSS_BRANCH
    if (_1561)
    {
        float _1564 = _1557.x;
        float _1567 = clamp(_1564, 0.0, 1.0);
        bool _1568 = _1567 >= 0.3764705955982208251953125;
        bool _1569 = _1567 >= 0.752941191196441650390625;
        bool _1571 = _1567 >= 0.2509804069995880126953125;
        float _1573 = dk_sel(_1568, (dk_sel(_1569, 0.0078125, 0.00390625)), (dk_sel(_1571, 0.001953125, 0.0009765625)));
        float _1579 = ((_1567 * 261120.0) * _1573) + (dk_sel(_1568, (dk_sel(_1569, (-1024.0), (-256.0))), (dk_sel(_1571, (-64.0), 0.0))));
        float _1590 = _1557.y;
        float _1594 = clamp(_1590, 0.0, 1.0);
        bool _1595 = _1594 >= 0.3764705955982208251953125;
        bool _1596 = _1594 >= 0.752941191196441650390625;
        bool _1598 = _1594 >= 0.2509804069995880126953125;
        float _1600 = dk_sel(_1595, (dk_sel(_1596, 0.0078125, 0.00390625)), (dk_sel(_1598, 0.001953125, 0.0009765625)));
        float _1606 = ((_1594 * 261120.0) * _1600) + (dk_sel(_1595, (dk_sel(_1596, (-1024.0), (-256.0))), (dk_sel(_1598, (-64.0), 0.0))));
        float _1618 = _1557.z;
        float _1622 = clamp(_1618, 0.0, 1.0);
        bool _1623 = _1622 >= 0.3764705955982208251953125;
        bool _1624 = _1622 >= 0.752941191196441650390625;
        bool _1626 = _1622 >= 0.2509804069995880126953125;
        float _1628 = dk_sel(_1623, (dk_sel(_1624, 0.0078125, 0.00390625)), (dk_sel(_1626, 0.001953125, 0.0009765625)));
        float _1634 = ((_1622 * 261120.0) * _1628) + (dk_sel(_1623, (dk_sel(_1624, (-1024.0), (-256.0))), (dk_sel(_1626, (-64.0), 0.0))));
        float _1646 = _1557.w;
        float _1650 = clamp(_1646, 0.0, 1.0);
        bool _1651 = _1650 >= 0.3764705955982208251953125;
        bool _1652 = _1650 >= 0.752941191196441650390625;
        bool _1654 = _1650 >= 0.2509804069995880126953125;
        float _1656 = dk_sel(_1651, (dk_sel(_1652, 0.0078125, 0.00390625)), (dk_sel(_1654, 0.001953125, 0.0009765625)));
        float _1662 = ((_1650 * 261120.0) * _1656) + (dk_sel(_1651, (dk_sel(_1652, (-1024.0), (-256.0))), (dk_sel(_1654, (-64.0), 0.0))));
        vec4 _1677 = vec4(dk_sel(((_1198 & 1u) != 0u), ((_1579 + trunc(_1579 * _1573)) * 0.000977517105638980865478515625), (dk_sel(((_1200 & 1u) != 0u), ((_1564 * 2.0) - 1.0), _1564))), dk_sel((((_1199 >> 1u) & 1u) != 0u), ((_1606 + trunc(_1606 * _1600)) * 0.000977517105638980865478515625), (dk_sel((((_1201 >> 1u) & 1u) != 0u), ((_1590 * 2.0) - 1.0), _1590))), dk_sel((((_1199 >> 2u) & 1u) != 0u), ((_1634 + trunc(_1634 * _1628)) * 0.000977517105638980865478515625), (dk_sel((((_1201 >> 2u) & 1u) != 0u), ((_1618 * 2.0) - 1.0), _1618))), dk_sel((((_1199 >> 3u) & 1u) != 0u), ((_1662 + trunc(_1662 * _1656)) * 0.000977517105638980865478515625), (dk_sel((((_1201 >> 3u) & 1u) != 0u), ((_1646 * 2.0) - 1.0), _1646)))) * exp2(float(_1204));
        _1678 = _1677;
    }
    else
    {
        _1678 = _1557;
    }
    vec4 _1689 = texture(dk_tex_b7, vec2(DK_IN_in_var_TEXCOORD6.w, DK_IN_in_var_TEXCOORD5.w).yx);
    uint _1690 = g_UboShared.v[24u].w >> 16u;
    uint _1691 = _1690 & 15u;
    uint _1692 = g_UboShared.v[24u].w >> 13u;
    uint _1693 = _1692 & 7u;
    int _1696 = g_sasrtConvKnown3 ? (int(g_sasrtConv3 << 19u) >> 26) : (int(g_UboShared.v[0u].w << 6u) >> 26);
    bool _1702;
    if ((_1691 | _1693) == 0u)
    {
        _1702 = _1696 != 0;
    }
    else
    {
        _1702 = true;
    }
    _1702 = _1702 && ((g_sasrtPlainFetch >> 3u) & 1u) == 0u;
    vec4 _1819;
    SPIRV_CROSS_BRANCH
    if (_1702)
    {
        float _1705 = _1689.x;
        float _1708 = clamp(_1705, 0.0, 1.0);
        bool _1709 = _1708 >= 0.3764705955982208251953125;
        bool _1710 = _1708 >= 0.752941191196441650390625;
        bool _1712 = _1708 >= 0.2509804069995880126953125;
        float _1714 = dk_sel(_1709, (dk_sel(_1710, 0.0078125, 0.00390625)), (dk_sel(_1712, 0.001953125, 0.0009765625)));
        float _1720 = ((_1708 * 261120.0) * _1714) + (dk_sel(_1709, (dk_sel(_1710, (-1024.0), (-256.0))), (dk_sel(_1712, (-64.0), 0.0))));
        float _1731 = _1689.y;
        float _1735 = clamp(_1731, 0.0, 1.0);
        bool _1736 = _1735 >= 0.3764705955982208251953125;
        bool _1737 = _1735 >= 0.752941191196441650390625;
        bool _1739 = _1735 >= 0.2509804069995880126953125;
        float _1741 = dk_sel(_1736, (dk_sel(_1737, 0.0078125, 0.00390625)), (dk_sel(_1739, 0.001953125, 0.0009765625)));
        float _1747 = ((_1735 * 261120.0) * _1741) + (dk_sel(_1736, (dk_sel(_1737, (-1024.0), (-256.0))), (dk_sel(_1739, (-64.0), 0.0))));
        float _1759 = _1689.z;
        float _1763 = clamp(_1759, 0.0, 1.0);
        bool _1764 = _1763 >= 0.3764705955982208251953125;
        bool _1765 = _1763 >= 0.752941191196441650390625;
        bool _1767 = _1763 >= 0.2509804069995880126953125;
        float _1769 = dk_sel(_1764, (dk_sel(_1765, 0.0078125, 0.00390625)), (dk_sel(_1767, 0.001953125, 0.0009765625)));
        float _1775 = ((_1763 * 261120.0) * _1769) + (dk_sel(_1764, (dk_sel(_1765, (-1024.0), (-256.0))), (dk_sel(_1767, (-64.0), 0.0))));
        float _1787 = _1689.w;
        float _1791 = clamp(_1787, 0.0, 1.0);
        bool _1792 = _1791 >= 0.3764705955982208251953125;
        bool _1793 = _1791 >= 0.752941191196441650390625;
        bool _1795 = _1791 >= 0.2509804069995880126953125;
        float _1797 = dk_sel(_1792, (dk_sel(_1793, 0.0078125, 0.00390625)), (dk_sel(_1795, 0.001953125, 0.0009765625)));
        float _1803 = ((_1791 * 261120.0) * _1797) + (dk_sel(_1792, (dk_sel(_1793, (-1024.0), (-256.0))), (dk_sel(_1795, (-64.0), 0.0))));
        vec4 _1818 = vec4(dk_sel(((_1690 & 1u) != 0u), ((_1720 + trunc(_1720 * _1714)) * 0.000977517105638980865478515625), (dk_sel(((_1692 & 1u) != 0u), ((_1705 * 2.0) - 1.0), _1705))), dk_sel((((_1691 >> 1u) & 1u) != 0u), ((_1747 + trunc(_1747 * _1741)) * 0.000977517105638980865478515625), (dk_sel((((_1693 >> 1u) & 1u) != 0u), ((_1731 * 2.0) - 1.0), _1731))), dk_sel((((_1691 >> 2u) & 1u) != 0u), ((_1775 + trunc(_1775 * _1769)) * 0.000977517105638980865478515625), (dk_sel((((_1693 >> 2u) & 1u) != 0u), ((_1759 * 2.0) - 1.0), _1759))), dk_sel((((_1691 >> 3u) & 1u) != 0u), ((_1803 + trunc(_1803 * _1797)) * 0.000977517105638980865478515625), (dk_sel((((_1693 >> 3u) & 1u) != 0u), ((_1787 * 2.0) - 1.0), _1787)))) * exp2(float(_1696));
        _1819 = _1818;
    }
    else
    {
        _1819 = _1689;
    }
    _292.w = 1.0 - g_UboPixel.v[35u].y;
    vec4 _1827;
    _1827.w = 1.0 - DK_IN_in_var_COLOR0.w;
    _1827.y = DK_IN_in_var_TEXCOORD4.w * g_UboPixel.v[252u].w;
    vec4 _1846;
    _1846.w = g_UboPixel.v[0u].x;
    vec3 _1851 = (DK_IN_in_var_TEXCOORD2.yxz * DK_IN_in_var_TEXCOORD4.zyx) - (DK_IN_in_var_TEXCOORD2.zxy * DK_IN_in_var_TEXCOORD4.yzx).xzy;
    vec4 _1852 = vec4(_1851.x, _1851.y, _1851.z, 0.0);
    _1827.x = _1678.w * 1.25;
    vec4 _1883 = ((_1553.zzxy * _199.yyyy) + vec4(0.0, -2.0, 0.0, 0.0)).xzwy + vec4(-1.0, -1.0, -1.0, 0.0);
    vec2 _1886 = clamp(_1827.yx + vec2(-3.0, -0.25), vec2(0.0), vec2(1.0));
    _193.w = clamp(clamp(1.0 / (1.0 - g_UboPixel.v[34u].x), _320, _319) * (DK_IN_in_var_TEXCOORD5.w - g_UboPixel.v[34u].x), 0.0, 1.0);
    vec3 _1891 = ((((_292.xxx * g_UboPixel.v[36u].xzy) - _1299.xzy).xyz * _292.xxx) + _1299.xzy).xzy;
    vec4 _1909;
    _1909.y = _339.x * _409;
    float _1910 = exp2(g_UboPixel.v[30u].x * clamp(log2(abs(_1883.x)), _320, _319));
    vec4 _1913 = vec4(greaterThanEqual(_1909.yyyy, vec4(_1031.x, _1082.x, _1133.x, _1184.x)));
    vec4 _1915 = vec4(greaterThanEqual(_1909.yyyy, vec4(_826.x, _877.x, _928.x, _979.x)));
    vec4 _1917 = vec4(greaterThanEqual(_1909.yyyy, _716));
    _414.x = clamp(inversesqrt(abs(dot(DK_IN_in_var_TEXCOORD3.zxy, DK_IN_in_var_TEXCOORD3.zxy))), _320, _319);
    vec2 _1928 = (_414.zw * g_UboPixel.v[9u].yx) + _199.xx;
    vec4 _1930 = _414.xxxy * DK_IN_in_var_TEXCOORD3;
    vec3 _1931 = _1930.zxy;
    float _1932 = dot(_1931, _1931);
    float _1936 = fract(_1928.x);
    vec3 _1937 = _1930.xyz;
    vec3 _1941 = _1937 - g_UboPixel.v[21u].xyz;
    float _1944 = fract(_1928.y);
    vec3 _1945 = _1941.zxy;
    vec4 _1951 = vec4(_1936, 1.0 - _1936, _1944, 1.0 - _1944);
    vec4 _1954 = _1951.yywx * _1951.wzxz;
    float _1957 = clamp(log2(abs(1.0 - abs(dot(_1931, DK_IN_in_var_TEXCOORD4.zxy)))), _320, _319);
    vec2 _1960 = _1954.wy * _1917.zw;
    vec4 _1961 = vec4(0.0, _1960.x, _1960.y, _292.w);
    vec4 _1964 = _1954.zzww * _1915.xyxy;
    vec4 _1966 = vec4(_1957, _1932, 0.0, 1.0 - _1910);
    _1961.x = dot(_1954.zx, _1917.yx);
    vec4 _1973 = _1954.xyxy * _1913.xxyy;
    _1966.z = clamp(inversesqrt(abs(dot(_1945, _1945))), _320, _319);
    vec4 _1979 = vec4(_1941.x, _1941.y, _1941.z, _1827.w) * _1966.zzzw;
    vec2 _1982 = _1973.yz + _1961.xz;
    vec4 _1983 = vec4(0.0, _1982.x, _1982.y, _1973.w);
    vec3 _1986 = _1979.www * _1883.wyz;
    vec4 _1987 = vec4(_1986.x, _1986.y, _1986.z, 0.0);
    vec4 _1989 = _1986.yyyz * DK_IN_in_var_TEXCOORD2;
    _1983.x = _1973.x + _1973.w;
    vec3 _2001 = _1983.xyz + _1964.xzy;
    float _2004 = _2001.x + _1964.w;
    vec4 _2008;
    _2008.y = clamp(inversesqrt(abs(_1932)), _320, _319);
    vec4 _2011 = _1954.wzxy;
    _1852.w = dot(_2011, _1915.wzxy);
    _1987.w = 1.0 + _1986.x;
    vec3 _2024 = (_1987.www * DK_IN_in_var_TEXCOORD4.xyz) + ((_1989.www * _1851.xyz) + _1989.xzy).xzy;
    vec3 _2028 = _2024.zxy;
    vec4 _2033;
    _2033.z = clamp(inversesqrt(abs(dot(_1987.wyz, _1987.wyz))), _320, _319);
    vec3 _2036 = _1987.yzw * _2033.zzz;
    vec4 _2040;
    _2040.y = clamp(inversesqrt(abs(dot(_2028, _2028))), _320, _319);
    float _2045 = g_UboPixel.v[35u].z * _1957;
    vec4 _2047 = _2036.xxxy * DK_IN_in_var_TEXCOORD2;
    vec3 _2054 = (_2024.xyz * _2040.yyy).zxy;
    float _2060 = clamp(dot(_2054, -g_UboPixel.v[23u].zxy), 0.0, 1.0);
    float _2062 = _1960.x + _2001.z;
    vec3 _2078 = vec4(clamp(dot(_2054, -g_UboPixel.v[24u].zxy), 0.0, 1.0), _2062, _2045, _2060).xxx * g_UboPixel.v[20u].xyz;
    vec3 _2085 = (_2036.zzz * DK_IN_in_var_TEXCOORD4.xyz) + ((_2047.www * _1852.xyz) + _2047.xzy).xzy;
    vec3 _2087 = _2085.zxy;
    vec4 _2094 = vec4(g_UboPixel.v[19u].x * _2060, g_UboPixel.v[19u].y * _2060, g_UboPixel.v[19u].z * _2060, dot(_2011, _1913.yxzw)).xzyw + vec4(_2078.x, _2078.y, _2078.z, _1852.w).xzyw;
    vec4 _2096;
    _2096.w = exp2(_2045);
    _2096.z = clamp(inversesqrt(abs(dot(_2087, _2087))), _320, _319);
    vec4 _2109 = vec4(_2085.x, _2085.y, _2085.z, _1961.w).xwyz * _2096.zwzz;
    vec4 _2117 = vec4(1.0 - _1819.w, clamp(log2(clamp(dot(_2054, _1979.zxy), 0.0, 1.0)), _320, _319), _2062 + (_2094.w + _2001.y), _2004);
    vec3 _2120 = _2117.wyz * vec4(0.5, g_UboPixel.v[255u].y, 0.125, g_UboPixel.v[255u].w).xyz;
    float _2127 = exp2(_2120.y);
    vec3 _2133 = DK_IN_in_var_TEXCOORD6.xzy * g_UboPixel.v[18u].xzy;
    vec4 _2134 = vec4(_2133.x, _2133.y, _2133.z, 0.0);
    _528.x = clamp(g_UboPixel.v[33u].x * _1678.w, 0.0, 1.0);
    vec4 _2155;
    _2155.x = clamp(dot(_2054, -g_UboPixel.v[22u].zxy), 0.0, 1.0);
    float _2160 = clamp(dot(_2054, -g_UboPixel.v[21u].zxy), 0.0, 1.0);
    vec4 _2161;
    _2161.w = _2160;
    _2155.y = float(_2160 > g_UboPixel.v[255u].w);
    vec4 _2173;
    _2173.w = max(g_UboPixel.v[25u].x * _1886.y, g_UboPixel.v[32u].x * clamp(g_UboPixel.v[35u].x + _2109.y, 0.0, 1.0));
    vec4 _2182;
    _2182.y = exp2(g_UboPixel.v[27u].x * clamp(log2(clamp(dot((_1937 * _2008.yyy).zxy, _2109.wxz), 0.0, 1.0)), _320, _319));
    vec3 _2187 = _2182.yyy * g_UboPixel.v[37u].xyz;
    _2134.w = clamp(_2127 + _2127, 0.0, 1.0);
    float _2195 = (((_2120.x + _2120.z) - _2004) * g_UboPixel.v[15u].x) + _2004;
    vec3 _2198 = (_2173.www * _528.yzw).xzy * _1678.www;
    _2117.y = g_UboPixel.v[26u].x * _2187.x;
    _2117.z = g_UboPixel.v[26u].x * _2187.y;
    vec4 _2214 = _2134.xzyw * _2155.xxxy;
    _2117.w = g_UboPixel.v[26u].x * _2187.z;
    vec3 _2223 = _2214.xzy;
    vec3 _2226 = (((_193.www * (((((_1440.xyz * g_UboPixel.v[36u].xyz) - _1440.xyz).xyz * _1440.www) + _1440.xyz).xyz - _1891).xyz) + _1891).xzy + _2198.xyz).xzy;
    vec4 _2231 = vec4(_528.x, _2198.x, _2198.y, _2198.z).xywz * _2117.xxxx;
    float _2232 = _1886.x;
    vec3 _2238 = _2231.xxx * g_UboPixel.v[38u].xyz;
    vec4 _2239 = vec4(_2238.x, _2238.y, _2238.z, 0.0);
    _2239.w = (_1819.w * _291.x) * (1.0 - g_UboPixel.v[36u].w);
    vec3 _2242 = ((_2117.yzw * _2226) + _2226).xzy;
    vec3 _2252 = (((_1930.www * DK_IN_in_var_COLOR0.xyz).xzy * _1678.xzy) + _2231.ywz).xzy;
    vec3 _2255 = (_2239.www * (-_2252)) + _2252;
    vec4 _2256 = vec4(0.0, _2255.x, _2255.y, _2255.z);
    vec3 _2266 = clamp((_2239.www * (_1819.xzy - _2242).xyz) + _2242, vec3(0.0), vec3(1.0));
    vec4 _2267 = vec4(_2266.x, _2266.y, _2266.z, 0.0);
    float _2269 = ((_2232 * _2232) * (1.0 - _2195)) + _2195;
    _2267.w = _2269;
    _2256.x = (_2269 * 0.5) + 0.5;
    vec3 _2307 = (_2267.xyz * (((_193.xzy * DK_IN_in_var_TEXCOORD6.xzy) + ((_2094.xzy * DK_IN_in_var_TEXCOORD6.xyz) + ((((_2161.www * g_UboPixel.v[17u].xzy) - _2223).xyz * _2267.www) + _2223).xzy).xzy).xzy + DK_IN_in_var_TEXCOORD6.xyz).xzy) + (((((_2214.www * clamp(((-_2239.xyz) * _2239.www) + _2239.xyz, vec3(0.0), vec3(1.0)).xyz).xyz * g_UboPixel.v[17u].xyz).xzy * _2256.xxx).xzy * g_UboPixel.v[17u].www) + _2256.yzw).xzy;
    vec3 _2315 = ((DK_IN_in_var_COLOR1.xzy - _2307.xyz).xzy * DK_IN_in_var_COLOR1.www) + _2307.xzy;
    vec4 _2316 = vec4(_2315.x, _2315.y, _2315.z, _1846.w);
    float _2321 = uintBitsToFloat(g_UboShared.v[34u].z);
    if (!((g_banjoAlphaFunc != 0u) ? (dk_sel((DK_ALPHA_FUNC == 0u), false, (dk_sel((DK_ALPHA_FUNC == 1u), (g_UboPixel.v[0u].x < _2321), (dk_sel((DK_ALPHA_FUNC == 2u), (g_UboPixel.v[0u].x == _2321), (dk_sel((DK_ALPHA_FUNC == 3u), (g_UboPixel.v[0u].x <= _2321), (dk_sel((DK_ALPHA_FUNC == 4u), (g_UboPixel.v[0u].x > _2321), (dk_sel((DK_ALPHA_FUNC == 5u), (g_UboPixel.v[0u].x != _2321), (dk_sel((DK_ALPHA_FUNC == 6u), (g_UboPixel.v[0u].x >= _2321), true)))))))))))))) : dk_alpha_pass(g_UboShared.v[34u].w, g_UboPixel.v[0u].x, _2321)))
    {
        discard;
    }
    bool _2348;
    if (_153)
    {
        _2348 = g_UboPixel.v[0u].x <= 0.0;
    }
    else
    {
        _2348 = false;
    }
    bool _2355;
    if (_2348)
    {
        _2355 = !any(isnan(_2315.xyz));
    }
    else
    {
        _2355 = false;
    }
    bool _2364;
    if (!_2355)
    {
        bool _2363;
        if (_154)
        {
            _2363 = all(lessThanEqual(_2316, vec4(0.0)));
        }
        else
        {
            _2363 = false;
        }
        _2364 = _2363;
    }
    else
    {
        _2364 = true;
    }
    if (_2364)
    {
        discard;
    }
    uint _2367 = g_banjoTargetBias & 63u;
    bool _2368 = _2367 != 0u;
    float _2377;
    if (_2368)
    {
        _2377 = pow(2.0, float(int(_2367 << 26u) >> 26));
    }
    else
    {
        _2377 = 1.0;
    }
    vec4 _2384;
    if (dk_sel(_2368, _155, false))
    {
        vec3 _2382 = _2315.xyz * _2377;
        _2384 = vec4(_2382.x, _2382.y, _2382.z, _1846.w);
    }
    else
    {
        _2384 = _2316;
    }
    uint _2385 = g_banjoTargetGamma & 1u;
    vec4 _2406;
    if (_2385 != 0u)
    {
        vec3 _2391 = clamp(_2384.xyz, vec3(0.0), vec3(1.0)) * 1024.0;
        vec3 _2404 = mix(mix(mix(_2391, (_2391 + vec3(64.0)) * vec3(0.5), greaterThanEqual(_2391, vec3(64.0))), (_2391 + vec3(256.0)) * vec3(0.25), greaterThanEqual(_2391, vec3(128.0))), (_2391 + vec3(1024.0)) * vec3(0.125), greaterThanEqual(_2391, vec3(512.0))) * vec3(0.0039215688593685626983642578125);
        _2406 = vec4(_2404.x, _2404.y, _2404.z, _2384.w);
    }
    else
    {
        _2406 = _2384;
    }
    vec4 _2413;
    if (_2368)
    {
        vec4 _2412 = _2406;
        _2412.w = clamp(_2406.w * _2377, 0.0, 1.0);
        _2413 = _2412;
    }
    else
    {
        _2413 = _2406;
    }
    uint _2415 = g_banjoOutputTrim & 1u;
    uint _2417 = g_banjoOutputTrim & 2u;
    uint _2419 = g_banjoOutputTrim & 4u;
    uint _2421 = g_banjoOutputTrim & 8u;
    out_var_SV_Target0 = mix(_2413, vec4(dk_sel(_156, 60000.0, 0.0)), bvec4(_2415 != 0u, _2417 != 0u, _2419 != 0u, _2421 != 0u));
    if (g_banjoTxq == 2u && g_dkTxqBad)
    {
        out_var_SV_Target0 = vec4(1.0, 0.0, 1.0, 1.0);
    }
    if (((g_ult7e3 >> 0u) & 1u) != 0u) { out_var_SV_Target0 = dk_clamp7e3(out_var_SV_Target0); }
}

