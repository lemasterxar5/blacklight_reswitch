#version 460
// =====================================================================================================================
// ps_24E9F0DD888E65B3, hand-written shadow footprint (prototype-nx, 2026-11-29). run34 GPU list
// =====================================================================================================================
// banjo-dk ubo=0xe ssbo=0x0 tex=0 texb=0:16:400,1:0:384,2:0:384:2,3:8:392,4:12:396,5:0:65535 txq=0x20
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
float _167;
vec4 _168;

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
    vec4 _180 = vec4(2.0, 1.0, -3.0, g_UboPixel.v[254u].w);
    vec4 _192 = texture(dk_tex_b0, DK_IN_in_var_TEXCOORD5.xy);
    uint _193 = g_UboShared.v[25u].x >> 16u;
    uint _194 = _193 & 15u;
    uint _195 = g_UboShared.v[25u].x >> 13u;
    uint _196 = _195 & 7u;
    int _199 = g_sasrtConvKnown4 ? (int(g_sasrtConv4 << 19u) >> 26) : (int(g_UboShared.v[1u].x << 6u) >> 26);
    bool _205;
    if ((_194 | _196) == 0u)
    {
        _205 = _199 != 0;
    }
    else
    {
        _205 = true;
    }
    _205 = _205 && ((g_sasrtPlainFetch >> 4u) & 1u) == 0u;
    vec4 _294;
    SPIRV_CROSS_BRANCH
    if (_205)
    {
        float _208 = _192.x;
        float _211 = clamp(_208, 0.0, 1.0);
        bool _212 = _211 >= 0.3764705955982208251953125;
        bool _213 = _211 >= 0.752941191196441650390625;
        bool _215 = _211 >= 0.2509804069995880126953125;
        float _217 = dk_sel(_212, (dk_sel(_213, 0.0078125, 0.00390625)), (dk_sel(_215, 0.001953125, 0.0009765625)));
        float _223 = ((_211 * 261120.0) * _217) + (dk_sel(_212, (dk_sel(_213, (-1024.0), (-256.0))), (dk_sel(_215, (-64.0), 0.0))));
        float _234 = _192.y;
        float _238 = clamp(_234, 0.0, 1.0);
        bool _239 = _238 >= 0.3764705955982208251953125;
        bool _240 = _238 >= 0.752941191196441650390625;
        bool _242 = _238 >= 0.2509804069995880126953125;
        float _244 = dk_sel(_239, (dk_sel(_240, 0.0078125, 0.00390625)), (dk_sel(_242, 0.001953125, 0.0009765625)));
        float _250 = ((_238 * 261120.0) * _244) + (dk_sel(_239, (dk_sel(_240, (-1024.0), (-256.0))), (dk_sel(_242, (-64.0), 0.0))));
        float _262 = _192.z;
        float _266 = clamp(_262, 0.0, 1.0);
        bool _267 = _266 >= 0.3764705955982208251953125;
        bool _268 = _266 >= 0.752941191196441650390625;
        bool _270 = _266 >= 0.2509804069995880126953125;
        float _272 = dk_sel(_267, (dk_sel(_268, 0.0078125, 0.00390625)), (dk_sel(_270, 0.001953125, 0.0009765625)));
        float _278 = ((_266 * 261120.0) * _272) + (dk_sel(_267, (dk_sel(_268, (-1024.0), (-256.0))), (dk_sel(_270, (-64.0), 0.0))));
        _294 = vec4(dk_sel(((_193 & 1u) != 0u), ((_223 + trunc(_223 * _217)) * 0.000977517105638980865478515625), (dk_sel(((_195 & 1u) != 0u), ((_208 * 2.0) - 1.0), _208))), dk_sel((((_194 >> 1u) & 1u) != 0u), ((_250 + trunc(_250 * _244)) * 0.000977517105638980865478515625), (dk_sel((((_196 >> 1u) & 1u) != 0u), ((_234 * 2.0) - 1.0), _234))), dk_sel((((_194 >> 2u) & 1u) != 0u), ((_278 + trunc(_278 * _272)) * 0.000977517105638980865478515625), (dk_sel((((_196 >> 2u) & 1u) != 0u), ((_262 * 2.0) - 1.0), _262))), _167) * exp2(float(_199));
    }
    else
    {
        _294 = _192;
    }
    vec3 _318 = (_294.xyz * _180.xxx) + vec3(-1.0);
    vec4 _320 = _318.xxxy * DK_IN_in_var_TEXCOORD2;
    vec4 _334 = (DK_IN_in_var_TEXCOORD1.xxxx * g_UboPixel.v[0u].yxwz) + ((DK_IN_in_var_TEXCOORD1.yyyy * g_UboPixel.v[1u].yxzw) + ((DK_IN_in_var_TEXCOORD1.zzzz * g_UboPixel.v[2u].yxwz) + (DK_IN_in_var_TEXCOORD1.wwww * g_UboPixel.v[3u].yxzw).xywz).xywz).xywz;
    vec3 _339 = (_320.www * ((DK_IN_in_var_TEXCOORD2.yxz * DK_IN_in_var_TEXCOORD3.zyx) - (DK_IN_in_var_TEXCOORD2.zxy * DK_IN_in_var_TEXCOORD3.yzx).xzy).xzy) + _320.xyz;
    float _344 = (_318.z * DK_IN_in_var_TEXCOORD3.x) + _339.x;
    vec4 _345;
    _345.x = _344;
    vec4 _368 = vec4(greaterThan(g_UboPixel.v[10u].zyxw, max(abs(g_UboPixel.v[7u].wzyx - _334.yyyy), abs(g_UboPixel.v[5u].wzyx - _334.xxxx) * g_UboPixel.v[53u].xxxx).yzwx));
    vec3 _398 = mix(mix(mix(mix(g_UboPixel.v[14u].yxz, g_UboPixel.v[15u].yxz, greaterThan(_368.zzz, vec3(0.0))).xyz, g_UboPixel.v[9u].yxz, greaterThan(_368.yyy, vec3(0.0))).xyz, g_UboPixel.v[11u].yxz, greaterThan(_368.xxx, vec3(0.0))).xyz, g_UboPixel.v[4u].yxz, greaterThan(_368.www, vec3(0.0)));
    vec2 _404 = (_334.xy + _398.xy).xy * _398.zz;
    vec4 _405 = vec4(_345.x, _404.x, _404.y, 0.0);
    float _410 = uintBitsToFloat(g_UboShared.v[83u].w);
    float _411 = -_410;
    float _412 = clamp(1.0 / _334.z, _411, _410);
    _405.w = _412;
    vec3 _416 = _405.xyz * _405.xww;
    vec4 _417 = vec4(_416.x, _416.y, _416.z, vec4(0.0).w);
    vec2 _422 = _416.zy;
    uint _423 = g_UboShared.v[0u].x & 67108863u;
    uint _432 = g_sasrtOneX ? 0u : ((g_UboShared.v[0u].x >> 26u) & 7u);
    vec2 _447 = vec2(dk_sel((_432 == 1u), 0.666666686534881591796875, (dk_sel((_432 == 2u), 1.5, (dk_sel((_432 == 3u), 2.0, (dk_sel((_432 == 4u), (float(g_UboShared.v[84u].w & 65535u) / 720.0), (dk_sel((_432 == 5u), 4.0, (dk_sel((_432 == 6u), (float(g_UboShared.v[84u].w >> 16u) / 720.0), (dk_sel((_432 == 7u), 1.33333337306976318359375, 1.0))))))))))))));
    // ---- hand-written (prototype-nx 2026-11-29, tools/hand_shadow_taps.py): the soft-shadow footprint, 12 taps at the texel
    // size worked out once, issued together, then converted under one uniform branch per group (same values as the translation).
    vec2 hs_ts = vec2(uvec2(roundEven(vec2(uvec2(((g_banjoTxq == 1u) ? ivec2(g_UboTexSize.v[5u].xy) : ((g_banjoTxq == 2u) ? dk_txq_check(ivec2(g_UboTexSize.v[5u].xy), textureSize(dk_tex_b5, 0)) : textureSize(dk_tex_b5, 0))))) / _447)));
    vec4 _455 = texture(dk_tex_b1, _422 + (vec2(-1.5, -0.5) / hs_ts));
    vec4 _515 = texture(dk_tex_b1, _422 + (vec2(-1.5, 0.5) / hs_ts));
    vec4 _566 = texture(dk_tex_b1, _422 + (vec2(1.5, 0.5) / hs_ts));
    vec4 _617 = texture(dk_tex_b1, _422 + (vec2(1.5, -0.5) / hs_ts));
    vec4 _671 = texture(dk_tex_b2, _422 + (vec2(-0.5) / hs_ts));
    vec4 _728 = texture(dk_tex_b2, _422 + (vec2(0.5, -0.5) / hs_ts));
    vec4 _779 = texture(dk_tex_b1, _422 + (vec2(-0.5, -1.5) / hs_ts));
    vec4 _830 = texture(dk_tex_b1, _422 + (vec2(0.5, -1.5) / hs_ts));
    vec4 _882 = texture(dk_tex_b2, _422 + (vec2(-0.5, 0.5) / hs_ts));
    vec4 _933 = texture(dk_tex_b2, _422 + (vec2(0.5) / hs_ts));
    vec4 _984 = texture(dk_tex_b1, _422 + (vec2(-0.5, 1.5) / hs_ts));
    vec4 _1035 = texture(dk_tex_b1, _422 + (vec2(0.5, 1.5) / hs_ts));
    uint _456 = g_UboShared.v[24u].x >> 16u;
    uint _458 = g_UboShared.v[24u].x >> 13u;
    int _462 = g_sasrtConvKnown0 ? (int(g_sasrtConv0 << 19u) >> 26) : (int(g_UboShared.v[0u].x << 6u) >> 26);
    bool _464 = ((_456 & 15u) | (_458 & 7u)) == 0u;
    uint _672 = g_UboShared.v[24u].x >> 16u;
    uint _674 = g_UboShared.v[24u].x >> 13u;
    bool _677 = ((_672 & 15u) | (_674 & 7u)) == 0u;
    vec4 _501 = _455;
    vec4 _552 = _515;
    vec4 _603 = _566;
    vec4 _654 = _617;
    vec4 _714 = _671;
    vec4 _765 = _728;
    vec4 _816 = _779;
    vec4 _867 = _830;
    vec4 _919 = _882;
    vec4 _970 = _933;
    vec4 _1021 = _984;
    vec4 _1072 = _1035;
    SPIRV_CROSS_BRANCH
    if (((_464) ? (_462 != 0) : true) && ((g_sasrtPlainFetch >> 0u) & 1u) == 0u)
    {
        _501.x = hs_conv1(_455.x, ((_456 & 1u) != 0u), ((_458 & 1u) != 0u)) * exp2(float(_462));
        _552.x = hs_conv1(_515.x, ((_456 & 1u) != 0u), ((_458 & 1u) != 0u)) * exp2(float(_462));
        _603.x = hs_conv1(_566.x, ((_456 & 1u) != 0u), ((_458 & 1u) != 0u)) * exp2(float(_462));
        _654.x = hs_conv1(_617.x, ((_456 & 1u) != 0u), ((_458 & 1u) != 0u)) * exp2(float(_462));
        _816.x = hs_conv1(_779.x, ((_456 & 1u) != 0u), ((_458 & 1u) != 0u)) * exp2(float(_462));
        _867.x = hs_conv1(_830.x, ((_456 & 1u) != 0u), ((_458 & 1u) != 0u)) * exp2(float(_462));
        _1021.x = hs_conv1(_984.x, ((_456 & 1u) != 0u), ((_458 & 1u) != 0u)) * exp2(float(_462));
        _1072.x = hs_conv1(_1035.x, ((_456 & 1u) != 0u), ((_458 & 1u) != 0u)) * exp2(float(_462));
    }
    SPIRV_CROSS_BRANCH
    if (((_677) ? (_462 != 0) : true) && (!g_vivaRound || ((g_sasrtPlainFetch >> 0u) & 1u) == 0u))
    {
        _714.x = hs_conv1(_671.x, ((_672 & 1u) != 0u), ((_674 & 1u) != 0u)) * exp2(float(_462));
        _765.x = hs_conv1(_728.x, ((_672 & 1u) != 0u), ((_674 & 1u) != 0u)) * exp2(float(_462));
        _919.x = hs_conv1(_882.x, ((_672 & 1u) != 0u), ((_674 & 1u) != 0u)) * exp2(float(_462));
        _970.x = hs_conv1(_933.x, ((_672 & 1u) != 0u), ((_674 & 1u) != 0u)) * exp2(float(_462));
    }
    uint _657 = g_UboShared.v[24u].x + 2u;
    vec4 _1079;
    _1079.z = clamp((DK_IN_in_var_TEXCOORD3.w * g_UboPixel.v[254u].w) + (-3.0), 0.0, 1.0);
    vec3 _1094 = (g_UboPixel.v[38u].zyx - DK_IN_in_var_TEXCOORD1.zyx).xzy;
    float _1095 = dot(_1094, _1094);
    vec3 _1096 = (g_UboPixel.v[21u].xyz - DK_IN_in_var_TEXCOORD1.xyz).zxy;
    vec3 _1098 = (g_UboPixel.v[18u].xyz - DK_IN_in_var_TEXCOORD1.xyz).zxy;
    float _1099 = dot(_1098, _1098);
    vec2 _1104 = (_318.zz * DK_IN_in_var_TEXCOORD3.yz) + _339.yz;
    vec4 _1105 = vec4(_1104.x, _1104.y, _1079.z, 0.0);
    vec2 _1106 = _1104.yx;
    vec4 _1110 = vec4(_1099, _1095, dot(_1106, _1106), _334.w * _412);
    vec4 _1113 = vec4(greaterThanEqual(_1110.wwww, vec4(_919.x, _970.x, _1021.x, _1072.x)));
    vec4 _1115 = vec4(greaterThanEqual(_1110.wwww, vec4(_714.x, _765.x, _816.x, _867.x)));
    vec4 _1118 = vec4(greaterThanEqual(_1110.wwww, vec4(_501.x, _552.x, _603.x, _654.x).zwxy));
    vec2 _1126 = fract(((_416.yz * g_UboPixel.v[8u].yx) + vec2(-0.5)).xy);
    vec2 _1129 = _180.yy - _1126.xy;
    vec4 _1130 = vec4(_1129.x, _1129.y, _1126.x, _1126.y);
    vec4 _1133 = _1130.xxyz * _1130.ywzw;
    _1118.z = dot(_1133.zx, _1118.wz);
    vec4 _1140 = _1133.xyxy * _1115.xxyy;
    vec4 _1141 = _1133.wzxy;
    _417.w = dot(_1141, _1115.yxzw);
    _1110.w = dot(_1141, _1113.wzxy);
    vec2 _1150 = _417.xw + _1110.zw;
    _1140.x = _1140.x + _1140.w;
    float _1158 = clamp(inversesqrt(abs(_1150.x)), _411, _410);
    _1105.w = _1158;
    _1133.x = _344 * _1158;
    vec2 _1164 = _1133.wy * _1118.xy;
    vec4 _1168 = _1133.zwzw * _1113.xxyy;
    vec2 _1171 = _1140.zy + vec4(_1164.x, _1164.y, _1118.z, _1118.w).yz;
    vec3 _1175 = vec4(_1140.x, _1171.x, _1171.y, _1140.w).xyz + _1168.xzy;
    float _1178 = _1175.x + _1168.w;
    vec3 _1185 = _1105.xyz * _1105.wwz;
    vec3 _1190 = vec4(_1133.x, _1185.x, _1185.y, _1185.z).zxy;
    vec4 _1200 = vec4(_1178, (_1175.z + _1150.y) + (_1175.y + _1164.x), clamp(1.0 / DK_IN_in_var_TEXCOORD0.w, _411, _410), clamp(dot(_1190, -g_UboPixel.v[49u].zxy), 0.0, 1.0));
    vec3 _1202 = _1200.zxy * vec3(0.5, 0.5, 0.125);
    vec4 _1207;
    _1207.x = (_1202.x * DK_IN_in_var_TEXCOORD0.x) + 0.5;
    vec4 _1214;
    _1214.x = clamp(g_UboPixel.v[21u].w * dot(_1096, _1096), 0.0, 1.0);
    _1214.y = clamp(g_UboPixel.v[38u].w * _1095, 0.0, 1.0);
    float _1224 = (((_1202.y + _1202.z) - _1178) * g_UboPixel.v[62u].x) + _1178;
    _1214.z = _1224;
    vec3 _1227 = _180.yyy;
    vec3 _1228 = _1227 - _1214.zxy;
    vec4 _1234;
    _1234.y = (_1185.z * _1228.x) + _1224;
    vec3 _1239 = _1234.yyy * g_UboPixel.v[30u].xzy;
    vec4 _1240 = vec4(_1239.x, _1239.y, _1239.z, 0.0);
    _1240.w = 0.5 * DK_IN_in_var_TEXCOORD0.y;
    vec4 _1245 = _1240.xzyw * _1200.wwwz;
    _1234.z = _1245.w + 0.5;
    _1234.x = clamp(g_UboPixel.v[18u].w * _1099, 0.0, 1.0);
    vec3 _1254 = _1227 - _1234.zxy;
    vec4 _1267 = texture(dk_tex_b3, vec4(_1207.x, _1254.x, _1254.y, _1254.z).xy);
    uint _1268 = g_UboShared.v[24u].z >> 16u;
    uint _1269 = _1268 & 15u;
    uint _1270 = g_UboShared.v[24u].z >> 13u;
    uint _1271 = _1270 & 7u;
    int _1274 = g_sasrtConvKnown2 ? (int(g_sasrtConv2 << 19u) >> 26) : (int(g_UboShared.v[0u].z << 6u) >> 26);
    bool _1280;
    if ((_1269 | _1271) == 0u)
    {
        _1280 = _1274 != 0;
    }
    else
    {
        _1280 = true;
    }
    _1280 = _1280 && ((g_sasrtPlainFetch >> 2u) & 1u) == 0u;
    vec4 _1397;
    SPIRV_CROSS_BRANCH
    if (_1280)
    {
        float _1283 = _1267.x;
        float _1286 = clamp(_1283, 0.0, 1.0);
        bool _1287 = _1286 >= 0.3764705955982208251953125;
        bool _1288 = _1286 >= 0.752941191196441650390625;
        bool _1290 = _1286 >= 0.2509804069995880126953125;
        float _1292 = dk_sel(_1287, (dk_sel(_1288, 0.0078125, 0.00390625)), (dk_sel(_1290, 0.001953125, 0.0009765625)));
        float _1298 = ((_1286 * 261120.0) * _1292) + (dk_sel(_1287, (dk_sel(_1288, (-1024.0), (-256.0))), (dk_sel(_1290, (-64.0), 0.0))));
        float _1309 = _1267.y;
        float _1313 = clamp(_1309, 0.0, 1.0);
        bool _1314 = _1313 >= 0.3764705955982208251953125;
        bool _1315 = _1313 >= 0.752941191196441650390625;
        bool _1317 = _1313 >= 0.2509804069995880126953125;
        float _1319 = dk_sel(_1314, (dk_sel(_1315, 0.0078125, 0.00390625)), (dk_sel(_1317, 0.001953125, 0.0009765625)));
        float _1325 = ((_1313 * 261120.0) * _1319) + (dk_sel(_1314, (dk_sel(_1315, (-1024.0), (-256.0))), (dk_sel(_1317, (-64.0), 0.0))));
        float _1337 = _1267.z;
        float _1341 = clamp(_1337, 0.0, 1.0);
        bool _1342 = _1341 >= 0.3764705955982208251953125;
        bool _1343 = _1341 >= 0.752941191196441650390625;
        bool _1345 = _1341 >= 0.2509804069995880126953125;
        float _1347 = dk_sel(_1342, (dk_sel(_1343, 0.0078125, 0.00390625)), (dk_sel(_1345, 0.001953125, 0.0009765625)));
        float _1353 = ((_1341 * 261120.0) * _1347) + (dk_sel(_1342, (dk_sel(_1343, (-1024.0), (-256.0))), (dk_sel(_1345, (-64.0), 0.0))));
        float _1365 = _1267.w;
        float _1369 = clamp(_1365, 0.0, 1.0);
        bool _1370 = _1369 >= 0.3764705955982208251953125;
        bool _1371 = _1369 >= 0.752941191196441650390625;
        bool _1373 = _1369 >= 0.2509804069995880126953125;
        float _1375 = dk_sel(_1370, (dk_sel(_1371, 0.0078125, 0.00390625)), (dk_sel(_1373, 0.001953125, 0.0009765625)));
        float _1381 = ((_1369 * 261120.0) * _1375) + (dk_sel(_1370, (dk_sel(_1371, (-1024.0), (-256.0))), (dk_sel(_1373, (-64.0), 0.0))));
        vec4 _1396 = vec4(dk_sel(((_1268 & 1u) != 0u), ((_1298 + trunc(_1298 * _1292)) * 0.000977517105638980865478515625), (dk_sel(((_1270 & 1u) != 0u), ((_1283 * 2.0) - 1.0), _1283))), dk_sel((((_1269 >> 1u) & 1u) != 0u), ((_1325 + trunc(_1325 * _1319)) * 0.000977517105638980865478515625), (dk_sel((((_1271 >> 1u) & 1u) != 0u), ((_1309 * 2.0) - 1.0), _1309))), dk_sel((((_1269 >> 2u) & 1u) != 0u), ((_1353 + trunc(_1353 * _1347)) * 0.000977517105638980865478515625), (dk_sel((((_1271 >> 2u) & 1u) != 0u), ((_1337 * 2.0) - 1.0), _1337))), dk_sel((((_1269 >> 3u) & 1u) != 0u), ((_1381 + trunc(_1381 * _1375)) * 0.000977517105638980865478515625), (dk_sel((((_1271 >> 3u) & 1u) != 0u), ((_1365 * 2.0) - 1.0), _1365)))) * exp2(float(_1274));
        _1397 = _1396;
    }
    else
    {
        _1397 = _1267;
    }
    vec4 _1409 = texture(dk_tex_b4, DK_IN_in_var_TEXCOORD5.xy);
    uint _1410 = g_UboShared.v[24u].w >> 16u;
    uint _1411 = _1410 & 15u;
    uint _1412 = g_UboShared.v[24u].w >> 13u;
    uint _1413 = _1412 & 7u;
    int _1416 = g_sasrtConvKnown3 ? (int(g_sasrtConv3 << 19u) >> 26) : (int(g_UboShared.v[0u].w << 6u) >> 26);
    bool _1422;
    if ((_1411 | _1413) == 0u)
    {
        _1422 = _1416 != 0;
    }
    else
    {
        _1422 = true;
    }
    _1422 = _1422 && ((g_sasrtPlainFetch >> 3u) & 1u) == 0u;
    vec4 _1511;
    SPIRV_CROSS_BRANCH
    if (_1422)
    {
        float _1425 = _1409.x;
        float _1428 = clamp(_1425, 0.0, 1.0);
        bool _1429 = _1428 >= 0.3764705955982208251953125;
        bool _1430 = _1428 >= 0.752941191196441650390625;
        bool _1432 = _1428 >= 0.2509804069995880126953125;
        float _1434 = dk_sel(_1429, (dk_sel(_1430, 0.0078125, 0.00390625)), (dk_sel(_1432, 0.001953125, 0.0009765625)));
        float _1440 = ((_1428 * 261120.0) * _1434) + (dk_sel(_1429, (dk_sel(_1430, (-1024.0), (-256.0))), (dk_sel(_1432, (-64.0), 0.0))));
        float _1451 = _1409.y;
        float _1455 = clamp(_1451, 0.0, 1.0);
        bool _1456 = _1455 >= 0.3764705955982208251953125;
        bool _1457 = _1455 >= 0.752941191196441650390625;
        bool _1459 = _1455 >= 0.2509804069995880126953125;
        float _1461 = dk_sel(_1456, (dk_sel(_1457, 0.0078125, 0.00390625)), (dk_sel(_1459, 0.001953125, 0.0009765625)));
        float _1467 = ((_1455 * 261120.0) * _1461) + (dk_sel(_1456, (dk_sel(_1457, (-1024.0), (-256.0))), (dk_sel(_1459, (-64.0), 0.0))));
        float _1479 = _1409.z;
        float _1483 = clamp(_1479, 0.0, 1.0);
        bool _1484 = _1483 >= 0.3764705955982208251953125;
        bool _1485 = _1483 >= 0.752941191196441650390625;
        bool _1487 = _1483 >= 0.2509804069995880126953125;
        float _1489 = dk_sel(_1484, (dk_sel(_1485, 0.0078125, 0.00390625)), (dk_sel(_1487, 0.001953125, 0.0009765625)));
        float _1495 = ((_1483 * 261120.0) * _1489) + (dk_sel(_1484, (dk_sel(_1485, (-1024.0), (-256.0))), (dk_sel(_1487, (-64.0), 0.0))));
        _1511 = vec4(dk_sel(((_1410 & 1u) != 0u), ((_1440 + trunc(_1440 * _1434)) * 0.000977517105638980865478515625), (dk_sel(((_1412 & 1u) != 0u), ((_1425 * 2.0) - 1.0), _1425))), dk_sel((((_1411 >> 1u) & 1u) != 0u), ((_1467 + trunc(_1467 * _1461)) * 0.000977517105638980865478515625), (dk_sel((((_1413 >> 1u) & 1u) != 0u), ((_1451 * 2.0) - 1.0), _1451))), dk_sel((((_1411 >> 2u) & 1u) != 0u), ((_1495 + trunc(_1495 * _1489)) * 0.000977517105638980865478515625), (dk_sel((((_1413 >> 2u) & 1u) != 0u), ((_1479 * 2.0) - 1.0), _1479))), _167) * exp2(float(_1416));
    }
    else
    {
        _1511 = _1409;
    }
    vec4 _1515;
    _1515.w = g_UboPixel.v[61u].x;
    vec4 _1525;
    _1525.x = dot(_1190, _1096);
    _1525.y = dot(_1190, _1094);
    _1525.z = dot(_1190, _1098);
    vec4 _1536;
    _1536.w = clamp(dot(_1190, -g_UboPixel.v[51u].zxy), 0.0, 1.0);
    _1536.x = clamp(dot(_1190, -g_UboPixel.v[48u].zxy), 0.0, 1.0);
    float _1549 = clamp(dot(_1190, -g_UboPixel.v[50u].zxy), 0.0, 1.0);
    vec3 _1563 = (_1536.www * g_UboPixel.v[41u].xzy) + ((_1536.xxx * g_UboPixel.v[36u].xyz) + DK_IN_in_var_TEXCOORD4.xyz).xzy;
    vec4 _1564 = vec4(_1563.x, _1563.y, _1563.z, 0.0);
    vec3 _1567 = clamp(_1525.xyz * vec3(0.25), vec3(0.0), vec3(1.0));
    vec4 _1572;
    _1572.x = g_UboPixel.v[23u].x * _1549;
    vec2 _1575 = _1567.yx * _1228.zy;
    _1572.y = g_UboPixel.v[23u].y * _1549;
    _1564.w = _1567.z * _1254.y;
    _1572.z = g_UboPixel.v[23u].z * _1549;
    vec3 _1618 = ((((_1564.www * g_UboPixel.v[43u].xzy) + ((_1575.xxx * g_UboPixel.v[35u].xyz) + ((_1575.yyy * g_UboPixel.v[20u].xzy) + ((_1572.xyz * _1254.zzz) + _1564.xzy).xzy).xzy).xzy).xzy + _1245.xyz).xyz * clamp(((_1397.xyz - _1511.xyz).xyz * _1397.www) + _1511.xyz, vec3(0.0), vec3(1.0)).xyz).xyz;
    vec3 _1624 = ((DK_IN_in_var_COLOR1.xyz - _1618).xyz * DK_IN_in_var_COLOR1.www) + _1618;
    vec4 _1625 = vec4(_1624.x, _1624.y, _1624.z, _1515.w);
    float _1630 = uintBitsToFloat(g_UboShared.v[34u].z);
    if (!((g_banjoAlphaFunc != 0u) ? (dk_sel((DK_ALPHA_FUNC == 0u), false, (dk_sel((DK_ALPHA_FUNC == 1u), (g_UboPixel.v[61u].x < _1630), (dk_sel((DK_ALPHA_FUNC == 2u), (g_UboPixel.v[61u].x == _1630), (dk_sel((DK_ALPHA_FUNC == 3u), (g_UboPixel.v[61u].x <= _1630), (dk_sel((DK_ALPHA_FUNC == 4u), (g_UboPixel.v[61u].x > _1630), (dk_sel((DK_ALPHA_FUNC == 5u), (g_UboPixel.v[61u].x != _1630), (dk_sel((DK_ALPHA_FUNC == 6u), (g_UboPixel.v[61u].x >= _1630), true)))))))))))))) : dk_alpha_pass(g_UboShared.v[34u].w, g_UboPixel.v[61u].x, _1630)))
    {
        discard;
    }
    bool _1657;
    if (_137)
    {
        _1657 = g_UboPixel.v[61u].x <= 0.0;
    }
    else
    {
        _1657 = false;
    }
    bool _1664;
    if (_1657)
    {
        _1664 = !any(isnan(_1624.xyz));
    }
    else
    {
        _1664 = false;
    }
    bool _1673;
    if (!_1664)
    {
        bool _1672;
        if (_138)
        {
            _1672 = all(lessThanEqual(_1625, vec4(0.0)));
        }
        else
        {
            _1672 = false;
        }
        _1673 = _1672;
    }
    else
    {
        _1673 = true;
    }
    if (_1673)
    {
        discard;
    }
    uint _1676 = g_banjoTargetBias & 63u;
    bool _1677 = _1676 != 0u;
    float _1686;
    if (_1677)
    {
        _1686 = pow(2.0, float(int(_1676 << 26u) >> 26));
    }
    else
    {
        _1686 = 1.0;
    }
    vec4 _1693;
    if (dk_sel(_1677, _139, false))
    {
        vec3 _1691 = _1624.xyz * _1686;
        _1693 = vec4(_1691.x, _1691.y, _1691.z, _1515.w);
    }
    else
    {
        _1693 = _1625;
    }
    uint _1694 = g_banjoTargetGamma & 1u;
    vec4 _1715;
    if (_1694 != 0u)
    {
        vec3 _1700 = clamp(_1693.xyz, vec3(0.0), vec3(1.0)) * 1024.0;
        vec3 _1713 = mix(mix(mix(_1700, (_1700 + vec3(64.0)) * vec3(0.5), greaterThanEqual(_1700, vec3(64.0))), (_1700 + vec3(256.0)) * vec3(0.25), greaterThanEqual(_1700, vec3(128.0))), (_1700 + vec3(1024.0)) * vec3(0.125), greaterThanEqual(_1700, vec3(512.0))) * vec3(0.0039215688593685626983642578125);
        _1715 = vec4(_1713.x, _1713.y, _1713.z, _1693.w);
    }
    else
    {
        _1715 = _1693;
    }
    vec4 _1722;
    if (_1677)
    {
        vec4 _1721 = _1715;
        _1721.w = clamp(_1715.w * _1686, 0.0, 1.0);
        _1722 = _1721;
    }
    else
    {
        _1722 = _1715;
    }
    uint _1724 = g_banjoOutputTrim & 1u;
    uint _1726 = g_banjoOutputTrim & 2u;
    uint _1728 = g_banjoOutputTrim & 4u;
    uint _1730 = g_banjoOutputTrim & 8u;
    out_var_SV_Target0 = mix(_1722, vec4(dk_sel(_140, 60000.0, 0.0)), bvec4(_1724 != 0u, _1726 != 0u, _1728 != 0u, _1730 != 0u));
    if (g_banjoTxq == 2u && g_dkTxqBad)
    {
        out_var_SV_Target0 = vec4(1.0, 0.0, 1.0, 1.0);
    }
    if (((g_ult7e3 >> 0u) & 1u) != 0u) { out_var_SV_Target0 = dk_clamp7e3(out_var_SV_Target0); }
}

