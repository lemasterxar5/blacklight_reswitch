#version 460
// =====================================================================================================================
// ps_9C035233977C60BB, hand-written shadow footprint (prototype-nx, 2026-11-29). run34 GPU list
// =====================================================================================================================
// banjo-dk ubo=0xe ssbo=0x0 tex=0 texb=0:0:384:2,1:0:384,2:16:400,3:12:396,4:260:388,5:0:65535 txq=0x20
#ifndef SPIRV_CROSS_CONSTANT_ID_990
#define SPIRV_CROSS_CONSTANT_ID_990 0u
#endif
const uint g_ult7e3 = SPIRV_CROSS_CONSTANT_ID_990;
#ifndef SPIRV_CROSS_CONSTANT_ID_950
#define SPIRV_CROSS_CONSTANT_ID_950 0u
#endif
const uint g_sasrtConv0 = SPIRV_CROSS_CONSTANT_ID_950;
const bool g_sasrtConvKnown0 = (g_sasrtConv0 >> 15u) != 0u;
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
#ifndef SPIRV_CROSS_CONSTANT_ID_967
#define SPIRV_CROSS_CONSTANT_ID_967 0u
#endif
const uint g_sasrtExp967 = SPIRV_CROSS_CONSTANT_ID_967;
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
layout(binding = 4) uniform samplerCube dk_tex_b4;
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
const bool _149 = (g_banjoBlendSkip == 1u);
const bool _150 = (g_banjoBlendSkip == 2u);
const bool _151 = (g_banjoTargetBiasRgb != 0u);
const bool _152 = (g_banjoTrimPoison != 0u);
vec4 _178;
float _179;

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
    vec4 _181 = DK_IN_in_var_TEXCOORD1;
    vec4 _185 = DK_IN_in_var_TEXCOORD5;
    vec4 _192 = vec4(1.0, 0.0, -3.0, g_UboPixel.v[254u].w);
    vec4 _196 = vec4(0.5, 0.125, 1.5, g_UboPixel.v[255u].w);
    vec4 _201;
    _201.x = clamp((DK_IN_in_var_TEXCOORD3.w * g_UboPixel.v[254u].w) + (-3.0), 0.0, 1.0);
    vec4 _227 = (_181.xxxx * g_UboPixel.v[0u].yxwz) + ((_181.yyyy * g_UboPixel.v[1u].yxzw) + ((_181.zzzz * g_UboPixel.v[2u].yxwz) + (_181.wwww * g_UboPixel.v[3u].yxzw).xywz).xywz).xywz;
    vec4 _250 = vec4(greaterThan(g_UboPixel.v[10u].zyxw, max(abs(g_UboPixel.v[7u].wzyx - _227.yyyy), abs(g_UboPixel.v[5u].wzyx - _227.xxxx) * g_UboPixel.v[53u].xxxx).yzwx));
    vec3 _266 = mix(mix(g_UboPixel.v[14u].yxz, g_UboPixel.v[15u].yxz, greaterThan(_250.zzz, vec3(0.0))).xyz, g_UboPixel.v[9u].yxz, greaterThan(_250.yyy, vec3(0.0)));
    vec3 _280 = mix(mix(_266.xyz, g_UboPixel.v[11u].yxz, greaterThan(_250.xxx, vec3(0.0))).xyz, g_UboPixel.v[4u].yxz, greaterThan(_250.www, vec3(0.0)));
    vec2 _286 = (_227.xy + _280.xy).xy * _280.zz;
    vec4 _287 = vec4(_201.x, _286.x, _286.y, 0.0);
    float _292 = uintBitsToFloat(g_UboShared.v[83u].w);
    float _293 = -_292;
    float _294 = clamp(1.0 / _227.z, _293, _292);
    _287.w = _294;
    vec3 _298 = _287.xyz * _287.xww;
    vec4 _299 = vec4(_298.x, _298.y, _298.z, vec4(0.0).w);
    uint _304 = g_UboShared.v[24u].x + 2u;
    vec2 _305 = _298.zy;
    uint _306 = g_UboShared.v[0u].x & 67108863u;
    uint _315 = g_sasrtOneX ? 0u : ((g_UboShared.v[0u].x >> 26u) & 7u);
    vec2 _330 = vec2(dk_sel((_315 == 1u), 0.666666686534881591796875, (dk_sel((_315 == 2u), 1.5, (dk_sel((_315 == 3u), 2.0, (dk_sel((_315 == 4u), (float(g_UboShared.v[84u].w & 65535u) / 720.0), (dk_sel((_315 == 5u), 4.0, (dk_sel((_315 == 6u), (float(g_UboShared.v[84u].w >> 16u) / 720.0), (dk_sel((_315 == 7u), 1.33333337306976318359375, 1.0))))))))))))));
    // ---- hand-written (prototype-nx 2026-11-29, tools/hand_shadow_taps.py): the soft-shadow footprint, 12 taps at the texel
    // size worked out once, issued together, then converted under one uniform branch per group (same values as the translation).
    vec2 hs_ts = vec2(uvec2(roundEven(vec2(uvec2(((g_banjoTxq == 1u) ? ivec2(g_UboTexSize.v[5u].xy) : ((g_banjoTxq == 2u) ? dk_txq_check(ivec2(g_UboTexSize.v[5u].xy), textureSize(dk_tex_b5, 0)) : textureSize(dk_tex_b5, 0))))) / _330)));
    vec4 _338 = texture(dk_tex_b0, _305 + (vec2(-0.5, 0.5) / hs_ts));
    vec4 _398 = texture(dk_tex_b0, _305 + (vec2(0.5) / hs_ts));
    vec4 _450 = texture(dk_tex_b1, _305 + (vec2(-0.5, 1.5) / hs_ts));
    vec4 _507 = texture(dk_tex_b1, _305 + (vec2(0.5, 1.5) / hs_ts));
    vec4 _559 = texture(dk_tex_b0, _305 + (vec2(-0.5) / hs_ts));
    vec4 _610 = texture(dk_tex_b0, _305 + (vec2(0.5, -0.5) / hs_ts));
    vec4 _661 = texture(dk_tex_b1, _305 + (vec2(-0.5, -1.5) / hs_ts));
    vec4 _712 = texture(dk_tex_b1, _305 + (vec2(0.5, -1.5) / hs_ts));
    vec4 _764 = texture(dk_tex_b1, _305 + (vec2(-1.5, -0.5) / hs_ts));
    vec4 _815 = texture(dk_tex_b1, _305 + (vec2(-1.5, 0.5) / hs_ts));
    vec4 _866 = texture(dk_tex_b1, _305 + (vec2(1.5, 0.5) / hs_ts));
    vec4 _917 = texture(dk_tex_b1, _305 + (vec2(1.5, -0.5) / hs_ts));
    uint _339 = g_UboShared.v[24u].x >> 16u;
    uint _341 = g_UboShared.v[24u].x >> 13u;
    int _345 = g_sasrtConvKnown0 ? (int(g_sasrtConv0 << 19u) >> 26) : (int(g_UboShared.v[0u].x << 6u) >> 26);
    bool _347 = ((_339 & 15u) | (_341 & 7u)) == 0u;
    uint _451 = g_UboShared.v[24u].x >> 16u;
    uint _453 = g_UboShared.v[24u].x >> 13u;
    bool _456 = ((_451 & 15u) | (_453 & 7u)) == 0u;
    vec4 _384 = _338;
    vec4 _435 = _398;
    vec4 _493 = _450;
    vec4 _544 = _507;
    vec4 _596 = _559;
    vec4 _647 = _610;
    vec4 _698 = _661;
    vec4 _749 = _712;
    vec4 _801 = _764;
    vec4 _852 = _815;
    vec4 _903 = _866;
    vec4 _954 = _917;
    SPIRV_CROSS_BRANCH
    if (((_347) ? (_345 != 0) : true) && (!g_vivaRound || ((g_sasrtPlainFetch >> 0u) & 1u) == 0u))
    {
        _384.x = hs_conv1(_338.x, ((_339 & 1u) != 0u), ((_341 & 1u) != 0u)) * exp2(float(_345));
        _435.x = hs_conv1(_398.x, ((_339 & 1u) != 0u), ((_341 & 1u) != 0u)) * exp2(float(_345));
        _596.x = hs_conv1(_559.x, ((_339 & 1u) != 0u), ((_341 & 1u) != 0u)) * exp2(float(_345));
        _647.x = hs_conv1(_610.x, ((_339 & 1u) != 0u), ((_341 & 1u) != 0u)) * exp2(float(_345));
    }
    SPIRV_CROSS_BRANCH
    if (((_456) ? (_345 != 0) : true) && ((g_sasrtPlainFetch >> 0u) & 1u) == 0u)
    {
        _493.x = hs_conv1(_450.x, ((_451 & 1u) != 0u), ((_453 & 1u) != 0u)) * exp2(float(_345));
        _544.x = hs_conv1(_507.x, ((_451 & 1u) != 0u), ((_453 & 1u) != 0u)) * exp2(float(_345));
        _698.x = hs_conv1(_661.x, ((_451 & 1u) != 0u), ((_453 & 1u) != 0u)) * exp2(float(_345));
        _749.x = hs_conv1(_712.x, ((_451 & 1u) != 0u), ((_453 & 1u) != 0u)) * exp2(float(_345));
        _801.x = hs_conv1(_764.x, ((_451 & 1u) != 0u), ((_453 & 1u) != 0u)) * exp2(float(_345));
        _852.x = hs_conv1(_815.x, ((_451 & 1u) != 0u), ((_453 & 1u) != 0u)) * exp2(float(_345));
        _903.x = hs_conv1(_866.x, ((_451 & 1u) != 0u), ((_453 & 1u) != 0u)) * exp2(float(_345));
        _954.x = hs_conv1(_917.x, ((_451 & 1u) != 0u), ((_453 & 1u) != 0u)) * exp2(float(_345));
    }
    vec4 _968 = texture(dk_tex_b2, DK_IN_in_var_TEXCOORD7.xy);
    uint _969 = g_UboShared.v[25u].x >> 16u;
    uint _970 = _969 & 15u;
    uint _971 = g_UboShared.v[25u].x >> 13u;
    uint _972 = _971 & 7u;
    int _975 = g_sasrtConvKnown4 ? (int(g_sasrtConv4 << 19u) >> 26) : (int(g_UboShared.v[1u].x << 6u) >> 26);
    bool _981;
    if ((_970 | _972) == 0u)
    {
        _981 = _975 != 0;
    }
    else
    {
        _981 = true;
    }
    _981 = _981 && ((g_sasrtPlainFetch >> 4u) & 1u) == 0u;
    vec4 _1070;
    SPIRV_CROSS_BRANCH
    if (_981)
    {
        float _984 = _968.x;
        float _987 = clamp(_984, 0.0, 1.0);
        bool _988 = _987 >= 0.3764705955982208251953125;
        bool _989 = _987 >= 0.752941191196441650390625;
        bool _991 = _987 >= 0.2509804069995880126953125;
        float _993 = dk_sel(_988, (dk_sel(_989, 0.0078125, 0.00390625)), (dk_sel(_991, 0.001953125, 0.0009765625)));
        float _999 = ((_987 * 261120.0) * _993) + (dk_sel(_988, (dk_sel(_989, (-1024.0), (-256.0))), (dk_sel(_991, (-64.0), 0.0))));
        float _1010 = _968.y;
        float _1014 = clamp(_1010, 0.0, 1.0);
        bool _1015 = _1014 >= 0.3764705955982208251953125;
        bool _1016 = _1014 >= 0.752941191196441650390625;
        bool _1018 = _1014 >= 0.2509804069995880126953125;
        float _1020 = dk_sel(_1015, (dk_sel(_1016, 0.0078125, 0.00390625)), (dk_sel(_1018, 0.001953125, 0.0009765625)));
        float _1026 = ((_1014 * 261120.0) * _1020) + (dk_sel(_1015, (dk_sel(_1016, (-1024.0), (-256.0))), (dk_sel(_1018, (-64.0), 0.0))));
        float _1038 = _968.z;
        float _1042 = clamp(_1038, 0.0, 1.0);
        bool _1043 = _1042 >= 0.3764705955982208251953125;
        bool _1044 = _1042 >= 0.752941191196441650390625;
        bool _1046 = _1042 >= 0.2509804069995880126953125;
        float _1048 = dk_sel(_1043, (dk_sel(_1044, 0.0078125, 0.00390625)), (dk_sel(_1046, 0.001953125, 0.0009765625)));
        float _1054 = ((_1042 * 261120.0) * _1048) + (dk_sel(_1043, (dk_sel(_1044, (-1024.0), (-256.0))), (dk_sel(_1046, (-64.0), 0.0))));
        _1070 = vec4(dk_sel(((_969 & 1u) != 0u), ((_999 + trunc(_999 * _993)) * 0.000977517105638980865478515625), (dk_sel(((_971 & 1u) != 0u), ((_984 * 2.0) - 1.0), _984))), dk_sel((((_970 >> 1u) & 1u) != 0u), ((_1026 + trunc(_1026 * _1020)) * 0.000977517105638980865478515625), (dk_sel((((_972 >> 1u) & 1u) != 0u), ((_1010 * 2.0) - 1.0), _1010))), dk_sel((((_970 >> 2u) & 1u) != 0u), ((_1054 + trunc(_1054 * _1048)) * 0.000977517105638980865478515625), (dk_sel((((_972 >> 2u) & 1u) != 0u), ((_1038 * 2.0) - 1.0), _1038))), _179) * exp2(float(_975));
    }
    else
    {
        _1070 = _968;
    }
    vec4 _1071 = vec4(_1070.x, _1070.y, _1070.z, vec4(0.0).w);
    uint _1076 = g_UboShared.v[0u].w & 67108863u;
    vec4 _1082 = texture(dk_tex_b3, DK_IN_in_var_TEXCOORD7.xy);
    uint _1083 = g_UboShared.v[24u].w >> 16u;
    uint _1084 = _1083 & 15u;
    uint _1085 = g_UboShared.v[24u].w >> 13u;
    uint _1086 = _1085 & 7u;
    int _1089 = g_sasrtConvKnown3 ? (int(g_sasrtConv3 << 19u) >> 26) : (int(g_UboShared.v[0u].w << 6u) >> 26);
    bool _1091 = (_1084 | _1086) == 0u;
    bool _1095;
    if (_1091)
    {
        _1095 = _1089 != 0;
    }
    else
    {
        _1095 = true;
    }
    _1095 = _1095 && ((g_sasrtPlainFetch >> 3u) & 1u) == 0u;
    vec4 _1130;
    SPIRV_CROSS_BRANCH
    if (_1095)
    {
        float _1098 = _1082.w;
        float _1102 = clamp(_1098, 0.0, 1.0);
        bool _1103 = _1102 >= 0.3764705955982208251953125;
        bool _1104 = _1102 >= 0.752941191196441650390625;
        bool _1106 = _1102 >= 0.2509804069995880126953125;
        float _1108 = dk_sel(_1103, (dk_sel(_1104, 0.0078125, 0.00390625)), (dk_sel(_1106, 0.001953125, 0.0009765625)));
        float _1114 = ((_1102 * 261120.0) * _1108) + (dk_sel(_1103, (dk_sel(_1104, (-1024.0), (-256.0))), (dk_sel(_1106, (-64.0), 0.0))));
        _1130 = vec4(_179, _179, _179, dk_sel((((_1084 >> 3u) & 1u) != 0u), ((_1114 + trunc(_1114 * _1108)) * 0.000977517105638980865478515625), (dk_sel((((_1086 >> 3u) & 1u) != 0u), ((_1098 * 2.0) - 1.0), _1098)))) * exp2(float(_1089));
    }
    else
    {
        _1130 = _1082;
    }
    _185.w = _1130.w;
    vec3 _1142 = (DK_IN_in_var_TEXCOORD2.yxz * DK_IN_in_var_TEXCOORD4.zyx) - (DK_IN_in_var_TEXCOORD2.zxy * DK_IN_in_var_TEXCOORD4.yzx).xzy;
    vec4 _1149;
    _1149.x = clamp(inversesqrt(abs(dot(_185.zxy, _185.zxy))), _293, _292);
    _299.w = clamp(_1130.w * g_UboPixel.v[63u].x, 0.0, 1.0);
    _1149.y = clamp(inversesqrt(abs(dot(DK_IN_in_var_TEXCOORD3.zxy, DK_IN_in_var_TEXCOORD3.zxy))), _293, _292);
    vec3 _1166 = (_1149.yyy * DK_IN_in_var_TEXCOORD3.xyz) - g_UboPixel.v[49u].xyz;
    _1071.w = clamp(1.0 / (g_UboPixel.v[64u].x * g_UboPixel.v[64u].x), _293, _292);
    vec3 _1178 = _1166.zxy;
    vec4 _1181 = _1071.xzyw + _1071.xzyw;
    vec3 _1183 = _1181.xzy + vec3(-1.0);
    vec4 _1186 = _1183.xxxy * DK_IN_in_var_TEXCOORD2;
    vec4 _1188;
    _1188.x = _294 * _227.w;
    vec3 _1193 = (_1186.www * _1142.xzy) + _1186.xyz;
    vec4 _1194 = vec4(0.0, _1193.x, _1193.y, _1193.z);
    vec4 _1197 = vec4(greaterThanEqual(_1188.xxxx, vec4(_801.x, _852.x, _903.x, _954.x)));
    vec4 _1199 = vec4(greaterThanEqual(_1188.xxxx, vec4(_596.x, _647.x, _698.x, _749.x)));
    vec4 _1201 = vec4(greaterThanEqual(_1188.xxxx, vec4(_384.x, _435.x, _493.x, _544.x)));
    vec2 _1209 = fract(((_299.yz * g_UboPixel.v[8u].yx) + vec2(-0.5)).xy);
    vec2 _1212 = _192.xx - _1209.xy;
    vec4 _1213 = vec4(_1212.x, _1212.y, _1209.x, _1209.y);
    vec4 _1216 = _1213.xxyz * _1213.ywzw;
    vec4 _1219 = _1216.zwwz * _1201.xyxy;
    float _1220 = _1183.z;
    vec4 _1221 = _1216.wzxy;
    _1194.x = dot(_1221, _1199.yxzw);
    vec2 _1231 = _1216.wy * _1197.zw;
    vec4 _1232 = vec4(_1231.x, _1231.y, vec4(_1142.x, _1142.y, _266.z, _1142.z).z, 0.0);
    _1232.w = dot(_1216.zx, _1197.yx);
    vec4 _1241 = _1216.xyyx * _1199.xyxy;
    vec2 _1244 = _1241.wz + _1232.yw;
    vec4 _1245 = vec4(0.0, _1244.x, _1244.y, _185.w);
    vec4 _1251 = _1194.xywz + vec4(dot(_1221, _1201.wzxy), DK_IN_in_var_TEXCOORD4.x * _1220, DK_IN_in_var_TEXCOORD4.y * _1220, DK_IN_in_var_TEXCOORD4.z * _1220).xywz;
    vec3 _1252 = _1251.zyw;
    _1245.x = _1241.x + _1241.y;
    vec3 _1260 = _1245.yxz + _1219.wxz;
    vec4 _1264;
    _1264.y = clamp(inversesqrt(abs(dot(_1178, _1178))), _293, _292);
    float _1267 = _1260.y + _1219.y;
    vec4 _1268;
    _1268.z = _1267;
    _1264.x = clamp(inversesqrt(abs(dot(_1252, _1252))), _293, _292);
    vec3 _1275 = _1166.xyz * _1264.yyy;
    vec3 _1282 = (_1251.ywz * _1264.xxx).zxy;
    float _1286 = clamp(dot(_1282, -g_UboPixel.v[49u].zxy), 0.0, 1.0);
    float _1293 = (_1260.z + _1251.x) + (_1231.x + _1260.x);
    _1268.y = _1293;
    float _1306 = g_UboPixel.v[62u].x + g_UboPixel.v[62u].x;
    vec4 _1307 = vec4(0.0, 0.0, _1267, _1286);
    float _1315 = ((dot(_1268.zy, _196.xy) - _1267) * g_UboPixel.v[61u].x) + _1267;
    _1307.y = clamp(_1306 * exp2(_1181.w * clamp(log2(clamp(dot(_1282, _1275.zxy), 0.0, 1.0)), _293, _292)), 0.0, 1.0) * float(_1286 > g_UboPixel.v[255u].w);
    _1307.x = 1.0 - _1315;
    vec2 _1324 = _299.xw * _1307.xy;
    vec4 _1325 = vec4(_1324.x, _1324.y, 0.0, _1307.w);
    float _1327 = _1315 + _1324.x;
    _181.w = _1327;
    _1325.z = clamp(dot(_1282, -g_UboPixel.v[51u].zxy), 0.0, 1.0);
    vec4 _1337;
    _1337.x = 0.5 * _1327;
    vec4 _1347 = textureLod(dk_tex_b3, DK_IN_in_var_TEXCOORD7.xy, g_UboPixel.v[66u].x);
    bool _1351;
    if (_1091)
    {
        _1351 = _1089 != 0;
    }
    else
    {
        _1351 = true;
    }
    _1351 = _1351 && ((g_sasrtPlainFetch >> 3u) & 1u) == 0u;
    vec4 _1440;
    SPIRV_CROSS_BRANCH
    if (_1351)
    {
        float _1354 = _1347.x;
        float _1357 = clamp(_1354, 0.0, 1.0);
        bool _1358 = _1357 >= 0.3764705955982208251953125;
        bool _1359 = _1357 >= 0.752941191196441650390625;
        bool _1361 = _1357 >= 0.2509804069995880126953125;
        float _1363 = dk_sel(_1358, (dk_sel(_1359, 0.0078125, 0.00390625)), (dk_sel(_1361, 0.001953125, 0.0009765625)));
        float _1369 = ((_1357 * 261120.0) * _1363) + (dk_sel(_1358, (dk_sel(_1359, (-1024.0), (-256.0))), (dk_sel(_1361, (-64.0), 0.0))));
        float _1380 = _1347.y;
        float _1384 = clamp(_1380, 0.0, 1.0);
        bool _1385 = _1384 >= 0.3764705955982208251953125;
        bool _1386 = _1384 >= 0.752941191196441650390625;
        bool _1388 = _1384 >= 0.2509804069995880126953125;
        float _1390 = dk_sel(_1385, (dk_sel(_1386, 0.0078125, 0.00390625)), (dk_sel(_1388, 0.001953125, 0.0009765625)));
        float _1396 = ((_1384 * 261120.0) * _1390) + (dk_sel(_1385, (dk_sel(_1386, (-1024.0), (-256.0))), (dk_sel(_1388, (-64.0), 0.0))));
        float _1408 = _1347.z;
        float _1412 = clamp(_1408, 0.0, 1.0);
        bool _1413 = _1412 >= 0.3764705955982208251953125;
        bool _1414 = _1412 >= 0.752941191196441650390625;
        bool _1416 = _1412 >= 0.2509804069995880126953125;
        float _1418 = dk_sel(_1413, (dk_sel(_1414, 0.0078125, 0.00390625)), (dk_sel(_1416, 0.001953125, 0.0009765625)));
        float _1424 = ((_1412 * 261120.0) * _1418) + (dk_sel(_1413, (dk_sel(_1414, (-1024.0), (-256.0))), (dk_sel(_1416, (-64.0), 0.0))));
        _1440 = vec4(dk_sel(((_1083 & 1u) != 0u), ((_1369 + trunc(_1369 * _1363)) * 0.000977517105638980865478515625), (dk_sel(((_1085 & 1u) != 0u), ((_1354 * 2.0) - 1.0), _1354))), dk_sel((((_1084 >> 1u) & 1u) != 0u), ((_1396 + trunc(_1396 * _1390)) * 0.000977517105638980865478515625), (dk_sel((((_1086 >> 1u) & 1u) != 0u), ((_1380 * 2.0) - 1.0), _1380))), dk_sel((((_1084 >> 2u) & 1u) != 0u), ((_1424 + trunc(_1424 * _1418)) * 0.000977517105638980865478515625), (dk_sel((((_1086 >> 2u) & 1u) != 0u), ((_1408 * 2.0) - 1.0), _1408))), _179) * exp2(float(_1089));
    }
    else
    {
        _1440 = _1347;
    }
    vec4 _1451 = texture(dk_tex_b4, (_1149.xxx * _185.xyz).xyz);
    uint _1452 = g_UboShared.v[24u].y >> 16u;
    uint _1453 = _1452 & 15u;
    uint _1454 = g_UboShared.v[24u].y >> 13u;
    uint _1455 = _1454 & 7u;
    int _1458 = ((g_sasrtExp967 >> 7u) != 0u) ? (int(g_sasrtExp967 << 26u) >> 26) : (int(g_UboShared.v[16u].y << 6u) >> 26);
    bool _1464;
    if ((_1453 | _1455) == 0u)
    {
        _1464 = _1458 != 0;
    }
    else
    {
        _1464 = true;
    }
    _1464 = _1464 && ((g_sasrtPlainFetch >> 1u) & 1u) == 0u;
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
        _1553 = vec4(dk_sel(((_1452 & 1u) != 0u), ((_1482 + trunc(_1482 * _1476)) * 0.000977517105638980865478515625), (dk_sel(((_1454 & 1u) != 0u), ((_1467 * 2.0) - 1.0), _1467))), dk_sel((((_1453 >> 1u) & 1u) != 0u), ((_1509 + trunc(_1509 * _1503)) * 0.000977517105638980865478515625), (dk_sel((((_1455 >> 1u) & 1u) != 0u), ((_1493 * 2.0) - 1.0), _1493))), dk_sel((((_1453 >> 2u) & 1u) != 0u), ((_1537 + trunc(_1537 * _1531)) * 0.000977517105638980865478515625), (dk_sel((((_1455 >> 2u) & 1u) != 0u), ((_1521 * 2.0) - 1.0), _1521))), _179) * exp2(float(_1458));
    }
    else
    {
        _1553 = _1451;
    }
    vec3 _1558 = g_UboPixel.v[18u].xyz - _181.xyz;
    vec4 _1559 = vec4(0.0, _1558.x, _1558.y, _1558.z);
    vec4 _1572;
    _1572.w = g_UboPixel.v[60u].x;
    vec3 _1573 = (g_UboPixel.v[21u].xyz - _181.xyz).zxy;
    vec3 _1575 = (g_UboPixel.v[38u].zyx - _181.zyx).xzy;
    vec3 _1577 = _1558.zxy;
    vec3 _1581 = _1245.www * _1553.xyz;
    vec4 _1582 = vec4(0.0, 0.0, 0.0, _181.w);
    _1559.x = dot(_1282, _1575);
    _1559.y = dot(_1282, _1559.wyz);
    _1582.x = clamp(g_UboPixel.v[18u].w * dot(_1577, _1577), 0.0, 1.0);
    _1559.z = dot(_1282, _1573);
    _1582.y = clamp(g_UboPixel.v[38u].w * dot(_1575, _1575), 0.0, 1.0);
    float _1611 = clamp(dot(_1282, -g_UboPixel.v[50u].zxy), 0.0, 1.0);
    _1582.z = clamp(g_UboPixel.v[21u].w * dot(_1573, _1573), 0.0, 1.0);
    vec4 _1622;
    _1622.x = clamp(dot(_1282, -g_UboPixel.v[48u].zxy), 0.0, 1.0);
    vec4 _1627;
    _1627.x = g_UboPixel.v[23u].x * _1611;
    vec3 _1637 = clamp(_1559.zxy * vec3(0.25), vec3(0.0), vec3(1.0));
    vec4 _1638 = vec4(0.0, _1637.x, _1637.y, _1637.z);
    _1627.y = g_UboPixel.v[23u].y * _1611;
    _1627.z = g_UboPixel.v[23u].z * _1611;
    vec4 _1659 = _192.xxxx - _1582.zywx;
    _1638.x = g_UboPixel.v[30u].x * _1327;
    vec3 _1670 = _1638.ywz * _1659.xwy;
    vec4 _1673 = _1638;
    _1673.y = g_UboPixel.v[30u].z * _1327;
    _1673.z = g_UboPixel.v[30u].y * _1327;
    vec3 _1713 = (((_1325.yyy * g_UboPixel.v[30u].xyz).xzy * (_1337.zwx + _196.zzx).zzz).xzy * g_UboPixel.v[30u].www) + (((_1673.xzy * _1325.www) + ((_1670.zzz * g_UboPixel.v[35u].xzy) + ((_1670.yyy * g_UboPixel.v[43u].xyz) + ((_1670.xxx * g_UboPixel.v[20u].xzy) + ((_1627.xyz * _1659.zzz) + ((_1325.zzz * g_UboPixel.v[41u].xzy) + ((_1622.xxx * g_UboPixel.v[36u].xyz) + DK_IN_in_var_TEXCOORD6.xyz).xzy).xzy).xzy).xzy).xzy).xzy).xzy * clamp((_1581.xzy * g_UboPixel.v[65u].xxx) + _1440.xzy, vec3(0.0), vec3(1.0)).xyz).xzy;
    vec3 _1721 = ((DK_IN_in_var_COLOR1.xzy - _1713.xzy).xzy * DK_IN_in_var_COLOR1.www) + _1713.xyz;
    vec4 _1722 = vec4(_1721.x, _1721.y, _1721.z, _1572.w);
    float _1727 = uintBitsToFloat(g_UboShared.v[34u].z);
    if (!((g_banjoAlphaFunc != 0u) ? (dk_sel((DK_ALPHA_FUNC == 0u), false, (dk_sel((DK_ALPHA_FUNC == 1u), (g_UboPixel.v[60u].x < _1727), (dk_sel((DK_ALPHA_FUNC == 2u), (g_UboPixel.v[60u].x == _1727), (dk_sel((DK_ALPHA_FUNC == 3u), (g_UboPixel.v[60u].x <= _1727), (dk_sel((DK_ALPHA_FUNC == 4u), (g_UboPixel.v[60u].x > _1727), (dk_sel((DK_ALPHA_FUNC == 5u), (g_UboPixel.v[60u].x != _1727), (dk_sel((DK_ALPHA_FUNC == 6u), (g_UboPixel.v[60u].x >= _1727), true)))))))))))))) : dk_alpha_pass(g_UboShared.v[34u].w, g_UboPixel.v[60u].x, _1727)))
    {
        discard;
    }
    bool _1754;
    if (_149)
    {
        _1754 = g_UboPixel.v[60u].x <= 0.0;
    }
    else
    {
        _1754 = false;
    }
    bool _1761;
    if (_1754)
    {
        _1761 = !any(isnan(_1721.xyz));
    }
    else
    {
        _1761 = false;
    }
    bool _1770;
    if (!_1761)
    {
        bool _1769;
        if (_150)
        {
            _1769 = all(lessThanEqual(_1722, vec4(0.0)));
        }
        else
        {
            _1769 = false;
        }
        _1770 = _1769;
    }
    else
    {
        _1770 = true;
    }
    if (_1770)
    {
        discard;
    }
    uint _1773 = g_banjoTargetBias & 63u;
    bool _1774 = _1773 != 0u;
    float _1783;
    if (_1774)
    {
        _1783 = pow(2.0, float(int(_1773 << 26u) >> 26));
    }
    else
    {
        _1783 = 1.0;
    }
    vec4 _1790;
    if (dk_sel(_1774, _151, false))
    {
        vec3 _1788 = _1721.xyz * _1783;
        _1790 = vec4(_1788.x, _1788.y, _1788.z, _1572.w);
    }
    else
    {
        _1790 = _1722;
    }
    uint _1791 = g_banjoTargetGamma & 1u;
    vec4 _1812;
    if (_1791 != 0u)
    {
        vec3 _1797 = clamp(_1790.xyz, vec3(0.0), vec3(1.0)) * 1024.0;
        vec3 _1810 = mix(mix(mix(_1797, (_1797 + vec3(64.0)) * vec3(0.5), greaterThanEqual(_1797, vec3(64.0))), (_1797 + vec3(256.0)) * vec3(0.25), greaterThanEqual(_1797, vec3(128.0))), (_1797 + vec3(1024.0)) * vec3(0.125), greaterThanEqual(_1797, vec3(512.0))) * vec3(0.0039215688593685626983642578125);
        _1812 = vec4(_1810.x, _1810.y, _1810.z, _1790.w);
    }
    else
    {
        _1812 = _1790;
    }
    vec4 _1819;
    if (_1774)
    {
        vec4 _1818 = _1812;
        _1818.w = clamp(_1812.w * _1783, 0.0, 1.0);
        _1819 = _1818;
    }
    else
    {
        _1819 = _1812;
    }
    uint _1821 = g_banjoOutputTrim & 1u;
    uint _1823 = g_banjoOutputTrim & 2u;
    uint _1825 = g_banjoOutputTrim & 4u;
    uint _1827 = g_banjoOutputTrim & 8u;
    out_var_SV_Target0 = mix(_1819, vec4(dk_sel(_152, 60000.0, 0.0)), bvec4(_1821 != 0u, _1823 != 0u, _1825 != 0u, _1827 != 0u));
    if (g_banjoTxq == 2u && g_dkTxqBad)
    {
        out_var_SV_Target0 = vec4(1.0, 0.0, 1.0, 1.0);
    }
    if (((g_ult7e3 >> 0u) & 1u) != 0u) { out_var_SV_Target0 = dk_clamp7e3(out_var_SV_Target0); }
}

