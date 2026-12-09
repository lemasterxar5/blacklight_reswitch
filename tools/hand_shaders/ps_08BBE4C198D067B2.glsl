#version 460
// =====================================================================================================================
// ps_08BBE4C198D067B2, hand-written shadow footprint (prototype-nx, 2026-11-29). run34: next in the heaviest list
// =====================================================================================================================
// banjo-dk ubo=0xe ssbo=0x0 tex=0 texb=0:12:396,1:0:384:2,2:0:384,3:20:404,4:8:392,5:16:400,6:0:65535 txq=0x40
#ifndef SPIRV_CROSS_CONSTANT_ID_990
#define SPIRV_CROSS_CONSTANT_ID_990 0u
#endif
const uint g_ult7e3 = SPIRV_CROSS_CONSTANT_ID_990;
#ifndef SPIRV_CROSS_CONSTANT_ID_950
#define SPIRV_CROSS_CONSTANT_ID_950 0u
#endif
const uint g_sasrtConv0 = SPIRV_CROSS_CONSTANT_ID_950;
const bool g_sasrtConvKnown0 = (g_sasrtConv0 >> 15u) != 0u;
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
const bool _143 = (g_banjoBlendSkip == 1u);
const bool _144 = (g_banjoBlendSkip == 2u);
const bool _145 = (g_banjoTargetBiasRgb != 0u);
const bool _146 = (g_banjoTrimPoison != 0u);
float _174;
vec4 _175;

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
    vec4 _182 = DK_IN_in_var_TEXCOORD5;
    vec4 _193 = vec4(0.125, 0.5, g_UboPixel.v[255u].z, 0.0);
    vec4 _219 = (DK_IN_in_var_TEXCOORD1.xxxx * g_UboPixel.v[0u].yzxw) + ((DK_IN_in_var_TEXCOORD1.yyyy * g_UboPixel.v[1u].yxzw) + ((DK_IN_in_var_TEXCOORD1.zzzz * g_UboPixel.v[2u].yxwz) + (DK_IN_in_var_TEXCOORD1.wwww * g_UboPixel.v[3u].yxzw).xywz).xywz).xzyw;
    vec4 _242 = vec4(greaterThan(g_UboPixel.v[10u].zyxw, max(abs(g_UboPixel.v[7u].wzyx - _219.zzzz), abs(g_UboPixel.v[5u].wzyx - _219.xxxx) * g_UboPixel.v[53u].xxxx).yzwx));
    vec3 _272 = mix(mix(mix(mix(g_UboPixel.v[14u].yxz, g_UboPixel.v[15u].yxz, greaterThan(_242.zzz, vec3(0.0))).xyz, g_UboPixel.v[9u].yxz, greaterThan(_242.yyy, vec3(0.0))).xyz, g_UboPixel.v[11u].yxz, greaterThan(_242.xxx, vec3(0.0))).xyz, g_UboPixel.v[4u].yxz, greaterThan(_242.www, vec3(0.0)));
    float _283 = uintBitsToFloat(g_UboShared.v[83u].w);
    float _284 = -_283;
    float _285 = clamp(1.0 / _219.w, _284, _283);
    _182.w = _285;
    vec2 _289 = ((_219.xz + _272.xy).xy * _272.zz).xy * _182.ww;
    vec4 _301 = texture(dk_tex_b0, DK_IN_in_var_TEXCOORD6.zw);
    uint _302 = g_UboShared.v[24u].w >> 16u;
    uint _304 = g_UboShared.v[24u].w >> 13u;
    int _308 = g_sasrtConvKnown3 ? (int(g_sasrtConv3 << 19u) >> 26) : (int(g_UboShared.v[0u].w << 6u) >> 26);
    bool _314;
    if (((_302 & 15u) | (_304 & 7u)) == 0u)
    {
        _314 = _308 != 0;
    }
    else
    {
        _314 = true;
    }
    _314 = _314 && ((g_sasrtPlainFetch >> 3u) & 1u) == 0u;
    vec4 _347;
    SPIRV_CROSS_BRANCH
    if (_314)
    {
        float _317 = _301.x;
        float _320 = clamp(_317, 0.0, 1.0);
        bool _321 = _320 >= 0.3764705955982208251953125;
        bool _322 = _320 >= 0.752941191196441650390625;
        bool _324 = _320 >= 0.2509804069995880126953125;
        float _326 = dk_sel(_321, (dk_sel(_322, 0.0078125, 0.00390625)), (dk_sel(_324, 0.001953125, 0.0009765625)));
        float _332 = ((_320 * 261120.0) * _326) + (dk_sel(_321, (dk_sel(_322, (-1024.0), (-256.0))), (dk_sel(_324, (-64.0), 0.0))));
        _347 = vec4(dk_sel(((_302 & 1u) != 0u), ((_332 + trunc(_332 * _326)) * 0.000977517105638980865478515625), (dk_sel(((_304 & 1u) != 0u), ((_317 * 2.0) - 1.0), _317))), _174, _174, _174) * exp2(float(_308));
    }
    else
    {
        _347 = _301;
    }
    uint _353 = g_UboShared.v[24u].x + 2u;
    vec2 _354 = _289.yx;
    uint _355 = g_UboShared.v[0u].x & 67108863u;
    uint _364 = g_sasrtOneX ? 0u : ((g_UboShared.v[0u].x >> 26u) & 7u);
    vec2 _379 = vec2(dk_sel((_364 == 1u), 0.666666686534881591796875, (dk_sel((_364 == 2u), 1.5, (dk_sel((_364 == 3u), 2.0, (dk_sel((_364 == 4u), (float(g_UboShared.v[84u].w & 65535u) / 720.0), (dk_sel((_364 == 5u), 4.0, (dk_sel((_364 == 6u), (float(g_UboShared.v[84u].w >> 16u) / 720.0), (dk_sel((_364 == 7u), 1.33333337306976318359375, 1.0))))))))))))));
    // ---- hand-written (prototype-nx 2026-11-29, tools/hand_shadow_taps.py): the soft-shadow footprint, 12 taps at the texel
    // size worked out once, issued together, then converted under one uniform branch per group (same values as the translation).
    vec2 hs_ts = vec2(uvec2(roundEven(vec2(uvec2(((g_banjoTxq == 1u) ? ivec2(g_UboTexSize.v[6u].xy) : ((g_banjoTxq == 2u) ? dk_txq_check(ivec2(g_UboTexSize.v[6u].xy), textureSize(dk_tex_b6, 0)) : textureSize(dk_tex_b6, 0))))) / _379)));
    vec4 _387 = texture(dk_tex_b1, _354 + (vec2(-0.5, 0.5) / hs_ts));
    vec4 _447 = texture(dk_tex_b1, _354 + (vec2(0.5) / hs_ts));
    vec4 _499 = texture(dk_tex_b2, _354 + (vec2(-0.5, 1.5) / hs_ts));
    vec4 _556 = texture(dk_tex_b2, _354 + (vec2(0.5, 1.5) / hs_ts));
    vec4 _608 = texture(dk_tex_b1, _354 + (vec2(-0.5) / hs_ts));
    vec4 _659 = texture(dk_tex_b1, _354 + (vec2(0.5, -0.5) / hs_ts));
    vec4 _710 = texture(dk_tex_b2, _354 + (vec2(-0.5, -1.5) / hs_ts));
    vec4 _761 = texture(dk_tex_b2, _354 + (vec2(0.5, -1.5) / hs_ts));
    vec4 _813 = texture(dk_tex_b2, _354 + (vec2(-1.5, -0.5) / hs_ts));
    vec4 _864 = texture(dk_tex_b2, _354 + (vec2(-1.5, 0.5) / hs_ts));
    vec4 _915 = texture(dk_tex_b2, _354 + (vec2(1.5, 0.5) / hs_ts));
    vec4 _966 = texture(dk_tex_b2, _354 + (vec2(1.5, -0.5) / hs_ts));
    uint _388 = g_UboShared.v[24u].x >> 16u;
    uint _390 = g_UboShared.v[24u].x >> 13u;
    int _394 = g_sasrtConvKnown0 ? (int(g_sasrtConv0 << 19u) >> 26) : (int(g_UboShared.v[0u].x << 6u) >> 26);
    bool _396 = ((_388 & 15u) | (_390 & 7u)) == 0u;
    uint _500 = g_UboShared.v[24u].x >> 16u;
    uint _502 = g_UboShared.v[24u].x >> 13u;
    bool _505 = ((_500 & 15u) | (_502 & 7u)) == 0u;
    vec4 _433 = _387;
    vec4 _484 = _447;
    vec4 _542 = _499;
    vec4 _593 = _556;
    vec4 _645 = _608;
    vec4 _696 = _659;
    vec4 _747 = _710;
    vec4 _798 = _761;
    vec4 _850 = _813;
    vec4 _901 = _864;
    vec4 _952 = _915;
    vec4 _1003 = _966;
    SPIRV_CROSS_BRANCH
    if (((_396) ? (_394 != 0) : true) && (!g_vivaRound || ((g_sasrtPlainFetch >> 0u) & 1u) == 0u))
    {
        _433.x = hs_conv1(_387.x, ((_388 & 1u) != 0u), ((_390 & 1u) != 0u)) * exp2(float(_394));
        _484.x = hs_conv1(_447.x, ((_388 & 1u) != 0u), ((_390 & 1u) != 0u)) * exp2(float(_394));
        _645.x = hs_conv1(_608.x, ((_388 & 1u) != 0u), ((_390 & 1u) != 0u)) * exp2(float(_394));
        _696.x = hs_conv1(_659.x, ((_388 & 1u) != 0u), ((_390 & 1u) != 0u)) * exp2(float(_394));
    }
    SPIRV_CROSS_BRANCH
    if (((_505) ? (_394 != 0) : true) && ((g_sasrtPlainFetch >> 0u) & 1u) == 0u)
    {
        _542.x = hs_conv1(_499.x, ((_500 & 1u) != 0u), ((_502 & 1u) != 0u)) * exp2(float(_394));
        _593.x = hs_conv1(_556.x, ((_500 & 1u) != 0u), ((_502 & 1u) != 0u)) * exp2(float(_394));
        _747.x = hs_conv1(_710.x, ((_500 & 1u) != 0u), ((_502 & 1u) != 0u)) * exp2(float(_394));
        _798.x = hs_conv1(_761.x, ((_500 & 1u) != 0u), ((_502 & 1u) != 0u)) * exp2(float(_394));
        _850.x = hs_conv1(_813.x, ((_500 & 1u) != 0u), ((_502 & 1u) != 0u)) * exp2(float(_394));
        _901.x = hs_conv1(_864.x, ((_500 & 1u) != 0u), ((_502 & 1u) != 0u)) * exp2(float(_394));
        _952.x = hs_conv1(_915.x, ((_500 & 1u) != 0u), ((_502 & 1u) != 0u)) * exp2(float(_394));
        _1003.x = hs_conv1(_966.x, ((_500 & 1u) != 0u), ((_502 & 1u) != 0u)) * exp2(float(_394));
    }
    vec4 _1017 = texture(dk_tex_b3, DK_IN_in_var_TEXCOORD6.xy);
    uint _1018 = g_UboShared.v[25u].y >> 16u;
    uint _1019 = _1018 & 15u;
    uint _1020 = g_UboShared.v[25u].y >> 13u;
    uint _1021 = _1020 & 7u;
    int _1024 = g_sasrtConvKnown5 ? (int(g_sasrtConv5 << 19u) >> 26) : (int(g_UboShared.v[1u].y << 6u) >> 26);
    bool _1030;
    if ((_1019 | _1021) == 0u)
    {
        _1030 = _1024 != 0;
    }
    else
    {
        _1030 = true;
    }
    _1030 = _1030 && ((g_sasrtPlainFetch >> 5u) & 1u) == 0u;
    vec4 _1147;
    SPIRV_CROSS_BRANCH
    if (_1030)
    {
        float _1033 = _1017.x;
        float _1036 = clamp(_1033, 0.0, 1.0);
        bool _1037 = _1036 >= 0.3764705955982208251953125;
        bool _1038 = _1036 >= 0.752941191196441650390625;
        bool _1040 = _1036 >= 0.2509804069995880126953125;
        float _1042 = dk_sel(_1037, (dk_sel(_1038, 0.0078125, 0.00390625)), (dk_sel(_1040, 0.001953125, 0.0009765625)));
        float _1048 = ((_1036 * 261120.0) * _1042) + (dk_sel(_1037, (dk_sel(_1038, (-1024.0), (-256.0))), (dk_sel(_1040, (-64.0), 0.0))));
        float _1059 = _1017.y;
        float _1063 = clamp(_1059, 0.0, 1.0);
        bool _1064 = _1063 >= 0.3764705955982208251953125;
        bool _1065 = _1063 >= 0.752941191196441650390625;
        bool _1067 = _1063 >= 0.2509804069995880126953125;
        float _1069 = dk_sel(_1064, (dk_sel(_1065, 0.0078125, 0.00390625)), (dk_sel(_1067, 0.001953125, 0.0009765625)));
        float _1075 = ((_1063 * 261120.0) * _1069) + (dk_sel(_1064, (dk_sel(_1065, (-1024.0), (-256.0))), (dk_sel(_1067, (-64.0), 0.0))));
        float _1087 = _1017.z;
        float _1091 = clamp(_1087, 0.0, 1.0);
        bool _1092 = _1091 >= 0.3764705955982208251953125;
        bool _1093 = _1091 >= 0.752941191196441650390625;
        bool _1095 = _1091 >= 0.2509804069995880126953125;
        float _1097 = dk_sel(_1092, (dk_sel(_1093, 0.0078125, 0.00390625)), (dk_sel(_1095, 0.001953125, 0.0009765625)));
        float _1103 = ((_1091 * 261120.0) * _1097) + (dk_sel(_1092, (dk_sel(_1093, (-1024.0), (-256.0))), (dk_sel(_1095, (-64.0), 0.0))));
        float _1115 = _1017.w;
        float _1119 = clamp(_1115, 0.0, 1.0);
        bool _1120 = _1119 >= 0.3764705955982208251953125;
        bool _1121 = _1119 >= 0.752941191196441650390625;
        bool _1123 = _1119 >= 0.2509804069995880126953125;
        float _1125 = dk_sel(_1120, (dk_sel(_1121, 0.0078125, 0.00390625)), (dk_sel(_1123, 0.001953125, 0.0009765625)));
        float _1131 = ((_1119 * 261120.0) * _1125) + (dk_sel(_1120, (dk_sel(_1121, (-1024.0), (-256.0))), (dk_sel(_1123, (-64.0), 0.0))));
        vec4 _1146 = vec4(dk_sel(((_1018 & 1u) != 0u), ((_1048 + trunc(_1048 * _1042)) * 0.000977517105638980865478515625), (dk_sel(((_1020 & 1u) != 0u), ((_1033 * 2.0) - 1.0), _1033))), dk_sel((((_1019 >> 1u) & 1u) != 0u), ((_1075 + trunc(_1075 * _1069)) * 0.000977517105638980865478515625), (dk_sel((((_1021 >> 1u) & 1u) != 0u), ((_1059 * 2.0) - 1.0), _1059))), dk_sel((((_1019 >> 2u) & 1u) != 0u), ((_1103 + trunc(_1103 * _1097)) * 0.000977517105638980865478515625), (dk_sel((((_1021 >> 2u) & 1u) != 0u), ((_1087 * 2.0) - 1.0), _1087))), dk_sel((((_1019 >> 3u) & 1u) != 0u), ((_1131 + trunc(_1131 * _1125)) * 0.000977517105638980865478515625), (dk_sel((((_1021 >> 3u) & 1u) != 0u), ((_1115 * 2.0) - 1.0), _1115)))) * exp2(float(_1024));
        _1147 = _1146;
    }
    else
    {
        _1147 = _1017;
    }
    vec4 _1158;
    _1158.z = clamp((DK_IN_in_var_TEXCOORD4.w * 0.25) + DK_IN_in_var_COLOR0.w, 0.0, 1.0);
    float _1164 = clamp(1.0 / DK_IN_in_var_TEXCOORD0.w, _284, _283);
    vec4 _1165;
    _1165.z = _1164;
    vec3 _1170 = (DK_IN_in_var_TEXCOORD2.yxz * DK_IN_in_var_TEXCOORD4.zyx) - (DK_IN_in_var_TEXCOORD2.zxy * DK_IN_in_var_TEXCOORD4.yzx).xzy;
    vec3 _1173 = (_1147.xyz * vec3(2.0)) + vec3(-1.0);
    vec4 _1185 = _1173.xxxy * DK_IN_in_var_TEXCOORD2;
    _1165.x = clamp(inversesqrt(abs(dot(DK_IN_in_var_TEXCOORD3.zxy, DK_IN_in_var_TEXCOORD3.zxy))), _284, _283);
    vec3 _1196 = (_1165.xxx * DK_IN_in_var_TEXCOORD3.xyz) - g_UboPixel.v[49u].xyz;
    vec4 _1197 = vec4(_1196.x, _1196.y, _1158.z, _1196.z);
    vec3 _1198 = _1196.zxy;
    vec3 _1204 = (_1185.www * _1170.xzy) + _1185.xyz;
    vec4 _1205 = vec4(0.0, _1204.x, _1204.y, _1204.z);
    vec4 _1208 = _1165;
    _1208.x = _219.y * _285;
    vec4 _1212 = vec4(greaterThanEqual(_1208.xxxx, vec4(_850.x, _901.x, _952.x, _1003.x).xzwy));
    vec4 _1214 = vec4(greaterThanEqual(_1208.xxxx, vec4(_645.x, _696.x, _747.x, _798.x)));
    vec4 _1216 = vec4(greaterThanEqual(_1208.xxxx, vec4(_433.x, _484.x, _542.x, _593.x)));
    vec2 _1225 = fract(((_289.xy * g_UboPixel.v[8u].yx) + vec4(-0.5, g_UboPixel.v[253u].y, 0.25, 0.0).xx).xy);
    vec2 _1227 = vec2(1.0) - _1225.xy;
    vec4 _1228 = vec4(_1227.x, _1227.y, _1225.x, _1225.y);
    vec4 _1231 = _1228.xxyz * _1228.ywzw;
    vec4 _1234 = _1231.zwzw * _1216.xyyx;
    float _1235 = _1173.z;
    vec4 _1236 = _1231.wzxy;
    _1205.x = dot(_1236, _1214.yxzw);
    vec2 _1246 = _1231.wy * _1212.yz;
    vec4 _1247 = vec4(0.0, _1246.x, _1246.y, _1212.w);
    _1247.x = dot(_1231.zx, _1212.wx);
    vec4 _1256 = _1231.xyxy * _1214.xxyy;
    vec2 _1259 = _1256.yz + _1247.xz;
    vec4 _1260 = vec4(0.0, _1259.x, _1259.y, _1256.w);
    vec4 _1266 = _1205.xywz + vec4(dot(_1236, _1216.wzxy), DK_IN_in_var_TEXCOORD4.x * _1235, DK_IN_in_var_TEXCOORD4.y * _1235, DK_IN_in_var_TEXCOORD4.z * _1235).xywz;
    vec3 _1267 = _1266.zyw;
    _1260.x = _1256.x + _1256.w;
    vec3 _1275 = _1260.xzy + _1234.xzw;
    float _1278 = clamp(inversesqrt(abs(dot(_1198, _1198))), _284, _283);
    vec4 _1279;
    _1279.z = _1278;
    float _1282 = _1275.x + _1234.y;
    vec4 _1283 = _1208;
    _1283.w = _1282;
    _1283.x = clamp(inversesqrt(abs(dot(_1267, _1267))), _284, _283);
    float _1296 = _1275.z + _1266.x;
    vec3 _1297 = (_1266.ywz * _1283.xxx).zxy;
    float _1301 = clamp(dot(_1297, -g_UboPixel.v[49u].zxy), 0.0, 1.0);
    float _1305 = clamp(dot(_1297, (_1196.xyz * _1279.zzz).zxy), 0.0, 1.0);
    vec4 _1306 = vec4(0.0, _1305, _1278, _1301);
    vec4 _1310 = _1283;
    _1310.x = _1296 + (_1246.x + _1275.y);
    vec2 _1317 = _1310.wx * _193.yx;
    vec4 _1318 = vec4(0.0, _1317.x, _1317.y, _1247.w);
    _1318.x = clamp(1.0 / (g_UboPixel.v[60u].x * g_UboPixel.v[60u].x), _284, _283);
    vec2 _1324 = _1318.xy + _1318.xz;
    vec4 _1330 = vec4(clamp((DK_IN_in_var_TEXCOORD3.w * g_UboPixel.v[253u].y) + (-3.0), 0.0, 1.0), clamp(log2(_1305), _284, _283), _347.x, (0.5 * _1164) * DK_IN_in_var_TEXCOORD0.x);
    float _1335 = ((_1324.y - _1282) * g_UboPixel.v[62u].x) + _1282;
    vec4 _1336;
    _1336.y = _1335;
    vec2 _1339 = vec4(_1324.x, _1324.y, _1197.z, _1197.w).zx * _1330.zy;
    vec4 _1340 = vec4(_1339.x, _1336.y, _1339.y, _1336.w);
    vec4 _1343 = _1330;
    _1343.z = float(_1301 > g_UboPixel.v[255u].z);
    float _1345 = exp2(_1339.y);
    vec2 _1347 = vec2(1.0) - _1340.yx;
    vec4 _1348 = vec4(_1347.x, 0.0, _1310.z, _1347.y);
    _1343.y = clamp(_1347.y * _1147.w, 0.0, 1.0);
    _1306.x = 0.5 * DK_IN_in_var_TEXCOORD0.y;
    vec2 _1359 = _1343.xy * _1343.xz;
    _1348.y = clamp(_1345 + _1345, 0.0, 1.0);
    vec3 _1366 = vec4(_1306.x, _1359.x, _1359.y, _1306.w).xyz * _1348.zxy;
    vec2 _1370 = vec4(_1366.x, _1366.y, _1366.z, _1343.w).xw + _193.yy;
    vec4 _1371 = vec4(_1370.x, _1370.y, 0.0, _1348.w);
    float _1377 = clamp(dot(_1297, -g_UboPixel.v[50u].zxy), 0.0, 1.0);
    _1340.w = _1377;
    _1371.z = 1.0 - _1370.x;
    vec4 _1393 = texture(dk_tex_b4, _1371.yz);
    uint _1394 = g_UboShared.v[24u].z >> 16u;
    uint _1395 = _1394 & 15u;
    uint _1396 = g_UboShared.v[24u].z >> 13u;
    uint _1397 = _1396 & 7u;
    int _1400 = g_sasrtConvKnown2 ? (int(g_sasrtConv2 << 19u) >> 26) : (int(g_UboShared.v[0u].z << 6u) >> 26);
    bool _1406;
    if ((_1395 | _1397) == 0u)
    {
        _1406 = _1400 != 0;
    }
    else
    {
        _1406 = true;
    }
    _1406 = _1406 && ((g_sasrtPlainFetch >> 2u) & 1u) == 0u;
    vec4 _1523;
    SPIRV_CROSS_BRANCH
    if (_1406)
    {
        float _1409 = _1393.x;
        float _1412 = clamp(_1409, 0.0, 1.0);
        bool _1413 = _1412 >= 0.3764705955982208251953125;
        bool _1414 = _1412 >= 0.752941191196441650390625;
        bool _1416 = _1412 >= 0.2509804069995880126953125;
        float _1418 = dk_sel(_1413, (dk_sel(_1414, 0.0078125, 0.00390625)), (dk_sel(_1416, 0.001953125, 0.0009765625)));
        float _1424 = ((_1412 * 261120.0) * _1418) + (dk_sel(_1413, (dk_sel(_1414, (-1024.0), (-256.0))), (dk_sel(_1416, (-64.0), 0.0))));
        float _1435 = _1393.y;
        float _1439 = clamp(_1435, 0.0, 1.0);
        bool _1440 = _1439 >= 0.3764705955982208251953125;
        bool _1441 = _1439 >= 0.752941191196441650390625;
        bool _1443 = _1439 >= 0.2509804069995880126953125;
        float _1445 = dk_sel(_1440, (dk_sel(_1441, 0.0078125, 0.00390625)), (dk_sel(_1443, 0.001953125, 0.0009765625)));
        float _1451 = ((_1439 * 261120.0) * _1445) + (dk_sel(_1440, (dk_sel(_1441, (-1024.0), (-256.0))), (dk_sel(_1443, (-64.0), 0.0))));
        float _1463 = _1393.z;
        float _1467 = clamp(_1463, 0.0, 1.0);
        bool _1468 = _1467 >= 0.3764705955982208251953125;
        bool _1469 = _1467 >= 0.752941191196441650390625;
        bool _1471 = _1467 >= 0.2509804069995880126953125;
        float _1473 = dk_sel(_1468, (dk_sel(_1469, 0.0078125, 0.00390625)), (dk_sel(_1471, 0.001953125, 0.0009765625)));
        float _1479 = ((_1467 * 261120.0) * _1473) + (dk_sel(_1468, (dk_sel(_1469, (-1024.0), (-256.0))), (dk_sel(_1471, (-64.0), 0.0))));
        float _1491 = _1393.w;
        float _1495 = clamp(_1491, 0.0, 1.0);
        bool _1496 = _1495 >= 0.3764705955982208251953125;
        bool _1497 = _1495 >= 0.752941191196441650390625;
        bool _1499 = _1495 >= 0.2509804069995880126953125;
        float _1501 = dk_sel(_1496, (dk_sel(_1497, 0.0078125, 0.00390625)), (dk_sel(_1499, 0.001953125, 0.0009765625)));
        float _1507 = ((_1495 * 261120.0) * _1501) + (dk_sel(_1496, (dk_sel(_1497, (-1024.0), (-256.0))), (dk_sel(_1499, (-64.0), 0.0))));
        vec4 _1522 = vec4(dk_sel(((_1394 & 1u) != 0u), ((_1424 + trunc(_1424 * _1418)) * 0.000977517105638980865478515625), (dk_sel(((_1396 & 1u) != 0u), ((_1409 * 2.0) - 1.0), _1409))), dk_sel((((_1395 >> 1u) & 1u) != 0u), ((_1451 + trunc(_1451 * _1445)) * 0.000977517105638980865478515625), (dk_sel((((_1397 >> 1u) & 1u) != 0u), ((_1435 * 2.0) - 1.0), _1435))), dk_sel((((_1395 >> 2u) & 1u) != 0u), ((_1479 + trunc(_1479 * _1473)) * 0.000977517105638980865478515625), (dk_sel((((_1397 >> 2u) & 1u) != 0u), ((_1463 * 2.0) - 1.0), _1463))), dk_sel((((_1395 >> 3u) & 1u) != 0u), ((_1507 + trunc(_1507 * _1501)) * 0.000977517105638980865478515625), (dk_sel((((_1397 >> 3u) & 1u) != 0u), ((_1491 * 2.0) - 1.0), _1491)))) * exp2(float(_1400));
        _1523 = _1522;
    }
    else
    {
        _1523 = _1393;
    }
    vec4 _1534 = texture(dk_tex_b5, DK_IN_in_var_TEXCOORD6.xy);
    uint _1535 = g_UboShared.v[25u].x >> 16u;
    uint _1536 = _1535 & 15u;
    uint _1537 = g_UboShared.v[25u].x >> 13u;
    uint _1538 = _1537 & 7u;
    int _1541 = g_sasrtConvKnown4 ? (int(g_sasrtConv4 << 19u) >> 26) : (int(g_UboShared.v[1u].x << 6u) >> 26);
    bool _1547;
    if ((_1536 | _1538) == 0u)
    {
        _1547 = _1541 != 0;
    }
    else
    {
        _1547 = true;
    }
    _1547 = _1547 && ((g_sasrtPlainFetch >> 4u) & 1u) == 0u;
    vec4 _1636;
    SPIRV_CROSS_BRANCH
    if (_1547)
    {
        float _1550 = _1534.x;
        float _1553 = clamp(_1550, 0.0, 1.0);
        bool _1554 = _1553 >= 0.3764705955982208251953125;
        bool _1555 = _1553 >= 0.752941191196441650390625;
        bool _1557 = _1553 >= 0.2509804069995880126953125;
        float _1559 = dk_sel(_1554, (dk_sel(_1555, 0.0078125, 0.00390625)), (dk_sel(_1557, 0.001953125, 0.0009765625)));
        float _1565 = ((_1553 * 261120.0) * _1559) + (dk_sel(_1554, (dk_sel(_1555, (-1024.0), (-256.0))), (dk_sel(_1557, (-64.0), 0.0))));
        float _1576 = _1534.y;
        float _1580 = clamp(_1576, 0.0, 1.0);
        bool _1581 = _1580 >= 0.3764705955982208251953125;
        bool _1582 = _1580 >= 0.752941191196441650390625;
        bool _1584 = _1580 >= 0.2509804069995880126953125;
        float _1586 = dk_sel(_1581, (dk_sel(_1582, 0.0078125, 0.00390625)), (dk_sel(_1584, 0.001953125, 0.0009765625)));
        float _1592 = ((_1580 * 261120.0) * _1586) + (dk_sel(_1581, (dk_sel(_1582, (-1024.0), (-256.0))), (dk_sel(_1584, (-64.0), 0.0))));
        float _1604 = _1534.z;
        float _1608 = clamp(_1604, 0.0, 1.0);
        bool _1609 = _1608 >= 0.3764705955982208251953125;
        bool _1610 = _1608 >= 0.752941191196441650390625;
        bool _1612 = _1608 >= 0.2509804069995880126953125;
        float _1614 = dk_sel(_1609, (dk_sel(_1610, 0.0078125, 0.00390625)), (dk_sel(_1612, 0.001953125, 0.0009765625)));
        float _1620 = ((_1608 * 261120.0) * _1614) + (dk_sel(_1609, (dk_sel(_1610, (-1024.0), (-256.0))), (dk_sel(_1612, (-64.0), 0.0))));
        _1636 = vec4(dk_sel(((_1535 & 1u) != 0u), ((_1565 + trunc(_1565 * _1559)) * 0.000977517105638980865478515625), (dk_sel(((_1537 & 1u) != 0u), ((_1550 * 2.0) - 1.0), _1550))), dk_sel((((_1536 >> 1u) & 1u) != 0u), ((_1592 + trunc(_1592 * _1586)) * 0.000977517105638980865478515625), (dk_sel((((_1538 >> 1u) & 1u) != 0u), ((_1576 * 2.0) - 1.0), _1576))), dk_sel((((_1536 >> 2u) & 1u) != 0u), ((_1620 + trunc(_1620 * _1614)) * 0.000977517105638980865478515625), (dk_sel((((_1538 >> 2u) & 1u) != 0u), ((_1604 * 2.0) - 1.0), _1604))), _174) * exp2(float(_1541));
    }
    else
    {
        _1636 = _1534;
    }
    vec4 _1649;
    _1649.w = g_UboPixel.v[61u].x;
    vec3 _1650 = (g_UboPixel.v[21u].xyz - DK_IN_in_var_TEXCOORD1.xyz).zxy;
    float _1651 = dot(_1650, _1650);
    vec3 _1652 = (g_UboPixel.v[38u].zyx - DK_IN_in_var_TEXCOORD1.zyx).xzy;
    float _1653 = dot(_1652, _1652);
    vec3 _1654 = (g_UboPixel.v[18u].xyz - DK_IN_in_var_TEXCOORD1.xyz).zxy;
    float _1655 = dot(_1654, _1654);
    float _1663 = dot(_1297, _1654);
    float _1664 = dot(_1297, _1652);
    float _1668 = dot(_1297, _1650);
    vec4 _1696;
    _1696.x = clamp(0.25 * _1668, 0.0, 1.0);
    _1696.y = clamp(0.25 * _1663, 0.0, 1.0);
    vec3 _1710 = (_1636.xyz - _1340.xxx).xyz;
    _1696.z = clamp(0.25 * _1664, 0.0, 1.0);
    vec3 _1719 = ((_1523.xyz - _1710).xyz * _1523.www) + _1710;
    vec3 _1728 = _1366.zzz * g_UboPixel.v[30u].xyz;
    vec4 _1729 = vec4(0.0, _1728.x, _1728.y, _1728.z);
    float _1731 = _1366.y + _1335;
    _1729.x = (_1731 * 0.5) + 0.5;
    vec4 _1742 = vec4(1.0) - vec4(clamp(g_UboPixel.v[18u].w * _1655, 0.0, 1.0), clamp(g_UboPixel.v[21u].w * _1651, 0.0, 1.0), clamp(g_UboPixel.v[38u].w * _1653, 0.0, 1.0), _1731).wyxz;
    vec3 _1752 = _1696.xzy * _1742.ywz;
    vec3 _1780 = ((_1752.yyy * g_UboPixel.v[35u].xzy) + ((_1752.zzz * g_UboPixel.v[43u].xyz) + ((_1752.xxx * g_UboPixel.v[20u].xzy) + (((_1340.www * g_UboPixel.v[23u].xyz).xyz * _1742.xxx) + ((vec4(_1655, _1651, _1653, clamp(dot(_1297, -g_UboPixel.v[51u].zxy), 0.0, 1.0)).www * g_UboPixel.v[41u].xzy) + ((vec4(_1663, _1664, clamp(dot(_1297, -g_UboPixel.v[48u].zxy), 0.0, 1.0), _1668).zzz * g_UboPixel.v[36u].xyz) + _182.xyz).xzy).xzy).xzy).xzy).xzy).xzy;
    vec3 _1789 = ((_1729.ywz * _1729.xxx).xzy * g_UboPixel.v[30u].www) + (clamp(_1719.xyz * DK_IN_in_var_COLOR0.xyz, vec3(0.0), vec3(1.0)).xzy * ((vec4(g_UboPixel.v[30u].x * _1731, g_UboPixel.v[30u].z * _1731, g_UboPixel.v[30u].y * _1731, _1377).xzy * _1306.www) + _1780).xzy).xzy;
    vec3 _1797 = ((DK_IN_in_var_COLOR1.xzy - _1789.xzy).xzy * DK_IN_in_var_COLOR1.www) + _1789.xyz;
    vec4 _1798 = vec4(_1797.x, _1797.y, _1797.z, _1649.w);
    float _1803 = uintBitsToFloat(g_UboShared.v[34u].z);
    if (!((g_banjoAlphaFunc != 0u) ? (dk_sel((DK_ALPHA_FUNC == 0u), false, (dk_sel((DK_ALPHA_FUNC == 1u), (g_UboPixel.v[61u].x < _1803), (dk_sel((DK_ALPHA_FUNC == 2u), (g_UboPixel.v[61u].x == _1803), (dk_sel((DK_ALPHA_FUNC == 3u), (g_UboPixel.v[61u].x <= _1803), (dk_sel((DK_ALPHA_FUNC == 4u), (g_UboPixel.v[61u].x > _1803), (dk_sel((DK_ALPHA_FUNC == 5u), (g_UboPixel.v[61u].x != _1803), (dk_sel((DK_ALPHA_FUNC == 6u), (g_UboPixel.v[61u].x >= _1803), true)))))))))))))) : dk_alpha_pass(g_UboShared.v[34u].w, g_UboPixel.v[61u].x, _1803)))
    {
        discard;
    }
    bool _1830;
    if (_143)
    {
        _1830 = g_UboPixel.v[61u].x <= 0.0;
    }
    else
    {
        _1830 = false;
    }
    bool _1837;
    if (_1830)
    {
        _1837 = !any(isnan(_1797.xyz));
    }
    else
    {
        _1837 = false;
    }
    bool _1846;
    if (!_1837)
    {
        bool _1845;
        if (_144)
        {
            _1845 = all(lessThanEqual(_1798, vec4(0.0)));
        }
        else
        {
            _1845 = false;
        }
        _1846 = _1845;
    }
    else
    {
        _1846 = true;
    }
    if (_1846)
    {
        discard;
    }
    uint _1849 = g_banjoTargetBias & 63u;
    bool _1850 = _1849 != 0u;
    float _1859;
    if (_1850)
    {
        _1859 = pow(2.0, float(int(_1849 << 26u) >> 26));
    }
    else
    {
        _1859 = 1.0;
    }
    vec4 _1866;
    if (dk_sel(_1850, _145, false))
    {
        vec3 _1864 = _1797.xyz * _1859;
        _1866 = vec4(_1864.x, _1864.y, _1864.z, _1649.w);
    }
    else
    {
        _1866 = _1798;
    }
    uint _1867 = g_banjoTargetGamma & 1u;
    vec4 _1888;
    if (_1867 != 0u)
    {
        vec3 _1873 = clamp(_1866.xyz, vec3(0.0), vec3(1.0)) * 1024.0;
        vec3 _1886 = mix(mix(mix(_1873, (_1873 + vec3(64.0)) * vec3(0.5), greaterThanEqual(_1873, vec3(64.0))), (_1873 + vec3(256.0)) * vec3(0.25), greaterThanEqual(_1873, vec3(128.0))), (_1873 + vec3(1024.0)) * vec3(0.125), greaterThanEqual(_1873, vec3(512.0))) * vec3(0.0039215688593685626983642578125);
        _1888 = vec4(_1886.x, _1886.y, _1886.z, _1866.w);
    }
    else
    {
        _1888 = _1866;
    }
    vec4 _1895;
    if (_1850)
    {
        vec4 _1894 = _1888;
        _1894.w = clamp(_1888.w * _1859, 0.0, 1.0);
        _1895 = _1894;
    }
    else
    {
        _1895 = _1888;
    }
    uint _1897 = g_banjoOutputTrim & 1u;
    uint _1899 = g_banjoOutputTrim & 2u;
    uint _1901 = g_banjoOutputTrim & 4u;
    uint _1903 = g_banjoOutputTrim & 8u;
    out_var_SV_Target0 = mix(_1895, vec4(dk_sel(_146, 60000.0, 0.0)), bvec4(_1897 != 0u, _1899 != 0u, _1901 != 0u, _1903 != 0u));
    if (g_banjoTxq == 2u && g_dkTxqBad)
    {
        out_var_SV_Target0 = vec4(1.0, 0.0, 1.0, 1.0);
    }
    if (((g_ult7e3 >> 0u) & 1u) != 0u) { out_var_SV_Target0 = dk_clamp7e3(out_var_SV_Target0); }
}

