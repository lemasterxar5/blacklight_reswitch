#version 460
// =====================================================================================================================
// ps_B1B778A71731F252, hand-written shadow footprint (prototype-nx, 2026-11-29). run34 GPU list
// =====================================================================================================================
// banjo-dk ubo=0xe ssbo=0x0 tex=0 texb=0:0:384,1:0:384:2,2:8:392,3:20:404,4:12:396,5:16:400,6:0:65535 txq=0x40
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
const bool _146 = (g_banjoBlendSkip == 1u);
const bool _147 = (g_banjoBlendSkip == 2u);
const bool _148 = (g_banjoTargetBiasRgb != 0u);
const bool _149 = (g_banjoTrimPoison != 0u);
vec4 _174;
float _175;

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
    vec4 _181 = DK_IN_in_var_TEXCOORD5;
    vec4 _187 = vec4(-0.5, g_UboPixel.v[252u].y, -3.0, 0.25);
    vec4 _192 = vec4(2.0, g_UboPixel.v[253u].y, -1.0, g_UboPixel.v[253u].w);
    vec4 _197 = vec4(0.5, g_UboPixel.v[254u].y, 0.125, g_UboPixel.v[254u].w);
    vec4 _201 = vec4(0.0, 1.0, 3.0, g_UboPixel.v[255u].w);
    vec4 _211;
    _211.x = clamp((DK_IN_in_var_TEXCOORD3.w * g_UboPixel.v[253u].y) + (-3.0), 0.0, 1.0);
    vec4 _237 = (DK_IN_in_var_TEXCOORD1.xxxx * g_UboPixel.v[0u].yxwz) + ((DK_IN_in_var_TEXCOORD1.yyyy * g_UboPixel.v[1u].yxzw) + ((DK_IN_in_var_TEXCOORD1.zzzz * g_UboPixel.v[2u].yxwz) + (DK_IN_in_var_TEXCOORD1.wwww * g_UboPixel.v[3u].yxzw).xywz).xywz).xywz;
    vec4 _242 = g_UboPixel.v[7u].wzyx - _237.yyyy;
    vec4 _260 = vec4(greaterThan(g_UboPixel.v[10u].zyxw, max(abs(_242), abs(g_UboPixel.v[5u].wzyx - _237.xxxx) * g_UboPixel.v[54u].xxxx).yzwx));
    vec3 _290 = mix(mix(mix(mix(g_UboPixel.v[14u].yxz, g_UboPixel.v[15u].yxz, greaterThan(_260.zzz, vec3(0.0))).xyz, g_UboPixel.v[9u].yxz, greaterThan(_260.yyy, vec3(0.0))).xyz, g_UboPixel.v[11u].yxz, greaterThan(_260.xxx, vec3(0.0))).xyz, g_UboPixel.v[4u].yxz, greaterThan(_260.www, vec3(0.0)));
    vec2 _296 = (_237.xy + _290.xy).xy * _290.zz;
    vec4 _297 = vec4(_211.x, _296.x, _296.y, 0.0);
    float _302 = uintBitsToFloat(g_UboShared.v[83u].w);
    float _303 = -_302;
    float _304 = clamp(1.0 / _237.z, _303, _302);
    _297.w = _304;
    vec3 _308 = _297.xyz * _297.xww;
    vec2 _316 = _308.zy;
    uint _317 = g_UboShared.v[0u].x & 67108863u;
    uint _326 = g_sasrtOneX ? 0u : ((g_UboShared.v[0u].x >> 26u) & 7u);
    vec2 _341 = vec2(dk_sel((_326 == 1u), 0.666666686534881591796875, (dk_sel((_326 == 2u), 1.5, (dk_sel((_326 == 3u), 2.0, (dk_sel((_326 == 4u), (float(g_UboShared.v[84u].w & 65535u) / 720.0), (dk_sel((_326 == 5u), 4.0, (dk_sel((_326 == 6u), (float(g_UboShared.v[84u].w >> 16u) / 720.0), (dk_sel((_326 == 7u), 1.33333337306976318359375, 1.0))))))))))))));
    // ---- hand-written (prototype-nx 2026-11-29, tools/hand_shadow_taps.py): the soft-shadow footprint, 12 taps at the texel
    // size worked out once, issued together, then converted under one uniform branch per group (same values as the translation).
    vec2 hs_ts = vec2(uvec2(roundEven(vec2(uvec2(((g_banjoTxq == 1u) ? ivec2(g_UboTexSize.v[6u].xy) : ((g_banjoTxq == 2u) ? dk_txq_check(ivec2(g_UboTexSize.v[6u].xy), textureSize(dk_tex_b6, 0)) : textureSize(dk_tex_b6, 0))))) / _341)));
    vec4 _349 = texture(dk_tex_b0, _316 + (vec2(-0.5, 1.5) / hs_ts));
    vec4 _409 = texture(dk_tex_b0, _316 + (vec2(1.5, -0.5) / hs_ts));
    vec4 _460 = texture(dk_tex_b0, _316 + (vec2(-1.5, 0.5) / hs_ts));
    vec4 _511 = texture(dk_tex_b0, _316 + (vec2(-1.5, -0.5) / hs_ts));
    vec4 _565 = texture(dk_tex_b1, _316 + (vec2(-0.5) / hs_ts));
    vec4 _622 = texture(dk_tex_b1, _316 + (vec2(0.5, -0.5) / hs_ts));
    vec4 _673 = texture(dk_tex_b1, _316 + (vec2(-0.5, 0.5) / hs_ts));
    vec4 _724 = texture(dk_tex_b1, _316 + (vec2(0.5) / hs_ts));
    vec4 _776 = texture(dk_tex_b0, _316 + (vec2(-0.5, -1.5) / hs_ts));
    vec4 _827 = texture(dk_tex_b0, _316 + (vec2(0.5, -1.5) / hs_ts));
    vec4 _878 = texture(dk_tex_b0, _316 + (vec2(1.5, 0.5) / hs_ts));
    vec4 _929 = texture(dk_tex_b0, _316 + (vec2(0.5, 1.5) / hs_ts));
    uint _350 = g_UboShared.v[24u].x >> 16u;
    uint _352 = g_UboShared.v[24u].x >> 13u;
    int _356 = g_sasrtConvKnown0 ? (int(g_sasrtConv0 << 19u) >> 26) : (int(g_UboShared.v[0u].x << 6u) >> 26);
    bool _358 = ((_350 & 15u) | (_352 & 7u)) == 0u;
    uint _566 = g_UboShared.v[24u].x >> 16u;
    uint _568 = g_UboShared.v[24u].x >> 13u;
    bool _571 = ((_566 & 15u) | (_568 & 7u)) == 0u;
    vec4 _395 = _349;
    vec4 _446 = _409;
    vec4 _497 = _460;
    vec4 _548 = _511;
    vec4 _608 = _565;
    vec4 _659 = _622;
    vec4 _710 = _673;
    vec4 _761 = _724;
    vec4 _813 = _776;
    vec4 _864 = _827;
    vec4 _915 = _878;
    vec4 _966 = _929;
    SPIRV_CROSS_BRANCH
    if (((_358) ? (_356 != 0) : true) && ((g_sasrtPlainFetch >> 0u) & 1u) == 0u)
    {
        _395.x = hs_conv1(_349.x, ((_350 & 1u) != 0u), ((_352 & 1u) != 0u)) * exp2(float(_356));
        _446.x = hs_conv1(_409.x, ((_350 & 1u) != 0u), ((_352 & 1u) != 0u)) * exp2(float(_356));
        _497.x = hs_conv1(_460.x, ((_350 & 1u) != 0u), ((_352 & 1u) != 0u)) * exp2(float(_356));
        _548.x = hs_conv1(_511.x, ((_350 & 1u) != 0u), ((_352 & 1u) != 0u)) * exp2(float(_356));
        _813.x = hs_conv1(_776.x, ((_350 & 1u) != 0u), ((_352 & 1u) != 0u)) * exp2(float(_356));
        _864.x = hs_conv1(_827.x, ((_350 & 1u) != 0u), ((_352 & 1u) != 0u)) * exp2(float(_356));
        _915.x = hs_conv1(_878.x, ((_350 & 1u) != 0u), ((_352 & 1u) != 0u)) * exp2(float(_356));
        _966.x = hs_conv1(_929.x, ((_350 & 1u) != 0u), ((_352 & 1u) != 0u)) * exp2(float(_356));
    }
    SPIRV_CROSS_BRANCH
    if (((_571) ? (_356 != 0) : true) && (!g_vivaRound || ((g_sasrtPlainFetch >> 0u) & 1u) == 0u))
    {
        _608.x = hs_conv1(_565.x, ((_566 & 1u) != 0u), ((_568 & 1u) != 0u)) * exp2(float(_356));
        _659.x = hs_conv1(_622.x, ((_566 & 1u) != 0u), ((_568 & 1u) != 0u)) * exp2(float(_356));
        _710.x = hs_conv1(_673.x, ((_566 & 1u) != 0u), ((_568 & 1u) != 0u)) * exp2(float(_356));
        _761.x = hs_conv1(_724.x, ((_566 & 1u) != 0u), ((_568 & 1u) != 0u)) * exp2(float(_356));
    }
    uint _551 = g_UboShared.v[24u].x + 2u;
    vec4 _980 = textureLod(dk_tex_b2, DK_IN_in_var_TEXCOORD6.zw, g_UboPixel.v[64u].x);
    uint _981 = g_UboShared.v[24u].z >> 16u;
    uint _982 = _981 & 15u;
    uint _983 = g_UboShared.v[24u].z >> 13u;
    uint _984 = _983 & 7u;
    int _987 = g_sasrtConvKnown2 ? (int(g_sasrtConv2 << 19u) >> 26) : (int(g_UboShared.v[0u].z << 6u) >> 26);
    bool _993;
    if ((_982 | _984) == 0u)
    {
        _993 = _987 != 0;
    }
    else
    {
        _993 = true;
    }
    _993 = _993 && ((g_sasrtPlainFetch >> 2u) & 1u) == 0u;
    vec4 _1110;
    SPIRV_CROSS_BRANCH
    if (_993)
    {
        float _996 = _980.x;
        float _999 = clamp(_996, 0.0, 1.0);
        bool _1000 = _999 >= 0.3764705955982208251953125;
        bool _1001 = _999 >= 0.752941191196441650390625;
        bool _1003 = _999 >= 0.2509804069995880126953125;
        float _1005 = dk_sel(_1000, (dk_sel(_1001, 0.0078125, 0.00390625)), (dk_sel(_1003, 0.001953125, 0.0009765625)));
        float _1011 = ((_999 * 261120.0) * _1005) + (dk_sel(_1000, (dk_sel(_1001, (-1024.0), (-256.0))), (dk_sel(_1003, (-64.0), 0.0))));
        float _1022 = _980.y;
        float _1026 = clamp(_1022, 0.0, 1.0);
        bool _1027 = _1026 >= 0.3764705955982208251953125;
        bool _1028 = _1026 >= 0.752941191196441650390625;
        bool _1030 = _1026 >= 0.2509804069995880126953125;
        float _1032 = dk_sel(_1027, (dk_sel(_1028, 0.0078125, 0.00390625)), (dk_sel(_1030, 0.001953125, 0.0009765625)));
        float _1038 = ((_1026 * 261120.0) * _1032) + (dk_sel(_1027, (dk_sel(_1028, (-1024.0), (-256.0))), (dk_sel(_1030, (-64.0), 0.0))));
        float _1050 = _980.z;
        float _1054 = clamp(_1050, 0.0, 1.0);
        bool _1055 = _1054 >= 0.3764705955982208251953125;
        bool _1056 = _1054 >= 0.752941191196441650390625;
        bool _1058 = _1054 >= 0.2509804069995880126953125;
        float _1060 = dk_sel(_1055, (dk_sel(_1056, 0.0078125, 0.00390625)), (dk_sel(_1058, 0.001953125, 0.0009765625)));
        float _1066 = ((_1054 * 261120.0) * _1060) + (dk_sel(_1055, (dk_sel(_1056, (-1024.0), (-256.0))), (dk_sel(_1058, (-64.0), 0.0))));
        float _1078 = _980.w;
        float _1082 = clamp(_1078, 0.0, 1.0);
        bool _1083 = _1082 >= 0.3764705955982208251953125;
        bool _1084 = _1082 >= 0.752941191196441650390625;
        bool _1086 = _1082 >= 0.2509804069995880126953125;
        float _1088 = dk_sel(_1083, (dk_sel(_1084, 0.0078125, 0.00390625)), (dk_sel(_1086, 0.001953125, 0.0009765625)));
        float _1094 = ((_1082 * 261120.0) * _1088) + (dk_sel(_1083, (dk_sel(_1084, (-1024.0), (-256.0))), (dk_sel(_1086, (-64.0), 0.0))));
        vec4 _1109 = vec4(dk_sel(((_981 & 1u) != 0u), ((_1011 + trunc(_1011 * _1005)) * 0.000977517105638980865478515625), (dk_sel(((_983 & 1u) != 0u), ((_996 * 2.0) - 1.0), _996))), dk_sel((((_982 >> 1u) & 1u) != 0u), ((_1038 + trunc(_1038 * _1032)) * 0.000977517105638980865478515625), (dk_sel((((_984 >> 1u) & 1u) != 0u), ((_1022 * 2.0) - 1.0), _1022))), dk_sel((((_982 >> 2u) & 1u) != 0u), ((_1066 + trunc(_1066 * _1060)) * 0.000977517105638980865478515625), (dk_sel((((_984 >> 2u) & 1u) != 0u), ((_1050 * 2.0) - 1.0), _1050))), dk_sel((((_982 >> 3u) & 1u) != 0u), ((_1094 + trunc(_1094 * _1088)) * 0.000977517105638980865478515625), (dk_sel((((_984 >> 3u) & 1u) != 0u), ((_1078 * 2.0) - 1.0), _1078)))) * exp2(float(_987));
        _1110 = _1109;
    }
    else
    {
        _1110 = _980;
    }
    vec4 _1121 = texture(dk_tex_b3, DK_IN_in_var_TEXCOORD6.xy);
    uint _1122 = g_UboShared.v[25u].y >> 16u;
    uint _1123 = _1122 & 15u;
    uint _1124 = g_UboShared.v[25u].y >> 13u;
    uint _1125 = _1124 & 7u;
    int _1128 = g_sasrtConvKnown5 ? (int(g_sasrtConv5 << 19u) >> 26) : (int(g_UboShared.v[1u].y << 6u) >> 26);
    bool _1134;
    if ((_1123 | _1125) == 0u)
    {
        _1134 = _1128 != 0;
    }
    else
    {
        _1134 = true;
    }
    _1134 = _1134 && ((g_sasrtPlainFetch >> 5u) & 1u) == 0u;
    vec4 _1223;
    SPIRV_CROSS_BRANCH
    if (_1134)
    {
        float _1137 = _1121.x;
        float _1140 = clamp(_1137, 0.0, 1.0);
        bool _1141 = _1140 >= 0.3764705955982208251953125;
        bool _1142 = _1140 >= 0.752941191196441650390625;
        bool _1144 = _1140 >= 0.2509804069995880126953125;
        float _1146 = dk_sel(_1141, (dk_sel(_1142, 0.0078125, 0.00390625)), (dk_sel(_1144, 0.001953125, 0.0009765625)));
        float _1152 = ((_1140 * 261120.0) * _1146) + (dk_sel(_1141, (dk_sel(_1142, (-1024.0), (-256.0))), (dk_sel(_1144, (-64.0), 0.0))));
        float _1163 = _1121.y;
        float _1167 = clamp(_1163, 0.0, 1.0);
        bool _1168 = _1167 >= 0.3764705955982208251953125;
        bool _1169 = _1167 >= 0.752941191196441650390625;
        bool _1171 = _1167 >= 0.2509804069995880126953125;
        float _1173 = dk_sel(_1168, (dk_sel(_1169, 0.0078125, 0.00390625)), (dk_sel(_1171, 0.001953125, 0.0009765625)));
        float _1179 = ((_1167 * 261120.0) * _1173) + (dk_sel(_1168, (dk_sel(_1169, (-1024.0), (-256.0))), (dk_sel(_1171, (-64.0), 0.0))));
        float _1191 = _1121.z;
        float _1195 = clamp(_1191, 0.0, 1.0);
        bool _1196 = _1195 >= 0.3764705955982208251953125;
        bool _1197 = _1195 >= 0.752941191196441650390625;
        bool _1199 = _1195 >= 0.2509804069995880126953125;
        float _1201 = dk_sel(_1196, (dk_sel(_1197, 0.0078125, 0.00390625)), (dk_sel(_1199, 0.001953125, 0.0009765625)));
        float _1207 = ((_1195 * 261120.0) * _1201) + (dk_sel(_1196, (dk_sel(_1197, (-1024.0), (-256.0))), (dk_sel(_1199, (-64.0), 0.0))));
        _1223 = vec4(dk_sel(((_1122 & 1u) != 0u), ((_1152 + trunc(_1152 * _1146)) * 0.000977517105638980865478515625), (dk_sel(((_1124 & 1u) != 0u), ((_1137 * 2.0) - 1.0), _1137))), dk_sel((((_1123 >> 1u) & 1u) != 0u), ((_1179 + trunc(_1179 * _1173)) * 0.000977517105638980865478515625), (dk_sel((((_1125 >> 1u) & 1u) != 0u), ((_1163 * 2.0) - 1.0), _1163))), dk_sel((((_1123 >> 2u) & 1u) != 0u), ((_1207 + trunc(_1207 * _1201)) * 0.000977517105638980865478515625), (dk_sel((((_1125 >> 2u) & 1u) != 0u), ((_1191 * 2.0) - 1.0), _1191))), _175) * exp2(float(_1128));
    }
    else
    {
        _1223 = _1121;
    }
    vec4 _1235 = texture(dk_tex_b4, (DK_IN_in_var_TEXCOORD6.xy * g_UboPixel.v[67u].xx).xy);
    uint _1236 = g_UboShared.v[24u].w >> 16u;
    uint _1237 = _1236 & 15u;
    uint _1238 = g_UboShared.v[24u].w >> 13u;
    uint _1239 = _1238 & 7u;
    int _1242 = g_sasrtConvKnown3 ? (int(g_sasrtConv3 << 19u) >> 26) : (int(g_UboShared.v[0u].w << 6u) >> 26);
    bool _1248;
    if ((_1237 | _1239) == 0u)
    {
        _1248 = _1242 != 0;
    }
    else
    {
        _1248 = true;
    }
    _1248 = _1248 && ((g_sasrtPlainFetch >> 3u) & 1u) == 0u;
    vec4 _1337;
    SPIRV_CROSS_BRANCH
    if (_1248)
    {
        float _1251 = _1235.x;
        float _1254 = clamp(_1251, 0.0, 1.0);
        bool _1255 = _1254 >= 0.3764705955982208251953125;
        bool _1256 = _1254 >= 0.752941191196441650390625;
        bool _1258 = _1254 >= 0.2509804069995880126953125;
        float _1260 = dk_sel(_1255, (dk_sel(_1256, 0.0078125, 0.00390625)), (dk_sel(_1258, 0.001953125, 0.0009765625)));
        float _1266 = ((_1254 * 261120.0) * _1260) + (dk_sel(_1255, (dk_sel(_1256, (-1024.0), (-256.0))), (dk_sel(_1258, (-64.0), 0.0))));
        float _1277 = _1235.y;
        float _1281 = clamp(_1277, 0.0, 1.0);
        bool _1282 = _1281 >= 0.3764705955982208251953125;
        bool _1283 = _1281 >= 0.752941191196441650390625;
        bool _1285 = _1281 >= 0.2509804069995880126953125;
        float _1287 = dk_sel(_1282, (dk_sel(_1283, 0.0078125, 0.00390625)), (dk_sel(_1285, 0.001953125, 0.0009765625)));
        float _1293 = ((_1281 * 261120.0) * _1287) + (dk_sel(_1282, (dk_sel(_1283, (-1024.0), (-256.0))), (dk_sel(_1285, (-64.0), 0.0))));
        float _1305 = _1235.z;
        float _1309 = clamp(_1305, 0.0, 1.0);
        bool _1310 = _1309 >= 0.3764705955982208251953125;
        bool _1311 = _1309 >= 0.752941191196441650390625;
        bool _1313 = _1309 >= 0.2509804069995880126953125;
        float _1315 = dk_sel(_1310, (dk_sel(_1311, 0.0078125, 0.00390625)), (dk_sel(_1313, 0.001953125, 0.0009765625)));
        float _1321 = ((_1309 * 261120.0) * _1315) + (dk_sel(_1310, (dk_sel(_1311, (-1024.0), (-256.0))), (dk_sel(_1313, (-64.0), 0.0))));
        _1337 = vec4(dk_sel(((_1236 & 1u) != 0u), ((_1266 + trunc(_1266 * _1260)) * 0.000977517105638980865478515625), (dk_sel(((_1238 & 1u) != 0u), ((_1251 * 2.0) - 1.0), _1251))), dk_sel((((_1237 >> 1u) & 1u) != 0u), ((_1293 + trunc(_1293 * _1287)) * 0.000977517105638980865478515625), (dk_sel((((_1239 >> 1u) & 1u) != 0u), ((_1277 * 2.0) - 1.0), _1277))), dk_sel((((_1237 >> 2u) & 1u) != 0u), ((_1321 + trunc(_1321 * _1315)) * 0.000977517105638980865478515625), (dk_sel((((_1239 >> 2u) & 1u) != 0u), ((_1305 * 2.0) - 1.0), _1305))), _175) * exp2(float(_1242));
    }
    else
    {
        _1337 = _1235;
    }
    vec4 _1348 = texture(dk_tex_b5, DK_IN_in_var_TEXCOORD6.xy);
    uint _1349 = g_UboShared.v[25u].x >> 16u;
    uint _1350 = _1349 & 15u;
    uint _1351 = g_UboShared.v[25u].x >> 13u;
    uint _1352 = _1351 & 7u;
    int _1355 = g_sasrtConvKnown4 ? (int(g_sasrtConv4 << 19u) >> 26) : (int(g_UboShared.v[1u].x << 6u) >> 26);
    bool _1361;
    if ((_1350 | _1352) == 0u)
    {
        _1361 = _1355 != 0;
    }
    else
    {
        _1361 = true;
    }
    _1361 = _1361 && ((g_sasrtPlainFetch >> 4u) & 1u) == 0u;
    vec4 _1478;
    SPIRV_CROSS_BRANCH
    if (_1361)
    {
        float _1364 = _1348.x;
        float _1367 = clamp(_1364, 0.0, 1.0);
        bool _1368 = _1367 >= 0.3764705955982208251953125;
        bool _1369 = _1367 >= 0.752941191196441650390625;
        bool _1371 = _1367 >= 0.2509804069995880126953125;
        float _1373 = dk_sel(_1368, (dk_sel(_1369, 0.0078125, 0.00390625)), (dk_sel(_1371, 0.001953125, 0.0009765625)));
        float _1379 = ((_1367 * 261120.0) * _1373) + (dk_sel(_1368, (dk_sel(_1369, (-1024.0), (-256.0))), (dk_sel(_1371, (-64.0), 0.0))));
        float _1390 = _1348.y;
        float _1394 = clamp(_1390, 0.0, 1.0);
        bool _1395 = _1394 >= 0.3764705955982208251953125;
        bool _1396 = _1394 >= 0.752941191196441650390625;
        bool _1398 = _1394 >= 0.2509804069995880126953125;
        float _1400 = dk_sel(_1395, (dk_sel(_1396, 0.0078125, 0.00390625)), (dk_sel(_1398, 0.001953125, 0.0009765625)));
        float _1406 = ((_1394 * 261120.0) * _1400) + (dk_sel(_1395, (dk_sel(_1396, (-1024.0), (-256.0))), (dk_sel(_1398, (-64.0), 0.0))));
        float _1418 = _1348.z;
        float _1422 = clamp(_1418, 0.0, 1.0);
        bool _1423 = _1422 >= 0.3764705955982208251953125;
        bool _1424 = _1422 >= 0.752941191196441650390625;
        bool _1426 = _1422 >= 0.2509804069995880126953125;
        float _1428 = dk_sel(_1423, (dk_sel(_1424, 0.0078125, 0.00390625)), (dk_sel(_1426, 0.001953125, 0.0009765625)));
        float _1434 = ((_1422 * 261120.0) * _1428) + (dk_sel(_1423, (dk_sel(_1424, (-1024.0), (-256.0))), (dk_sel(_1426, (-64.0), 0.0))));
        float _1446 = _1348.w;
        float _1450 = clamp(_1446, 0.0, 1.0);
        bool _1451 = _1450 >= 0.3764705955982208251953125;
        bool _1452 = _1450 >= 0.752941191196441650390625;
        bool _1454 = _1450 >= 0.2509804069995880126953125;
        float _1456 = dk_sel(_1451, (dk_sel(_1452, 0.0078125, 0.00390625)), (dk_sel(_1454, 0.001953125, 0.0009765625)));
        float _1462 = ((_1450 * 261120.0) * _1456) + (dk_sel(_1451, (dk_sel(_1452, (-1024.0), (-256.0))), (dk_sel(_1454, (-64.0), 0.0))));
        vec4 _1477 = vec4(dk_sel(((_1349 & 1u) != 0u), ((_1379 + trunc(_1379 * _1373)) * 0.000977517105638980865478515625), (dk_sel(((_1351 & 1u) != 0u), ((_1364 * 2.0) - 1.0), _1364))), dk_sel((((_1350 >> 1u) & 1u) != 0u), ((_1406 + trunc(_1406 * _1400)) * 0.000977517105638980865478515625), (dk_sel((((_1352 >> 1u) & 1u) != 0u), ((_1390 * 2.0) - 1.0), _1390))), dk_sel((((_1350 >> 2u) & 1u) != 0u), ((_1434 + trunc(_1434 * _1428)) * 0.000977517105638980865478515625), (dk_sel((((_1352 >> 2u) & 1u) != 0u), ((_1418 * 2.0) - 1.0), _1418))), dk_sel((((_1350 >> 3u) & 1u) != 0u), ((_1462 + trunc(_1462 * _1456)) * 0.000977517105638980865478515625), (dk_sel((((_1352 >> 3u) & 1u) != 0u), ((_1446 * 2.0) - 1.0), _1446)))) * exp2(float(_1355));
        _1478 = _1477;
    }
    else
    {
        _1478 = _1348;
    }
    vec4 _1494;
    _1494.x = g_UboPixel.v[38u].z - DK_IN_in_var_TEXCOORD1.z;
    vec4 _1503;
    _1503.w = g_UboPixel.v[61u].x;
    vec3 _1504 = (g_UboPixel.v[18u].xyz - DK_IN_in_var_TEXCOORD1.xyz).zxy;
    _1494.y = g_UboPixel.v[38u].y - DK_IN_in_var_TEXCOORD1.y;
    vec3 _1518 = _1478.xyz * g_UboPixel.v[46u].xyz;
    vec3 _1524 = (_1223.xyz * _192.xxx) + _192.zzz;
    vec3 _1525 = (g_UboPixel.v[21u].xyz - DK_IN_in_var_TEXCOORD1.xyz).zxy;
    float _1526 = dot(_1525, _1525);
    _1494.z = g_UboPixel.v[38u].x - DK_IN_in_var_TEXCOORD1.x;
    float _1531 = dot(_1494.xzy, _1494.xzy);
    vec4 _1533 = _1524.xxxy * DK_IN_in_var_TEXCOORD2;
    vec4 _1537;
    _1537.x = clamp(inversesqrt(abs(dot(DK_IN_in_var_TEXCOORD3.zxy, DK_IN_in_var_TEXCOORD3.zxy))), _303, _302);
    vec3 _1544 = (_1537.xxx * DK_IN_in_var_TEXCOORD3.xyz) - g_UboPixel.v[50u].xyz;
    vec4 _1545 = vec4(0.0, _1544.x, _1544.y, _1544.z);
    vec3 _1546 = _1518.xyz;
    vec3 _1552 = ((_1110.xyz - _1546).xyz * _1110.www) + _1546;
    vec4 _1553 = vec4(0.0, _1552.x, _1552.y, _1552.z);
    vec3 _1554 = _1544.zxy;
    vec3 _1565 = (_1524.zzz * DK_IN_in_var_TEXCOORD4.xzy) + ((_1533.www * ((DK_IN_in_var_TEXCOORD2.yxz * DK_IN_in_var_TEXCOORD4.zyx) - (DK_IN_in_var_TEXCOORD2.zxy * DK_IN_in_var_TEXCOORD4.yzx).xzy).xzy) + _1533.xyz).xzy;
    vec4 _1566 = vec4(_1565.x, _1565.y, _1565.z, 0.0);
    vec4 _1570;
    _1570.w = clamp(dot(_1504, _1504) * g_UboPixel.v[18u].w, 0.0, 1.0);
    _1545.x = clamp(inversesqrt(abs(dot(_1554, _1554))), _303, _302);
    vec3 _1581 = _1565.yxz;
    vec4 _1585 = vec4(dot(_1337.zxy, _201.yyy), _1526, _1531, _237.w * _304);
    vec4 _1586 = _1585.wwww;
    vec4 _1590 = vec4(greaterThanEqual(_1586, vec4(_608.x, _659.x, _710.x, _761.x)));
    vec4 _1593 = vec4(greaterThanEqual(_1586, vec4(_395.x, _446.x, _497.x, _548.x).xzwy));
    vec3 _1598 = mix(_1593.www, _1590.wyy, equal(_201.xxy, vec3(0.0)));
    vec4 _1599 = vec4(0.0, 0.0, 0.0, _1570.w);
    vec2 _1608 = fract(((_308.yz * g_UboPixel.v[8u].yx) + _187.xx).xy);
    vec2 _1615 = _201.yy - _1608.xy;
    vec4 _1616 = vec4(_1615.x, _1615.y, _1608.x, _1608.y);
    vec4 _1622 = _1616.xxyz * _1616.ywzw;
    vec4 _1624 = _1593;
    _1624.w = g_UboPixel.v[253u].w * g_UboPixel.v[68u].x;
    vec4 _1628;
    _1628.x = dot(_1622.xy, _1590.zw);
    _1628.z = dot(_1622.wy, _1590.zx);
    float _1635 = dot(_1622.wzxy, _1590.wzxy);
    _1628.y = _1635;
    vec4 _1641;
    _1641.y = dot(_1622.zx, _1624.yz);
    vec4 _1643 = _1622.xyww * vec4(greaterThanEqual(_1586, vec4(_813.x, _864.x, _915.x, _966.x)));
    _1641.x = _1593.x * _1622.z;
    _1624.z = dot(_1622.zxy, _1598.xyz);
    vec2 _1658 = _1628.xz + _1641.xy;
    vec4 _1659 = vec4(_1658.x, _1658.y, _1624.z, _1624.w);
    vec4 _1662;
    _1662.x = _1643.y + (dot(_1622.wz, _1590.yx) + _1643.x);
    vec2 _1665 = _1659.xz + _1643.wz;
    vec4 _1666 = vec4(_1662.x, 0.0, _1665.x, _1665.y);
    _1666.y = clamp(1.0 / (g_UboPixel.v[63u].x * g_UboPixel.v[63u].x), _303, _302);
    vec2 _1672 = _1666.xy + _1666.zy;
    vec4 _1673 = vec4(_1643.x, _1672.x, _1672.y, 0.0);
    _1673.w = g_UboPixel.v[254u].w + _1337.x;
    vec2 _1679 = _1673.wy + _1659.wy;
    _1599.y = clamp(g_UboPixel.v[38u].w * _1531, 0.0, 1.0);
    vec4 _1687 = _1628;
    _1687.x = _1679.y + _1665.y;
    _1599.z = clamp(g_UboPixel.v[21u].w * _1526, 0.0, 1.0);
    float _1700 = ((dot(_1687.yx, _197.xz) - _1635) * g_UboPixel.v[62u].x) + _1635;
    _1599.x = _1700;
    vec4 _1704 = _201.yyyy - _1599.wzxy;
    float _1708 = (_308.x * _1704.z) + _1700;
    _1585.w = _1708;
    vec2 _1712 = _1585.xw * _197.yx;
    vec4 _1713 = vec4(_1712.x, 0.0, _1712.y, _1585.w);
    float _1716 = clamp(g_UboPixel.v[252u].y * _1679.x, 0.0, 1.0);
    _1713.y = _1716;
    vec2 _1720 = _201.zy - _1713.yx;
    _1566.w = _1716 * _1716;
    float _1724 = _1720.x - _1716;
    vec4 _1725;
    _1725.w = _1724;
    float _1728 = clamp(inversesqrt(abs(dot(_1581, _1581))), _303, _302);
    _1725.z = _1728;
    vec4 _1732 = _1566.xzyw * _1725.zzzw;
    vec3 _1733 = _1732.zxy;
    vec4 _1740;
    _1740.w = clamp(dot(_1733, -g_UboPixel.v[52u].zxy), 0.0, 1.0);
    vec4 _1742;
    _1742.x = dot(_1733, _1504);
    _1742.y = dot(_1733, _1494.xzy);
    float _1748 = g_UboPixel.v[66u].x + g_UboPixel.v[66u].x;
    _1742.z = dot(_1733, _1525);
    float _1751 = abs(g_UboPixel.v[68u].x);
    float _1755 = clamp(dot(_1733, (_1545.yzw * _1545.xxx).zxy), 0.0, 1.0);
    float _1760 = clamp(dot(_1733, -g_UboPixel.v[50u].zxy), 0.0, 1.0);
    _1553.x = g_UboPixel.v[65u].x * _1478.w;
    float _1770 = (_1732.w * _1720.y) + _1712.x;
    vec4 _1777 = vec4(_1770, clamp(dot(_1733, -g_UboPixel.v[49u].zxy), 0.0, 1.0), 0.0, _1724);
    _1777.z = clamp(dot(_1733, -g_UboPixel.v[51u].zxy), 0.0, 1.0);
    _181.w = 1.0 - _1708;
    vec4 _1796 = vec4(_1760, g_UboPixel.v[30u].x * _1708, 0.0, 0.0);
    vec4 _1807;
    _1807.x = clamp(((_1751 * _1751) * _1751) + _1770, 0.0, 1.0);
    vec3 _1836 = clamp(_1742.zxy * _187.www, vec3(0.0), vec3(1.0)).xyz * _1704.yxw;
    vec3 _1844 = (_1836.xxx * g_UboPixel.v[20u].xzy) + (((_1777.zzz * g_UboPixel.v[23u].xyz).xyz * _181.www) + ((_1740.www * g_UboPixel.v[41u].xzy) + ((_1777.yyy * g_UboPixel.v[36u].xyz) + _181.xyz).xzy).xzy).xzy;
    vec4 _1845 = vec4(0.0, _1844.x, _1844.y, _1844.z);
    _1796.z = g_UboPixel.v[30u].z * _1708;
    _1845.x = clamp(_1748 * exp2(clamp(log2(_1755), _303, _302) * _1672.y), 0.0, 1.0) * float(_1760 > g_UboPixel.v[255u].w);
    _1796.w = g_UboPixel.v[30u].y * _1708;
    vec3 _1874 = (_1796.ywz * _1796.xxx) + ((_1836.zzz * g_UboPixel.v[35u].xzy) + ((_1836.yyy * g_UboPixel.v[43u].xyz) + _1845.ywz).xzy).xzy;
    vec4 _1877 = clamp(_1553.xywz * _1807.xxxx, vec4(0.0), vec4(1.0)) * vec4(_1845.x, _1874.x, _1874.y, _1874.z).xywz;
    vec4 _1883;
    _1883.x = 0.5 + _1712.y;
    vec3 _1891 = (((_1877.xxx * g_UboPixel.v[30u].xyz).xzy * _1883.xxx).xzy * g_UboPixel.v[30u].www) + _1877.ywz;
    vec3 _1899 = ((DK_IN_in_var_COLOR1.xzy - _1891.xzy).xzy * DK_IN_in_var_COLOR1.www) + _1891.xyz;
    vec4 _1900 = vec4(_1899.x, _1899.y, _1899.z, _1503.w);
    float _1905 = uintBitsToFloat(g_UboShared.v[34u].z);
    if (!((g_banjoAlphaFunc != 0u) ? (dk_sel((DK_ALPHA_FUNC == 0u), false, (dk_sel((DK_ALPHA_FUNC == 1u), (g_UboPixel.v[61u].x < _1905), (dk_sel((DK_ALPHA_FUNC == 2u), (g_UboPixel.v[61u].x == _1905), (dk_sel((DK_ALPHA_FUNC == 3u), (g_UboPixel.v[61u].x <= _1905), (dk_sel((DK_ALPHA_FUNC == 4u), (g_UboPixel.v[61u].x > _1905), (dk_sel((DK_ALPHA_FUNC == 5u), (g_UboPixel.v[61u].x != _1905), (dk_sel((DK_ALPHA_FUNC == 6u), (g_UboPixel.v[61u].x >= _1905), true)))))))))))))) : dk_alpha_pass(g_UboShared.v[34u].w, g_UboPixel.v[61u].x, _1905)))
    {
        discard;
    }
    bool _1932;
    if (_146)
    {
        _1932 = g_UboPixel.v[61u].x <= 0.0;
    }
    else
    {
        _1932 = false;
    }
    bool _1939;
    if (_1932)
    {
        _1939 = !any(isnan(_1899.xyz));
    }
    else
    {
        _1939 = false;
    }
    bool _1948;
    if (!_1939)
    {
        bool _1947;
        if (_147)
        {
            _1947 = all(lessThanEqual(_1900, vec4(0.0)));
        }
        else
        {
            _1947 = false;
        }
        _1948 = _1947;
    }
    else
    {
        _1948 = true;
    }
    if (_1948)
    {
        discard;
    }
    uint _1951 = g_banjoTargetBias & 63u;
    bool _1952 = _1951 != 0u;
    float _1961;
    if (_1952)
    {
        _1961 = pow(2.0, float(int(_1951 << 26u) >> 26));
    }
    else
    {
        _1961 = 1.0;
    }
    vec4 _1968;
    if (dk_sel(_1952, _148, false))
    {
        vec3 _1966 = _1899.xyz * _1961;
        _1968 = vec4(_1966.x, _1966.y, _1966.z, _1503.w);
    }
    else
    {
        _1968 = _1900;
    }
    uint _1969 = g_banjoTargetGamma & 1u;
    vec4 _1990;
    if (_1969 != 0u)
    {
        vec3 _1975 = clamp(_1968.xyz, vec3(0.0), vec3(1.0)) * 1024.0;
        vec3 _1988 = mix(mix(mix(_1975, (_1975 + vec3(64.0)) * vec3(0.5), greaterThanEqual(_1975, vec3(64.0))), (_1975 + vec3(256.0)) * vec3(0.25), greaterThanEqual(_1975, vec3(128.0))), (_1975 + vec3(1024.0)) * vec3(0.125), greaterThanEqual(_1975, vec3(512.0))) * vec3(0.0039215688593685626983642578125);
        _1990 = vec4(_1988.x, _1988.y, _1988.z, _1968.w);
    }
    else
    {
        _1990 = _1968;
    }
    vec4 _1997;
    if (_1952)
    {
        vec4 _1996 = _1990;
        _1996.w = clamp(_1990.w * _1961, 0.0, 1.0);
        _1997 = _1996;
    }
    else
    {
        _1997 = _1990;
    }
    uint _1999 = g_banjoOutputTrim & 1u;
    uint _2001 = g_banjoOutputTrim & 2u;
    uint _2003 = g_banjoOutputTrim & 4u;
    uint _2005 = g_banjoOutputTrim & 8u;
    out_var_SV_Target0 = mix(_1997, vec4(dk_sel(_149, 60000.0, 0.0)), bvec4(_1999 != 0u, _2001 != 0u, _2003 != 0u, _2005 != 0u));
    if (g_banjoTxq == 2u && g_dkTxqBad)
    {
        out_var_SV_Target0 = vec4(1.0, 0.0, 1.0, 1.0);
    }
    if (((g_ult7e3 >> 0u) & 1u) != 0u) { out_var_SV_Target0 = dk_clamp7e3(out_var_SV_Target0); }
}

