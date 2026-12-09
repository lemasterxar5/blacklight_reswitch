#version 460
// =====================================================================================================================
// ps_0942FFAEAA06613D, hand-written shadow footprint (prototype-nx, 2026-11-29). run30: 1.40 ms a frame, 11.7 draws.
// =====================================================================================================================
// banjo-dk ubo=0xe ssbo=0x0 tex=0 texb=0:0:384:2,1:0:384,2:12:396,3:8:392,4:4:388,5:16:400,6:0:65535 txq=0x40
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
const bool _137 = (g_banjoBlendSkip == 1u);
const bool _138 = (g_banjoBlendSkip == 2u);
const bool _139 = (g_banjoTargetBiasRgb != 0u);
const bool _140 = (g_banjoTrimPoison != 0u);
float _165;
vec4 _166;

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
layout(location = 7) in vec4 in_var_TEXCOORD7;
layout(location = 8) in vec4 in_var_TEXCOORD8;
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
#define DK_IN_in_var_TEXCOORD7 (((g_banjoPsZeroIn & 128u) != 0u) ? vec4(0.0) : in_var_TEXCOORD7)
#define DK_IN_in_var_TEXCOORD8 (((g_banjoPsZeroIn & 256u) != 0u) ? vec4(0.0) : in_var_TEXCOORD8)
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
    vec4 _174 = DK_IN_in_var_TEXCOORD6;
    vec4 _175 = DK_IN_in_var_TEXCOORD7;
    vec4 _176 = DK_IN_in_var_TEXCOORD8;
    vec4 _187 = vec4(0.5, 0.125, g_UboPixel.v[255u].zw);
    vec4 _217 = (DK_IN_in_var_TEXCOORD1.xxxx * g_UboPixel.v[11u].yxzw) + ((DK_IN_in_var_TEXCOORD1.yyyy * g_UboPixel.v[12u].yxzw) + ((DK_IN_in_var_TEXCOORD1.zzzz * g_UboPixel.v[13u].yxwz) + (DK_IN_in_var_TEXCOORD1.wwww * g_UboPixel.v[14u].yxzw).xywz).xywz);
    vec4 _240 = vec4(greaterThan(g_UboPixel.v[3u].zyxw, max(abs(g_UboPixel.v[1u].wzyx - _217.yyyy), abs(g_UboPixel.v[2u].wzyx - _217.xxxx) * g_UboPixel.v[10u].xxxx).yzwx));
    vec3 _270 = mix(mix(mix(mix(g_UboPixel.v[4u].yxz, g_UboPixel.v[5u].yxz, greaterThan(_240.zzz, vec3(0.0))).xyz, g_UboPixel.v[6u].yxz, greaterThan(_240.yyy, vec3(0.0))).xyz, g_UboPixel.v[7u].yxz, greaterThan(_240.xxx, vec3(0.0))).xyz, g_UboPixel.v[8u].yxz, greaterThan(_240.www, vec3(0.0)));
    float _281 = uintBitsToFloat(g_UboShared.v[83u].w);
    float _282 = -_281;
    float _283 = clamp(1.0 / _217.w, _282, _281);
    _175.w = _283;
    vec2 _287 = ((_217.xy + _270.xy).xy * _270.zz).xy * _175.ww;
    uint _292 = g_UboShared.v[24u].x + 2u;
    vec2 _293 = _287.yx;
    uint _294 = g_UboShared.v[0u].x & 67108863u;
    uint _303 = g_sasrtOneX ? 0u : ((g_UboShared.v[0u].x >> 26u) & 7u);
    vec2 _318 = vec2(dk_sel((_303 == 1u), 0.666666686534881591796875, (dk_sel((_303 == 2u), 1.5, (dk_sel((_303 == 3u), 2.0, (dk_sel((_303 == 4u), (float(g_UboShared.v[84u].w & 65535u) / 720.0), (dk_sel((_303 == 5u), 4.0, (dk_sel((_303 == 6u), (float(g_UboShared.v[84u].w >> 16u) / 720.0), (dk_sel((_303 == 7u), 1.33333337306976318359375, 1.0))))))))))))));
    // ---- hand-written (prototype-nx 2026-11-29, tools/hand_shadow_taps.py): the soft-shadow footprint, 12 taps at the texel
    // size worked out once, issued together, then converted under one uniform branch per group (same values as the translation).
    vec2 hs_ts = vec2(uvec2(roundEven(vec2(uvec2(((g_banjoTxq == 1u) ? ivec2(g_UboTexSize.v[6u].xy) : ((g_banjoTxq == 2u) ? dk_txq_check(ivec2(g_UboTexSize.v[6u].xy), textureSize(dk_tex_b6, 0)) : textureSize(dk_tex_b6, 0))))) / _318)));
    vec4 _326 = texture(dk_tex_b0, _293 + (vec2(-0.5, 0.5) / hs_ts));
    vec4 _386 = texture(dk_tex_b0, _293 + (vec2(0.5) / hs_ts));
    vec4 _438 = texture(dk_tex_b1, _293 + (vec2(-0.5, 1.5) / hs_ts));
    vec4 _495 = texture(dk_tex_b1, _293 + (vec2(0.5, 1.5) / hs_ts));
    vec4 _547 = texture(dk_tex_b0, _293 + (vec2(-0.5) / hs_ts));
    vec4 _598 = texture(dk_tex_b0, _293 + (vec2(0.5, -0.5) / hs_ts));
    vec4 _649 = texture(dk_tex_b1, _293 + (vec2(-0.5, -1.5) / hs_ts));
    vec4 _700 = texture(dk_tex_b1, _293 + (vec2(0.5, -1.5) / hs_ts));
    vec4 _752 = texture(dk_tex_b1, _293 + (vec2(-1.5, -0.5) / hs_ts));
    vec4 _803 = texture(dk_tex_b1, _293 + (vec2(-1.5, 0.5) / hs_ts));
    vec4 _854 = texture(dk_tex_b1, _293 + (vec2(1.5, 0.5) / hs_ts));
    vec4 _905 = texture(dk_tex_b1, _293 + (vec2(1.5, -0.5) / hs_ts));
    uint _327 = g_UboShared.v[24u].x >> 16u;
    uint _329 = g_UboShared.v[24u].x >> 13u;
    int _333 = g_sasrtConvKnown0 ? (int(g_sasrtConv0 << 19u) >> 26) : (int(g_UboShared.v[0u].x << 6u) >> 26);
    bool _335 = ((_327 & 15u) | (_329 & 7u)) == 0u;
    uint _439 = g_UboShared.v[24u].x >> 16u;
    uint _441 = g_UboShared.v[24u].x >> 13u;
    bool _444 = ((_439 & 15u) | (_441 & 7u)) == 0u;
    vec4 _372 = _326;
    vec4 _423 = _386;
    vec4 _481 = _438;
    vec4 _532 = _495;
    vec4 _584 = _547;
    vec4 _635 = _598;
    vec4 _686 = _649;
    vec4 _737 = _700;
    vec4 _789 = _752;
    vec4 _840 = _803;
    vec4 _891 = _854;
    vec4 _942 = _905;
    SPIRV_CROSS_BRANCH
    if (((_335) ? (_333 != 0) : true) && (!g_vivaRound || ((g_sasrtPlainFetch >> 0u) & 1u) == 0u))
    {
        _372.x = hs_conv1(_326.x, ((_327 & 1u) != 0u), ((_329 & 1u) != 0u)) * exp2(float(_333));
        _423.x = hs_conv1(_386.x, ((_327 & 1u) != 0u), ((_329 & 1u) != 0u)) * exp2(float(_333));
        _584.x = hs_conv1(_547.x, ((_327 & 1u) != 0u), ((_329 & 1u) != 0u)) * exp2(float(_333));
        _635.x = hs_conv1(_598.x, ((_327 & 1u) != 0u), ((_329 & 1u) != 0u)) * exp2(float(_333));
    }
    SPIRV_CROSS_BRANCH
    if (((_444) ? (_333 != 0) : true) && ((g_sasrtPlainFetch >> 0u) & 1u) == 0u)
    {
        _481.x = hs_conv1(_438.x, ((_439 & 1u) != 0u), ((_441 & 1u) != 0u)) * exp2(float(_333));
        _532.x = hs_conv1(_495.x, ((_439 & 1u) != 0u), ((_441 & 1u) != 0u)) * exp2(float(_333));
        _686.x = hs_conv1(_649.x, ((_439 & 1u) != 0u), ((_441 & 1u) != 0u)) * exp2(float(_333));
        _737.x = hs_conv1(_700.x, ((_439 & 1u) != 0u), ((_441 & 1u) != 0u)) * exp2(float(_333));
        _789.x = hs_conv1(_752.x, ((_439 & 1u) != 0u), ((_441 & 1u) != 0u)) * exp2(float(_333));
        _840.x = hs_conv1(_803.x, ((_439 & 1u) != 0u), ((_441 & 1u) != 0u)) * exp2(float(_333));
        _891.x = hs_conv1(_854.x, ((_439 & 1u) != 0u), ((_441 & 1u) != 0u)) * exp2(float(_333));
        _942.x = hs_conv1(_905.x, ((_439 & 1u) != 0u), ((_441 & 1u) != 0u)) * exp2(float(_333));
    }
    vec4 _956 = texture(dk_tex_b2, (DK_IN_in_var_TEXCOORD5.zw * g_UboPixel.v[25u].xx).xy);
    uint _957 = g_UboShared.v[24u].w >> 16u;
    uint _958 = _957 & 15u;
    uint _959 = g_UboShared.v[24u].w >> 13u;
    uint _960 = _959 & 7u;
    int _963 = g_sasrtConvKnown3 ? (int(g_sasrtConv3 << 19u) >> 26) : (int(g_UboShared.v[0u].w << 6u) >> 26);
    bool _969;
    if ((_958 | _960) == 0u)
    {
        _969 = _963 != 0;
    }
    else
    {
        _969 = true;
    }
    _969 = _969 && ((g_sasrtPlainFetch >> 3u) & 1u) == 0u;
    vec4 _1058;
    SPIRV_CROSS_BRANCH
    if (_969)
    {
        float _972 = _956.x;
        float _975 = clamp(_972, 0.0, 1.0);
        bool _976 = _975 >= 0.3764705955982208251953125;
        bool _977 = _975 >= 0.752941191196441650390625;
        bool _979 = _975 >= 0.2509804069995880126953125;
        float _981 = dk_sel(_976, (dk_sel(_977, 0.0078125, 0.00390625)), (dk_sel(_979, 0.001953125, 0.0009765625)));
        float _987 = ((_975 * 261120.0) * _981) + (dk_sel(_976, (dk_sel(_977, (-1024.0), (-256.0))), (dk_sel(_979, (-64.0), 0.0))));
        float _998 = _956.y;
        float _1002 = clamp(_998, 0.0, 1.0);
        bool _1003 = _1002 >= 0.3764705955982208251953125;
        bool _1004 = _1002 >= 0.752941191196441650390625;
        bool _1006 = _1002 >= 0.2509804069995880126953125;
        float _1008 = dk_sel(_1003, (dk_sel(_1004, 0.0078125, 0.00390625)), (dk_sel(_1006, 0.001953125, 0.0009765625)));
        float _1014 = ((_1002 * 261120.0) * _1008) + (dk_sel(_1003, (dk_sel(_1004, (-1024.0), (-256.0))), (dk_sel(_1006, (-64.0), 0.0))));
        float _1026 = _956.z;
        float _1030 = clamp(_1026, 0.0, 1.0);
        bool _1031 = _1030 >= 0.3764705955982208251953125;
        bool _1032 = _1030 >= 0.752941191196441650390625;
        bool _1034 = _1030 >= 0.2509804069995880126953125;
        float _1036 = dk_sel(_1031, (dk_sel(_1032, 0.0078125, 0.00390625)), (dk_sel(_1034, 0.001953125, 0.0009765625)));
        float _1042 = ((_1030 * 261120.0) * _1036) + (dk_sel(_1031, (dk_sel(_1032, (-1024.0), (-256.0))), (dk_sel(_1034, (-64.0), 0.0))));
        _1058 = vec4(dk_sel(((_957 & 1u) != 0u), ((_987 + trunc(_987 * _981)) * 0.000977517105638980865478515625), (dk_sel(((_959 & 1u) != 0u), ((_972 * 2.0) - 1.0), _972))), dk_sel((((_958 >> 1u) & 1u) != 0u), ((_1014 + trunc(_1014 * _1008)) * 0.000977517105638980865478515625), (dk_sel((((_960 >> 1u) & 1u) != 0u), ((_998 * 2.0) - 1.0), _998))), dk_sel((((_958 >> 2u) & 1u) != 0u), ((_1042 + trunc(_1042 * _1036)) * 0.000977517105638980865478515625), (dk_sel((((_960 >> 2u) & 1u) != 0u), ((_1026 * 2.0) - 1.0), _1026))), _165) * exp2(float(_963));
    }
    else
    {
        _1058 = _956;
    }
    vec4 _1070 = texture(dk_tex_b3, DK_IN_in_var_TEXCOORD5.xy);
    uint _1071 = g_UboShared.v[24u].z >> 16u;
    uint _1072 = _1071 & 15u;
    uint _1073 = g_UboShared.v[24u].z >> 13u;
    uint _1074 = _1073 & 7u;
    int _1077 = g_sasrtConvKnown2 ? (int(g_sasrtConv2 << 19u) >> 26) : (int(g_UboShared.v[0u].z << 6u) >> 26);
    bool _1083;
    if ((_1072 | _1074) == 0u)
    {
        _1083 = _1077 != 0;
    }
    else
    {
        _1083 = true;
    }
    _1083 = _1083 && ((g_sasrtPlainFetch >> 2u) & 1u) == 0u;
    vec4 _1172;
    SPIRV_CROSS_BRANCH
    if (_1083)
    {
        float _1086 = _1070.x;
        float _1089 = clamp(_1086, 0.0, 1.0);
        bool _1090 = _1089 >= 0.3764705955982208251953125;
        bool _1091 = _1089 >= 0.752941191196441650390625;
        bool _1093 = _1089 >= 0.2509804069995880126953125;
        float _1095 = dk_sel(_1090, (dk_sel(_1091, 0.0078125, 0.00390625)), (dk_sel(_1093, 0.001953125, 0.0009765625)));
        float _1101 = ((_1089 * 261120.0) * _1095) + (dk_sel(_1090, (dk_sel(_1091, (-1024.0), (-256.0))), (dk_sel(_1093, (-64.0), 0.0))));
        float _1112 = _1070.y;
        float _1116 = clamp(_1112, 0.0, 1.0);
        bool _1117 = _1116 >= 0.3764705955982208251953125;
        bool _1118 = _1116 >= 0.752941191196441650390625;
        bool _1120 = _1116 >= 0.2509804069995880126953125;
        float _1122 = dk_sel(_1117, (dk_sel(_1118, 0.0078125, 0.00390625)), (dk_sel(_1120, 0.001953125, 0.0009765625)));
        float _1128 = ((_1116 * 261120.0) * _1122) + (dk_sel(_1117, (dk_sel(_1118, (-1024.0), (-256.0))), (dk_sel(_1120, (-64.0), 0.0))));
        float _1140 = _1070.z;
        float _1144 = clamp(_1140, 0.0, 1.0);
        bool _1145 = _1144 >= 0.3764705955982208251953125;
        bool _1146 = _1144 >= 0.752941191196441650390625;
        bool _1148 = _1144 >= 0.2509804069995880126953125;
        float _1150 = dk_sel(_1145, (dk_sel(_1146, 0.0078125, 0.00390625)), (dk_sel(_1148, 0.001953125, 0.0009765625)));
        float _1156 = ((_1144 * 261120.0) * _1150) + (dk_sel(_1145, (dk_sel(_1146, (-1024.0), (-256.0))), (dk_sel(_1148, (-64.0), 0.0))));
        _1172 = vec4(dk_sel(((_1071 & 1u) != 0u), ((_1101 + trunc(_1101 * _1095)) * 0.000977517105638980865478515625), (dk_sel(((_1073 & 1u) != 0u), ((_1086 * 2.0) - 1.0), _1086))), dk_sel((((_1072 >> 1u) & 1u) != 0u), ((_1128 + trunc(_1128 * _1122)) * 0.000977517105638980865478515625), (dk_sel((((_1074 >> 1u) & 1u) != 0u), ((_1112 * 2.0) - 1.0), _1112))), dk_sel((((_1072 >> 2u) & 1u) != 0u), ((_1156 + trunc(_1156 * _1150)) * 0.000977517105638980865478515625), (dk_sel((((_1074 >> 2u) & 1u) != 0u), ((_1140 * 2.0) - 1.0), _1140))), _165) * exp2(float(_1077));
    }
    else
    {
        _1172 = _1070;
    }
    vec4 _1173 = vec4(_1172.x, _1172.y, _1172.z, 0.0);
    float _1180 = clamp(1.0 / DK_IN_in_var_TEXCOORD0.w, _282, _281);
    _1173.w = _1180;
    vec3 _1187 = ((-_1058.xyz) * DK_IN_in_var_TEXCOORD2.www) + _1173.xyz;
    vec4 _1188 = vec4(0.0, _1187.x, _1187.y, _1187.z);
    _174.w = clamp(inversesqrt(abs(dot(_176.zxy, _176.zxy))), _282, _281);
    vec4 _1203 = _176;
    _1203.w = clamp(inversesqrt(abs(dot(DK_IN_in_var_TEXCOORD2.zxy, DK_IN_in_var_TEXCOORD2.zxy))), _282, _281);
    vec3 _1210 = (_1203.www * DK_IN_in_var_TEXCOORD2.xyz) - g_UboPixel.v[17u].xyz;
    vec3 _1212 = (_1058.xyz * g_UboPixel.v[27u].xyz).xzy * DK_IN_in_var_TEXCOORD2.www;
    vec4 _1213 = vec4(_1212.x, _1212.y, _1212.z, _1173.w);
    vec3 _1215 = _1210.zxy;
    float _1216 = dot(_1215, _1215);
    float _1225 = clamp(inversesqrt(abs(_1216)), _282, _281);
    vec4 _1226 = vec4(g_UboPixel.v[26u].x * DK_IN_in_var_TEXCOORD5.z, _1216, _1225, _217.z * _283);
    vec4 _1227 = _1226.wwww;
    vec4 _1230 = vec4(greaterThanEqual(_1227, vec4(_789.x, _840.x, _891.x, _942.x).xzwy));
    vec4 _1233 = vec4(greaterThanEqual(_1227, vec4(_584.x, _635.x, _686.x, _737.x)));
    vec4 _1236 = vec4(greaterThanEqual(_1227, vec4(_372.x, _423.x, _481.x, _532.x)));
    vec2 _1246 = fract(((_287.xy * g_UboPixel.v[9u].yx) + vec4(-0.5, g_UboPixel.v[253u].y, 0.0, 0.0).xx).xy);
    vec2 _1251 = vec2(1.0) - _1246.xy;
    vec4 _1252 = vec4(_1251.x, _1251.y, _1246.x, _1246.y);
    vec4 _1256 = _1252.xxyz * _1252.ywzw;
    vec4 _1260 = _1256.zwzw * _1236.xyyx;
    vec4 _1262 = _1256.wzxy;
    _1188.x = dot(_1262, _1233.yxzw);
    vec2 _1273 = _1256.wy * _1230.yz;
    vec4 _1274 = vec4(0.0, _1273.x, _1273.y, _1230.w);
    vec4 _1276;
    _1276.x = _1225 * _1210.x;
    _1274.x = dot(_1256.zx, _1230.wx);
    vec4 _1283 = _1256.xyyx * _1233.xyxy;
    vec2 _1287 = _1283.zw + _1274.xz;
    vec4 _1288 = vec4(0.0, _1287.x, _1287.y, _1213.w);
    _1276.y = _1225 * _1210.y;
    vec4 _1293 = _1188.xywz + vec4(dot(_1262, _1236.wzxy), DK_IN_in_var_TEXCOORD4.w * _1212.x, DK_IN_in_var_TEXCOORD4.w * _1212.z, DK_IN_in_var_TEXCOORD4.w * _1212.y).xywz;
    _1288.x = _1283.x + _1283.y;
    vec3 _1300 = _1288.xyz + _1260.xwz;
    vec4 _1301 = vec4(0.0, 0.0, 0.0, _1288.w);
    float _1305 = _1300.x + _1260.y;
    _1301.x = _1305;
    _1276.z = _1225 * _1210.z;
    vec3 _1309 = (_174.www * _176.xyz).zxy;
    _1301.z = (_1300.y + _1293.x) + (_1300.z + _1273.x);
    _1301.y = clamp(log2(clamp(dot(_1309, _1276.zxy), 0.0, 1.0)), _282, _281);
    vec4 _1326 = _1301.wzxy * _187.xyxz;
    vec4 _1330;
    _1330.x = _1326.x * DK_IN_in_var_TEXCOORD0.x;
    _1330.y = _1180 * (0.5 * DK_IN_in_var_TEXCOORD0.y);
    vec2 _1335 = _1330.xy + _187.xx;
    vec4 _1336 = vec4(_1335.x, 0.0, _1335.y, _1330.w);
    _1336.y = 1.0 - _1335.y;
    _1226.y = g_UboPixel.v[26u].x * DK_IN_in_var_TEXCOORD5.w;
    vec4 _1354 = texture(dk_tex_b4, _1336.xy);
    uint _1355 = g_UboShared.v[24u].y >> 16u;
    uint _1356 = _1355 & 15u;
    uint _1357 = g_UboShared.v[24u].y >> 13u;
    uint _1358 = _1357 & 7u;
    int _1361 = g_sasrtConvKnown1 ? (int(g_sasrtConv1 << 19u) >> 26) : (int(g_UboShared.v[0u].y << 6u) >> 26);
    bool _1367;
    if ((_1356 | _1358) == 0u)
    {
        _1367 = _1361 != 0;
    }
    else
    {
        _1367 = true;
    }
    _1367 = _1367 && ((g_sasrtPlainFetch >> 1u) & 1u) == 0u;
    vec4 _1484;
    SPIRV_CROSS_BRANCH
    if (_1367)
    {
        float _1370 = _1354.x;
        float _1373 = clamp(_1370, 0.0, 1.0);
        bool _1374 = _1373 >= 0.3764705955982208251953125;
        bool _1375 = _1373 >= 0.752941191196441650390625;
        bool _1377 = _1373 >= 0.2509804069995880126953125;
        float _1379 = dk_sel(_1374, (dk_sel(_1375, 0.0078125, 0.00390625)), (dk_sel(_1377, 0.001953125, 0.0009765625)));
        float _1385 = ((_1373 * 261120.0) * _1379) + (dk_sel(_1374, (dk_sel(_1375, (-1024.0), (-256.0))), (dk_sel(_1377, (-64.0), 0.0))));
        float _1396 = _1354.y;
        float _1400 = clamp(_1396, 0.0, 1.0);
        bool _1401 = _1400 >= 0.3764705955982208251953125;
        bool _1402 = _1400 >= 0.752941191196441650390625;
        bool _1404 = _1400 >= 0.2509804069995880126953125;
        float _1406 = dk_sel(_1401, (dk_sel(_1402, 0.0078125, 0.00390625)), (dk_sel(_1404, 0.001953125, 0.0009765625)));
        float _1412 = ((_1400 * 261120.0) * _1406) + (dk_sel(_1401, (dk_sel(_1402, (-1024.0), (-256.0))), (dk_sel(_1404, (-64.0), 0.0))));
        float _1424 = _1354.z;
        float _1428 = clamp(_1424, 0.0, 1.0);
        bool _1429 = _1428 >= 0.3764705955982208251953125;
        bool _1430 = _1428 >= 0.752941191196441650390625;
        bool _1432 = _1428 >= 0.2509804069995880126953125;
        float _1434 = dk_sel(_1429, (dk_sel(_1430, 0.0078125, 0.00390625)), (dk_sel(_1432, 0.001953125, 0.0009765625)));
        float _1440 = ((_1428 * 261120.0) * _1434) + (dk_sel(_1429, (dk_sel(_1430, (-1024.0), (-256.0))), (dk_sel(_1432, (-64.0), 0.0))));
        float _1452 = _1354.w;
        float _1456 = clamp(_1452, 0.0, 1.0);
        bool _1457 = _1456 >= 0.3764705955982208251953125;
        bool _1458 = _1456 >= 0.752941191196441650390625;
        bool _1460 = _1456 >= 0.2509804069995880126953125;
        float _1462 = dk_sel(_1457, (dk_sel(_1458, 0.0078125, 0.00390625)), (dk_sel(_1460, 0.001953125, 0.0009765625)));
        float _1468 = ((_1456 * 261120.0) * _1462) + (dk_sel(_1457, (dk_sel(_1458, (-1024.0), (-256.0))), (dk_sel(_1460, (-64.0), 0.0))));
        vec4 _1483 = vec4(dk_sel(((_1355 & 1u) != 0u), ((_1385 + trunc(_1385 * _1379)) * 0.000977517105638980865478515625), (dk_sel(((_1357 & 1u) != 0u), ((_1370 * 2.0) - 1.0), _1370))), dk_sel((((_1356 >> 1u) & 1u) != 0u), ((_1412 + trunc(_1412 * _1406)) * 0.000977517105638980865478515625), (dk_sel((((_1358 >> 1u) & 1u) != 0u), ((_1396 * 2.0) - 1.0), _1396))), dk_sel((((_1356 >> 2u) & 1u) != 0u), ((_1440 + trunc(_1440 * _1434)) * 0.000977517105638980865478515625), (dk_sel((((_1358 >> 2u) & 1u) != 0u), ((_1424 * 2.0) - 1.0), _1424))), dk_sel((((_1356 >> 3u) & 1u) != 0u), ((_1468 + trunc(_1468 * _1462)) * 0.000977517105638980865478515625), (dk_sel((((_1358 >> 3u) & 1u) != 0u), ((_1452 * 2.0) - 1.0), _1452)))) * exp2(float(_1361));
        _1484 = _1483;
    }
    else
    {
        _1484 = _1354;
    }
    vec4 _1496 = texture(dk_tex_b5, _1226.xy);
    uint _1497 = g_UboShared.v[25u].x >> 16u;
    uint _1499 = g_UboShared.v[25u].x >> 13u;
    int _1503 = g_sasrtConvKnown4 ? (int(g_sasrtConv4 << 19u) >> 26) : (int(g_UboShared.v[1u].x << 6u) >> 26);
    bool _1509;
    if (((_1497 & 15u) | (_1499 & 7u)) == 0u)
    {
        _1509 = _1503 != 0;
    }
    else
    {
        _1509 = true;
    }
    _1509 = _1509 && ((g_sasrtPlainFetch >> 4u) & 1u) == 0u;
    vec4 _1542;
    SPIRV_CROSS_BRANCH
    if (_1509)
    {
        float _1512 = _1496.x;
        float _1515 = clamp(_1512, 0.0, 1.0);
        bool _1516 = _1515 >= 0.3764705955982208251953125;
        bool _1517 = _1515 >= 0.752941191196441650390625;
        bool _1519 = _1515 >= 0.2509804069995880126953125;
        float _1521 = dk_sel(_1516, (dk_sel(_1517, 0.0078125, 0.00390625)), (dk_sel(_1519, 0.001953125, 0.0009765625)));
        float _1527 = ((_1515 * 261120.0) * _1521) + (dk_sel(_1516, (dk_sel(_1517, (-1024.0), (-256.0))), (dk_sel(_1519, (-64.0), 0.0))));
        _1542 = vec4(dk_sel(((_1497 & 1u) != 0u), ((_1527 + trunc(_1527 * _1521)) * 0.000977517105638980865478515625), (dk_sel(((_1499 & 1u) != 0u), ((_1512 * 2.0) - 1.0), _1512))), _165, _165, _165) * exp2(float(_1503));
    }
    else
    {
        _1542 = _1496;
    }
    float _1552 = clamp((DK_IN_in_var_TEXCOORD3.w * g_UboPixel.v[253u].y) + (-3.0), 0.0, 1.0);
    vec4 _1570;
    _1570.w = g_UboPixel.v[0u].x;
    vec3 _1571 = (g_UboPixel.v[20u].xyz - DK_IN_in_var_TEXCOORD1.xyz).zxy;
    vec3 _1573 = (g_UboPixel.v[18u].xyz - DK_IN_in_var_TEXCOORD1.xyz).zxy;
    vec3 _1575 = (g_UboPixel.v[19u].zyx - DK_IN_in_var_TEXCOORD1.zyx).xzy;
    vec3 _1606 = _1293.ywz;
    vec3 _1613 = clamp(((_1484.xyz - _1606).xyz * _1484.www) + _1606, vec3(0.0), vec3(1.0));
    vec4 _1614 = vec4(_1613.x, _1613.y, _1613.z, 0.0);
    float _1627 = (((_1326.z + _1326.y) - _1305) * g_UboPixel.v[15u].x) + _1305;
    vec4 _1631 = clamp(vec4(dot(_1309, _1573), exp2(_1326.w), dot(_1309, _1575), dot(_1309, _1571)).wzxy * vec4(0.25, 0.25, 0.25, 1.5), vec4(0.0), vec4(1.0));
    vec4 _1637 = vec4(1.0) - vec4(clamp(g_UboPixel.v[19u].w * dot(_1575, _1575), 0.0, 1.0), clamp(g_UboPixel.v[18u].w * dot(_1573, _1573), 0.0, 1.0), clamp(g_UboPixel.v[20u].w * dot(_1571, _1571), 0.0, 1.0), _1627).zxyw;
    vec3 _1641 = _1631.xzy * _1637.xzy;
    vec4 _1642 = vec4(_1641.x, _1641.y, 0.0, _1641.z);
    _1642.z = clamp((1.0 - _1058.x) * ((1.0 - _1484.w) * (g_UboPixel.v[24u].x * _1542.x)), 0.0, 1.0) * (_1631.w * float(clamp(dot((_174.www * (-g_UboPixel.v[17u].xyz)).zxy, _1203.zxy), 0.0, 1.0) > g_UboPixel.v[255u].w));
    float _1652 = ((_1552 * _1552) * _1637.w) + _1627;
    _1614.w = _1652;
    vec4 _1661 = _1614;
    _1661.w = (_1652 * 0.5) + 0.5;
    vec3 _1696 = (((_1642.zzz * g_UboPixel.v[16u].xyz).xzy * _1661.www).xzy * g_UboPixel.v[16u].www) + (((_1642.www * g_UboPixel.v[22u].xzy) + ((_1642.yyy * g_UboPixel.v[21u].xyz) + ((_1642.xxx * g_UboPixel.v[23u].xzy) + ((((_174.xyz - _175.xyz).xyz * _1614.www) + (DK_IN_in_var_COLOR0.xyz + _175.xyz).xyz).xyz + DK_IN_in_var_TEXCOORD4.xyz).xzy).xzy).xzy).xyz * _1661.xzy).xzy;
    vec3 _1704 = ((DK_IN_in_var_COLOR1.xzy - _1696.xzy).xzy * DK_IN_in_var_COLOR1.www) + _1696.xyz;
    float _1710 = uintBitsToFloat(g_UboShared.v[34u].z);
    if (!((g_banjoAlphaFunc != 0u) ? (dk_sel((DK_ALPHA_FUNC == 0u), false, (dk_sel((DK_ALPHA_FUNC == 1u), (g_UboPixel.v[0u].x < _1710), (dk_sel((DK_ALPHA_FUNC == 2u), (g_UboPixel.v[0u].x == _1710), (dk_sel((DK_ALPHA_FUNC == 3u), (g_UboPixel.v[0u].x <= _1710), (dk_sel((DK_ALPHA_FUNC == 4u), (g_UboPixel.v[0u].x > _1710), (dk_sel((DK_ALPHA_FUNC == 5u), (g_UboPixel.v[0u].x != _1710), (dk_sel((DK_ALPHA_FUNC == 6u), (g_UboPixel.v[0u].x >= _1710), true)))))))))))))) : dk_alpha_pass(g_UboShared.v[34u].w, g_UboPixel.v[0u].x, _1710)))
    {
        discard;
    }
    bool _1737;
    if (_137)
    {
        _1737 = g_UboPixel.v[0u].x <= 0.0;
    }
    else
    {
        _1737 = false;
    }
    bool _1744;
    if (_1737)
    {
        _1744 = !any(isnan(_1704.xyz));
    }
    else
    {
        _1744 = false;
    }
    bool _1753;
    if (!_1744)
    {
        bool _1752;
        if (_138)
        {
            _1752 = all(lessThanEqual(vec4(_1704.x, _1704.y, _1704.z, _1570.w), vec4(0.0)));
        }
        else
        {
            _1752 = false;
        }
        _1753 = _1752;
    }
    else
    {
        _1753 = true;
    }
    if (_1753)
    {
        discard;
    }
    uint _1756 = g_banjoTargetBias & 63u;
    bool _1757 = _1756 != 0u;
    float _1766;
    if (_1757)
    {
        _1766 = pow(2.0, float(int(_1756 << 26u) >> 26));
    }
    else
    {
        _1766 = 1.0;
    }
    vec4 _1773;
    if (dk_sel(_1757, _139, false))
    {
        vec3 _1771 = _1704.xyz * _1766;
        _1773 = vec4(_1771.x, _1771.y, _1771.z, _1570.w);
    }
    else
    {
        _1773 = vec4(_1704.x, _1704.y, _1704.z, _1570.w);
    }
    uint _1774 = g_banjoTargetGamma & 1u;
    vec4 _1795;
    if (_1774 != 0u)
    {
        vec3 _1780 = clamp(_1773.xyz, vec3(0.0), vec3(1.0)) * 1024.0;
        vec3 _1793 = mix(mix(mix(_1780, (_1780 + vec3(64.0)) * vec3(0.5), greaterThanEqual(_1780, vec3(64.0))), (_1780 + vec3(256.0)) * vec3(0.25), greaterThanEqual(_1780, vec3(128.0))), (_1780 + vec3(1024.0)) * vec3(0.125), greaterThanEqual(_1780, vec3(512.0))) * vec3(0.0039215688593685626983642578125);
        _1795 = vec4(_1793.x, _1793.y, _1793.z, _1773.w);
    }
    else
    {
        _1795 = _1773;
    }
    vec4 _1802;
    if (_1757)
    {
        vec4 _1801 = _1795;
        _1801.w = clamp(_1795.w * _1766, 0.0, 1.0);
        _1802 = _1801;
    }
    else
    {
        _1802 = _1795;
    }
    uint _1804 = g_banjoOutputTrim & 1u;
    uint _1806 = g_banjoOutputTrim & 2u;
    uint _1808 = g_banjoOutputTrim & 4u;
    uint _1810 = g_banjoOutputTrim & 8u;
    out_var_SV_Target0 = mix(_1802, vec4(dk_sel(_140, 60000.0, 0.0)), bvec4(_1804 != 0u, _1806 != 0u, _1808 != 0u, _1810 != 0u));
    if (g_banjoTxq == 2u && g_dkTxqBad)
    {
        out_var_SV_Target0 = vec4(1.0, 0.0, 1.0, 1.0);
    }
    if (((g_ult7e3 >> 0u) & 1u) != 0u) { out_var_SV_Target0 = dk_clamp7e3(out_var_SV_Target0); }
}

