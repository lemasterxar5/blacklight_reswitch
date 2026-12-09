#version 460
// =====================================================================================================================
// ps_7C591F94B9FF5A9A, hand-written shadow footprint (prototype-nx, 2026-11-29). run34: in the heaviest list
// =====================================================================================================================
// banjo-dk ubo=0xe ssbo=0x0 tex=0 texb=0:0:384:2,1:0:384,2:8:392,3:12:396,4:16:400,5:4:388,6:0:65535 txq=0x40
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
const bool _139 = (g_banjoBlendSkip == 1u);
const bool _140 = (g_banjoBlendSkip == 2u);
const bool _141 = (g_banjoTargetBiasRgb != 0u);
const bool _142 = (g_banjoTrimPoison != 0u);
float _169;
vec4 _170;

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
    vec4 _177 = DK_IN_in_var_TEXCOORD5;
    vec4 _184 = vec4(-0.5, g_UboPixel.v[253u].y, 0.25, 0.0);
    vec4 _188 = vec4(32.0, 0.125, 0.5, g_UboPixel.v[255u].w);
    vec4 _214 = (DK_IN_in_var_TEXCOORD1.xxxx * g_UboPixel.v[11u].yxwz) + ((DK_IN_in_var_TEXCOORD1.yyyy * g_UboPixel.v[12u].yxzw) + ((DK_IN_in_var_TEXCOORD1.zzzz * g_UboPixel.v[13u].yxwz) + (DK_IN_in_var_TEXCOORD1.wwww * g_UboPixel.v[14u].yxzw).xywz).xywz).xywz;
    vec4 _237 = vec4(greaterThan(g_UboPixel.v[3u].zyxw, max(abs(g_UboPixel.v[1u].wzyx - _214.yyyy), abs(g_UboPixel.v[2u].wzyx - _214.xxxx) * g_UboPixel.v[10u].xxxx).yzwx));
    vec3 _267 = mix(mix(mix(mix(g_UboPixel.v[4u].yxz, g_UboPixel.v[5u].yxz, greaterThan(_237.zzz, vec3(0.0))).xyz, g_UboPixel.v[6u].yxz, greaterThan(_237.yyy, vec3(0.0))).xyz, g_UboPixel.v[7u].yxz, greaterThan(_237.xxx, vec3(0.0))).xyz, g_UboPixel.v[8u].yxz, greaterThan(_237.www, vec3(0.0)));
    float _278 = uintBitsToFloat(g_UboShared.v[83u].w);
    float _279 = -_278;
    float _280 = clamp(1.0 / _214.z, _279, _278);
    _177.w = _280;
    vec2 _284 = ((_214.xy + _267.xy).xy * _267.zz).xy * _177.ww;
    uint _289 = g_UboShared.v[24u].x + 2u;
    vec2 _290 = _284.yx;
    uint _291 = g_UboShared.v[0u].x & 67108863u;
    uint _300 = g_sasrtOneX ? 0u : ((g_UboShared.v[0u].x >> 26u) & 7u);
    vec2 _315 = vec2(dk_sel((_300 == 1u), 0.666666686534881591796875, (dk_sel((_300 == 2u), 1.5, (dk_sel((_300 == 3u), 2.0, (dk_sel((_300 == 4u), (float(g_UboShared.v[84u].w & 65535u) / 720.0), (dk_sel((_300 == 5u), 4.0, (dk_sel((_300 == 6u), (float(g_UboShared.v[84u].w >> 16u) / 720.0), (dk_sel((_300 == 7u), 1.33333337306976318359375, 1.0))))))))))))));
    // ---- hand-written (prototype-nx 2026-11-29, tools/hand_shadow_taps.py): the soft-shadow footprint, 12 taps at the texel
    // size worked out once, issued together, then converted under one uniform branch per group (same values as the translation).
    vec2 hs_ts = vec2(uvec2(roundEven(vec2(uvec2(((g_banjoTxq == 1u) ? ivec2(g_UboTexSize.v[6u].xy) : ((g_banjoTxq == 2u) ? dk_txq_check(ivec2(g_UboTexSize.v[6u].xy), textureSize(dk_tex_b6, 0)) : textureSize(dk_tex_b6, 0))))) / _315)));
    vec4 _323 = texture(dk_tex_b0, _290 + (vec2(-0.5, 0.5) / hs_ts));
    vec4 _383 = texture(dk_tex_b0, _290 + (vec2(0.5) / hs_ts));
    vec4 _435 = texture(dk_tex_b1, _290 + (vec2(-0.5, 1.5) / hs_ts));
    vec4 _492 = texture(dk_tex_b1, _290 + (vec2(0.5, 1.5) / hs_ts));
    vec4 _544 = texture(dk_tex_b0, _290 + (vec2(-0.5) / hs_ts));
    vec4 _595 = texture(dk_tex_b0, _290 + (vec2(0.5, -0.5) / hs_ts));
    vec4 _646 = texture(dk_tex_b1, _290 + (vec2(-0.5, -1.5) / hs_ts));
    vec4 _697 = texture(dk_tex_b1, _290 + (vec2(0.5, -1.5) / hs_ts));
    vec4 _749 = texture(dk_tex_b1, _290 + (vec2(-1.5, -0.5) / hs_ts));
    vec4 _800 = texture(dk_tex_b1, _290 + (vec2(-1.5, 0.5) / hs_ts));
    vec4 _851 = texture(dk_tex_b1, _290 + (vec2(1.5, 0.5) / hs_ts));
    vec4 _902 = texture(dk_tex_b1, _290 + (vec2(1.5, -0.5) / hs_ts));
    uint _324 = g_UboShared.v[24u].x >> 16u;
    uint _326 = g_UboShared.v[24u].x >> 13u;
    int _330 = g_sasrtConvKnown0 ? (int(g_sasrtConv0 << 19u) >> 26) : (int(g_UboShared.v[0u].x << 6u) >> 26);
    bool _332 = ((_324 & 15u) | (_326 & 7u)) == 0u;
    uint _436 = g_UboShared.v[24u].x >> 16u;
    uint _438 = g_UboShared.v[24u].x >> 13u;
    bool _441 = ((_436 & 15u) | (_438 & 7u)) == 0u;
    vec4 _369 = _323;
    vec4 _420 = _383;
    vec4 _478 = _435;
    vec4 _529 = _492;
    vec4 _581 = _544;
    vec4 _632 = _595;
    vec4 _683 = _646;
    vec4 _734 = _697;
    vec4 _786 = _749;
    vec4 _837 = _800;
    vec4 _888 = _851;
    vec4 _939 = _902;
    SPIRV_CROSS_BRANCH
    if (((_332) ? (_330 != 0) : true) && (!g_vivaRound || ((g_sasrtPlainFetch >> 0u) & 1u) == 0u))
    {
        _369.x = hs_conv1(_323.x, ((_324 & 1u) != 0u), ((_326 & 1u) != 0u)) * exp2(float(_330));
        _420.x = hs_conv1(_383.x, ((_324 & 1u) != 0u), ((_326 & 1u) != 0u)) * exp2(float(_330));
        _581.x = hs_conv1(_544.x, ((_324 & 1u) != 0u), ((_326 & 1u) != 0u)) * exp2(float(_330));
        _632.x = hs_conv1(_595.x, ((_324 & 1u) != 0u), ((_326 & 1u) != 0u)) * exp2(float(_330));
    }
    SPIRV_CROSS_BRANCH
    if (((_441) ? (_330 != 0) : true) && ((g_sasrtPlainFetch >> 0u) & 1u) == 0u)
    {
        _478.x = hs_conv1(_435.x, ((_436 & 1u) != 0u), ((_438 & 1u) != 0u)) * exp2(float(_330));
        _529.x = hs_conv1(_492.x, ((_436 & 1u) != 0u), ((_438 & 1u) != 0u)) * exp2(float(_330));
        _683.x = hs_conv1(_646.x, ((_436 & 1u) != 0u), ((_438 & 1u) != 0u)) * exp2(float(_330));
        _734.x = hs_conv1(_697.x, ((_436 & 1u) != 0u), ((_438 & 1u) != 0u)) * exp2(float(_330));
        _786.x = hs_conv1(_749.x, ((_436 & 1u) != 0u), ((_438 & 1u) != 0u)) * exp2(float(_330));
        _837.x = hs_conv1(_800.x, ((_436 & 1u) != 0u), ((_438 & 1u) != 0u)) * exp2(float(_330));
        _888.x = hs_conv1(_851.x, ((_436 & 1u) != 0u), ((_438 & 1u) != 0u)) * exp2(float(_330));
        _939.x = hs_conv1(_902.x, ((_436 & 1u) != 0u), ((_438 & 1u) != 0u)) * exp2(float(_330));
    }
    vec4 _953 = texture(dk_tex_b2, DK_IN_in_var_TEXCOORD6.xy);
    uint _954 = g_UboShared.v[24u].z >> 16u;
    uint _955 = _954 & 15u;
    uint _956 = g_UboShared.v[24u].z >> 13u;
    uint _957 = _956 & 7u;
    int _960 = g_sasrtConvKnown2 ? (int(g_sasrtConv2 << 19u) >> 26) : (int(g_UboShared.v[0u].z << 6u) >> 26);
    bool _966;
    if ((_955 | _957) == 0u)
    {
        _966 = _960 != 0;
    }
    else
    {
        _966 = true;
    }
    _966 = _966 && ((g_sasrtPlainFetch >> 2u) & 1u) == 0u;
    vec4 _1083;
    SPIRV_CROSS_BRANCH
    if (_966)
    {
        float _969 = _953.x;
        float _972 = clamp(_969, 0.0, 1.0);
        bool _973 = _972 >= 0.3764705955982208251953125;
        bool _974 = _972 >= 0.752941191196441650390625;
        bool _976 = _972 >= 0.2509804069995880126953125;
        float _978 = dk_sel(_973, (dk_sel(_974, 0.0078125, 0.00390625)), (dk_sel(_976, 0.001953125, 0.0009765625)));
        float _984 = ((_972 * 261120.0) * _978) + (dk_sel(_973, (dk_sel(_974, (-1024.0), (-256.0))), (dk_sel(_976, (-64.0), 0.0))));
        float _995 = _953.y;
        float _999 = clamp(_995, 0.0, 1.0);
        bool _1000 = _999 >= 0.3764705955982208251953125;
        bool _1001 = _999 >= 0.752941191196441650390625;
        bool _1003 = _999 >= 0.2509804069995880126953125;
        float _1005 = dk_sel(_1000, (dk_sel(_1001, 0.0078125, 0.00390625)), (dk_sel(_1003, 0.001953125, 0.0009765625)));
        float _1011 = ((_999 * 261120.0) * _1005) + (dk_sel(_1000, (dk_sel(_1001, (-1024.0), (-256.0))), (dk_sel(_1003, (-64.0), 0.0))));
        float _1023 = _953.z;
        float _1027 = clamp(_1023, 0.0, 1.0);
        bool _1028 = _1027 >= 0.3764705955982208251953125;
        bool _1029 = _1027 >= 0.752941191196441650390625;
        bool _1031 = _1027 >= 0.2509804069995880126953125;
        float _1033 = dk_sel(_1028, (dk_sel(_1029, 0.0078125, 0.00390625)), (dk_sel(_1031, 0.001953125, 0.0009765625)));
        float _1039 = ((_1027 * 261120.0) * _1033) + (dk_sel(_1028, (dk_sel(_1029, (-1024.0), (-256.0))), (dk_sel(_1031, (-64.0), 0.0))));
        float _1051 = _953.w;
        float _1055 = clamp(_1051, 0.0, 1.0);
        bool _1056 = _1055 >= 0.3764705955982208251953125;
        bool _1057 = _1055 >= 0.752941191196441650390625;
        bool _1059 = _1055 >= 0.2509804069995880126953125;
        float _1061 = dk_sel(_1056, (dk_sel(_1057, 0.0078125, 0.00390625)), (dk_sel(_1059, 0.001953125, 0.0009765625)));
        float _1067 = ((_1055 * 261120.0) * _1061) + (dk_sel(_1056, (dk_sel(_1057, (-1024.0), (-256.0))), (dk_sel(_1059, (-64.0), 0.0))));
        vec4 _1082 = vec4(dk_sel(((_954 & 1u) != 0u), ((_984 + trunc(_984 * _978)) * 0.000977517105638980865478515625), (dk_sel(((_956 & 1u) != 0u), ((_969 * 2.0) - 1.0), _969))), dk_sel((((_955 >> 1u) & 1u) != 0u), ((_1011 + trunc(_1011 * _1005)) * 0.000977517105638980865478515625), (dk_sel((((_957 >> 1u) & 1u) != 0u), ((_995 * 2.0) - 1.0), _995))), dk_sel((((_955 >> 2u) & 1u) != 0u), ((_1039 + trunc(_1039 * _1033)) * 0.000977517105638980865478515625), (dk_sel((((_957 >> 2u) & 1u) != 0u), ((_1023 * 2.0) - 1.0), _1023))), dk_sel((((_955 >> 3u) & 1u) != 0u), ((_1067 + trunc(_1067 * _1061)) * 0.000977517105638980865478515625), (dk_sel((((_957 >> 3u) & 1u) != 0u), ((_1051 * 2.0) - 1.0), _1051)))) * exp2(float(_960));
        _1083 = _1082;
    }
    else
    {
        _1083 = _953;
    }
    vec4 _1095 = texture(dk_tex_b3, DK_IN_in_var_TEXCOORD6.zw);
    uint _1096 = g_UboShared.v[24u].w >> 16u;
    uint _1098 = g_UboShared.v[24u].w >> 13u;
    int _1102 = g_sasrtConvKnown3 ? (int(g_sasrtConv3 << 19u) >> 26) : (int(g_UboShared.v[0u].w << 6u) >> 26);
    bool _1108;
    if (((_1096 & 15u) | (_1098 & 7u)) == 0u)
    {
        _1108 = _1102 != 0;
    }
    else
    {
        _1108 = true;
    }
    _1108 = _1108 && ((g_sasrtPlainFetch >> 3u) & 1u) == 0u;
    vec4 _1141;
    SPIRV_CROSS_BRANCH
    if (_1108)
    {
        float _1111 = _1095.x;
        float _1114 = clamp(_1111, 0.0, 1.0);
        bool _1115 = _1114 >= 0.3764705955982208251953125;
        bool _1116 = _1114 >= 0.752941191196441650390625;
        bool _1118 = _1114 >= 0.2509804069995880126953125;
        float _1120 = dk_sel(_1115, (dk_sel(_1116, 0.0078125, 0.00390625)), (dk_sel(_1118, 0.001953125, 0.0009765625)));
        float _1126 = ((_1114 * 261120.0) * _1120) + (dk_sel(_1115, (dk_sel(_1116, (-1024.0), (-256.0))), (dk_sel(_1118, (-64.0), 0.0))));
        _1141 = vec4(dk_sel(((_1096 & 1u) != 0u), ((_1126 + trunc(_1126 * _1120)) * 0.000977517105638980865478515625), (dk_sel(((_1098 & 1u) != 0u), ((_1111 * 2.0) - 1.0), _1111))), _169, _169, _169) * exp2(float(_1102));
    }
    else
    {
        _1141 = _1095;
    }
    vec4 _1153 = texture(dk_tex_b4, DK_IN_in_var_TEXCOORD6.xy);
    uint _1154 = g_UboShared.v[25u].x >> 16u;
    uint _1155 = _1154 & 15u;
    uint _1156 = g_UboShared.v[25u].x >> 13u;
    uint _1157 = _1156 & 7u;
    int _1160 = g_sasrtConvKnown4 ? (int(g_sasrtConv4 << 19u) >> 26) : (int(g_UboShared.v[1u].x << 6u) >> 26);
    bool _1166;
    if ((_1155 | _1157) == 0u)
    {
        _1166 = _1160 != 0;
    }
    else
    {
        _1166 = true;
    }
    _1166 = _1166 && ((g_sasrtPlainFetch >> 4u) & 1u) == 0u;
    vec4 _1283;
    SPIRV_CROSS_BRANCH
    if (_1166)
    {
        float _1169 = _1153.x;
        float _1172 = clamp(_1169, 0.0, 1.0);
        bool _1173 = _1172 >= 0.3764705955982208251953125;
        bool _1174 = _1172 >= 0.752941191196441650390625;
        bool _1176 = _1172 >= 0.2509804069995880126953125;
        float _1178 = dk_sel(_1173, (dk_sel(_1174, 0.0078125, 0.00390625)), (dk_sel(_1176, 0.001953125, 0.0009765625)));
        float _1184 = ((_1172 * 261120.0) * _1178) + (dk_sel(_1173, (dk_sel(_1174, (-1024.0), (-256.0))), (dk_sel(_1176, (-64.0), 0.0))));
        float _1195 = _1153.y;
        float _1199 = clamp(_1195, 0.0, 1.0);
        bool _1200 = _1199 >= 0.3764705955982208251953125;
        bool _1201 = _1199 >= 0.752941191196441650390625;
        bool _1203 = _1199 >= 0.2509804069995880126953125;
        float _1205 = dk_sel(_1200, (dk_sel(_1201, 0.0078125, 0.00390625)), (dk_sel(_1203, 0.001953125, 0.0009765625)));
        float _1211 = ((_1199 * 261120.0) * _1205) + (dk_sel(_1200, (dk_sel(_1201, (-1024.0), (-256.0))), (dk_sel(_1203, (-64.0), 0.0))));
        float _1223 = _1153.z;
        float _1227 = clamp(_1223, 0.0, 1.0);
        bool _1228 = _1227 >= 0.3764705955982208251953125;
        bool _1229 = _1227 >= 0.752941191196441650390625;
        bool _1231 = _1227 >= 0.2509804069995880126953125;
        float _1233 = dk_sel(_1228, (dk_sel(_1229, 0.0078125, 0.00390625)), (dk_sel(_1231, 0.001953125, 0.0009765625)));
        float _1239 = ((_1227 * 261120.0) * _1233) + (dk_sel(_1228, (dk_sel(_1229, (-1024.0), (-256.0))), (dk_sel(_1231, (-64.0), 0.0))));
        float _1251 = _1153.w;
        float _1255 = clamp(_1251, 0.0, 1.0);
        bool _1256 = _1255 >= 0.3764705955982208251953125;
        bool _1257 = _1255 >= 0.752941191196441650390625;
        bool _1259 = _1255 >= 0.2509804069995880126953125;
        float _1261 = dk_sel(_1256, (dk_sel(_1257, 0.0078125, 0.00390625)), (dk_sel(_1259, 0.001953125, 0.0009765625)));
        float _1267 = ((_1255 * 261120.0) * _1261) + (dk_sel(_1256, (dk_sel(_1257, (-1024.0), (-256.0))), (dk_sel(_1259, (-64.0), 0.0))));
        vec4 _1282 = vec4(dk_sel(((_1154 & 1u) != 0u), ((_1184 + trunc(_1184 * _1178)) * 0.000977517105638980865478515625), (dk_sel(((_1156 & 1u) != 0u), ((_1169 * 2.0) - 1.0), _1169))), dk_sel((((_1155 >> 1u) & 1u) != 0u), ((_1211 + trunc(_1211 * _1205)) * 0.000977517105638980865478515625), (dk_sel((((_1157 >> 1u) & 1u) != 0u), ((_1195 * 2.0) - 1.0), _1195))), dk_sel((((_1155 >> 2u) & 1u) != 0u), ((_1239 + trunc(_1239 * _1233)) * 0.000977517105638980865478515625), (dk_sel((((_1157 >> 2u) & 1u) != 0u), ((_1223 * 2.0) - 1.0), _1223))), dk_sel((((_1155 >> 3u) & 1u) != 0u), ((_1267 + trunc(_1267 * _1261)) * 0.000977517105638980865478515625), (dk_sel((((_1157 >> 3u) & 1u) != 0u), ((_1251 * 2.0) - 1.0), _1251)))) * exp2(float(_1160));
        _1283 = _1282;
    }
    else
    {
        _1283 = _1153;
    }
    float _1287 = clamp((DK_IN_in_var_TEXCOORD3.w * g_UboPixel.v[253u].y) + (-3.0), 0.0, 1.0);
    float _1301 = clamp(1.0 / DK_IN_in_var_TEXCOORD0.w, _279, _278);
    vec4 _1302;
    _1302.w = _1301;
    vec3 _1307 = (DK_IN_in_var_TEXCOORD2.yxz * DK_IN_in_var_TEXCOORD4.zyx) - (DK_IN_in_var_TEXCOORD2.zxy * DK_IN_in_var_TEXCOORD4.yzx).xzy;
    vec3 _1310 = (_1283.xyz * vec3(2.0)) + vec3(-1.0);
    float _1311 = clamp((DK_IN_in_var_TEXCOORD4.w * 0.25) + DK_IN_in_var_COLOR0.w, 0.0, 1.0) * _1141.x;
    vec4 _1315;
    _1315.y = clamp(inversesqrt(abs(dot(DK_IN_in_var_TEXCOORD3.zxy, DK_IN_in_var_TEXCOORD3.zxy))), _279, _278);
    vec3 _1325 = (((_1083.xzy * g_UboPixel.v[30u].xzy) - _1083.xzy).xyz * _1083.www) + _1083.xzy;
    vec4 _1326 = vec4(_1325.x, _1325.y, _1325.z, 0.0);
    vec3 _1333 = (_1315.yyy * DK_IN_in_var_TEXCOORD3.xyz) - g_UboPixel.v[20u].xyz;
    float _1342 = clamp((1.0 - _1311) * _1283.w, 0.0, 1.0);
    vec3 _1345 = _1310.zzz * DK_IN_in_var_TEXCOORD4.xyz;
    vec4 _1346 = vec4(0.0, _1345.x, _1345.y, _1345.z);
    vec4 _1348 = _1310.xxxy * DK_IN_in_var_TEXCOORD2;
    vec3 _1349 = _1333.zxy;
    vec3 _1355 = (_1348.www * _1307.xzy) + _1348.xyz;
    vec4 _1356 = vec4(0.0, _1355.x, _1355.y, _1355.z);
    vec4 _1359;
    _1359.x = _214.w * _280;
    vec4 _1363 = vec4(greaterThanEqual(_1359.xxxx, vec4(_786.x, _837.x, _888.x, _939.x).xzwy));
    vec4 _1365 = vec4(greaterThanEqual(_1359.xxxx, vec4(_581.x, _632.x, _683.x, _734.x)));
    vec4 _1367 = vec4(greaterThanEqual(_1359.xxxx, vec4(_369.x, _420.x, _478.x, _529.x)));
    vec2 _1376 = fract(((_284.xy * g_UboPixel.v[9u].yx) + _184.xx).xy);
    vec2 _1378 = vec2(1.0) - _1376.xy;
    vec4 _1379 = vec4(_1378.x, _1378.y, _1376.x, _1376.y);
    vec4 _1382 = _1379.xxyz * _1379.ywzw;
    vec4 _1385 = _1382.zwzw * _1367.xyyx;
    vec4 _1386 = _1382.wzxy;
    _1356.x = dot(_1386, _1365.yxzw);
    _1346.x = dot(_1386, _1367.wzxy);
    vec2 _1395 = _1382.wy * _1363.yz;
    vec4 _1396 = vec4(0.0, _1395.x, _1395.y, _1363.w);
    _1396.x = dot(_1382.zx, _1363.wx);
    vec4 _1403 = _1382.xyyx * _1365.xxyy;
    vec2 _1406 = _1403.yw + _1396.xz;
    vec4 _1407 = vec4(0.0, _1406.x, _1406.y, _170.w);
    vec4 _1411 = _1356.xywz + _1346.xywz;
    vec3 _1413 = _1411.zyw;
    _1407.x = _1403.x + _1403.z;
    vec3 _1421 = _1407.yxz + _1385.wxz;
    float _1422 = 0.5 * _1301;
    float _1425 = _1421.y + _1385.y;
    vec4 _1429;
    _1429.w = clamp(inversesqrt(abs(dot(_1349, _1349))), _279, _278);
    _1302.y = clamp(inversesqrt(abs(dot(_1413, _1413))), _279, _278);
    vec3 _1446 = (_1411.ywz * _1302.yyy).zxy;
    float _1453 = clamp(dot(_1446, -g_UboPixel.v[20u].zxy), 0.0, 1.0);
    vec4 _1454 = _177;
    _1454.w = _1453;
    float _1457 = float(_1453 > g_UboPixel.v[255u].w);
    vec4 _1460 = vec4((_1421.z + _1395.x) + (_1421.x + _1411.x), _1425, clamp(log2(clamp(dot(_1446, (_1333.xyz * _1429.www).zxy), 0.0, 1.0)), _279, _278), _1311);
    vec3 _1463 = _1460.zxy * _188.xyz;
    _1326.w = _1463.z + _1463.y;
    float _1470 = exp2(_1463.x);
    vec4 _1473 = _1326.xzyw - _1460.wwwy;
    vec4 _1475 = vec4(_1422, 0.5 * DK_IN_in_var_TEXCOORD0.y, _1287 * _1287, _1342 * _1457);
    float _1481 = (_1473.w * g_UboPixel.v[15u].x) + _1425;
    vec4 _1483 = _1302;
    _1483.y = 1.0 - _1481;
    _1483.z = clamp(_1470 + _1470, 0.0, 1.0);
    vec3 _1489 = _1475.ywz * _1483.wzy;
    float _1491 = _1481 + _1489.z;
    vec4 _1495;
    _1495.x = DK_IN_in_var_TEXCOORD0.x * _1422;
    _1495.y = _1491 * 0.5;
    vec2 _1501 = _1495.xy + _188.zz;
    vec4 _1502 = vec4(_1501.x, 0.0, _1501.y, _1475.w);
    _1502.y = 0.5 - _1489.x;
    vec4 _1516 = texture(dk_tex_b5, _1502.xy);
    uint _1517 = g_UboShared.v[24u].y >> 16u;
    uint _1518 = _1517 & 15u;
    uint _1519 = g_UboShared.v[24u].y >> 13u;
    uint _1520 = _1519 & 7u;
    int _1523 = g_sasrtConvKnown1 ? (int(g_sasrtConv1 << 19u) >> 26) : (int(g_UboShared.v[0u].y << 6u) >> 26);
    bool _1529;
    if ((_1518 | _1520) == 0u)
    {
        _1529 = _1523 != 0;
    }
    else
    {
        _1529 = true;
    }
    _1529 = _1529 && ((g_sasrtPlainFetch >> 1u) & 1u) == 0u;
    vec4 _1646;
    SPIRV_CROSS_BRANCH
    if (_1529)
    {
        float _1532 = _1516.x;
        float _1535 = clamp(_1532, 0.0, 1.0);
        bool _1536 = _1535 >= 0.3764705955982208251953125;
        bool _1537 = _1535 >= 0.752941191196441650390625;
        bool _1539 = _1535 >= 0.2509804069995880126953125;
        float _1541 = dk_sel(_1536, (dk_sel(_1537, 0.0078125, 0.00390625)), (dk_sel(_1539, 0.001953125, 0.0009765625)));
        float _1547 = ((_1535 * 261120.0) * _1541) + (dk_sel(_1536, (dk_sel(_1537, (-1024.0), (-256.0))), (dk_sel(_1539, (-64.0), 0.0))));
        float _1558 = _1516.y;
        float _1562 = clamp(_1558, 0.0, 1.0);
        bool _1563 = _1562 >= 0.3764705955982208251953125;
        bool _1564 = _1562 >= 0.752941191196441650390625;
        bool _1566 = _1562 >= 0.2509804069995880126953125;
        float _1568 = dk_sel(_1563, (dk_sel(_1564, 0.0078125, 0.00390625)), (dk_sel(_1566, 0.001953125, 0.0009765625)));
        float _1574 = ((_1562 * 261120.0) * _1568) + (dk_sel(_1563, (dk_sel(_1564, (-1024.0), (-256.0))), (dk_sel(_1566, (-64.0), 0.0))));
        float _1586 = _1516.z;
        float _1590 = clamp(_1586, 0.0, 1.0);
        bool _1591 = _1590 >= 0.3764705955982208251953125;
        bool _1592 = _1590 >= 0.752941191196441650390625;
        bool _1594 = _1590 >= 0.2509804069995880126953125;
        float _1596 = dk_sel(_1591, (dk_sel(_1592, 0.0078125, 0.00390625)), (dk_sel(_1594, 0.001953125, 0.0009765625)));
        float _1602 = ((_1590 * 261120.0) * _1596) + (dk_sel(_1591, (dk_sel(_1592, (-1024.0), (-256.0))), (dk_sel(_1594, (-64.0), 0.0))));
        float _1614 = _1516.w;
        float _1618 = clamp(_1614, 0.0, 1.0);
        bool _1619 = _1618 >= 0.3764705955982208251953125;
        bool _1620 = _1618 >= 0.752941191196441650390625;
        bool _1622 = _1618 >= 0.2509804069995880126953125;
        float _1624 = dk_sel(_1619, (dk_sel(_1620, 0.0078125, 0.00390625)), (dk_sel(_1622, 0.001953125, 0.0009765625)));
        float _1630 = ((_1618 * 261120.0) * _1624) + (dk_sel(_1619, (dk_sel(_1620, (-1024.0), (-256.0))), (dk_sel(_1622, (-64.0), 0.0))));
        vec4 _1645 = vec4(dk_sel(((_1517 & 1u) != 0u), ((_1547 + trunc(_1547 * _1541)) * 0.000977517105638980865478515625), (dk_sel(((_1519 & 1u) != 0u), ((_1532 * 2.0) - 1.0), _1532))), dk_sel((((_1518 >> 1u) & 1u) != 0u), ((_1574 + trunc(_1574 * _1568)) * 0.000977517105638980865478515625), (dk_sel((((_1520 >> 1u) & 1u) != 0u), ((_1558 * 2.0) - 1.0), _1558))), dk_sel((((_1518 >> 2u) & 1u) != 0u), ((_1602 + trunc(_1602 * _1596)) * 0.000977517105638980865478515625), (dk_sel((((_1520 >> 2u) & 1u) != 0u), ((_1586 * 2.0) - 1.0), _1586))), dk_sel((((_1518 >> 3u) & 1u) != 0u), ((_1630 + trunc(_1630 * _1624)) * 0.000977517105638980865478515625), (dk_sel((((_1520 >> 3u) & 1u) != 0u), ((_1614 * 2.0) - 1.0), _1614)))) * exp2(float(_1523));
        _1646 = _1645;
    }
    else
    {
        _1646 = _1516;
    }
    vec4 _1659;
    _1659.w = g_UboPixel.v[0u].x;
    vec3 _1660 = (g_UboPixel.v[26u].xyz - DK_IN_in_var_TEXCOORD1.xyz).zxy;
    vec3 _1662 = (g_UboPixel.v[24u].xyz - DK_IN_in_var_TEXCOORD1.xyz).zxy;
    vec3 _1664 = (g_UboPixel.v[25u].zyx - DK_IN_in_var_TEXCOORD1.zyx).xzy;
    _1502.w = clamp(dot(_1446, -g_UboPixel.v[22u].zxy), 0.0, 1.0);
    vec4 _1691 = vec4(dot(_1446, _1660), dot(_1446, _1664), dot(_1446, _1662), clamp(dot(_1446, -g_UboPixel.v[21u].zxy), 0.0, 1.0));
    vec3 _1704 = (_1691.www * g_UboPixel.v[17u].xyz).xzy;
    vec3 _1709 = clamp(_1691.zxy * _184.zzz, vec3(0.0), vec3(1.0));
    vec4 _1717 = _1454;
    _1717.w = clamp(dot(_1446, -g_UboPixel.v[23u].zxy), 0.0, 1.0);
    vec4 _1723 = _1473;
    _1723.w = (1.0 - clamp(dot(_1660, _1660) * g_UboPixel.v[26u].w, 0.0, 1.0)) * _1709.y;
    vec3 _1736 = _1489.yyy * g_UboPixel.v[16u].xyz;
    vec4 _1737 = vec4(_1736.x, _1736.y, _1736.z, 0.0);
    _1737.w = (1.0 - clamp(g_UboPixel.v[24u].w * dot(_1662, _1662), 0.0, 1.0)) * _1709.x;
    vec3 _1764 = ((_1502.www * g_UboPixel.v[18u].xzy) + ((_1717.www * g_UboPixel.v[19u].xyz) + ((((_1454.www * g_UboPixel.v[16u].xzy) - _1704).xyz * vec4(_1287, _1342, _1457, _1491).www) + _1704).xzy).xzy).xzy + _1717.xyz;
    vec4 _1765 = vec4(_1764.x, _1764.y, _1764.z, 0.0);
    _1765.w = (1.0 - clamp(g_UboPixel.v[25u].w * dot(_1664, _1664), 0.0, 1.0)) * _1709.z;
    vec3 _1796 = ((_1737.xzy * _1502.zzz).xzy * g_UboPixel.v[16u].www) + (clamp((((_1646.xzy - _1473.xzy).xyz * _1646.www) + _1723.xzy).xzy * DK_IN_in_var_COLOR0.xyz, vec3(0.0), vec3(1.0)).xzy * ((_1765.www * g_UboPixel.v[28u].xzy) + ((_1737.www * g_UboPixel.v[27u].xyz) + ((_1723.www * g_UboPixel.v[29u].xzy) + _1765.xzy).xzy).xzy).xyz).xzy;
    vec3 _1804 = ((DK_IN_in_var_COLOR1.xzy - _1796.xzy).xzy * DK_IN_in_var_COLOR1.www) + _1796.xyz;
    vec4 _1805 = vec4(_1804.x, _1804.y, _1804.z, _1659.w);
    float _1810 = uintBitsToFloat(g_UboShared.v[34u].z);
    if (!((g_banjoAlphaFunc != 0u) ? (dk_sel((DK_ALPHA_FUNC == 0u), false, (dk_sel((DK_ALPHA_FUNC == 1u), (g_UboPixel.v[0u].x < _1810), (dk_sel((DK_ALPHA_FUNC == 2u), (g_UboPixel.v[0u].x == _1810), (dk_sel((DK_ALPHA_FUNC == 3u), (g_UboPixel.v[0u].x <= _1810), (dk_sel((DK_ALPHA_FUNC == 4u), (g_UboPixel.v[0u].x > _1810), (dk_sel((DK_ALPHA_FUNC == 5u), (g_UboPixel.v[0u].x != _1810), (dk_sel((DK_ALPHA_FUNC == 6u), (g_UboPixel.v[0u].x >= _1810), true)))))))))))))) : dk_alpha_pass(g_UboShared.v[34u].w, g_UboPixel.v[0u].x, _1810)))
    {
        discard;
    }
    bool _1837;
    if (_139)
    {
        _1837 = g_UboPixel.v[0u].x <= 0.0;
    }
    else
    {
        _1837 = false;
    }
    bool _1844;
    if (_1837)
    {
        _1844 = !any(isnan(_1804.xyz));
    }
    else
    {
        _1844 = false;
    }
    bool _1853;
    if (!_1844)
    {
        bool _1852;
        if (_140)
        {
            _1852 = all(lessThanEqual(_1805, vec4(0.0)));
        }
        else
        {
            _1852 = false;
        }
        _1853 = _1852;
    }
    else
    {
        _1853 = true;
    }
    if (_1853)
    {
        discard;
    }
    uint _1856 = g_banjoTargetBias & 63u;
    bool _1857 = _1856 != 0u;
    float _1866;
    if (_1857)
    {
        _1866 = pow(2.0, float(int(_1856 << 26u) >> 26));
    }
    else
    {
        _1866 = 1.0;
    }
    vec4 _1873;
    if (dk_sel(_1857, _141, false))
    {
        vec3 _1871 = _1804.xyz * _1866;
        _1873 = vec4(_1871.x, _1871.y, _1871.z, _1659.w);
    }
    else
    {
        _1873 = _1805;
    }
    uint _1874 = g_banjoTargetGamma & 1u;
    vec4 _1895;
    if (_1874 != 0u)
    {
        vec3 _1880 = clamp(_1873.xyz, vec3(0.0), vec3(1.0)) * 1024.0;
        vec3 _1893 = mix(mix(mix(_1880, (_1880 + vec3(64.0)) * vec3(0.5), greaterThanEqual(_1880, vec3(64.0))), (_1880 + vec3(256.0)) * vec3(0.25), greaterThanEqual(_1880, vec3(128.0))), (_1880 + vec3(1024.0)) * vec3(0.125), greaterThanEqual(_1880, vec3(512.0))) * vec3(0.0039215688593685626983642578125);
        _1895 = vec4(_1893.x, _1893.y, _1893.z, _1873.w);
    }
    else
    {
        _1895 = _1873;
    }
    vec4 _1902;
    if (_1857)
    {
        vec4 _1901 = _1895;
        _1901.w = clamp(_1895.w * _1866, 0.0, 1.0);
        _1902 = _1901;
    }
    else
    {
        _1902 = _1895;
    }
    uint _1904 = g_banjoOutputTrim & 1u;
    uint _1906 = g_banjoOutputTrim & 2u;
    uint _1908 = g_banjoOutputTrim & 4u;
    uint _1910 = g_banjoOutputTrim & 8u;
    out_var_SV_Target0 = mix(_1902, vec4(dk_sel(_142, 60000.0, 0.0)), bvec4(_1904 != 0u, _1906 != 0u, _1908 != 0u, _1910 != 0u));
    if (g_banjoTxq == 2u && g_dkTxqBad)
    {
        out_var_SV_Target0 = vec4(1.0, 0.0, 1.0, 1.0);
    }
    if (((g_ult7e3 >> 0u) & 1u) != 0u) { out_var_SV_Target0 = dk_clamp7e3(out_var_SV_Target0); }
}

