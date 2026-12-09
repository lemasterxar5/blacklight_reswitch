#version 460
// =====================================================================================================================
// ps_447E20CEBBD551C0, hand-written shadow footprint (prototype-nx, 2026-11-29). run34: next in the heaviest list
// =====================================================================================================================
// banjo-dk ubo=0xe ssbo=0x0 tex=0 texb=0:0:384,1:0:384:2,2:12:396,3:16:400,4:4:388,5:8:392,6:0:65535 txq=0x40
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
layout(binding = 1) uniform sampler2D dk_tex_b1;
layout(binding = 2) uniform sampler2D dk_tex_b2;
layout(binding = 3) uniform sampler2D dk_tex_b3;
layout(binding = 4) uniform sampler2D dk_tex_b4;
layout(binding = 5) uniform sampler2D dk_tex_b5;
layout(binding = 6) uniform sampler2D dk_tex_b6;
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
const bool _136 = (g_banjoBlendSkip == 1u);
const bool _137 = (g_banjoBlendSkip == 2u);
const bool _138 = (g_banjoTargetBiasRgb != 0u);
const bool _139 = (g_banjoTrimPoison != 0u);
vec4 _166;
float _167;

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
layout(location = 3) in vec4 in_var_TEXCOORD3;
layout(location = 4) in vec4 in_var_TEXCOORD4;
layout(location = 5) in vec4 in_var_TEXCOORD5;
layout(location = 6) in vec4 in_var_TEXCOORD6;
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
#define DK_IN_in_var_TEXCOORD3 (((g_banjoPsZeroIn & 8u) != 0u) ? vec4(0.0) : in_var_TEXCOORD3)
#define DK_IN_in_var_TEXCOORD4 (((g_banjoPsZeroIn & 16u) != 0u) ? vec4(0.0) : in_var_TEXCOORD4)
#define DK_IN_in_var_TEXCOORD5 (((g_banjoPsZeroIn & 32u) != 0u) ? vec4(0.0) : in_var_TEXCOORD5)
#define DK_IN_in_var_TEXCOORD6 (((g_banjoPsZeroIn & 64u) != 0u) ? vec4(0.0) : in_var_TEXCOORD6)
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
    vec4 _174 = DK_IN_in_var_TEXCOORD5;
    vec4 _182 = vec4(1.0, g_UboPixel.v[254u].y, -3.0, g_UboPixel.v[254u].w);
    vec4 _208 = (DK_IN_in_var_TEXCOORD1.xxxx * g_UboPixel.v[11u].yxwz) + ((DK_IN_in_var_TEXCOORD1.yyyy * g_UboPixel.v[12u].yxzw) + ((DK_IN_in_var_TEXCOORD1.zzzz * g_UboPixel.v[13u].yxwz) + (DK_IN_in_var_TEXCOORD1.wwww * g_UboPixel.v[14u].yxzw).xywz).xywz).xywz;
    vec4 _231 = vec4(greaterThan(g_UboPixel.v[3u].zyxw, max(abs(g_UboPixel.v[1u].wzyx - _208.yyyy), abs(g_UboPixel.v[2u].wzyx - _208.xxxx) * g_UboPixel.v[10u].xxxx).yzwx));
    vec3 _261 = mix(mix(mix(mix(g_UboPixel.v[4u].yxz, g_UboPixel.v[5u].yxz, greaterThan(_231.zzz, vec3(0.0))).xyz, g_UboPixel.v[6u].yxz, greaterThan(_231.yyy, vec3(0.0))).xyz, g_UboPixel.v[7u].yxz, greaterThan(_231.xxx, vec3(0.0))).xyz, g_UboPixel.v[8u].yxz, greaterThan(_231.www, vec3(0.0)));
    float _272 = uintBitsToFloat(g_UboShared.v[83u].w);
    float _273 = -_272;
    float _274 = clamp(1.0 / _208.z, _273, _272);
    _174.w = _274;
    vec2 _278 = ((_208.xy + _261.xy).xy * _261.zz).xy * _174.ww;
    vec4 _279 = vec4(_278.x, _208.y, _278.y, _208.w);
    vec2 _284 = _278.yx;
    uint _285 = g_UboShared.v[0u].x & 67108863u;
    uint _294 = g_sasrtOneX ? 0u : ((g_UboShared.v[0u].x >> 26u) & 7u);
    vec2 _309 = vec2(dk_sel((_294 == 1u), 0.666666686534881591796875, (dk_sel((_294 == 2u), 1.5, (dk_sel((_294 == 3u), 2.0, (dk_sel((_294 == 4u), (float(g_UboShared.v[84u].w & 65535u) / 720.0), (dk_sel((_294 == 5u), 4.0, (dk_sel((_294 == 6u), (float(g_UboShared.v[84u].w >> 16u) / 720.0), (dk_sel((_294 == 7u), 1.33333337306976318359375, 1.0))))))))))))));
    // ---- hand-written (prototype-nx 2026-11-29, tools/hand_shadow_taps.py): the soft-shadow footprint, 12 taps at the texel
    // size worked out once, issued together, then converted under one uniform branch per group (same values as the translation).
    vec2 hs_ts = vec2(uvec2(roundEven(vec2(uvec2(((g_banjoTxq == 1u) ? ivec2(g_UboTexSize.v[6u].xy) : ((g_banjoTxq == 2u) ? dk_txq_check(ivec2(g_UboTexSize.v[6u].xy), textureSize(dk_tex_b6, 0)) : textureSize(dk_tex_b6, 0))))) / _309)));
    vec4 _317 = texture(dk_tex_b0, _284 + (vec2(-1.5, -0.5) / hs_ts));
    vec4 _377 = texture(dk_tex_b0, _284 + (vec2(-1.5, 0.5) / hs_ts));
    vec4 _428 = texture(dk_tex_b0, _284 + (vec2(1.5, 0.5) / hs_ts));
    vec4 _479 = texture(dk_tex_b0, _284 + (vec2(1.5, -0.5) / hs_ts));
    vec4 _533 = texture(dk_tex_b1, _284 + (vec2(-0.5, 0.5) / hs_ts));
    vec4 _590 = texture(dk_tex_b1, _284 + (vec2(0.5) / hs_ts));
    vec4 _641 = texture(dk_tex_b0, _284 + (vec2(-0.5, 1.5) / hs_ts));
    vec4 _692 = texture(dk_tex_b0, _284 + (vec2(0.5, 1.5) / hs_ts));
    vec4 _744 = texture(dk_tex_b1, _284 + (vec2(-0.5) / hs_ts));
    vec4 _795 = texture(dk_tex_b1, _284 + (vec2(0.5, -0.5) / hs_ts));
    vec4 _846 = texture(dk_tex_b0, _284 + (vec2(-0.5, -1.5) / hs_ts));
    vec4 _897 = texture(dk_tex_b0, _284 + (vec2(0.5, -1.5) / hs_ts));
    uint _318 = g_UboShared.v[24u].x >> 16u;
    uint _320 = g_UboShared.v[24u].x >> 13u;
    int _324 = g_sasrtConvKnown0 ? (int(g_sasrtConv0 << 19u) >> 26) : (int(g_UboShared.v[0u].x << 6u) >> 26);
    bool _326 = ((_318 & 15u) | (_320 & 7u)) == 0u;
    uint _534 = g_UboShared.v[24u].x >> 16u;
    uint _536 = g_UboShared.v[24u].x >> 13u;
    bool _539 = ((_534 & 15u) | (_536 & 7u)) == 0u;
    vec4 _363 = _317;
    vec4 _414 = _377;
    vec4 _465 = _428;
    vec4 _516 = _479;
    vec4 _576 = _533;
    vec4 _627 = _590;
    vec4 _678 = _641;
    vec4 _729 = _692;
    vec4 _781 = _744;
    vec4 _832 = _795;
    vec4 _883 = _846;
    vec4 _934 = _897;
    SPIRV_CROSS_BRANCH
    if (((_326) ? (_324 != 0) : true) && ((g_sasrtPlainFetch >> 0u) & 1u) == 0u)
    {
        _363.x = hs_conv1(_317.x, ((_318 & 1u) != 0u), ((_320 & 1u) != 0u)) * exp2(float(_324));
        _414.x = hs_conv1(_377.x, ((_318 & 1u) != 0u), ((_320 & 1u) != 0u)) * exp2(float(_324));
        _465.x = hs_conv1(_428.x, ((_318 & 1u) != 0u), ((_320 & 1u) != 0u)) * exp2(float(_324));
        _516.x = hs_conv1(_479.x, ((_318 & 1u) != 0u), ((_320 & 1u) != 0u)) * exp2(float(_324));
        _678.x = hs_conv1(_641.x, ((_318 & 1u) != 0u), ((_320 & 1u) != 0u)) * exp2(float(_324));
        _729.x = hs_conv1(_692.x, ((_318 & 1u) != 0u), ((_320 & 1u) != 0u)) * exp2(float(_324));
        _883.x = hs_conv1(_846.x, ((_318 & 1u) != 0u), ((_320 & 1u) != 0u)) * exp2(float(_324));
        _934.x = hs_conv1(_897.x, ((_318 & 1u) != 0u), ((_320 & 1u) != 0u)) * exp2(float(_324));
    }
    SPIRV_CROSS_BRANCH
    if (((_539) ? (_324 != 0) : true) && (!g_vivaRound || ((g_sasrtPlainFetch >> 0u) & 1u) == 0u))
    {
        _576.x = hs_conv1(_533.x, ((_534 & 1u) != 0u), ((_536 & 1u) != 0u)) * exp2(float(_324));
        _627.x = hs_conv1(_590.x, ((_534 & 1u) != 0u), ((_536 & 1u) != 0u)) * exp2(float(_324));
        _781.x = hs_conv1(_744.x, ((_534 & 1u) != 0u), ((_536 & 1u) != 0u)) * exp2(float(_324));
        _832.x = hs_conv1(_795.x, ((_534 & 1u) != 0u), ((_536 & 1u) != 0u)) * exp2(float(_324));
    }
    uint _519 = g_UboShared.v[24u].x + 2u;
    vec4 _948 = texture(dk_tex_b2, DK_IN_in_var_TEXCOORD6.zw);
    uint _949 = g_UboShared.v[24u].w >> 16u;
    uint _951 = g_UboShared.v[24u].w >> 13u;
    int _955 = g_sasrtConvKnown3 ? (int(g_sasrtConv3 << 19u) >> 26) : (int(g_UboShared.v[0u].w << 6u) >> 26);
    bool _961;
    if (((_949 & 15u) | (_951 & 7u)) == 0u)
    {
        _961 = _955 != 0;
    }
    else
    {
        _961 = true;
    }
    _961 = _961 && ((g_sasrtPlainFetch >> 3u) & 1u) == 0u;
    vec4 _994;
    SPIRV_CROSS_BRANCH
    if (_961)
    {
        float _964 = _948.x;
        float _967 = clamp(_964, 0.0, 1.0);
        bool _968 = _967 >= 0.3764705955982208251953125;
        bool _969 = _967 >= 0.752941191196441650390625;
        bool _971 = _967 >= 0.2509804069995880126953125;
        float _973 = dk_sel(_968, (dk_sel(_969, 0.0078125, 0.00390625)), (dk_sel(_971, 0.001953125, 0.0009765625)));
        float _979 = ((_967 * 261120.0) * _973) + (dk_sel(_968, (dk_sel(_969, (-1024.0), (-256.0))), (dk_sel(_971, (-64.0), 0.0))));
        _994 = vec4(dk_sel(((_949 & 1u) != 0u), ((_979 + trunc(_979 * _973)) * 0.000977517105638980865478515625), (dk_sel(((_951 & 1u) != 0u), ((_964 * 2.0) - 1.0), _964))), _167, _167, _167) * exp2(float(_955));
    }
    else
    {
        _994 = _948;
    }
    vec4 _996;
    _996.y = _994.x;
    vec4 _1008 = texture(dk_tex_b3, DK_IN_in_var_TEXCOORD6.xy);
    uint _1009 = g_UboShared.v[25u].x >> 16u;
    uint _1010 = _1009 & 15u;
    uint _1011 = g_UboShared.v[25u].x >> 13u;
    uint _1012 = _1011 & 7u;
    int _1015 = g_sasrtConvKnown4 ? (int(g_sasrtConv4 << 19u) >> 26) : (int(g_UboShared.v[1u].x << 6u) >> 26);
    bool _1021;
    if ((_1010 | _1012) == 0u)
    {
        _1021 = _1015 != 0;
    }
    else
    {
        _1021 = true;
    }
    _1021 = _1021 && ((g_sasrtPlainFetch >> 4u) & 1u) == 0u;
    vec4 _1138;
    SPIRV_CROSS_BRANCH
    if (_1021)
    {
        float _1024 = _1008.x;
        float _1027 = clamp(_1024, 0.0, 1.0);
        bool _1028 = _1027 >= 0.3764705955982208251953125;
        bool _1029 = _1027 >= 0.752941191196441650390625;
        bool _1031 = _1027 >= 0.2509804069995880126953125;
        float _1033 = dk_sel(_1028, (dk_sel(_1029, 0.0078125, 0.00390625)), (dk_sel(_1031, 0.001953125, 0.0009765625)));
        float _1039 = ((_1027 * 261120.0) * _1033) + (dk_sel(_1028, (dk_sel(_1029, (-1024.0), (-256.0))), (dk_sel(_1031, (-64.0), 0.0))));
        float _1050 = _1008.y;
        float _1054 = clamp(_1050, 0.0, 1.0);
        bool _1055 = _1054 >= 0.3764705955982208251953125;
        bool _1056 = _1054 >= 0.752941191196441650390625;
        bool _1058 = _1054 >= 0.2509804069995880126953125;
        float _1060 = dk_sel(_1055, (dk_sel(_1056, 0.0078125, 0.00390625)), (dk_sel(_1058, 0.001953125, 0.0009765625)));
        float _1066 = ((_1054 * 261120.0) * _1060) + (dk_sel(_1055, (dk_sel(_1056, (-1024.0), (-256.0))), (dk_sel(_1058, (-64.0), 0.0))));
        float _1078 = _1008.z;
        float _1082 = clamp(_1078, 0.0, 1.0);
        bool _1083 = _1082 >= 0.3764705955982208251953125;
        bool _1084 = _1082 >= 0.752941191196441650390625;
        bool _1086 = _1082 >= 0.2509804069995880126953125;
        float _1088 = dk_sel(_1083, (dk_sel(_1084, 0.0078125, 0.00390625)), (dk_sel(_1086, 0.001953125, 0.0009765625)));
        float _1094 = ((_1082 * 261120.0) * _1088) + (dk_sel(_1083, (dk_sel(_1084, (-1024.0), (-256.0))), (dk_sel(_1086, (-64.0), 0.0))));
        float _1106 = _1008.w;
        float _1110 = clamp(_1106, 0.0, 1.0);
        bool _1111 = _1110 >= 0.3764705955982208251953125;
        bool _1112 = _1110 >= 0.752941191196441650390625;
        bool _1114 = _1110 >= 0.2509804069995880126953125;
        float _1116 = dk_sel(_1111, (dk_sel(_1112, 0.0078125, 0.00390625)), (dk_sel(_1114, 0.001953125, 0.0009765625)));
        float _1122 = ((_1110 * 261120.0) * _1116) + (dk_sel(_1111, (dk_sel(_1112, (-1024.0), (-256.0))), (dk_sel(_1114, (-64.0), 0.0))));
        vec4 _1137 = vec4(dk_sel(((_1009 & 1u) != 0u), ((_1039 + trunc(_1039 * _1033)) * 0.000977517105638980865478515625), (dk_sel(((_1011 & 1u) != 0u), ((_1024 * 2.0) - 1.0), _1024))), dk_sel((((_1010 >> 1u) & 1u) != 0u), ((_1066 + trunc(_1066 * _1060)) * 0.000977517105638980865478515625), (dk_sel((((_1012 >> 1u) & 1u) != 0u), ((_1050 * 2.0) - 1.0), _1050))), dk_sel((((_1010 >> 2u) & 1u) != 0u), ((_1094 + trunc(_1094 * _1088)) * 0.000977517105638980865478515625), (dk_sel((((_1012 >> 2u) & 1u) != 0u), ((_1078 * 2.0) - 1.0), _1078))), dk_sel((((_1010 >> 3u) & 1u) != 0u), ((_1122 + trunc(_1122 * _1116)) * 0.000977517105638980865478515625), (dk_sel((((_1012 >> 3u) & 1u) != 0u), ((_1106 * 2.0) - 1.0), _1106)))) * exp2(float(_1015));
        _1138 = _1137;
    }
    else
    {
        _1138 = _1008;
    }
    vec4 _1149;
    _1149.w = clamp((DK_IN_in_var_TEXCOORD4.w * 0.25) + DK_IN_in_var_COLOR0.w, 0.0, 1.0);
    float _1173 = clamp(1.0 / DK_IN_in_var_TEXCOORD0.w, _273, _272);
    _279.y = _1173;
    vec3 _1181 = (g_UboPixel.v[24u].xyz - DK_IN_in_var_TEXCOORD1.xyz).zxy;
    vec3 _1185 = (g_UboPixel.v[25u].zyx - DK_IN_in_var_TEXCOORD1.zyx).xzy;
    vec3 _1189 = (g_UboPixel.v[26u].xyz - DK_IN_in_var_TEXCOORD1.xyz).zxy;
    vec4 _1194;
    _1194.y = clamp(inversesqrt(abs(dot(DK_IN_in_var_TEXCOORD3.zxy, DK_IN_in_var_TEXCOORD3.zxy))), _273, _272);
    vec3 _1201 = (_1194.yyy * DK_IN_in_var_TEXCOORD3.xyz) - g_UboPixel.v[20u].xyz;
    vec3 _1202 = _1201.zxy;
    vec4 _1208 = vec4(_1138.x + _1138.x, _1138.z + _1138.z, _1138.y + _1138.y, (0.5 * DK_IN_in_var_TEXCOORD0.y) * _1173).wzyx + vec4(0.5, -1.0, -1.0, -1.0);
    vec4 _1210 = _1208.wwwy * DK_IN_in_var_TEXCOORD2;
    vec3 _1220 = (_1208.zzz * DK_IN_in_var_TEXCOORD4.xzy) + ((_1210.www * ((DK_IN_in_var_TEXCOORD2.yxz * DK_IN_in_var_TEXCOORD4.zyx) - (DK_IN_in_var_TEXCOORD2.zxy * DK_IN_in_var_TEXCOORD4.yzx).xzy).xzy) + _1210.xyz).xzy;
    vec3 _1222 = _1220.yxz;
    vec4 _1226;
    _1226.x = _208.w * _274;
    float _1229 = clamp(inversesqrt(abs(dot(_1222, _1222))), _273, _272);
    _996.x = _1229;
    vec4 _1233 = vec4(_1220.x, _1220.y, _1220.z, _1149.w).xzyw * _996.xxxy;
    vec3 _1234 = _1233.zxy;
    vec4 _1241 = vec4(0.0, 0.0, clamp((DK_IN_in_var_TEXCOORD3.w * g_UboPixel.v[254u].w) + (-3.0), 0.0, 1.0), clamp((1.0 - _1233.w) * _1138.w, 0.0, 1.0));
    vec4 _1245;
    _1245.y = clamp(inversesqrt(abs(dot(_1202, _1202))), _273, _272);
    vec4 _1251 = vec4(greaterThanEqual(_1226.xxxx, vec4(_781.x, _832.x, _883.x, _934.x)));
    vec4 _1253 = vec4(greaterThanEqual(_1226.xxxx, vec4(_576.x, _627.x, _678.x, _729.x)));
    vec4 _1256 = vec4(greaterThanEqual(_1226.xxxx, vec4(_363.x, _414.x, _465.x, _516.x).xzwy));
    float _1263 = clamp(dot(_1234, -g_UboPixel.v[20u].zxy), 0.0, 1.0);
    vec4 _1264;
    _1264.w = _1263;
    vec2 _1272 = fract(((_279.xz * g_UboPixel.v[9u].yx) + vec2(-0.5)).xy);
    vec2 _1275 = _182.xx - _1272.xy;
    vec4 _1276 = vec4(_1275.x, _1275.y, _1272.x, _1272.y);
    vec4 _1279 = _1276.xxyz * _1276.ywzw;
    vec4 _1282 = _1279.zzww * _1253.xyxy;
    vec4 _1287;
    _1287.x = dot(_1279.zx, _1256.wx);
    vec4 _1288 = _1279.wzxy;
    vec4 _1298 = _1279.xyyx * _1251.xyxy;
    _1287.z = _1256.z * _1279.y;
    vec2 _1304 = _1298.zw + _1287.xz;
    vec4 _1305 = vec4(0.0, _279.y, _1304.x, _1304.y);
    _1305.x = _1298.x + _1298.y;
    vec3 _1312 = _1305.xzw + _1282.xzy;
    float _1315 = _1312.x + _1282.w;
    vec4 _1316;
    _1316.z = _1315;
    float _1319 = float(_1263 > g_UboPixel.v[254u].y);
    _1241.x = _1319;
    float _1325 = (_1312.y + (dot(_1288, _1253.wzxy) + dot(_1288, _1251.yxzw))) + (_1312.z + (_1256.y * _1279.w));
    _1316.w = _1325;
    float _1328 = clamp(log2(clamp(dot(_1234, (_1201.xyz * _1245.yyy).zxy), 0.0, 1.0)), _273, _272);
    _1316.y = _1328;
    vec3 _1331 = _1316.wyz * vec3(0.125, 32.0, 0.5);
    vec4 _1335 = vec4(clamp(g_UboPixel.v[26u].w * dot(_1189, _1189), 0.0, 1.0), 0.0, 0.0, 0.0);
    float _1340 = exp2(_1331.y);
    float _1343 = clamp(_1340 + _1340, 0.0, 1.0);
    float _1348 = (((_1331.z + _1331.x) - _1315) * g_UboPixel.v[15u].x) + _1315;
    _1335.w = _1348;
    _1241.y = _1343 * _1319;
    _1335.y = clamp(g_UboPixel.v[25u].w * dot(_1185, _1185), 0.0, 1.0);
    vec3 _1358 = _1241.wwz * _1241.yxz;
    vec4 _1359 = vec4(_1287.x, _1358.x, _1358.y, _1358.z);
    _1335.z = clamp(g_UboPixel.v[24u].w * dot(_1181, _1181), 0.0, 1.0);
    vec4 _1366 = _182.xxxx - _1335.wzxy;
    _1305.x = (_1358.z * _1366.x) + _1348;
    vec2 _1373 = _1305.xy * vec2(0.5);
    vec4 _1374 = vec4(0.0, _1373.x, _1373.y, _1335.w);
    _1374.x = _1373.y * DK_IN_in_var_TEXCOORD0.x;
    float _1379 = _1208.x;
    vec2 _1381 = _1374.xy + vec2(0.5);
    vec4 _1382 = vec4(_1381.x, 0.0, _1381.y, _1374.w);
    _1382.y = 1.0 - _1379;
    vec4 _1396 = texture(dk_tex_b4, _1382.xy);
    uint _1397 = g_UboShared.v[24u].y >> 16u;
    uint _1398 = _1397 & 15u;
    uint _1399 = g_UboShared.v[24u].y >> 13u;
    uint _1400 = _1399 & 7u;
    int _1403 = g_sasrtConvKnown1 ? (int(g_sasrtConv1 << 19u) >> 26) : (int(g_UboShared.v[0u].y << 6u) >> 26);
    bool _1409;
    if ((_1398 | _1400) == 0u)
    {
        _1409 = _1403 != 0;
    }
    else
    {
        _1409 = true;
    }
    _1409 = _1409 && ((g_sasrtPlainFetch >> 1u) & 1u) == 0u;
    vec4 _1526;
    SPIRV_CROSS_BRANCH
    if (_1409)
    {
        float _1412 = _1396.x;
        float _1415 = clamp(_1412, 0.0, 1.0);
        bool _1416 = _1415 >= 0.3764705955982208251953125;
        bool _1417 = _1415 >= 0.752941191196441650390625;
        bool _1419 = _1415 >= 0.2509804069995880126953125;
        float _1421 = dk_sel(_1416, (dk_sel(_1417, 0.0078125, 0.00390625)), (dk_sel(_1419, 0.001953125, 0.0009765625)));
        float _1427 = ((_1415 * 261120.0) * _1421) + (dk_sel(_1416, (dk_sel(_1417, (-1024.0), (-256.0))), (dk_sel(_1419, (-64.0), 0.0))));
        float _1438 = _1396.y;
        float _1442 = clamp(_1438, 0.0, 1.0);
        bool _1443 = _1442 >= 0.3764705955982208251953125;
        bool _1444 = _1442 >= 0.752941191196441650390625;
        bool _1446 = _1442 >= 0.2509804069995880126953125;
        float _1448 = dk_sel(_1443, (dk_sel(_1444, 0.0078125, 0.00390625)), (dk_sel(_1446, 0.001953125, 0.0009765625)));
        float _1454 = ((_1442 * 261120.0) * _1448) + (dk_sel(_1443, (dk_sel(_1444, (-1024.0), (-256.0))), (dk_sel(_1446, (-64.0), 0.0))));
        float _1466 = _1396.z;
        float _1470 = clamp(_1466, 0.0, 1.0);
        bool _1471 = _1470 >= 0.3764705955982208251953125;
        bool _1472 = _1470 >= 0.752941191196441650390625;
        bool _1474 = _1470 >= 0.2509804069995880126953125;
        float _1476 = dk_sel(_1471, (dk_sel(_1472, 0.0078125, 0.00390625)), (dk_sel(_1474, 0.001953125, 0.0009765625)));
        float _1482 = ((_1470 * 261120.0) * _1476) + (dk_sel(_1471, (dk_sel(_1472, (-1024.0), (-256.0))), (dk_sel(_1474, (-64.0), 0.0))));
        float _1494 = _1396.w;
        float _1498 = clamp(_1494, 0.0, 1.0);
        bool _1499 = _1498 >= 0.3764705955982208251953125;
        bool _1500 = _1498 >= 0.752941191196441650390625;
        bool _1502 = _1498 >= 0.2509804069995880126953125;
        float _1504 = dk_sel(_1499, (dk_sel(_1500, 0.0078125, 0.00390625)), (dk_sel(_1502, 0.001953125, 0.0009765625)));
        float _1510 = ((_1498 * 261120.0) * _1504) + (dk_sel(_1499, (dk_sel(_1500, (-1024.0), (-256.0))), (dk_sel(_1502, (-64.0), 0.0))));
        vec4 _1525 = vec4(dk_sel(((_1397 & 1u) != 0u), ((_1427 + trunc(_1427 * _1421)) * 0.000977517105638980865478515625), (dk_sel(((_1399 & 1u) != 0u), ((_1412 * 2.0) - 1.0), _1412))), dk_sel((((_1398 >> 1u) & 1u) != 0u), ((_1454 + trunc(_1454 * _1448)) * 0.000977517105638980865478515625), (dk_sel((((_1400 >> 1u) & 1u) != 0u), ((_1438 * 2.0) - 1.0), _1438))), dk_sel((((_1398 >> 2u) & 1u) != 0u), ((_1482 + trunc(_1482 * _1476)) * 0.000977517105638980865478515625), (dk_sel((((_1400 >> 2u) & 1u) != 0u), ((_1466 * 2.0) - 1.0), _1466))), dk_sel((((_1398 >> 3u) & 1u) != 0u), ((_1510 + trunc(_1510 * _1504)) * 0.000977517105638980865478515625), (dk_sel((((_1400 >> 3u) & 1u) != 0u), ((_1494 * 2.0) - 1.0), _1494)))) * exp2(float(_1403));
        _1526 = _1525;
    }
    else
    {
        _1526 = _1396;
    }
    vec4 _1537 = texture(dk_tex_b5, DK_IN_in_var_TEXCOORD6.xy);
    uint _1538 = g_UboShared.v[24u].z >> 16u;
    uint _1539 = _1538 & 15u;
    uint _1540 = g_UboShared.v[24u].z >> 13u;
    uint _1541 = _1540 & 7u;
    int _1544 = g_sasrtConvKnown2 ? (int(g_sasrtConv2 << 19u) >> 26) : (int(g_UboShared.v[0u].z << 6u) >> 26);
    bool _1550;
    if ((_1539 | _1541) == 0u)
    {
        _1550 = _1544 != 0;
    }
    else
    {
        _1550 = true;
    }
    _1550 = _1550 && ((g_sasrtPlainFetch >> 2u) & 1u) == 0u;
    vec4 _1639;
    SPIRV_CROSS_BRANCH
    if (_1550)
    {
        float _1553 = _1537.x;
        float _1556 = clamp(_1553, 0.0, 1.0);
        bool _1557 = _1556 >= 0.3764705955982208251953125;
        bool _1558 = _1556 >= 0.752941191196441650390625;
        bool _1560 = _1556 >= 0.2509804069995880126953125;
        float _1562 = dk_sel(_1557, (dk_sel(_1558, 0.0078125, 0.00390625)), (dk_sel(_1560, 0.001953125, 0.0009765625)));
        float _1568 = ((_1556 * 261120.0) * _1562) + (dk_sel(_1557, (dk_sel(_1558, (-1024.0), (-256.0))), (dk_sel(_1560, (-64.0), 0.0))));
        float _1579 = _1537.y;
        float _1583 = clamp(_1579, 0.0, 1.0);
        bool _1584 = _1583 >= 0.3764705955982208251953125;
        bool _1585 = _1583 >= 0.752941191196441650390625;
        bool _1587 = _1583 >= 0.2509804069995880126953125;
        float _1589 = dk_sel(_1584, (dk_sel(_1585, 0.0078125, 0.00390625)), (dk_sel(_1587, 0.001953125, 0.0009765625)));
        float _1595 = ((_1583 * 261120.0) * _1589) + (dk_sel(_1584, (dk_sel(_1585, (-1024.0), (-256.0))), (dk_sel(_1587, (-64.0), 0.0))));
        float _1607 = _1537.z;
        float _1611 = clamp(_1607, 0.0, 1.0);
        bool _1612 = _1611 >= 0.3764705955982208251953125;
        bool _1613 = _1611 >= 0.752941191196441650390625;
        bool _1615 = _1611 >= 0.2509804069995880126953125;
        float _1617 = dk_sel(_1612, (dk_sel(_1613, 0.0078125, 0.00390625)), (dk_sel(_1615, 0.001953125, 0.0009765625)));
        float _1623 = ((_1611 * 261120.0) * _1617) + (dk_sel(_1612, (dk_sel(_1613, (-1024.0), (-256.0))), (dk_sel(_1615, (-64.0), 0.0))));
        _1639 = vec4(dk_sel(((_1538 & 1u) != 0u), ((_1568 + trunc(_1568 * _1562)) * 0.000977517105638980865478515625), (dk_sel(((_1540 & 1u) != 0u), ((_1553 * 2.0) - 1.0), _1553))), dk_sel((((_1539 >> 1u) & 1u) != 0u), ((_1595 + trunc(_1595 * _1589)) * 0.000977517105638980865478515625), (dk_sel((((_1541 >> 1u) & 1u) != 0u), ((_1579 * 2.0) - 1.0), _1579))), dk_sel((((_1539 >> 2u) & 1u) != 0u), ((_1623 + trunc(_1623 * _1617)) * 0.000977517105638980865478515625), (dk_sel((((_1541 >> 2u) & 1u) != 0u), ((_1607 * 2.0) - 1.0), _1607))), _167) * exp2(float(_1544));
    }
    else
    {
        _1639 = _1537;
    }
    vec4 _1643;
    _1643.w = g_UboPixel.v[0u].x;
    _1382.w = clamp(dot(_1234, -g_UboPixel.v[23u].zxy), 0.0, 1.0);
    vec4 _1658 = vec4(dot(_1234, _1181), 0.0, clamp(dot(_1234, -g_UboPixel.v[22u].zxy), 0.0, 1.0), dot(_1234, _1189));
    _1658.y = dot(_1234, _1185);
    _1264.x = clamp(dot(_1234, -g_UboPixel.v[21u].zxy), 0.0, 1.0);
    vec3 _1676 = (_1639.xyz - _1233.www).xyz;
    vec3 _1684 = (_1264.xxx * g_UboPixel.v[17u].xyz).xzy;
    vec3 _1700 = clamp(_1658.wxy * vec3(0.25), vec3(0.0), vec3(1.0)).yxz * _1366.yzw;
    _1359.x = _1343 * _1358.y;
    vec3 _1757 = (clamp((((_1526.xyz - _1676).xyz * _1526.www) + _1676).xyz * DK_IN_in_var_COLOR0.xyz, vec3(0.0), vec3(1.0)).xyz * ((_1700.zzz * g_UboPixel.v[28u].xzy) + ((_1700.xxx * g_UboPixel.v[27u].xyz) + ((_1700.yyy * g_UboPixel.v[29u].xzy) + (((_1658.zzz * g_UboPixel.v[18u].xzy) + ((_1382.www * g_UboPixel.v[19u].xyz) + ((((_1264.www * g_UboPixel.v[16u].xzy) - _1684).xyz * _1305.xxx) + _1684).xzy).xzy).xzy + _174.xyz).xzy).xzy).xzy).xzy).xzy;
    vec3 _1758 = (((_1359.xyy * g_UboPixel.v[16u].xyz).xyz * _1382.zzz).xzy * g_UboPixel.v[16u].www) + _1757;
    vec3 _1766 = ((DK_IN_in_var_COLOR1.xzy - _1758.xyz).xzy * DK_IN_in_var_COLOR1.www) + _1758.xzy;
    vec4 _1767 = vec4(_1766.x, _1766.y, _1766.z, _1643.w);
    float _1772 = uintBitsToFloat(g_UboShared.v[34u].z);
    if (!((g_banjoAlphaFunc != 0u) ? (dk_sel((DK_ALPHA_FUNC == 0u), false, (dk_sel((DK_ALPHA_FUNC == 1u), (g_UboPixel.v[0u].x < _1772), (dk_sel((DK_ALPHA_FUNC == 2u), (g_UboPixel.v[0u].x == _1772), (dk_sel((DK_ALPHA_FUNC == 3u), (g_UboPixel.v[0u].x <= _1772), (dk_sel((DK_ALPHA_FUNC == 4u), (g_UboPixel.v[0u].x > _1772), (dk_sel((DK_ALPHA_FUNC == 5u), (g_UboPixel.v[0u].x != _1772), (dk_sel((DK_ALPHA_FUNC == 6u), (g_UboPixel.v[0u].x >= _1772), true)))))))))))))) : dk_alpha_pass(g_UboShared.v[34u].w, g_UboPixel.v[0u].x, _1772)))
    {
        discard;
    }
    bool _1799;
    if (_136)
    {
        _1799 = g_UboPixel.v[0u].x <= 0.0;
    }
    else
    {
        _1799 = false;
    }
    bool _1806;
    if (_1799)
    {
        _1806 = !any(isnan(_1766.xyz));
    }
    else
    {
        _1806 = false;
    }
    bool _1815;
    if (!_1806)
    {
        bool _1814;
        if (_137)
        {
            _1814 = all(lessThanEqual(_1767, vec4(0.0)));
        }
        else
        {
            _1814 = false;
        }
        _1815 = _1814;
    }
    else
    {
        _1815 = true;
    }
    if (_1815)
    {
        discard;
    }
    uint _1818 = g_banjoTargetBias & 63u;
    bool _1819 = _1818 != 0u;
    float _1828;
    if (_1819)
    {
        _1828 = pow(2.0, float(int(_1818 << 26u) >> 26));
    }
    else
    {
        _1828 = 1.0;
    }
    vec4 _1835;
    if (dk_sel(_1819, _138, false))
    {
        vec3 _1833 = _1766.xyz * _1828;
        _1835 = vec4(_1833.x, _1833.y, _1833.z, _1643.w);
    }
    else
    {
        _1835 = _1767;
    }
    uint _1836 = g_banjoTargetGamma & 1u;
    vec4 _1857;
    if (_1836 != 0u)
    {
        vec3 _1842 = clamp(_1835.xyz, vec3(0.0), vec3(1.0)) * 1024.0;
        vec3 _1855 = mix(mix(mix(_1842, (_1842 + vec3(64.0)) * vec3(0.5), greaterThanEqual(_1842, vec3(64.0))), (_1842 + vec3(256.0)) * vec3(0.25), greaterThanEqual(_1842, vec3(128.0))), (_1842 + vec3(1024.0)) * vec3(0.125), greaterThanEqual(_1842, vec3(512.0))) * vec3(0.0039215688593685626983642578125);
        _1857 = vec4(_1855.x, _1855.y, _1855.z, _1835.w);
    }
    else
    {
        _1857 = _1835;
    }
    vec4 _1864;
    if (_1819)
    {
        vec4 _1863 = _1857;
        _1863.w = clamp(_1857.w * _1828, 0.0, 1.0);
        _1864 = _1863;
    }
    else
    {
        _1864 = _1857;
    }
    uint _1866 = g_banjoOutputTrim & 1u;
    uint _1868 = g_banjoOutputTrim & 2u;
    uint _1870 = g_banjoOutputTrim & 4u;
    uint _1872 = g_banjoOutputTrim & 8u;
    out_var_SV_Target0 = mix(_1864, vec4(dk_sel(_139, 60000.0, 0.0)), bvec4(_1866 != 0u, _1868 != 0u, _1870 != 0u, _1872 != 0u));
    if (g_banjoTxq == 2u && g_dkTxqBad)
    {
        out_var_SV_Target0 = vec4(1.0, 0.0, 1.0, 1.0);
    }
    if (((g_ult7e3 >> 0u) & 1u) != 0u) { out_var_SV_Target0 = dk_clamp7e3(out_var_SV_Target0); }
}

