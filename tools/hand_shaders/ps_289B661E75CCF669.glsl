#version 460
// =====================================================================================================================
// ps_289B661E75CCF669, hand-written shadow footprint (prototype-nx, 2026-11-29). run34 GPU list
// =====================================================================================================================
// banjo-dk ubo=0xe ssbo=0x0 tex=0 texb=0:0:384,1:0:384:2,2:24:408,3:4:388,4:16:400,5:20:404,6:284:412,7:12:396,8:8:392,9:0:65535 txq=0x200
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
#ifndef SPIRV_CROSS_CONSTANT_ID_956
#define SPIRV_CROSS_CONSTANT_ID_956 0u
#endif
const uint g_sasrtConv6 = SPIRV_CROSS_CONSTANT_ID_956;
const bool g_sasrtConvKnown6 = (g_sasrtConv6 >> 15u) != 0u;
#ifndef SPIRV_CROSS_CONSTANT_ID_973
#define SPIRV_CROSS_CONSTANT_ID_973 0u
#endif
const uint g_sasrtExp973 = SPIRV_CROSS_CONSTANT_ID_973;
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
layout(binding = 6) uniform samplerCube dk_tex_b6;
layout(binding = 7) uniform sampler2D dk_tex_b7;
layout(binding = 8) uniform sampler2D dk_tex_b8;
layout(binding = 9) uniform sampler2D dk_tex_b9;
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
const bool _150 = (g_banjoBlendSkip == 1u);
const bool _151 = (g_banjoBlendSkip == 2u);
const bool _152 = (g_banjoTargetBiasRgb != 0u);
const bool _153 = (g_banjoTrimPoison != 0u);
vec4 _182;
float _183;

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
    vec4 _190 = DK_IN_in_var_TEXCOORD5;
    vec4 _205 = vec4(g_UboPixel.v[255u].x, 0.25, 32.0, 0.125);
    float _212 = 0.5 * DK_IN_in_var_TEXCOORD0.y;
    vec4 _233 = (DK_IN_in_var_TEXCOORD1.xxxx * g_UboPixel.v[11u].yxwz) + ((DK_IN_in_var_TEXCOORD1.yyyy * g_UboPixel.v[12u].yxzw) + ((DK_IN_in_var_TEXCOORD1.zzzz * g_UboPixel.v[13u].yxwz) + (DK_IN_in_var_TEXCOORD1.wwww * g_UboPixel.v[14u].yxzw).xywz).xywz).xywz;
    float _250 = floor(DK_IN_in_var_TEXCOORD6.x);
    vec4 _260 = vec4(greaterThan(g_UboPixel.v[3u].zyxw, max(abs(g_UboPixel.v[1u].wzyx - _233.yyyy), abs(g_UboPixel.v[2u].wzyx - _233.xxxx) * g_UboPixel.v[10u].xxxx).yzwx));
    float _261 = 0.0078125 * _250;
    vec4 _262;
    _262.x = _261;
    vec3 _292 = mix(mix(mix(mix(g_UboPixel.v[4u].yxz, g_UboPixel.v[5u].yxz, greaterThan(_260.zzz, vec3(0.0))).xyz, g_UboPixel.v[6u].yxz, greaterThan(_260.yyy, vec3(0.0))).xyz, g_UboPixel.v[7u].yxz, greaterThan(_260.xxx, vec3(0.0))).xyz, g_UboPixel.v[8u].yxz, greaterThan(_260.www, vec3(0.0)));
    float _296 = 0.0078125 * floor(DK_IN_in_var_TEXCOORD6.y);
    _262.y = _296;
    float _305 = uintBitsToFloat(g_UboShared.v[83u].w);
    float _306 = -_305;
    float _307 = clamp(1.0 / _233.z, _306, _305);
    _190.w = _307;
    vec2 _311 = ((_233.xy + _292.xy).xy * _292.zz).xy * _190.ww;
    vec2 _317 = _311.yx;
    uint _318 = g_UboShared.v[0u].x & 67108863u;
    uint _327 = g_sasrtOneX ? 0u : ((g_UboShared.v[0u].x >> 26u) & 7u);
    vec2 _342 = vec2(dk_sel((_327 == 1u), 0.666666686534881591796875, (dk_sel((_327 == 2u), 1.5, (dk_sel((_327 == 3u), 2.0, (dk_sel((_327 == 4u), (float(g_UboShared.v[84u].w & 65535u) / 720.0), (dk_sel((_327 == 5u), 4.0, (dk_sel((_327 == 6u), (float(g_UboShared.v[84u].w >> 16u) / 720.0), (dk_sel((_327 == 7u), 1.33333337306976318359375, 1.0))))))))))))));
    // ---- hand-written (prototype-nx 2026-11-29, tools/hand_shadow_taps.py): the soft-shadow footprint, 12 taps at the texel
    // size worked out once, issued together, then converted under one uniform branch per group (same values as the translation).
    vec2 hs_ts = vec2(uvec2(roundEven(vec2(uvec2(((g_banjoTxq == 1u) ? ivec2(g_UboTexSize.v[9u].xy) : ((g_banjoTxq == 2u) ? dk_txq_check(ivec2(g_UboTexSize.v[9u].xy), textureSize(dk_tex_b9, 0)) : textureSize(dk_tex_b9, 0))))) / _342)));
    vec4 _350 = texture(dk_tex_b0, _317 + (vec2(-1.5, -0.5) / hs_ts));
    vec4 _410 = texture(dk_tex_b0, _317 + (vec2(-1.5, 0.5) / hs_ts));
    vec4 _461 = texture(dk_tex_b0, _317 + (vec2(1.5, 0.5) / hs_ts));
    vec4 _512 = texture(dk_tex_b0, _317 + (vec2(1.5, -0.5) / hs_ts));
    vec4 _566 = texture(dk_tex_b1, _317 + (vec2(-0.5, 0.5) / hs_ts));
    vec4 _623 = texture(dk_tex_b1, _317 + (vec2(0.5) / hs_ts));
    vec4 _674 = texture(dk_tex_b0, _317 + (vec2(-0.5, 1.5) / hs_ts));
    vec4 _725 = texture(dk_tex_b0, _317 + (vec2(0.5, 1.5) / hs_ts));
    vec4 _777 = texture(dk_tex_b1, _317 + (vec2(-0.5) / hs_ts));
    vec4 _828 = texture(dk_tex_b1, _317 + (vec2(0.5, -0.5) / hs_ts));
    vec4 _879 = texture(dk_tex_b0, _317 + (vec2(-0.5, -1.5) / hs_ts));
    vec4 _930 = texture(dk_tex_b0, _317 + (vec2(0.5, -1.5) / hs_ts));
    uint _351 = g_UboShared.v[24u].x >> 16u;
    uint _353 = g_UboShared.v[24u].x >> 13u;
    int _357 = g_sasrtConvKnown0 ? (int(g_sasrtConv0 << 19u) >> 26) : (int(g_UboShared.v[0u].x << 6u) >> 26);
    bool _359 = ((_351 & 15u) | (_353 & 7u)) == 0u;
    uint _567 = g_UboShared.v[24u].x >> 16u;
    uint _569 = g_UboShared.v[24u].x >> 13u;
    bool _572 = ((_567 & 15u) | (_569 & 7u)) == 0u;
    vec4 _396 = _350;
    vec4 _447 = _410;
    vec4 _498 = _461;
    vec4 _549 = _512;
    vec4 _609 = _566;
    vec4 _660 = _623;
    vec4 _711 = _674;
    vec4 _762 = _725;
    vec4 _814 = _777;
    vec4 _865 = _828;
    vec4 _916 = _879;
    vec4 _967 = _930;
    SPIRV_CROSS_BRANCH
    if (((_359) ? (_357 != 0) : true) && ((g_sasrtPlainFetch >> 0u) & 1u) == 0u)
    {
        _396.x = hs_conv1(_350.x, ((_351 & 1u) != 0u), ((_353 & 1u) != 0u)) * exp2(float(_357));
        _447.x = hs_conv1(_410.x, ((_351 & 1u) != 0u), ((_353 & 1u) != 0u)) * exp2(float(_357));
        _498.x = hs_conv1(_461.x, ((_351 & 1u) != 0u), ((_353 & 1u) != 0u)) * exp2(float(_357));
        _549.x = hs_conv1(_512.x, ((_351 & 1u) != 0u), ((_353 & 1u) != 0u)) * exp2(float(_357));
        _711.x = hs_conv1(_674.x, ((_351 & 1u) != 0u), ((_353 & 1u) != 0u)) * exp2(float(_357));
        _762.x = hs_conv1(_725.x, ((_351 & 1u) != 0u), ((_353 & 1u) != 0u)) * exp2(float(_357));
        _916.x = hs_conv1(_879.x, ((_351 & 1u) != 0u), ((_353 & 1u) != 0u)) * exp2(float(_357));
        _967.x = hs_conv1(_930.x, ((_351 & 1u) != 0u), ((_353 & 1u) != 0u)) * exp2(float(_357));
    }
    SPIRV_CROSS_BRANCH
    if (((_572) ? (_357 != 0) : true) && (!g_vivaRound || ((g_sasrtPlainFetch >> 0u) & 1u) == 0u))
    {
        _609.x = hs_conv1(_566.x, ((_567 & 1u) != 0u), ((_569 & 1u) != 0u)) * exp2(float(_357));
        _660.x = hs_conv1(_623.x, ((_567 & 1u) != 0u), ((_569 & 1u) != 0u)) * exp2(float(_357));
        _814.x = hs_conv1(_777.x, ((_567 & 1u) != 0u), ((_569 & 1u) != 0u)) * exp2(float(_357));
        _865.x = hs_conv1(_828.x, ((_567 & 1u) != 0u), ((_569 & 1u) != 0u)) * exp2(float(_357));
    }
    uint _552 = g_UboShared.v[24u].x + 2u;
    vec4 _981 = texture(dk_tex_b2, DK_IN_in_var_TEXCOORD6.xy);
    uint _982 = g_UboShared.v[25u].z >> 16u;
    uint _983 = _982 & 15u;
    uint _984 = g_UboShared.v[25u].z >> 13u;
    uint _985 = _984 & 7u;
    int _988 = g_sasrtConvKnown6 ? (int(g_sasrtConv6 << 19u) >> 26) : (int(g_UboShared.v[1u].z << 6u) >> 26);
    bool _994;
    if ((_983 | _985) == 0u)
    {
        _994 = _988 != 0;
    }
    else
    {
        _994 = true;
    }
    _994 = _994 && ((g_sasrtPlainFetch >> 6u) & 1u) == 0u;
    vec4 _1111;
    SPIRV_CROSS_BRANCH
    if (_994)
    {
        float _997 = _981.x;
        float _1000 = clamp(_997, 0.0, 1.0);
        bool _1001 = _1000 >= 0.3764705955982208251953125;
        bool _1002 = _1000 >= 0.752941191196441650390625;
        bool _1004 = _1000 >= 0.2509804069995880126953125;
        float _1006 = dk_sel(_1001, (dk_sel(_1002, 0.0078125, 0.00390625)), (dk_sel(_1004, 0.001953125, 0.0009765625)));
        float _1012 = ((_1000 * 261120.0) * _1006) + (dk_sel(_1001, (dk_sel(_1002, (-1024.0), (-256.0))), (dk_sel(_1004, (-64.0), 0.0))));
        float _1023 = _981.y;
        float _1027 = clamp(_1023, 0.0, 1.0);
        bool _1028 = _1027 >= 0.3764705955982208251953125;
        bool _1029 = _1027 >= 0.752941191196441650390625;
        bool _1031 = _1027 >= 0.2509804069995880126953125;
        float _1033 = dk_sel(_1028, (dk_sel(_1029, 0.0078125, 0.00390625)), (dk_sel(_1031, 0.001953125, 0.0009765625)));
        float _1039 = ((_1027 * 261120.0) * _1033) + (dk_sel(_1028, (dk_sel(_1029, (-1024.0), (-256.0))), (dk_sel(_1031, (-64.0), 0.0))));
        float _1051 = _981.z;
        float _1055 = clamp(_1051, 0.0, 1.0);
        bool _1056 = _1055 >= 0.3764705955982208251953125;
        bool _1057 = _1055 >= 0.752941191196441650390625;
        bool _1059 = _1055 >= 0.2509804069995880126953125;
        float _1061 = dk_sel(_1056, (dk_sel(_1057, 0.0078125, 0.00390625)), (dk_sel(_1059, 0.001953125, 0.0009765625)));
        float _1067 = ((_1055 * 261120.0) * _1061) + (dk_sel(_1056, (dk_sel(_1057, (-1024.0), (-256.0))), (dk_sel(_1059, (-64.0), 0.0))));
        float _1079 = _981.w;
        float _1083 = clamp(_1079, 0.0, 1.0);
        bool _1084 = _1083 >= 0.3764705955982208251953125;
        bool _1085 = _1083 >= 0.752941191196441650390625;
        bool _1087 = _1083 >= 0.2509804069995880126953125;
        float _1089 = dk_sel(_1084, (dk_sel(_1085, 0.0078125, 0.00390625)), (dk_sel(_1087, 0.001953125, 0.0009765625)));
        float _1095 = ((_1083 * 261120.0) * _1089) + (dk_sel(_1084, (dk_sel(_1085, (-1024.0), (-256.0))), (dk_sel(_1087, (-64.0), 0.0))));
        vec4 _1110 = vec4(dk_sel(((_982 & 1u) != 0u), ((_1012 + trunc(_1012 * _1006)) * 0.000977517105638980865478515625), (dk_sel(((_984 & 1u) != 0u), ((_997 * 2.0) - 1.0), _997))), dk_sel((((_983 >> 1u) & 1u) != 0u), ((_1039 + trunc(_1039 * _1033)) * 0.000977517105638980865478515625), (dk_sel((((_985 >> 1u) & 1u) != 0u), ((_1023 * 2.0) - 1.0), _1023))), dk_sel((((_983 >> 2u) & 1u) != 0u), ((_1067 + trunc(_1067 * _1061)) * 0.000977517105638980865478515625), (dk_sel((((_985 >> 2u) & 1u) != 0u), ((_1051 * 2.0) - 1.0), _1051))), dk_sel((((_983 >> 3u) & 1u) != 0u), ((_1095 + trunc(_1095 * _1089)) * 0.000977517105638980865478515625), (dk_sel((((_985 >> 3u) & 1u) != 0u), ((_1079 * 2.0) - 1.0), _1079)))) * exp2(float(_988));
        _1111 = _1110;
    }
    else
    {
        _1111 = _981;
    }
    uint _1117 = g_UboShared.v[0u].y & 67108863u;
    vec4 _1123 = texture(dk_tex_b3, _262.xy);
    uint _1125 = g_sasrtConvKnown1 ? (g_sasrtConv1 & 15u) : ((g_UboShared.v[24u].y >> 16u) & 15u);
    uint _1127 = g_sasrtConvKnown1 ? ((g_sasrtConv1 >> 4u) & 7u) : ((g_UboShared.v[24u].y >> 13u) & 7u);
    int _1130 = g_sasrtConvKnown1 ? (int(g_sasrtConv1 << 19u) >> 26) : (int(g_UboShared.v[0u].y << 6u) >> 26);
    bool _1132 = (_1125 | _1127) == 0u;
    bool _1136;
    if (_1132)
    {
        _1136 = _1130 != 0;
    }
    else
    {
        _1136 = true;
    }
    _1136 = _1136 && ((g_sasrtPlainFetch >> 1u) & 1u) == 0u;
    vec4 _1171;
    SPIRV_CROSS_BRANCH
    if (_1136)
    {
        float _1139 = _1123.w;
        float _1143 = clamp(_1139, 0.0, 1.0);
        bool _1144 = _1143 >= 0.3764705955982208251953125;
        bool _1145 = _1143 >= 0.752941191196441650390625;
        bool _1147 = _1143 >= 0.2509804069995880126953125;
        float _1149 = dk_sel(_1144, (dk_sel(_1145, 0.0078125, 0.00390625)), (dk_sel(_1147, 0.001953125, 0.0009765625)));
        float _1155 = ((_1143 * 261120.0) * _1149) + (dk_sel(_1144, (dk_sel(_1145, (-1024.0), (-256.0))), (dk_sel(_1147, (-64.0), 0.0))));
        _1171 = vec4(_183, _183, _183, dk_sel((((_1125 >> 3u) & 1u) != 0u), ((_1155 + trunc(_1155 * _1149)) * 0.000977517105638980865478515625), (dk_sel((((_1127 >> 3u) & 1u) != 0u), ((_1139 * 2.0) - 1.0), _1139)))) * exp2(float(_1130));
    }
    else
    {
        _1171 = _1123;
    }
    vec4 _1177;
    _1177.y = clamp((DK_IN_in_var_TEXCOORD3.w * g_UboPixel.v[250u].x) + (-3.0), 0.0, 1.0);
    float _1183 = dot(DK_IN_in_var_TEXCOORD3.zxy, DK_IN_in_var_TEXCOORD3.zxy);
    vec2 _1194 = _1111.xy + _1111.xy;
    float _1197 = clamp(inversesqrt(abs(_1183)), _306, _305);
    float _1199 = _233.w * _307;
    vec4 _1200;
    _1200.x = _1199;
    vec4 _1203 = vec4(greaterThanEqual(_1200.xxxx, vec4(_814.x, _865.x, _916.x, _967.x)));
    vec4 _1206 = vec4(greaterThanEqual(_1200.xxxx, vec4(_609.x, _660.x, _711.x, _762.x)));
    vec4 _1209 = vec4(greaterThanEqual(_1200.xxxx, vec4(_396.x, _447.x, _498.x, _549.x).xzwy));
    vec2 _1216 = _311.xy * g_UboPixel.v[9u].yx;
    vec4 _1219 = vec4(_1194.x, _1194.y, _1216.x, _1216.y) + vec4(-1.0, -0.5, g_UboPixel.v[252u].z, 0.0).xxyy;
    vec4 _1223 = _1219.xxxy * DK_IN_in_var_TEXCOORD2;
    vec2 _1225 = fract(_1219.zw);
    vec4 _1228 = vec4(_1199, DK_IN_in_var_TEXCOORD3.x * _1197, DK_IN_in_var_TEXCOORD3.y * _1197, DK_IN_in_var_TEXCOORD3.z * _1197);
    vec3 _1233 = (_1223.www * ((DK_IN_in_var_TEXCOORD2.yxz * DK_IN_in_var_TEXCOORD4.zyx) - (DK_IN_in_var_TEXCOORD2.zxy * DK_IN_in_var_TEXCOORD4.yzx).xzy).xyz) + _1223.xzy;
    vec4 _1234 = vec4(_1233.x, _1177.y, _1233.y, _1233.z);
    vec2 _1236 = vec2(1.0) - _1225.xy;
    vec4 _1237 = vec4(_1236.x, _1236.y, _1225.x, _1225.y);
    float _1238 = _1219.x;
    vec4 _1242 = _1237.xxyz * _1237.ywzw;
    float _1243 = _1219.y;
    vec4 _1247 = _1242.zzww * _1206.xyxy;
    vec4 _1252;
    _1252.x = dot(_1242.zx, _1209.wx);
    vec4 _1253 = _1242.wzxy;
    vec4 _1260 = vec4(dot(_1253, _1203.yxzw), _1238 * _1238, _1243 * _1243, dot(_1253, _1206.wzxy));
    vec4 _1264 = _1242.xyxy * _1203.xxyy;
    _1252.z = _1209.z * _1242.y;
    vec2 _1270 = _1260.yx + _1260.zw;
    _1264.x = _1264.x + _1264.w;
    vec2 _1277 = _1264.yz + _1252.xz;
    vec3 _1283 = vec4(_1264.x, _1277.x, _1277.y, _1264.w).xyz + _1247.xzy;
    float _1285 = sqrt(abs(1.0 - _1270.x));
    vec4 _1286;
    _1286.w = _1285;
    vec3 _1291 = _1228.yzw - g_UboPixel.v[22u].xyz;
    float _1296 = (_1285 * DK_IN_in_var_TEXCOORD4.z) + _1233.y;
    float _1300 = _1247.w + _1283.x;
    vec4 _1301;
    _1301.y = _1300;
    vec3 _1302 = _1291.zxy;
    vec2 _1309 = (_1286.ww * DK_IN_in_var_TEXCOORD4.yx) + _1233.zx;
    vec4 _1310 = vec4(_1309.x, _1234.y, 0.0, _1309.y);
    vec2 _1311 = _1309.yx;
    vec2 _1312 = _1311 * _1311;
    _1301.x = (_1283.y + _1270.y) + (_1283.z + (_1209.y * _1242.w));
    float _1319 = clamp(1.0 / DK_IN_in_var_TEXCOORD0.w, _306, _305);
    vec2 _1322 = _1301.yx * vec2(0.5, 0.125);
    vec4 _1323 = vec4(_1322.x, _1312.x, _1312.y, _1322.y);
    vec4 _1325;
    _1325.x = _212 * _1319;
    vec2 _1328 = _1323.xy + _1323.wz;
    vec4 _1329 = vec4(_1325.x, _1325.y, _1328.x, _1328.y);
    vec4 _1336;
    _1336.y = clamp(inversesqrt(abs(dot(_1302, _1302))), _306, _305);
    float _1340 = clamp(inversesqrt(abs(_1328.y + (_1296 * _1296))), _306, _305);
    _1310.z = _1340;
    vec3 _1347 = _1310.wxy * _1310.zzy;
    vec4 _1348 = vec4(_1347.x, _1347.y, _1347.z, 0.0);
    _1348.w = _1340 * _1296;
    vec4 _1356;
    _1356.w = floor(8.0 * _1171.w) + DK_IN_in_var_TEXCOORD6.x;
    _1356.y = clamp(log2(clamp(dot(_1348.wxy, (_1291.xyz * _1336.yyy).zxy), 0.0, 1.0)), _306, _305);
    vec2 _1362 = _1356.wy * _205.wz;
    vec4 _1363 = vec4(_1362.x, 0.0, _1362.y, _1323.w);
    _1363.y = DK_IN_in_var_TEXCOORD6.y;
    vec4 _1376 = texture(dk_tex_b4, _1363.xy);
    uint _1377 = g_UboShared.v[25u].x >> 16u;
    uint _1379 = g_UboShared.v[25u].x >> 13u;
    int _1383 = g_sasrtConvKnown4 ? (int(g_sasrtConv4 << 19u) >> 26) : (int(g_UboShared.v[1u].x << 6u) >> 26);
    bool _1389;
    if (((_1377 & 15u) | (_1379 & 7u)) == 0u)
    {
        _1389 = _1383 != 0;
    }
    else
    {
        _1389 = true;
    }
    _1389 = _1389 && ((g_sasrtPlainFetch >> 4u) & 1u) == 0u;
    vec4 _1422;
    SPIRV_CROSS_BRANCH
    if (_1389)
    {
        float _1392 = _1376.x;
        float _1395 = clamp(_1392, 0.0, 1.0);
        bool _1396 = _1395 >= 0.3764705955982208251953125;
        bool _1397 = _1395 >= 0.752941191196441650390625;
        bool _1399 = _1395 >= 0.2509804069995880126953125;
        float _1401 = dk_sel(_1396, (dk_sel(_1397, 0.0078125, 0.00390625)), (dk_sel(_1399, 0.001953125, 0.0009765625)));
        float _1407 = ((_1395 * 261120.0) * _1401) + (dk_sel(_1396, (dk_sel(_1397, (-1024.0), (-256.0))), (dk_sel(_1399, (-64.0), 0.0))));
        _1422 = vec4(dk_sel(((_1377 & 1u) != 0u), ((_1407 + trunc(_1407 * _1401)) * 0.000977517105638980865478515625), (dk_sel(((_1379 & 1u) != 0u), ((_1392 * 2.0) - 1.0), _1392))), _183, _183, _183) * exp2(float(_1383));
    }
    else
    {
        _1422 = _1376;
    }
    _1329.w = _1422.x;
    vec4 _1429 = texture(dk_tex_b3, vec4(_261, _296, 0.0009765625 * _250, _1183).zy);
    bool _1433;
    if (_1132)
    {
        _1433 = _1130 != 0;
    }
    else
    {
        _1433 = true;
    }
    _1433 = _1433 && ((g_sasrtPlainFetch >> 1u) & 1u) == 0u;
    vec4 _1468;
    SPIRV_CROSS_BRANCH
    if (_1433)
    {
        float _1436 = _1429.w;
        float _1440 = clamp(_1436, 0.0, 1.0);
        bool _1441 = _1440 >= 0.3764705955982208251953125;
        bool _1442 = _1440 >= 0.752941191196441650390625;
        bool _1444 = _1440 >= 0.2509804069995880126953125;
        float _1446 = dk_sel(_1441, (dk_sel(_1442, 0.0078125, 0.00390625)), (dk_sel(_1444, 0.001953125, 0.0009765625)));
        float _1452 = ((_1440 * 261120.0) * _1446) + (dk_sel(_1441, (dk_sel(_1442, (-1024.0), (-256.0))), (dk_sel(_1444, (-64.0), 0.0))));
        _1468 = vec4(_183, _183, _183, dk_sel((((_1125 >> 3u) & 1u) != 0u), ((_1452 + trunc(_1452 * _1446)) * 0.000977517105638980865478515625), (dk_sel((((_1127 >> 3u) & 1u) != 0u), ((_1436 * 2.0) - 1.0), _1436)))) * exp2(float(_1130));
    }
    else
    {
        _1468 = _1429;
    }
    vec3 _1474 = g_UboPixel.v[27u].zyx - DK_IN_in_var_TEXCOORD1.zyx;
    vec4 _1475 = vec4(0.0, _1474.x, _1474.y, _1474.z);
    vec3 _1487 = (g_UboPixel.v[28u].xyz - DK_IN_in_var_TEXCOORD1.xyz).zxy;
    float _1493 = clamp(g_UboPixel.v[32u].x + _1171.w, 0.0, 1.0);
    float _1500 = clamp(4.0 * (0.25 - _1111.z), 0.0, 1.0);
    vec3 _1501 = (g_UboPixel.v[26u].xyz - DK_IN_in_var_TEXCOORD1.xyz).zxy;
    _1475.x = g_UboPixel.v[16u].x * float(g_UboPixel.v[15u].x >= _1468.w);
    bool _1513 = (g_UboPixel.v[255u].x * DK_IN_in_var_TEXCOORD4.w) >= _1493;
    vec4 _1518 = vec4(_1493, clamp(g_UboPixel.v[26u].w * dot(_1501, _1501), 0.0, 1.0), clamp(g_UboPixel.v[27u].w * dot(_1475.ywz, _1475.ywz), 0.0, 1.0), 0.0);
    vec2 _1520 = vec4(_212, _1296, _1319, g_UboPixel.v[32u].x - g_UboPixel.v[250u].y).zw * vec2(0.5, 2.5);
    _1518.w = clamp(g_UboPixel.v[28u].w * dot(_1487, _1487), 0.0, 1.0);
    float _1528 = dot(-_1228.wyz, DK_IN_in_var_TEXCOORD4.zxy);
    vec4 _1534 = _1228;
    _1534.x = DK_IN_in_var_TEXCOORD0.x * _1520.x;
    float _1539 = ((_1328.x - _1300) * g_UboPixel.v[17u].x) + _1300;
    vec3 _1541 = vec3(1.0) - _1518.wyz;
    vec4 _1549 = vec4(_1500, dot(_1348.wxy, _1501), dot(_1348.wxy, _1475.ywz), dot(_1348.wxy, _1487));
    vec4 _1551;
    _1551.y = _1528 + _1528;
    vec3 _1555 = clamp(_1549.wyz * _205.yyy, vec3(0.0), vec3(1.0));
    float _1557 = _1539 + ((1.0 - _1539) * _1347.z);
    vec4 _1558;
    _1558.x = _1557;
    _1329.z = 0.5 * _1557;
    vec3 _1569 = _1329.xzw + vec3(0.5, 0.5, -1.0);
    vec4 _1572 = vec4(_1475.x, _1555.x, _1555.y, _1555.z).xywz * vec4(_1518.x, _1541.x, _1541.y, _1541.z).xywz;
    float _1574 = _1569.z * float(_1513);
    vec4 _1575 = _1549;
    _1575.z = _1574;
    float _1577 = _1574 + 1.0;
    _1575.w = clamp(_1572.x + _1520.y, 0.0, 1.0);
    float _1582 = _1500 * _1577;
    _1575.y = _1582;
    vec2 _1586 = _1575.zx * _1575.xw;
    vec4 _1589;
    _1589.w = float(!(_1513));
    vec2 _1591 = vec4(_1534.x, _1586.x, _1586.y, _1534.w).xy + vec2(0.5, 1.0);
    vec4 _1592 = vec4(_1591.x, 0.0, _1591.y, _1589.w);
    _1592.y = 1.0 - _1569.x;
    vec4 _1607 = texture(dk_tex_b5, DK_IN_in_var_TEXCOORD6.zw);
    uint _1608 = g_UboShared.v[25u].y >> 16u;
    uint _1610 = g_UboShared.v[25u].y >> 13u;
    int _1614 = g_sasrtConvKnown5 ? (int(g_sasrtConv5 << 19u) >> 26) : (int(g_UboShared.v[1u].y << 6u) >> 26);
    bool _1620;
    if (((_1608 & 15u) | (_1610 & 7u)) == 0u)
    {
        _1620 = _1614 != 0;
    }
    else
    {
        _1620 = true;
    }
    _1620 = _1620 && ((g_sasrtPlainFetch >> 5u) & 1u) == 0u;
    vec4 _1653;
    SPIRV_CROSS_BRANCH
    if (_1620)
    {
        float _1623 = _1607.x;
        float _1626 = clamp(_1623, 0.0, 1.0);
        bool _1627 = _1626 >= 0.3764705955982208251953125;
        bool _1628 = _1626 >= 0.752941191196441650390625;
        bool _1630 = _1626 >= 0.2509804069995880126953125;
        float _1632 = dk_sel(_1627, (dk_sel(_1628, 0.0078125, 0.00390625)), (dk_sel(_1630, 0.001953125, 0.0009765625)));
        float _1638 = ((_1626 * 261120.0) * _1632) + (dk_sel(_1627, (dk_sel(_1628, (-1024.0), (-256.0))), (dk_sel(_1630, (-64.0), 0.0))));
        _1653 = vec4(dk_sel(((_1608 & 1u) != 0u), ((_1638 + trunc(_1638 * _1632)) * 0.000977517105638980865478515625), (dk_sel(((_1610 & 1u) != 0u), ((_1623 * 2.0) - 1.0), _1623))), _183, _183, _183) * exp2(float(_1614));
    }
    else
    {
        _1653 = _1607;
    }
    vec4 _1655;
    _1655.y = _1653.x;
    vec4 _1666 = texture(dk_tex_b6, (((-_1551.yyy) * DK_IN_in_var_TEXCOORD4.xyz) - _1534.yzw).xyz);
    uint _1667 = g_UboShared.v[25u].w >> 16u;
    uint _1668 = _1667 & 15u;
    uint _1669 = g_UboShared.v[25u].w >> 13u;
    uint _1670 = _1669 & 7u;
    int _1673 = ((g_sasrtExp973 >> 7u) != 0u) ? (int(g_sasrtExp973 << 26u) >> 26) : (int(g_UboShared.v[17u].w << 6u) >> 26);
    bool _1679;
    if ((_1668 | _1670) == 0u)
    {
        _1679 = _1673 != 0;
    }
    else
    {
        _1679 = true;
    }
    _1679 = _1679 && ((g_sasrtPlainFetch >> 7u) & 1u) == 0u;
    vec4 _1768;
    SPIRV_CROSS_BRANCH
    if (_1679)
    {
        float _1682 = _1666.x;
        float _1685 = clamp(_1682, 0.0, 1.0);
        bool _1686 = _1685 >= 0.3764705955982208251953125;
        bool _1687 = _1685 >= 0.752941191196441650390625;
        bool _1689 = _1685 >= 0.2509804069995880126953125;
        float _1691 = dk_sel(_1686, (dk_sel(_1687, 0.0078125, 0.00390625)), (dk_sel(_1689, 0.001953125, 0.0009765625)));
        float _1697 = ((_1685 * 261120.0) * _1691) + (dk_sel(_1686, (dk_sel(_1687, (-1024.0), (-256.0))), (dk_sel(_1689, (-64.0), 0.0))));
        float _1708 = _1666.y;
        float _1712 = clamp(_1708, 0.0, 1.0);
        bool _1713 = _1712 >= 0.3764705955982208251953125;
        bool _1714 = _1712 >= 0.752941191196441650390625;
        bool _1716 = _1712 >= 0.2509804069995880126953125;
        float _1718 = dk_sel(_1713, (dk_sel(_1714, 0.0078125, 0.00390625)), (dk_sel(_1716, 0.001953125, 0.0009765625)));
        float _1724 = ((_1712 * 261120.0) * _1718) + (dk_sel(_1713, (dk_sel(_1714, (-1024.0), (-256.0))), (dk_sel(_1716, (-64.0), 0.0))));
        float _1736 = _1666.z;
        float _1740 = clamp(_1736, 0.0, 1.0);
        bool _1741 = _1740 >= 0.3764705955982208251953125;
        bool _1742 = _1740 >= 0.752941191196441650390625;
        bool _1744 = _1740 >= 0.2509804069995880126953125;
        float _1746 = dk_sel(_1741, (dk_sel(_1742, 0.0078125, 0.00390625)), (dk_sel(_1744, 0.001953125, 0.0009765625)));
        float _1752 = ((_1740 * 261120.0) * _1746) + (dk_sel(_1741, (dk_sel(_1742, (-1024.0), (-256.0))), (dk_sel(_1744, (-64.0), 0.0))));
        _1768 = vec4(dk_sel(((_1667 & 1u) != 0u), ((_1697 + trunc(_1697 * _1691)) * 0.000977517105638980865478515625), (dk_sel(((_1669 & 1u) != 0u), ((_1682 * 2.0) - 1.0), _1682))), dk_sel((((_1668 >> 1u) & 1u) != 0u), ((_1724 + trunc(_1724 * _1718)) * 0.000977517105638980865478515625), (dk_sel((((_1670 >> 1u) & 1u) != 0u), ((_1708 * 2.0) - 1.0), _1708))), dk_sel((((_1668 >> 2u) & 1u) != 0u), ((_1752 + trunc(_1752 * _1746)) * 0.000977517105638980865478515625), (dk_sel((((_1670 >> 2u) & 1u) != 0u), ((_1736 * 2.0) - 1.0), _1736))), _183) * exp2(float(_1673));
    }
    else
    {
        _1768 = _1666;
    }
    vec4 _1769 = vec4(_1768.x, _1655.y, _1768.y, _1768.z);
    vec4 _1780 = texture(dk_tex_b7, DK_IN_in_var_TEXCOORD6.xy);
    uint _1781 = g_UboShared.v[24u].w >> 16u;
    uint _1782 = _1781 & 15u;
    uint _1783 = g_UboShared.v[24u].w >> 13u;
    uint _1784 = _1783 & 7u;
    int _1787 = g_sasrtConvKnown3 ? (int(g_sasrtConv3 << 19u) >> 26) : (int(g_UboShared.v[0u].w << 6u) >> 26);
    bool _1793;
    if ((_1782 | _1784) == 0u)
    {
        _1793 = _1787 != 0;
    }
    else
    {
        _1793 = true;
    }
    _1793 = _1793 && ((g_sasrtPlainFetch >> 3u) & 1u) == 0u;
    vec4 _1910;
    SPIRV_CROSS_BRANCH
    if (_1793)
    {
        float _1796 = _1780.x;
        float _1799 = clamp(_1796, 0.0, 1.0);
        bool _1800 = _1799 >= 0.3764705955982208251953125;
        bool _1801 = _1799 >= 0.752941191196441650390625;
        bool _1803 = _1799 >= 0.2509804069995880126953125;
        float _1805 = dk_sel(_1800, (dk_sel(_1801, 0.0078125, 0.00390625)), (dk_sel(_1803, 0.001953125, 0.0009765625)));
        float _1811 = ((_1799 * 261120.0) * _1805) + (dk_sel(_1800, (dk_sel(_1801, (-1024.0), (-256.0))), (dk_sel(_1803, (-64.0), 0.0))));
        float _1822 = _1780.y;
        float _1826 = clamp(_1822, 0.0, 1.0);
        bool _1827 = _1826 >= 0.3764705955982208251953125;
        bool _1828 = _1826 >= 0.752941191196441650390625;
        bool _1830 = _1826 >= 0.2509804069995880126953125;
        float _1832 = dk_sel(_1827, (dk_sel(_1828, 0.0078125, 0.00390625)), (dk_sel(_1830, 0.001953125, 0.0009765625)));
        float _1838 = ((_1826 * 261120.0) * _1832) + (dk_sel(_1827, (dk_sel(_1828, (-1024.0), (-256.0))), (dk_sel(_1830, (-64.0), 0.0))));
        float _1850 = _1780.z;
        float _1854 = clamp(_1850, 0.0, 1.0);
        bool _1855 = _1854 >= 0.3764705955982208251953125;
        bool _1856 = _1854 >= 0.752941191196441650390625;
        bool _1858 = _1854 >= 0.2509804069995880126953125;
        float _1860 = dk_sel(_1855, (dk_sel(_1856, 0.0078125, 0.00390625)), (dk_sel(_1858, 0.001953125, 0.0009765625)));
        float _1866 = ((_1854 * 261120.0) * _1860) + (dk_sel(_1855, (dk_sel(_1856, (-1024.0), (-256.0))), (dk_sel(_1858, (-64.0), 0.0))));
        float _1878 = _1780.w;
        float _1882 = clamp(_1878, 0.0, 1.0);
        bool _1883 = _1882 >= 0.3764705955982208251953125;
        bool _1884 = _1882 >= 0.752941191196441650390625;
        bool _1886 = _1882 >= 0.2509804069995880126953125;
        float _1888 = dk_sel(_1883, (dk_sel(_1884, 0.0078125, 0.00390625)), (dk_sel(_1886, 0.001953125, 0.0009765625)));
        float _1894 = ((_1882 * 261120.0) * _1888) + (dk_sel(_1883, (dk_sel(_1884, (-1024.0), (-256.0))), (dk_sel(_1886, (-64.0), 0.0))));
        vec4 _1909 = vec4(dk_sel(((_1781 & 1u) != 0u), ((_1811 + trunc(_1811 * _1805)) * 0.000977517105638980865478515625), (dk_sel(((_1783 & 1u) != 0u), ((_1796 * 2.0) - 1.0), _1796))), dk_sel((((_1782 >> 1u) & 1u) != 0u), ((_1838 + trunc(_1838 * _1832)) * 0.000977517105638980865478515625), (dk_sel((((_1784 >> 1u) & 1u) != 0u), ((_1822 * 2.0) - 1.0), _1822))), dk_sel((((_1782 >> 2u) & 1u) != 0u), ((_1866 + trunc(_1866 * _1860)) * 0.000977517105638980865478515625), (dk_sel((((_1784 >> 2u) & 1u) != 0u), ((_1850 * 2.0) - 1.0), _1850))), dk_sel((((_1782 >> 3u) & 1u) != 0u), ((_1894 + trunc(_1894 * _1888)) * 0.000977517105638980865478515625), (dk_sel((((_1784 >> 3u) & 1u) != 0u), ((_1878 * 2.0) - 1.0), _1878)))) * exp2(float(_1787));
        _1910 = _1909;
    }
    else
    {
        _1910 = _1780;
    }
    vec4 _1922 = texture(dk_tex_b8, _1592.xy);
    uint _1923 = g_UboShared.v[24u].z >> 16u;
    uint _1924 = _1923 & 15u;
    uint _1925 = g_UboShared.v[24u].z >> 13u;
    uint _1926 = _1925 & 7u;
    int _1929 = g_sasrtConvKnown2 ? (int(g_sasrtConv2 << 19u) >> 26) : (int(g_UboShared.v[0u].z << 6u) >> 26);
    bool _1935;
    if ((_1924 | _1926) == 0u)
    {
        _1935 = _1929 != 0;
    }
    else
    {
        _1935 = true;
    }
    _1935 = _1935 && ((g_sasrtPlainFetch >> 2u) & 1u) == 0u;
    vec4 _2052;
    SPIRV_CROSS_BRANCH
    if (_1935)
    {
        float _1938 = _1922.x;
        float _1941 = clamp(_1938, 0.0, 1.0);
        bool _1942 = _1941 >= 0.3764705955982208251953125;
        bool _1943 = _1941 >= 0.752941191196441650390625;
        bool _1945 = _1941 >= 0.2509804069995880126953125;
        float _1947 = dk_sel(_1942, (dk_sel(_1943, 0.0078125, 0.00390625)), (dk_sel(_1945, 0.001953125, 0.0009765625)));
        float _1953 = ((_1941 * 261120.0) * _1947) + (dk_sel(_1942, (dk_sel(_1943, (-1024.0), (-256.0))), (dk_sel(_1945, (-64.0), 0.0))));
        float _1964 = _1922.y;
        float _1968 = clamp(_1964, 0.0, 1.0);
        bool _1969 = _1968 >= 0.3764705955982208251953125;
        bool _1970 = _1968 >= 0.752941191196441650390625;
        bool _1972 = _1968 >= 0.2509804069995880126953125;
        float _1974 = dk_sel(_1969, (dk_sel(_1970, 0.0078125, 0.00390625)), (dk_sel(_1972, 0.001953125, 0.0009765625)));
        float _1980 = ((_1968 * 261120.0) * _1974) + (dk_sel(_1969, (dk_sel(_1970, (-1024.0), (-256.0))), (dk_sel(_1972, (-64.0), 0.0))));
        float _1992 = _1922.z;
        float _1996 = clamp(_1992, 0.0, 1.0);
        bool _1997 = _1996 >= 0.3764705955982208251953125;
        bool _1998 = _1996 >= 0.752941191196441650390625;
        bool _2000 = _1996 >= 0.2509804069995880126953125;
        float _2002 = dk_sel(_1997, (dk_sel(_1998, 0.0078125, 0.00390625)), (dk_sel(_2000, 0.001953125, 0.0009765625)));
        float _2008 = ((_1996 * 261120.0) * _2002) + (dk_sel(_1997, (dk_sel(_1998, (-1024.0), (-256.0))), (dk_sel(_2000, (-64.0), 0.0))));
        float _2020 = _1922.w;
        float _2024 = clamp(_2020, 0.0, 1.0);
        bool _2025 = _2024 >= 0.3764705955982208251953125;
        bool _2026 = _2024 >= 0.752941191196441650390625;
        bool _2028 = _2024 >= 0.2509804069995880126953125;
        float _2030 = dk_sel(_2025, (dk_sel(_2026, 0.0078125, 0.00390625)), (dk_sel(_2028, 0.001953125, 0.0009765625)));
        float _2036 = ((_2024 * 261120.0) * _2030) + (dk_sel(_2025, (dk_sel(_2026, (-1024.0), (-256.0))), (dk_sel(_2028, (-64.0), 0.0))));
        vec4 _2051 = vec4(dk_sel(((_1923 & 1u) != 0u), ((_1953 + trunc(_1953 * _1947)) * 0.000977517105638980865478515625), (dk_sel(((_1925 & 1u) != 0u), ((_1938 * 2.0) - 1.0), _1938))), dk_sel((((_1924 >> 1u) & 1u) != 0u), ((_1980 + trunc(_1980 * _1974)) * 0.000977517105638980865478515625), (dk_sel((((_1926 >> 1u) & 1u) != 0u), ((_1964 * 2.0) - 1.0), _1964))), dk_sel((((_1924 >> 2u) & 1u) != 0u), ((_2008 + trunc(_2008 * _2002)) * 0.000977517105638980865478515625), (dk_sel((((_1926 >> 2u) & 1u) != 0u), ((_1992 * 2.0) - 1.0), _1992))), dk_sel((((_1924 >> 3u) & 1u) != 0u), ((_2036 + trunc(_2036 * _2030)) * 0.000977517105638980865478515625), (dk_sel((((_1926 >> 3u) & 1u) != 0u), ((_2020 * 2.0) - 1.0), _2020)))) * exp2(float(_1929));
        _2052 = _2051;
    }
    else
    {
        _2052 = _1922;
    }
    vec4 _2056;
    _2056.w = g_UboPixel.v[0u].x;
    vec4 _2073;
    _2073.z = clamp(dot(_1348.wxy, -g_UboPixel.v[24u].zxy), 0.0, 1.0);
    _2073.w = clamp(dot(_1348.wxy, -g_UboPixel.v[25u].zxy), 0.0, 1.0);
    float _2084 = clamp(dot(_1348.wxy, -g_UboPixel.v[22u].zxy), 0.0, 1.0);
    _1558.w = _2084;
    _2073.x = clamp(dot(_1348.wxy, -g_UboPixel.v[23u].zxy), 0.0, 1.0);
    vec4 _2096 = _1111;
    _2096.z = clamp(DK_IN_in_var_COLOR0.w + (0.25 * DK_IN_in_var_TEXCOORD4.w), 0.0, 1.0);
    vec3 _2108 = (_2073.xxx * g_UboPixel.v[19u].xyz).xzy;
    float _2131 = 1.0 - _2052.w;
    vec4 _2132;
    _2132.x = _2131;
    float _2140 = _1582 * _2131;
    vec3 _2163 = (_1768.xzy * g_UboPixel.v[33u].xxx).zyx * _1575.yyx;
    vec4 _2164 = vec4(0.0, _2163.x, _2163.y, _2163.z);
    _1769.x = float(_2084 > g_UboPixel.v[252u].z);
    _2164.x = _1577 * _2163.z;
    vec3 _2178 = _1586.yyy * g_UboPixel.v[35u].xyz;
    float _2180 = exp2(_1362.y);
    _2096.y = clamp(_2180 + _2180, 0.0, 1.0);
    vec3 _2196 = ((_2178.xzy * _1592.www).xyz * _2096.www) + (_2164.xzy * _2132.xxx).xyz;
    vec4 _2197 = vec4(_2196.x, _2196.y, _2196.z, 0.0);
    vec2 _2200 = _2096.yz * _1769.xy;
    _2197.w = clamp(_2140 + ((_1111.w - _2140) * (1.0 - _1500)), 0.0, 1.0) * _2200.x;
    vec3 _2213 = (((((_1910.xzy * g_UboPixel.v[34u].xzy) - _1910.xzy).xyz * _1910.www) + _1910.xzy).xzy - _2200.yyy).xzy;
    vec3 _2236 = (clamp((_1592.zzz * DK_IN_in_var_COLOR0.xyz).xyz * (((_2052.xzy - _2213).xyz * _2052.www) + _2213).xzy, vec3(0.0), vec3(1.0)).xyz * ((_1572.www * g_UboPixel.v[29u].xzy) + ((_1572.zzz * g_UboPixel.v[30u].xyz) + ((_1572.yyy * g_UboPixel.v[31u].xzy) + (((_2073.zzz * g_UboPixel.v[20u].xzy) + ((_2073.www * g_UboPixel.v[21u].xyz) + ((((_1558.www * g_UboPixel.v[18u].xzy) - _2108).xyz * _1558.xxx) + _2108).xzy).xzy).xzy + _190.xyz).xzy).xzy).xzy).xzy) + ((((_2197.www * g_UboPixel.v[18u].xyz).xzy * _1569.yyy).xyz * g_UboPixel.v[18u].www) + _2197.xyz).xzy;
    vec3 _2244 = ((DK_IN_in_var_COLOR1.xzy - _2236.xzy).xzy * DK_IN_in_var_COLOR1.www) + _2236.xyz;
    vec4 _2245 = vec4(_2244.x, _2244.y, _2244.z, _2056.w);
    float _2250 = uintBitsToFloat(g_UboShared.v[34u].z);
    if (!((g_banjoAlphaFunc != 0u) ? (dk_sel((DK_ALPHA_FUNC == 0u), false, (dk_sel((DK_ALPHA_FUNC == 1u), (g_UboPixel.v[0u].x < _2250), (dk_sel((DK_ALPHA_FUNC == 2u), (g_UboPixel.v[0u].x == _2250), (dk_sel((DK_ALPHA_FUNC == 3u), (g_UboPixel.v[0u].x <= _2250), (dk_sel((DK_ALPHA_FUNC == 4u), (g_UboPixel.v[0u].x > _2250), (dk_sel((DK_ALPHA_FUNC == 5u), (g_UboPixel.v[0u].x != _2250), (dk_sel((DK_ALPHA_FUNC == 6u), (g_UboPixel.v[0u].x >= _2250), true)))))))))))))) : dk_alpha_pass(g_UboShared.v[34u].w, g_UboPixel.v[0u].x, _2250)))
    {
        discard;
    }
    bool _2277;
    if (_150)
    {
        _2277 = g_UboPixel.v[0u].x <= 0.0;
    }
    else
    {
        _2277 = false;
    }
    bool _2284;
    if (_2277)
    {
        _2284 = !any(isnan(_2244.xyz));
    }
    else
    {
        _2284 = false;
    }
    bool _2293;
    if (!_2284)
    {
        bool _2292;
        if (_151)
        {
            _2292 = all(lessThanEqual(_2245, vec4(0.0)));
        }
        else
        {
            _2292 = false;
        }
        _2293 = _2292;
    }
    else
    {
        _2293 = true;
    }
    if (_2293)
    {
        discard;
    }
    uint _2296 = g_banjoTargetBias & 63u;
    bool _2297 = _2296 != 0u;
    float _2306;
    if (_2297)
    {
        _2306 = pow(2.0, float(int(_2296 << 26u) >> 26));
    }
    else
    {
        _2306 = 1.0;
    }
    vec4 _2313;
    if (dk_sel(_2297, _152, false))
    {
        vec3 _2311 = _2244.xyz * _2306;
        _2313 = vec4(_2311.x, _2311.y, _2311.z, _2056.w);
    }
    else
    {
        _2313 = _2245;
    }
    uint _2314 = g_banjoTargetGamma & 1u;
    vec4 _2335;
    if (_2314 != 0u)
    {
        vec3 _2320 = clamp(_2313.xyz, vec3(0.0), vec3(1.0)) * 1024.0;
        vec3 _2333 = mix(mix(mix(_2320, (_2320 + vec3(64.0)) * vec3(0.5), greaterThanEqual(_2320, vec3(64.0))), (_2320 + vec3(256.0)) * vec3(0.25), greaterThanEqual(_2320, vec3(128.0))), (_2320 + vec3(1024.0)) * vec3(0.125), greaterThanEqual(_2320, vec3(512.0))) * vec3(0.0039215688593685626983642578125);
        _2335 = vec4(_2333.x, _2333.y, _2333.z, _2313.w);
    }
    else
    {
        _2335 = _2313;
    }
    vec4 _2342;
    if (_2297)
    {
        vec4 _2341 = _2335;
        _2341.w = clamp(_2335.w * _2306, 0.0, 1.0);
        _2342 = _2341;
    }
    else
    {
        _2342 = _2335;
    }
    uint _2344 = g_banjoOutputTrim & 1u;
    uint _2346 = g_banjoOutputTrim & 2u;
    uint _2348 = g_banjoOutputTrim & 4u;
    uint _2350 = g_banjoOutputTrim & 8u;
    out_var_SV_Target0 = mix(_2342, vec4(dk_sel(_153, 60000.0, 0.0)), bvec4(_2344 != 0u, _2346 != 0u, _2348 != 0u, _2350 != 0u));
    if (g_banjoTxq == 2u && g_dkTxqBad)
    {
        out_var_SV_Target0 = vec4(1.0, 0.0, 1.0, 1.0);
    }
    if (((g_ult7e3 >> 0u) & 1u) != 0u) { out_var_SV_Target0 = dk_clamp7e3(out_var_SV_Target0); }
}

