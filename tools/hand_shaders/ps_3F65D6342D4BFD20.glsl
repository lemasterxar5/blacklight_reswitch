#version 460
// =====================================================================================================================
// ps_3F65D6342D4BFD20, hand-written shadow footprint (prototype-nx, 2026-11-29). run34 GPU list
// =====================================================================================================================
// banjo-dk ubo=0xe ssbo=0x0 tex=0 texb=0:16:400,1:0:384:2,2:0:384,3:8:392,4:12:396,5:0:65535 txq=0x20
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
const bool _140 = (g_banjoBlendSkip == 1u);
const bool _141 = (g_banjoBlendSkip == 2u);
const bool _142 = (g_banjoTargetBiasRgb != 0u);
const bool _143 = (g_banjoTrimPoison != 0u);
float _171;
vec4 _172;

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
    vec4 _184 = vec4(2.0, 1.0, -3.0, g_UboPixel.v[254u].w);
    vec4 _196 = texture(dk_tex_b0, DK_IN_in_var_TEXCOORD5.xy);
    uint _197 = g_UboShared.v[25u].x >> 16u;
    uint _198 = _197 & 15u;
    uint _199 = g_UboShared.v[25u].x >> 13u;
    uint _200 = _199 & 7u;
    int _203 = g_sasrtConvKnown4 ? (int(g_sasrtConv4 << 19u) >> 26) : (int(g_UboShared.v[1u].x << 6u) >> 26);
    bool _209;
    if ((_198 | _200) == 0u)
    {
        _209 = _203 != 0;
    }
    else
    {
        _209 = true;
    }
    _209 = _209 && ((g_sasrtPlainFetch >> 4u) & 1u) == 0u;
    vec4 _298;
    SPIRV_CROSS_BRANCH
    if (_209)
    {
        float _212 = _196.x;
        float _215 = clamp(_212, 0.0, 1.0);
        bool _216 = _215 >= 0.3764705955982208251953125;
        bool _217 = _215 >= 0.752941191196441650390625;
        bool _219 = _215 >= 0.2509804069995880126953125;
        float _221 = dk_sel(_216, (dk_sel(_217, 0.0078125, 0.00390625)), (dk_sel(_219, 0.001953125, 0.0009765625)));
        float _227 = ((_215 * 261120.0) * _221) + (dk_sel(_216, (dk_sel(_217, (-1024.0), (-256.0))), (dk_sel(_219, (-64.0), 0.0))));
        float _238 = _196.y;
        float _242 = clamp(_238, 0.0, 1.0);
        bool _243 = _242 >= 0.3764705955982208251953125;
        bool _244 = _242 >= 0.752941191196441650390625;
        bool _246 = _242 >= 0.2509804069995880126953125;
        float _248 = dk_sel(_243, (dk_sel(_244, 0.0078125, 0.00390625)), (dk_sel(_246, 0.001953125, 0.0009765625)));
        float _254 = ((_242 * 261120.0) * _248) + (dk_sel(_243, (dk_sel(_244, (-1024.0), (-256.0))), (dk_sel(_246, (-64.0), 0.0))));
        float _266 = _196.z;
        float _270 = clamp(_266, 0.0, 1.0);
        bool _271 = _270 >= 0.3764705955982208251953125;
        bool _272 = _270 >= 0.752941191196441650390625;
        bool _274 = _270 >= 0.2509804069995880126953125;
        float _276 = dk_sel(_271, (dk_sel(_272, 0.0078125, 0.00390625)), (dk_sel(_274, 0.001953125, 0.0009765625)));
        float _282 = ((_270 * 261120.0) * _276) + (dk_sel(_271, (dk_sel(_272, (-1024.0), (-256.0))), (dk_sel(_274, (-64.0), 0.0))));
        _298 = vec4(dk_sel(((_197 & 1u) != 0u), ((_227 + trunc(_227 * _221)) * 0.000977517105638980865478515625), (dk_sel(((_199 & 1u) != 0u), ((_212 * 2.0) - 1.0), _212))), dk_sel((((_198 >> 1u) & 1u) != 0u), ((_254 + trunc(_254 * _248)) * 0.000977517105638980865478515625), (dk_sel((((_200 >> 1u) & 1u) != 0u), ((_238 * 2.0) - 1.0), _238))), dk_sel((((_198 >> 2u) & 1u) != 0u), ((_282 + trunc(_282 * _276)) * 0.000977517105638980865478515625), (dk_sel((((_200 >> 2u) & 1u) != 0u), ((_266 * 2.0) - 1.0), _266))), _171) * exp2(float(_203));
    }
    else
    {
        _298 = _196;
    }
    vec3 _322 = (_298.xyz * _184.xxx) + vec3(-1.0);
    vec4 _324 = _322.xxxy * DK_IN_in_var_TEXCOORD2;
    vec4 _338 = (DK_IN_in_var_TEXCOORD1.xxxx * g_UboPixel.v[0u].zyxw) + ((DK_IN_in_var_TEXCOORD1.yyyy * g_UboPixel.v[1u].yxzw) + ((DK_IN_in_var_TEXCOORD1.zzzz * g_UboPixel.v[2u].yxwz) + (DK_IN_in_var_TEXCOORD1.wwww * g_UboPixel.v[3u].yxzw).xywz).xywz).zxyw;
    vec3 _343 = (_324.www * ((DK_IN_in_var_TEXCOORD2.yxz * DK_IN_in_var_TEXCOORD3.zyx) - (DK_IN_in_var_TEXCOORD2.zxy * DK_IN_in_var_TEXCOORD3.yzx).xzy).zxy) + _324.yxz;
    vec4 _344 = vec4(_343.x, _343.y, _343.z, _322.z);
    float _349 = (_322.z * DK_IN_in_var_TEXCOORD3.x) + _343.y;
    vec4 _350;
    _350.x = _349;
    vec4 _373 = vec4(greaterThan(g_UboPixel.v[10u].zyxw, max(abs(g_UboPixel.v[7u].wzyx - _338.zzzz), abs(g_UboPixel.v[5u].wzyx - _338.yyyy) * g_UboPixel.v[53u].xxxx).yzwx));
    vec3 _389 = mix(mix(g_UboPixel.v[14u].yxz, g_UboPixel.v[15u].yxz, greaterThan(_373.zzz, vec3(0.0))).xyz, g_UboPixel.v[9u].yxz, greaterThan(_373.yyy, vec3(0.0)));
    vec3 _403 = mix(mix(_389.xyz, g_UboPixel.v[11u].yxz, greaterThan(_373.xxx, vec3(0.0))).xyz, g_UboPixel.v[4u].yxz, greaterThan(_373.www, vec3(0.0)));
    vec2 _409 = (_338.yz + _403.xy).xy * _403.zz;
    vec4 _410 = vec4(_350.x, _409.x, _409.y, 0.0);
    float _415 = uintBitsToFloat(g_UboShared.v[83u].w);
    float _416 = -_415;
    float _417 = clamp(1.0 / _338.w, _416, _415);
    _410.w = _417;
    vec3 _421 = _410.xyz * _410.xww;
    vec4 _422 = vec4(_389.x, _421.x, _421.y, _421.z);
    uint _427 = g_UboShared.v[24u].x + 2u;
    vec2 _428 = _421.zy;
    uint _429 = g_UboShared.v[0u].x & 67108863u;
    uint _438 = g_sasrtOneX ? 0u : ((g_UboShared.v[0u].x >> 26u) & 7u);
    vec2 _453 = vec2(dk_sel((_438 == 1u), 0.666666686534881591796875, (dk_sel((_438 == 2u), 1.5, (dk_sel((_438 == 3u), 2.0, (dk_sel((_438 == 4u), (float(g_UboShared.v[84u].w & 65535u) / 720.0), (dk_sel((_438 == 5u), 4.0, (dk_sel((_438 == 6u), (float(g_UboShared.v[84u].w >> 16u) / 720.0), (dk_sel((_438 == 7u), 1.33333337306976318359375, 1.0))))))))))))));
    // ---- hand-written (prototype-nx 2026-11-29, tools/hand_shadow_taps.py): the soft-shadow footprint, 12 taps at the texel
    // size worked out once, issued together, then converted under one uniform branch per group (same values as the translation).
    vec2 hs_ts = vec2(uvec2(roundEven(vec2(uvec2(((g_banjoTxq == 1u) ? ivec2(g_UboTexSize.v[5u].xy) : ((g_banjoTxq == 2u) ? dk_txq_check(ivec2(g_UboTexSize.v[5u].xy), textureSize(dk_tex_b5, 0)) : textureSize(dk_tex_b5, 0))))) / _453)));
    vec4 _461 = texture(dk_tex_b1, _428 + (vec2(-0.5) / hs_ts));
    vec4 _521 = texture(dk_tex_b1, _428 + (vec2(0.5, -0.5) / hs_ts));
    vec4 _573 = texture(dk_tex_b2, _428 + (vec2(-0.5, -1.5) / hs_ts));
    vec4 _630 = texture(dk_tex_b2, _428 + (vec2(0.5, -1.5) / hs_ts));
    vec4 _682 = texture(dk_tex_b1, _428 + (vec2(-0.5, 0.5) / hs_ts));
    vec4 _733 = texture(dk_tex_b1, _428 + (vec2(0.5) / hs_ts));
    vec4 _784 = texture(dk_tex_b2, _428 + (vec2(-0.5, 1.5) / hs_ts));
    vec4 _835 = texture(dk_tex_b2, _428 + (vec2(0.5, 1.5) / hs_ts));
    vec4 _887 = texture(dk_tex_b2, _428 + (vec2(-1.5, -0.5) / hs_ts));
    vec4 _938 = texture(dk_tex_b2, _428 + (vec2(-1.5, 0.5) / hs_ts));
    vec4 _989 = texture(dk_tex_b2, _428 + (vec2(1.5, 0.5) / hs_ts));
    vec4 _1040 = texture(dk_tex_b2, _428 + (vec2(1.5, -0.5) / hs_ts));
    uint _462 = g_UboShared.v[24u].x >> 16u;
    uint _464 = g_UboShared.v[24u].x >> 13u;
    int _468 = g_sasrtConvKnown0 ? (int(g_sasrtConv0 << 19u) >> 26) : (int(g_UboShared.v[0u].x << 6u) >> 26);
    bool _470 = ((_462 & 15u) | (_464 & 7u)) == 0u;
    uint _574 = g_UboShared.v[24u].x >> 16u;
    uint _576 = g_UboShared.v[24u].x >> 13u;
    bool _579 = ((_574 & 15u) | (_576 & 7u)) == 0u;
    vec4 _507 = _461;
    vec4 _558 = _521;
    vec4 _616 = _573;
    vec4 _667 = _630;
    vec4 _719 = _682;
    vec4 _770 = _733;
    vec4 _821 = _784;
    vec4 _872 = _835;
    vec4 _924 = _887;
    vec4 _975 = _938;
    vec4 _1026 = _989;
    vec4 _1077 = _1040;
    SPIRV_CROSS_BRANCH
    if (((_470) ? (_468 != 0) : true) && (!g_vivaRound || ((g_sasrtPlainFetch >> 0u) & 1u) == 0u))
    {
        _507.x = hs_conv1(_461.x, ((_462 & 1u) != 0u), ((_464 & 1u) != 0u)) * exp2(float(_468));
        _558.x = hs_conv1(_521.x, ((_462 & 1u) != 0u), ((_464 & 1u) != 0u)) * exp2(float(_468));
        _719.x = hs_conv1(_682.x, ((_462 & 1u) != 0u), ((_464 & 1u) != 0u)) * exp2(float(_468));
        _770.x = hs_conv1(_733.x, ((_462 & 1u) != 0u), ((_464 & 1u) != 0u)) * exp2(float(_468));
    }
    SPIRV_CROSS_BRANCH
    if (((_579) ? (_468 != 0) : true) && ((g_sasrtPlainFetch >> 0u) & 1u) == 0u)
    {
        _616.x = hs_conv1(_573.x, ((_574 & 1u) != 0u), ((_576 & 1u) != 0u)) * exp2(float(_468));
        _667.x = hs_conv1(_630.x, ((_574 & 1u) != 0u), ((_576 & 1u) != 0u)) * exp2(float(_468));
        _821.x = hs_conv1(_784.x, ((_574 & 1u) != 0u), ((_576 & 1u) != 0u)) * exp2(float(_468));
        _872.x = hs_conv1(_835.x, ((_574 & 1u) != 0u), ((_576 & 1u) != 0u)) * exp2(float(_468));
        _924.x = hs_conv1(_887.x, ((_574 & 1u) != 0u), ((_576 & 1u) != 0u)) * exp2(float(_468));
        _975.x = hs_conv1(_938.x, ((_574 & 1u) != 0u), ((_576 & 1u) != 0u)) * exp2(float(_468));
        _1026.x = hs_conv1(_989.x, ((_574 & 1u) != 0u), ((_576 & 1u) != 0u)) * exp2(float(_468));
        _1077.x = hs_conv1(_1040.x, ((_574 & 1u) != 0u), ((_576 & 1u) != 0u)) * exp2(float(_468));
    }
    vec4 _1084;
    _1084.z = clamp((DK_IN_in_var_TEXCOORD3.w * g_UboPixel.v[254u].w) + (-3.0), 0.0, 1.0);
    vec3 _1098 = g_UboPixel.v[18u].xyz - DK_IN_in_var_TEXCOORD1.xyz;
    vec4 _1099 = vec4(_338.x, _1098.x, _1098.y, _1098.z);
    float _1104 = clamp(1.0 / DK_IN_in_var_TEXCOORD0.w, _416, _415);
    vec4 _1105;
    _1105.y = _1104;
    _344.y = ((DK_IN_in_var_TEXCOORD0.y * 0.5) * _1104) + 0.5;
    vec3 _1109 = _1098.zxy;
    vec3 _1111 = (g_UboPixel.v[21u].xyz - DK_IN_in_var_TEXCOORD1.xyz).zxy;
    vec3 _1113 = (g_UboPixel.v[38u].zyx - DK_IN_in_var_TEXCOORD1.zyx).xzy;
    vec2 _1119 = (_344.ww * DK_IN_in_var_TEXCOORD3.yz) + _344.xz;
    vec4 _1120 = vec4(_1119.x, _1119.y, _1084.z, 0.0);
    vec4 _1123;
    _1123.y = _338.x * _417;
    vec4 _1126 = vec4(greaterThanEqual(_1123.yyyy, vec4(_924.x, _975.x, _1026.x, _1077.x)));
    vec4 _1128 = vec4(greaterThanEqual(_1123.yyyy, vec4(_719.x, _770.x, _821.x, _872.x)));
    vec4 _1131 = vec4(greaterThanEqual(_1123.yyyy, vec4(_507.x, _558.x, _616.x, _667.x).zxyw));
    vec2 _1139 = fract(((_421.yz * g_UboPixel.v[8u].yx) + vec2(-0.5)).xy);
    vec2 _1142 = _184.yy - _1139.xy;
    vec4 _1143 = vec4(_1142.x, _1142.y, _1139.x, _1139.y);
    vec4 _1146 = _1143.xxyz * _1143.ywzw;
    vec4 _1147 = _1146.wzxy;
    _422.x = dot(_1147, _1131.zyxw);
    vec2 _1155 = _1146.wy * _1126.zw;
    vec4 _1156 = vec4(_1155.x, _344.y, _1155.y, 0.0);
    vec4 _1159 = _1146.zwwz * _1128.xxyy;
    _1156.w = dot(_1146.zx, _1126.yx);
    vec4 _1166 = _1146.xyyx * _1131.yzyz;
    vec2 _1169 = _1166.wz + _1156.zw;
    vec4 _1170 = vec4(_172.x, 0.0, _1169.x, _1169.y);
    _1170.y = _1166.x + _1166.y;
    vec3 _1177 = _1170.zyw + _1159.wxy;
    float _1178 = _1119.x;
    float _1183 = _1119.y;
    vec4 _1185 = vec4(dot(_1147, _1128.wzxy), _1178 * _1178, _1183 * _1183, _1177.x + _1155.x);
    vec2 _1188 = _422.xy + _1185.xy;
    vec4 _1189 = vec4(_1188.x, _1156.y, _1188.y, 0.0);
    vec4 _1193;
    _1193.y = clamp(g_UboPixel.v[21u].w * dot(_1111, _1111), 0.0, 1.0);
    _1189.w = _1188.x + _1177.z;
    vec2 _1201 = _1189.wz + _1185.wz;
    vec4 _1202 = vec4(0.0, _1105.y, _1201.x, _1201.y);
    float _1204 = _1159.z + _1177.y;
    _1202.x = _1204;
    vec3 _1207 = _1202.zxy * vec3(0.125, 0.5, 0.5);
    float _1211 = clamp(inversesqrt(abs(_1201.y)), _416, _415);
    _1120.w = _1211;
    vec4 _1217;
    _1217.x = (_1207.z * DK_IN_in_var_TEXCOORD0.x) + 0.5;
    vec3 _1220 = _1120.xyz * _1120.wwz;
    vec4 _1221 = vec4(_422.x, _1220.x, _1220.y, _1220.z);
    _1193.z = clamp(g_UboPixel.v[18u].w * dot(_1109, _1109), 0.0, 1.0);
    float _1234 = (((_1207.y + _1207.x) - _1204) * g_UboPixel.v[62u].x) + _1204;
    _1193.w = _1234;
    vec3 _1237 = _184.yyy;
    vec3 _1238 = _1237 - _1193.wyz;
    vec4 _1242 = _1189;
    _1242.z = clamp(g_UboPixel.v[38u].w * dot(_1113, _1113), 0.0, 1.0);
    _1242.x = (_1220.z * _1238.x) + _1234;
    vec3 _1249 = _1237 - _1242.yxz;
    vec4 _1262 = texture(dk_tex_b3, vec4(_1217.x, _1249.x, _1249.y, _1249.z).xy);
    uint _1263 = g_UboShared.v[24u].z >> 16u;
    uint _1264 = _1263 & 15u;
    uint _1265 = g_UboShared.v[24u].z >> 13u;
    uint _1266 = _1265 & 7u;
    int _1269 = g_sasrtConvKnown2 ? (int(g_sasrtConv2 << 19u) >> 26) : (int(g_UboShared.v[0u].z << 6u) >> 26);
    bool _1275;
    if ((_1264 | _1266) == 0u)
    {
        _1275 = _1269 != 0;
    }
    else
    {
        _1275 = true;
    }
    _1275 = _1275 && ((g_sasrtPlainFetch >> 2u) & 1u) == 0u;
    vec4 _1392;
    SPIRV_CROSS_BRANCH
    if (_1275)
    {
        float _1278 = _1262.x;
        float _1281 = clamp(_1278, 0.0, 1.0);
        bool _1282 = _1281 >= 0.3764705955982208251953125;
        bool _1283 = _1281 >= 0.752941191196441650390625;
        bool _1285 = _1281 >= 0.2509804069995880126953125;
        float _1287 = dk_sel(_1282, (dk_sel(_1283, 0.0078125, 0.00390625)), (dk_sel(_1285, 0.001953125, 0.0009765625)));
        float _1293 = ((_1281 * 261120.0) * _1287) + (dk_sel(_1282, (dk_sel(_1283, (-1024.0), (-256.0))), (dk_sel(_1285, (-64.0), 0.0))));
        float _1304 = _1262.y;
        float _1308 = clamp(_1304, 0.0, 1.0);
        bool _1309 = _1308 >= 0.3764705955982208251953125;
        bool _1310 = _1308 >= 0.752941191196441650390625;
        bool _1312 = _1308 >= 0.2509804069995880126953125;
        float _1314 = dk_sel(_1309, (dk_sel(_1310, 0.0078125, 0.00390625)), (dk_sel(_1312, 0.001953125, 0.0009765625)));
        float _1320 = ((_1308 * 261120.0) * _1314) + (dk_sel(_1309, (dk_sel(_1310, (-1024.0), (-256.0))), (dk_sel(_1312, (-64.0), 0.0))));
        float _1332 = _1262.z;
        float _1336 = clamp(_1332, 0.0, 1.0);
        bool _1337 = _1336 >= 0.3764705955982208251953125;
        bool _1338 = _1336 >= 0.752941191196441650390625;
        bool _1340 = _1336 >= 0.2509804069995880126953125;
        float _1342 = dk_sel(_1337, (dk_sel(_1338, 0.0078125, 0.00390625)), (dk_sel(_1340, 0.001953125, 0.0009765625)));
        float _1348 = ((_1336 * 261120.0) * _1342) + (dk_sel(_1337, (dk_sel(_1338, (-1024.0), (-256.0))), (dk_sel(_1340, (-64.0), 0.0))));
        float _1360 = _1262.w;
        float _1364 = clamp(_1360, 0.0, 1.0);
        bool _1365 = _1364 >= 0.3764705955982208251953125;
        bool _1366 = _1364 >= 0.752941191196441650390625;
        bool _1368 = _1364 >= 0.2509804069995880126953125;
        float _1370 = dk_sel(_1365, (dk_sel(_1366, 0.0078125, 0.00390625)), (dk_sel(_1368, 0.001953125, 0.0009765625)));
        float _1376 = ((_1364 * 261120.0) * _1370) + (dk_sel(_1365, (dk_sel(_1366, (-1024.0), (-256.0))), (dk_sel(_1368, (-64.0), 0.0))));
        vec4 _1391 = vec4(dk_sel(((_1263 & 1u) != 0u), ((_1293 + trunc(_1293 * _1287)) * 0.000977517105638980865478515625), (dk_sel(((_1265 & 1u) != 0u), ((_1278 * 2.0) - 1.0), _1278))), dk_sel((((_1264 >> 1u) & 1u) != 0u), ((_1320 + trunc(_1320 * _1314)) * 0.000977517105638980865478515625), (dk_sel((((_1266 >> 1u) & 1u) != 0u), ((_1304 * 2.0) - 1.0), _1304))), dk_sel((((_1264 >> 2u) & 1u) != 0u), ((_1348 + trunc(_1348 * _1342)) * 0.000977517105638980865478515625), (dk_sel((((_1266 >> 2u) & 1u) != 0u), ((_1332 * 2.0) - 1.0), _1332))), dk_sel((((_1264 >> 3u) & 1u) != 0u), ((_1376 + trunc(_1376 * _1370)) * 0.000977517105638980865478515625), (dk_sel((((_1266 >> 3u) & 1u) != 0u), ((_1360 * 2.0) - 1.0), _1360)))) * exp2(float(_1269));
        _1392 = _1391;
    }
    else
    {
        _1392 = _1262;
    }
    vec4 _1404 = texture(dk_tex_b4, DK_IN_in_var_TEXCOORD5.xy);
    uint _1405 = g_UboShared.v[24u].w >> 16u;
    uint _1406 = _1405 & 15u;
    uint _1407 = g_UboShared.v[24u].w >> 13u;
    uint _1408 = _1407 & 7u;
    int _1411 = g_sasrtConvKnown3 ? (int(g_sasrtConv3 << 19u) >> 26) : (int(g_UboShared.v[0u].w << 6u) >> 26);
    bool _1417;
    if ((_1406 | _1408) == 0u)
    {
        _1417 = _1411 != 0;
    }
    else
    {
        _1417 = true;
    }
    _1417 = _1417 && ((g_sasrtPlainFetch >> 3u) & 1u) == 0u;
    vec4 _1506;
    SPIRV_CROSS_BRANCH
    if (_1417)
    {
        float _1420 = _1404.x;
        float _1423 = clamp(_1420, 0.0, 1.0);
        bool _1424 = _1423 >= 0.3764705955982208251953125;
        bool _1425 = _1423 >= 0.752941191196441650390625;
        bool _1427 = _1423 >= 0.2509804069995880126953125;
        float _1429 = dk_sel(_1424, (dk_sel(_1425, 0.0078125, 0.00390625)), (dk_sel(_1427, 0.001953125, 0.0009765625)));
        float _1435 = ((_1423 * 261120.0) * _1429) + (dk_sel(_1424, (dk_sel(_1425, (-1024.0), (-256.0))), (dk_sel(_1427, (-64.0), 0.0))));
        float _1446 = _1404.y;
        float _1450 = clamp(_1446, 0.0, 1.0);
        bool _1451 = _1450 >= 0.3764705955982208251953125;
        bool _1452 = _1450 >= 0.752941191196441650390625;
        bool _1454 = _1450 >= 0.2509804069995880126953125;
        float _1456 = dk_sel(_1451, (dk_sel(_1452, 0.0078125, 0.00390625)), (dk_sel(_1454, 0.001953125, 0.0009765625)));
        float _1462 = ((_1450 * 261120.0) * _1456) + (dk_sel(_1451, (dk_sel(_1452, (-1024.0), (-256.0))), (dk_sel(_1454, (-64.0), 0.0))));
        float _1474 = _1404.z;
        float _1478 = clamp(_1474, 0.0, 1.0);
        bool _1479 = _1478 >= 0.3764705955982208251953125;
        bool _1480 = _1478 >= 0.752941191196441650390625;
        bool _1482 = _1478 >= 0.2509804069995880126953125;
        float _1484 = dk_sel(_1479, (dk_sel(_1480, 0.0078125, 0.00390625)), (dk_sel(_1482, 0.001953125, 0.0009765625)));
        float _1490 = ((_1478 * 261120.0) * _1484) + (dk_sel(_1479, (dk_sel(_1480, (-1024.0), (-256.0))), (dk_sel(_1482, (-64.0), 0.0))));
        _1506 = vec4(dk_sel(((_1405 & 1u) != 0u), ((_1435 + trunc(_1435 * _1429)) * 0.000977517105638980865478515625), (dk_sel(((_1407 & 1u) != 0u), ((_1420 * 2.0) - 1.0), _1420))), dk_sel((((_1406 >> 1u) & 1u) != 0u), ((_1462 + trunc(_1462 * _1456)) * 0.000977517105638980865478515625), (dk_sel((((_1408 >> 1u) & 1u) != 0u), ((_1446 * 2.0) - 1.0), _1446))), dk_sel((((_1406 >> 2u) & 1u) != 0u), ((_1490 + trunc(_1490 * _1484)) * 0.000977517105638980865478515625), (dk_sel((((_1408 >> 2u) & 1u) != 0u), ((_1474 * 2.0) - 1.0), _1474))), _171) * exp2(float(_1411));
    }
    else
    {
        _1506 = _1404;
    }
    vec4 _1510;
    _1510.w = g_UboPixel.v[61u].x;
    vec3 _1518 = ((_1392.xyz - _1506.xyz).xzy * _1392.www) + _1506.xzy;
    _1221.x = _349 * _1211;
    _1099.x = dot(_1221.zxy, _1113);
    _1099.y = dot(_1221.zxy, _1099.wyz);
    _1099.z = dot(_1221.zxy, _1111);
    vec4 _1553;
    _1553.x = clamp(dot(_1221.zxy, -g_UboPixel.v[48u].zxy), 0.0, 1.0);
    vec4 _1558 = vec4(clamp(DK_IN_in_var_COLOR0.x * _1518.x, 0.0, 1.0), clamp(DK_IN_in_var_COLOR0.y * _1518.z, 0.0, 1.0), clamp(dot(_1221.zxy, -g_UboPixel.v[51u].zxy), 0.0, 1.0), clamp(dot(_1221.zxy, -g_UboPixel.v[49u].zxy), 0.0, 1.0));
    float _1564 = clamp(dot(_1221.zxy, -g_UboPixel.v[50u].zxy), 0.0, 1.0);
    vec3 _1582 = clamp(_1099.zyx * vec3(0.25), vec3(0.0), vec3(1.0));
    vec4 _1587 = _1558;
    _1587.z = clamp(DK_IN_in_var_COLOR0.z * _1518.y, 0.0, 1.0);
    vec2 _1590 = _1582.xy * _1238.yz;
    vec4 _1595;
    _1595.x = g_UboPixel.v[23u].x * _1564;
    vec3 _1600 = _1242.xxx * g_UboPixel.v[30u].xzy;
    vec4 _1601 = vec4(_1600.x, _1600.y, _1600.z, 0.0);
    _1595.y = g_UboPixel.v[23u].y * _1564;
    _1601.w = _1582.z * _1249.z;
    _1595.z = g_UboPixel.v[23u].z * _1564;
    vec3 _1646 = (_1587.xyz * ((_1601.xzy * _1587.www) + ((_1590.yyy * g_UboPixel.v[43u].xzy) + ((_1601.www * g_UboPixel.v[35u].xyz) + ((_1590.xxx * g_UboPixel.v[20u].xzy) + ((_1595.xyz * _1249.yyy) + ((_1558.zzz * g_UboPixel.v[41u].xzy) + ((_1553.xxx * g_UboPixel.v[36u].xyz) + DK_IN_in_var_TEXCOORD4.xyz).xzy).xzy).xzy).xzy).xzy).xzy).xyz).xyz;
    vec3 _1652 = ((DK_IN_in_var_COLOR1.xyz - _1646).xyz * DK_IN_in_var_COLOR1.www) + _1646;
    vec4 _1653 = vec4(_1652.x, _1652.y, _1652.z, _1510.w);
    float _1658 = uintBitsToFloat(g_UboShared.v[34u].z);
    if (!((g_banjoAlphaFunc != 0u) ? (dk_sel((DK_ALPHA_FUNC == 0u), false, (dk_sel((DK_ALPHA_FUNC == 1u), (g_UboPixel.v[61u].x < _1658), (dk_sel((DK_ALPHA_FUNC == 2u), (g_UboPixel.v[61u].x == _1658), (dk_sel((DK_ALPHA_FUNC == 3u), (g_UboPixel.v[61u].x <= _1658), (dk_sel((DK_ALPHA_FUNC == 4u), (g_UboPixel.v[61u].x > _1658), (dk_sel((DK_ALPHA_FUNC == 5u), (g_UboPixel.v[61u].x != _1658), (dk_sel((DK_ALPHA_FUNC == 6u), (g_UboPixel.v[61u].x >= _1658), true)))))))))))))) : dk_alpha_pass(g_UboShared.v[34u].w, g_UboPixel.v[61u].x, _1658)))
    {
        discard;
    }
    bool _1685;
    if (_140)
    {
        _1685 = g_UboPixel.v[61u].x <= 0.0;
    }
    else
    {
        _1685 = false;
    }
    bool _1692;
    if (_1685)
    {
        _1692 = !any(isnan(_1652.xyz));
    }
    else
    {
        _1692 = false;
    }
    bool _1701;
    if (!_1692)
    {
        bool _1700;
        if (_141)
        {
            _1700 = all(lessThanEqual(_1653, vec4(0.0)));
        }
        else
        {
            _1700 = false;
        }
        _1701 = _1700;
    }
    else
    {
        _1701 = true;
    }
    if (_1701)
    {
        discard;
    }
    uint _1704 = g_banjoTargetBias & 63u;
    bool _1705 = _1704 != 0u;
    float _1714;
    if (_1705)
    {
        _1714 = pow(2.0, float(int(_1704 << 26u) >> 26));
    }
    else
    {
        _1714 = 1.0;
    }
    vec4 _1721;
    if (dk_sel(_1705, _142, false))
    {
        vec3 _1719 = _1652.xyz * _1714;
        _1721 = vec4(_1719.x, _1719.y, _1719.z, _1510.w);
    }
    else
    {
        _1721 = _1653;
    }
    uint _1722 = g_banjoTargetGamma & 1u;
    vec4 _1743;
    if (_1722 != 0u)
    {
        vec3 _1728 = clamp(_1721.xyz, vec3(0.0), vec3(1.0)) * 1024.0;
        vec3 _1741 = mix(mix(mix(_1728, (_1728 + vec3(64.0)) * vec3(0.5), greaterThanEqual(_1728, vec3(64.0))), (_1728 + vec3(256.0)) * vec3(0.25), greaterThanEqual(_1728, vec3(128.0))), (_1728 + vec3(1024.0)) * vec3(0.125), greaterThanEqual(_1728, vec3(512.0))) * vec3(0.0039215688593685626983642578125);
        _1743 = vec4(_1741.x, _1741.y, _1741.z, _1721.w);
    }
    else
    {
        _1743 = _1721;
    }
    vec4 _1750;
    if (_1705)
    {
        vec4 _1749 = _1743;
        _1749.w = clamp(_1743.w * _1714, 0.0, 1.0);
        _1750 = _1749;
    }
    else
    {
        _1750 = _1743;
    }
    uint _1752 = g_banjoOutputTrim & 1u;
    uint _1754 = g_banjoOutputTrim & 2u;
    uint _1756 = g_banjoOutputTrim & 4u;
    uint _1758 = g_banjoOutputTrim & 8u;
    out_var_SV_Target0 = mix(_1750, vec4(dk_sel(_143, 60000.0, 0.0)), bvec4(_1752 != 0u, _1754 != 0u, _1756 != 0u, _1758 != 0u));
    if (g_banjoTxq == 2u && g_dkTxqBad)
    {
        out_var_SV_Target0 = vec4(1.0, 0.0, 1.0, 1.0);
    }
    if (((g_ult7e3 >> 0u) & 1u) != 0u) { out_var_SV_Target0 = dk_clamp7e3(out_var_SV_Target0); }
}

