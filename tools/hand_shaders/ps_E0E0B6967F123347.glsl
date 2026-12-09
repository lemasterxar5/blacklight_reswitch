#version 460
// =====================================================================================================================
// ps_E0E0B6967F123347, hand-written shadow footprint (prototype-nx, 2026-11-29). run34: next in the heaviest list
// =====================================================================================================================
// banjo-dk ubo=0xe ssbo=0x0 tex=0 texb=0:4:388,1:20:404,2:0:384,3:0:384:2,4:16:400,5:24:408,6:8:392,7:12:396,8:284:412,9:0:65535 txq=0x200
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
layout(binding = 6) uniform sampler2D dk_tex_b6;
layout(binding = 7) uniform sampler2D dk_tex_b7;
layout(binding = 8) uniform samplerCube dk_tex_b8;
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
const bool _152 = (g_banjoBlendSkip == 1u);
const bool _153 = (g_banjoBlendSkip == 2u);
const bool _154 = (g_banjoTargetBiasRgb != 0u);
const bool _155 = (g_banjoTrimPoison != 0u);
float _183;
vec4 _184;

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
    vec4 _187 = DK_IN_in_var_TEXCOORD1;
    vec4 _191 = DK_IN_in_var_TEXCOORD5;
    vec4 _205 = vec4(0.125, 0.5, g_UboPixel.v[254u].z, 0.25);
    vec3 _212 = floor(DK_IN_in_var_TEXCOORD6.xy).yxx * vec3(0.0078125, 0.0009765625, 0.0078125);
    vec4 _213 = vec4(_212.x, _212.y, _212.z, vec4(0.0).w);
    uint _219 = g_UboShared.v[0u].y & 67108863u;
    vec4 _225 = texture(dk_tex_b0, _212.zx);
    uint _227 = g_sasrtConvKnown1 ? (g_sasrtConv1 & 15u) : ((g_UboShared.v[24u].y >> 16u) & 15u);
    uint _229 = g_sasrtConvKnown1 ? ((g_sasrtConv1 >> 4u) & 7u) : ((g_UboShared.v[24u].y >> 13u) & 7u);
    int _232 = g_sasrtConvKnown1 ? (int(g_sasrtConv1 << 19u) >> 26) : (int(g_UboShared.v[0u].y << 6u) >> 26);
    bool _234 = (_227 | _229) == 0u;
    bool _238;
    if (_234)
    {
        _238 = _232 != 0;
    }
    else
    {
        _238 = true;
    }
    _238 = _238 && ((g_sasrtPlainFetch >> 1u) & 1u) == 0u;
    vec4 _273;
    SPIRV_CROSS_BRANCH
    if (_238)
    {
        float _241 = _225.w;
        float _245 = clamp(_241, 0.0, 1.0);
        bool _246 = _245 >= 0.3764705955982208251953125;
        bool _247 = _245 >= 0.752941191196441650390625;
        bool _249 = _245 >= 0.2509804069995880126953125;
        float _251 = dk_sel(_246, (dk_sel(_247, 0.0078125, 0.00390625)), (dk_sel(_249, 0.001953125, 0.0009765625)));
        float _257 = ((_245 * 261120.0) * _251) + (dk_sel(_246, (dk_sel(_247, (-1024.0), (-256.0))), (dk_sel(_249, (-64.0), 0.0))));
        _273 = vec4(_183, _183, _183, dk_sel((((_227 >> 3u) & 1u) != 0u), ((_257 + trunc(_257 * _251)) * 0.000977517105638980865478515625), (dk_sel((((_229 >> 3u) & 1u) != 0u), ((_241 * 2.0) - 1.0), _241)))) * exp2(float(_232));
    }
    else
    {
        _273 = _225;
    }
    vec4 _279;
    _279.x = clamp((DK_IN_in_var_TEXCOORD3.w * g_UboPixel.v[255u].x) + (-3.0), 0.0, 1.0);
    float _289 = clamp(g_UboPixel.v[32u].x + _273.w, 0.0, 1.0);
    vec4 _310 = (_187.xxxx * g_UboPixel.v[11u].zyxw) + ((_187.yyyy * g_UboPixel.v[12u].yxzw) + ((_187.zzzz * g_UboPixel.v[13u].yxwz) + (_187.wwww * g_UboPixel.v[14u].yxzw).xywz).xywz).zxyw;
    vec4 _322;
    _322.y = DK_IN_in_var_TEXCOORD6.y;
    vec4 _336 = vec4(greaterThan(g_UboPixel.v[3u].wzyx, max(abs(g_UboPixel.v[1u].wzyx - _310.zzzz), abs(g_UboPixel.v[2u].wzyx - _310.yyyy) * g_UboPixel.v[10u].xxxx)));
    vec3 _366 = mix(mix(mix(mix(g_UboPixel.v[4u].yxz, g_UboPixel.v[5u].yxz, greaterThan(_336.www, vec3(0.0))).xyz, g_UboPixel.v[6u].yxz, greaterThan(_336.zzz, vec3(0.0))).xyz, g_UboPixel.v[7u].yxz, greaterThan(_336.yyy, vec3(0.0))).xyz, g_UboPixel.v[8u].yxz, greaterThan(_336.xxx, vec3(0.0)));
    vec4 _367 = vec4(0.0, _322.y, _366.y, _366.z);
    vec2 _375 = (_310.yz + _366.xy).xy * _366.zz;
    vec4 _376 = vec4(_279.x, _375.x, _375.y, 0.0);
    float _381 = uintBitsToFloat(g_UboShared.v[83u].w);
    float _382 = -_381;
    float _383 = clamp(1.0 / _310.w, _382, _381);
    _376.w = _383;
    vec3 _387 = _376.xyz * _376.xww;
    vec4 _388 = vec4(_387.x, _387.y, _387.z, vec4(0.0).w);
    _367.x = 0.125 * (DK_IN_in_var_TEXCOORD6.x + floor(8.0 * _273.w));
    vec4 _402 = texture(dk_tex_b1, DK_IN_in_var_TEXCOORD6.zw);
    uint _403 = g_UboShared.v[25u].y >> 16u;
    uint _405 = g_UboShared.v[25u].y >> 13u;
    int _409 = g_sasrtConvKnown5 ? (int(g_sasrtConv5 << 19u) >> 26) : (int(g_UboShared.v[1u].y << 6u) >> 26);
    bool _415;
    if (((_403 & 15u) | (_405 & 7u)) == 0u)
    {
        _415 = _409 != 0;
    }
    else
    {
        _415 = true;
    }
    _415 = _415 && ((g_sasrtPlainFetch >> 5u) & 1u) == 0u;
    vec4 _448;
    SPIRV_CROSS_BRANCH
    if (_415)
    {
        float _418 = _402.x;
        float _421 = clamp(_418, 0.0, 1.0);
        bool _422 = _421 >= 0.3764705955982208251953125;
        bool _423 = _421 >= 0.752941191196441650390625;
        bool _425 = _421 >= 0.2509804069995880126953125;
        float _427 = dk_sel(_422, (dk_sel(_423, 0.0078125, 0.00390625)), (dk_sel(_425, 0.001953125, 0.0009765625)));
        float _433 = ((_421 * 261120.0) * _427) + (dk_sel(_422, (dk_sel(_423, (-1024.0), (-256.0))), (dk_sel(_425, (-64.0), 0.0))));
        _448 = vec4(dk_sel(((_403 & 1u) != 0u), ((_433 + trunc(_433 * _427)) * 0.000977517105638980865478515625), (dk_sel(((_405 & 1u) != 0u), ((_418 * 2.0) - 1.0), _418))), _183, _183, _183) * exp2(float(_409));
    }
    else
    {
        _448 = _402;
    }
    _213.z = _448.x;
    vec2 _455 = _387.zy;
    uint _456 = g_UboShared.v[0u].x & 67108863u;
    uint _465 = g_sasrtOneX ? 0u : ((g_UboShared.v[0u].x >> 26u) & 7u);
    vec2 _480 = vec2(dk_sel((_465 == 1u), 0.666666686534881591796875, (dk_sel((_465 == 2u), 1.5, (dk_sel((_465 == 3u), 2.0, (dk_sel((_465 == 4u), (float(g_UboShared.v[84u].w & 65535u) / 720.0), (dk_sel((_465 == 5u), 4.0, (dk_sel((_465 == 6u), (float(g_UboShared.v[84u].w >> 16u) / 720.0), (dk_sel((_465 == 7u), 1.33333337306976318359375, 1.0))))))))))))));
    // ---- hand-written (prototype-nx 2026-11-29, tools/hand_shadow_taps.py): the soft-shadow footprint, 12 taps at the texel
    // size worked out once, issued together, then converted under one uniform branch per group (same values as the translation).
    vec2 hs_ts = vec2(uvec2(roundEven(vec2(uvec2(((g_banjoTxq == 1u) ? ivec2(g_UboTexSize.v[9u].xy) : ((g_banjoTxq == 2u) ? dk_txq_check(ivec2(g_UboTexSize.v[9u].xy), textureSize(dk_tex_b9, 0)) : textureSize(dk_tex_b9, 0))))) / _480)));
    vec4 _488 = texture(dk_tex_b2, _455 + (vec2(-1.5, -0.5) / hs_ts));
    vec4 _548 = texture(dk_tex_b2, _455 + (vec2(-1.5, 0.5) / hs_ts));
    vec4 _599 = texture(dk_tex_b2, _455 + (vec2(1.5, 0.5) / hs_ts));
    vec4 _650 = texture(dk_tex_b2, _455 + (vec2(1.5, -0.5) / hs_ts));
    vec4 _704 = texture(dk_tex_b3, _455 + (vec2(-0.5) / hs_ts));
    vec4 _761 = texture(dk_tex_b3, _455 + (vec2(0.5, -0.5) / hs_ts));
    vec4 _812 = texture(dk_tex_b2, _455 + (vec2(-0.5, -1.5) / hs_ts));
    vec4 _863 = texture(dk_tex_b2, _455 + (vec2(0.5, -1.5) / hs_ts));
    vec4 _915 = texture(dk_tex_b3, _455 + (vec2(-0.5, 0.5) / hs_ts));
    vec4 _966 = texture(dk_tex_b3, _455 + (vec2(0.5) / hs_ts));
    vec4 _1017 = texture(dk_tex_b2, _455 + (vec2(-0.5, 1.5) / hs_ts));
    vec4 _1068 = texture(dk_tex_b2, _455 + (vec2(0.5, 1.5) / hs_ts));
    uint _489 = g_UboShared.v[24u].x >> 16u;
    uint _491 = g_UboShared.v[24u].x >> 13u;
    int _495 = g_sasrtConvKnown0 ? (int(g_sasrtConv0 << 19u) >> 26) : (int(g_UboShared.v[0u].x << 6u) >> 26);
    bool _497 = ((_489 & 15u) | (_491 & 7u)) == 0u;
    uint _705 = g_UboShared.v[24u].x >> 16u;
    uint _707 = g_UboShared.v[24u].x >> 13u;
    bool _710 = ((_705 & 15u) | (_707 & 7u)) == 0u;
    vec4 _534 = _488;
    vec4 _585 = _548;
    vec4 _636 = _599;
    vec4 _687 = _650;
    vec4 _747 = _704;
    vec4 _798 = _761;
    vec4 _849 = _812;
    vec4 _900 = _863;
    vec4 _952 = _915;
    vec4 _1003 = _966;
    vec4 _1054 = _1017;
    vec4 _1105 = _1068;
    SPIRV_CROSS_BRANCH
    if (((_497) ? (_495 != 0) : true) && ((g_sasrtPlainFetch >> 0u) & 1u) == 0u)
    {
        _534.x = hs_conv1(_488.x, ((_489 & 1u) != 0u), ((_491 & 1u) != 0u)) * exp2(float(_495));
        _585.x = hs_conv1(_548.x, ((_489 & 1u) != 0u), ((_491 & 1u) != 0u)) * exp2(float(_495));
        _636.x = hs_conv1(_599.x, ((_489 & 1u) != 0u), ((_491 & 1u) != 0u)) * exp2(float(_495));
        _687.x = hs_conv1(_650.x, ((_489 & 1u) != 0u), ((_491 & 1u) != 0u)) * exp2(float(_495));
        _849.x = hs_conv1(_812.x, ((_489 & 1u) != 0u), ((_491 & 1u) != 0u)) * exp2(float(_495));
        _900.x = hs_conv1(_863.x, ((_489 & 1u) != 0u), ((_491 & 1u) != 0u)) * exp2(float(_495));
        _1054.x = hs_conv1(_1017.x, ((_489 & 1u) != 0u), ((_491 & 1u) != 0u)) * exp2(float(_495));
        _1105.x = hs_conv1(_1068.x, ((_489 & 1u) != 0u), ((_491 & 1u) != 0u)) * exp2(float(_495));
    }
    SPIRV_CROSS_BRANCH
    if (((_710) ? (_495 != 0) : true) && (!g_vivaRound || ((g_sasrtPlainFetch >> 0u) & 1u) == 0u))
    {
        _747.x = hs_conv1(_704.x, ((_705 & 1u) != 0u), ((_707 & 1u) != 0u)) * exp2(float(_495));
        _798.x = hs_conv1(_761.x, ((_705 & 1u) != 0u), ((_707 & 1u) != 0u)) * exp2(float(_495));
        _952.x = hs_conv1(_915.x, ((_705 & 1u) != 0u), ((_707 & 1u) != 0u)) * exp2(float(_495));
        _1003.x = hs_conv1(_966.x, ((_705 & 1u) != 0u), ((_707 & 1u) != 0u)) * exp2(float(_495));
    }
    uint _690 = g_UboShared.v[24u].x + 2u;
    vec4 _1119 = texture(dk_tex_b4, _367.xy);
    uint _1120 = g_UboShared.v[25u].x >> 16u;
    uint _1122 = g_UboShared.v[25u].x >> 13u;
    int _1126 = g_sasrtConvKnown4 ? (int(g_sasrtConv4 << 19u) >> 26) : (int(g_UboShared.v[1u].x << 6u) >> 26);
    bool _1132;
    if (((_1120 & 15u) | (_1122 & 7u)) == 0u)
    {
        _1132 = _1126 != 0;
    }
    else
    {
        _1132 = true;
    }
    _1132 = _1132 && ((g_sasrtPlainFetch >> 4u) & 1u) == 0u;
    vec4 _1165;
    SPIRV_CROSS_BRANCH
    if (_1132)
    {
        float _1135 = _1119.x;
        float _1138 = clamp(_1135, 0.0, 1.0);
        bool _1139 = _1138 >= 0.3764705955982208251953125;
        bool _1140 = _1138 >= 0.752941191196441650390625;
        bool _1142 = _1138 >= 0.2509804069995880126953125;
        float _1144 = dk_sel(_1139, (dk_sel(_1140, 0.0078125, 0.00390625)), (dk_sel(_1142, 0.001953125, 0.0009765625)));
        float _1150 = ((_1138 * 261120.0) * _1144) + (dk_sel(_1139, (dk_sel(_1140, (-1024.0), (-256.0))), (dk_sel(_1142, (-64.0), 0.0))));
        _1165 = vec4(dk_sel(((_1120 & 1u) != 0u), ((_1150 + trunc(_1150 * _1144)) * 0.000977517105638980865478515625), (dk_sel(((_1122 & 1u) != 0u), ((_1135 * 2.0) - 1.0), _1135))), _183, _183, _183) * exp2(float(_1126));
    }
    else
    {
        _1165 = _1119;
    }
    vec4 _1171 = texture(dk_tex_b0, _213.yx);
    bool _1175;
    if (_234)
    {
        _1175 = _232 != 0;
    }
    else
    {
        _1175 = true;
    }
    _1175 = _1175 && ((g_sasrtPlainFetch >> 1u) & 1u) == 0u;
    vec4 _1210;
    SPIRV_CROSS_BRANCH
    if (_1175)
    {
        float _1178 = _1171.w;
        float _1182 = clamp(_1178, 0.0, 1.0);
        bool _1183 = _1182 >= 0.3764705955982208251953125;
        bool _1184 = _1182 >= 0.752941191196441650390625;
        bool _1186 = _1182 >= 0.2509804069995880126953125;
        float _1188 = dk_sel(_1183, (dk_sel(_1184, 0.0078125, 0.00390625)), (dk_sel(_1186, 0.001953125, 0.0009765625)));
        float _1194 = ((_1182 * 261120.0) * _1188) + (dk_sel(_1183, (dk_sel(_1184, (-1024.0), (-256.0))), (dk_sel(_1186, (-64.0), 0.0))));
        _1210 = vec4(_183, _183, _183, dk_sel((((_227 >> 3u) & 1u) != 0u), ((_1194 + trunc(_1194 * _1188)) * 0.000977517105638980865478515625), (dk_sel((((_229 >> 3u) & 1u) != 0u), ((_1178 * 2.0) - 1.0), _1178)))) * exp2(float(_232));
    }
    else
    {
        _1210 = _1171;
    }
    vec4 _1222 = texture(dk_tex_b5, DK_IN_in_var_TEXCOORD6.xy);
    uint _1223 = g_UboShared.v[25u].z >> 16u;
    uint _1224 = _1223 & 15u;
    uint _1225 = g_UboShared.v[25u].z >> 13u;
    uint _1226 = _1225 & 7u;
    int _1229 = g_sasrtConvKnown6 ? (int(g_sasrtConv6 << 19u) >> 26) : (int(g_UboShared.v[1u].z << 6u) >> 26);
    bool _1235;
    if ((_1224 | _1226) == 0u)
    {
        _1235 = _1229 != 0;
    }
    else
    {
        _1235 = true;
    }
    _1235 = _1235 && ((g_sasrtPlainFetch >> 6u) & 1u) == 0u;
    vec4 _1352;
    SPIRV_CROSS_BRANCH
    if (_1235)
    {
        float _1238 = _1222.x;
        float _1241 = clamp(_1238, 0.0, 1.0);
        bool _1242 = _1241 >= 0.3764705955982208251953125;
        bool _1243 = _1241 >= 0.752941191196441650390625;
        bool _1245 = _1241 >= 0.2509804069995880126953125;
        float _1247 = dk_sel(_1242, (dk_sel(_1243, 0.0078125, 0.00390625)), (dk_sel(_1245, 0.001953125, 0.0009765625)));
        float _1253 = ((_1241 * 261120.0) * _1247) + (dk_sel(_1242, (dk_sel(_1243, (-1024.0), (-256.0))), (dk_sel(_1245, (-64.0), 0.0))));
        float _1264 = _1222.y;
        float _1268 = clamp(_1264, 0.0, 1.0);
        bool _1269 = _1268 >= 0.3764705955982208251953125;
        bool _1270 = _1268 >= 0.752941191196441650390625;
        bool _1272 = _1268 >= 0.2509804069995880126953125;
        float _1274 = dk_sel(_1269, (dk_sel(_1270, 0.0078125, 0.00390625)), (dk_sel(_1272, 0.001953125, 0.0009765625)));
        float _1280 = ((_1268 * 261120.0) * _1274) + (dk_sel(_1269, (dk_sel(_1270, (-1024.0), (-256.0))), (dk_sel(_1272, (-64.0), 0.0))));
        float _1292 = _1222.z;
        float _1296 = clamp(_1292, 0.0, 1.0);
        bool _1297 = _1296 >= 0.3764705955982208251953125;
        bool _1298 = _1296 >= 0.752941191196441650390625;
        bool _1300 = _1296 >= 0.2509804069995880126953125;
        float _1302 = dk_sel(_1297, (dk_sel(_1298, 0.0078125, 0.00390625)), (dk_sel(_1300, 0.001953125, 0.0009765625)));
        float _1308 = ((_1296 * 261120.0) * _1302) + (dk_sel(_1297, (dk_sel(_1298, (-1024.0), (-256.0))), (dk_sel(_1300, (-64.0), 0.0))));
        float _1320 = _1222.w;
        float _1324 = clamp(_1320, 0.0, 1.0);
        bool _1325 = _1324 >= 0.3764705955982208251953125;
        bool _1326 = _1324 >= 0.752941191196441650390625;
        bool _1328 = _1324 >= 0.2509804069995880126953125;
        float _1330 = dk_sel(_1325, (dk_sel(_1326, 0.0078125, 0.00390625)), (dk_sel(_1328, 0.001953125, 0.0009765625)));
        float _1336 = ((_1324 * 261120.0) * _1330) + (dk_sel(_1325, (dk_sel(_1326, (-1024.0), (-256.0))), (dk_sel(_1328, (-64.0), 0.0))));
        vec4 _1351 = vec4(dk_sel(((_1223 & 1u) != 0u), ((_1253 + trunc(_1253 * _1247)) * 0.000977517105638980865478515625), (dk_sel(((_1225 & 1u) != 0u), ((_1238 * 2.0) - 1.0), _1238))), dk_sel((((_1224 >> 1u) & 1u) != 0u), ((_1280 + trunc(_1280 * _1274)) * 0.000977517105638980865478515625), (dk_sel((((_1226 >> 1u) & 1u) != 0u), ((_1264 * 2.0) - 1.0), _1264))), dk_sel((((_1224 >> 2u) & 1u) != 0u), ((_1308 + trunc(_1308 * _1302)) * 0.000977517105638980865478515625), (dk_sel((((_1226 >> 2u) & 1u) != 0u), ((_1292 * 2.0) - 1.0), _1292))), dk_sel((((_1224 >> 3u) & 1u) != 0u), ((_1336 + trunc(_1336 * _1330)) * 0.000977517105638980865478515625), (dk_sel((((_1226 >> 3u) & 1u) != 0u), ((_1320 * 2.0) - 1.0), _1320)))) * exp2(float(_1229));
        _1352 = _1351;
    }
    else
    {
        _1352 = _1222;
    }
    _213.x = g_UboPixel.v[32u].x - g_UboPixel.v[250u].z;
    float _1359 = clamp(1.0 / DK_IN_in_var_TEXCOORD0.w, _382, _381);
    vec2 _1363 = DK_IN_in_var_TEXCOORD4.ww * _205.wz;
    vec4 _1368;
    _1368.w = clamp(_1363.x + DK_IN_in_var_COLOR0.w, 0.0, 1.0);
    vec4 _1389 = _187;
    _1389.w = clamp(inversesqrt(abs(dot(DK_IN_in_var_TEXCOORD3.zxy, DK_IN_in_var_TEXCOORD3.zxy))), _382, _381);
    vec3 _1392 = _1389.www * DK_IN_in_var_TEXCOORD3.xyz;
    float _1394 = _1352.y + _1352.y;
    bool _1396 = _1363.y >= _289;
    float _1398 = (-1.0) + _1165.x;
    vec3 _1399 = _1392.xyz;
    vec3 _1403 = _1399 - g_UboPixel.v[22u].xyz;
    float _1404 = (-1.0) + (_1352.x + _1352.x);
    vec3 _1405 = _1403.zxy;
    float _1407 = (-1.0) + _1394;
    vec4 _1408 = vec4(_1398, (DK_IN_in_var_TEXCOORD0.y * 0.5) * _1359, _1404, _1407);
    vec4 _1410 = _1408.zzzw * DK_IN_in_var_TEXCOORD2;
    vec4 _1418 = _1389;
    _1418.w = _310.x * _383;
    vec4 _1422 = vec4(greaterThanEqual(_1418.wwww, vec4(_952.x, _1003.x, _1054.x, _1105.x)));
    vec4 _1425 = vec4(greaterThanEqual(_1418.wwww, vec4(_747.x, _798.x, _849.x, _900.x)));
    float _1427 = clamp(4.0 * (0.25 - _1352.z), 0.0, 1.0);
    vec4 _1428;
    _1428.y = _1427;
    vec4 _1431 = vec4(greaterThanEqual(_1418.wwww, vec4(_534.x, _585.x, _636.x, _687.x).zwxy));
    vec2 _1442 = (_387.yz * g_UboPixel.v[9u].yx) + vec4(-0.5, g_UboPixel.v[251u].y, 0.0, 4.0).xx;
    vec4 _1443 = vec4(0.0, _1428.y, 0.0, 0.0);
    vec2 _1445 = fract(_1442.xy);
    vec2 _1447 = vec2(1.0) - _1445.xy;
    vec4 _1448 = vec4(_1447.x, _1447.y, _1445.x, _1445.y);
    vec4 _1452 = _1448.xxyz * _1448.ywzw;
    vec2 _1456 = _1452.wy * _1431.xy;
    vec4 _1457 = vec4(_1456.x, _1456.y, 0.0, _1431.w);
    _1457.z = dot(_1452.zx, _1431.wz);
    vec4 _1463 = _1452.wzxy;
    vec4 _1468 = _1452.xyyx * _1425.xyxy;
    float _1469 = float(_1396) * _1398;
    _1443.x = _1469;
    vec4 _1476 = vec4(_1468.x + _1468.y, _1165.x, _289 * (g_UboPixel.v[16u].x * float(g_UboPixel.v[15u].x >= _1210.w)), _1394);
    vec4 _1479 = _1452.wzwz * _1422.yxxy;
    vec2 _1483 = _1468.wz + _1457.yz;
    vec3 _1488 = vec4(_1476.x, _1483.x, _1476.z, _1483.y).xyw + _1479.ywz;
    vec4 _1489 = vec4(_1488.x, _1488.y, _1476.z, _1488.z);
    float _1493 = _1488.x + _1479.x;
    vec4 _1497;
    _1497.x = clamp(inversesqrt(abs(dot(_1405, _1405))), _382, _381);
    _1497.w = sqrt(abs(1.0 - ((_1404 * _1404) + (_1407 * _1407))));
    vec3 _1511 = (_1497.www * DK_IN_in_var_TEXCOORD4.xyz) + ((_1410.www * ((DK_IN_in_var_TEXCOORD2.yxz * DK_IN_in_var_TEXCOORD4.zyx) - (DK_IN_in_var_TEXCOORD2.zxy * DK_IN_in_var_TEXCOORD4.yzx).xzy).xyz) + _1410.xzy).xzy;
    vec3 _1513 = _1511.zxy;
    _213.y = clamp(inversesqrt(abs(dot(_1513, _1513))), _382, _381);
    vec4 _1523 = vec4(_1511.x, _1511.y, _1511.z, _1368.w) * _213.yyyz;
    _1443.z = 1.0 + _1469;
    vec3 _1526 = _1523.zxy;
    float _1534 = clamp(dot(_1526, -g_UboPixel.v[22u].zxy), 0.0, 1.0);
    vec4 _1535;
    _1535.x = _1534;
    vec4 _1538 = _213;
    _1538.y = clamp(log2(clamp(dot(_1526, (_1403.xyz * _1497.xxx).zxy), 0.0, 1.0)), _382, _381);
    vec2 _1540 = _1538.xy * vec2(2.5, 32.0);
    vec4 _1541 = vec4(0.0, _1540.x, _1489.z, _1540.y);
    _1541.x = exp2(_1540.y);
    vec2 _1551 = clamp(_1541.yx + _1541.zx, vec2(0.0), vec2(1.0));
    vec4 _1552 = vec4(_1551.x, _1403.y, _1403.z, _1551.y);
    _1443.w = _1551.y * float(_1534 > g_UboPixel.v[251u].y);
    vec2 _1559 = _1443.xy * _1443.yz;
    vec4 _1560 = vec4(0.0, _1408.y, _1559.x, _1559.y);
    _1560.x = DK_IN_in_var_TEXCOORD0.x * (0.5 * _1359);
    vec3 _1565 = _1560.yxz + vec3(0.5, 0.5, 1.0);
    vec4 _1566 = vec4(_1565.x, _1565.y, 0.0, _1565.z);
    _1566.z = 1.0 - _1565.x;
    vec4 _1587 = texture(dk_tex_b6, _1566.yz);
    uint _1588 = g_UboShared.v[24u].z >> 16u;
    uint _1589 = _1588 & 15u;
    uint _1590 = g_UboShared.v[24u].z >> 13u;
    uint _1591 = _1590 & 7u;
    int _1594 = g_sasrtConvKnown2 ? (int(g_sasrtConv2 << 19u) >> 26) : (int(g_UboShared.v[0u].z << 6u) >> 26);
    bool _1600;
    if ((_1589 | _1591) == 0u)
    {
        _1600 = _1594 != 0;
    }
    else
    {
        _1600 = true;
    }
    _1600 = _1600 && ((g_sasrtPlainFetch >> 2u) & 1u) == 0u;
    vec4 _1717;
    SPIRV_CROSS_BRANCH
    if (_1600)
    {
        float _1603 = _1587.x;
        float _1606 = clamp(_1603, 0.0, 1.0);
        bool _1607 = _1606 >= 0.3764705955982208251953125;
        bool _1608 = _1606 >= 0.752941191196441650390625;
        bool _1610 = _1606 >= 0.2509804069995880126953125;
        float _1612 = dk_sel(_1607, (dk_sel(_1608, 0.0078125, 0.00390625)), (dk_sel(_1610, 0.001953125, 0.0009765625)));
        float _1618 = ((_1606 * 261120.0) * _1612) + (dk_sel(_1607, (dk_sel(_1608, (-1024.0), (-256.0))), (dk_sel(_1610, (-64.0), 0.0))));
        float _1629 = _1587.y;
        float _1633 = clamp(_1629, 0.0, 1.0);
        bool _1634 = _1633 >= 0.3764705955982208251953125;
        bool _1635 = _1633 >= 0.752941191196441650390625;
        bool _1637 = _1633 >= 0.2509804069995880126953125;
        float _1639 = dk_sel(_1634, (dk_sel(_1635, 0.0078125, 0.00390625)), (dk_sel(_1637, 0.001953125, 0.0009765625)));
        float _1645 = ((_1633 * 261120.0) * _1639) + (dk_sel(_1634, (dk_sel(_1635, (-1024.0), (-256.0))), (dk_sel(_1637, (-64.0), 0.0))));
        float _1657 = _1587.z;
        float _1661 = clamp(_1657, 0.0, 1.0);
        bool _1662 = _1661 >= 0.3764705955982208251953125;
        bool _1663 = _1661 >= 0.752941191196441650390625;
        bool _1665 = _1661 >= 0.2509804069995880126953125;
        float _1667 = dk_sel(_1662, (dk_sel(_1663, 0.0078125, 0.00390625)), (dk_sel(_1665, 0.001953125, 0.0009765625)));
        float _1673 = ((_1661 * 261120.0) * _1667) + (dk_sel(_1662, (dk_sel(_1663, (-1024.0), (-256.0))), (dk_sel(_1665, (-64.0), 0.0))));
        float _1685 = _1587.w;
        float _1689 = clamp(_1685, 0.0, 1.0);
        bool _1690 = _1689 >= 0.3764705955982208251953125;
        bool _1691 = _1689 >= 0.752941191196441650390625;
        bool _1693 = _1689 >= 0.2509804069995880126953125;
        float _1695 = dk_sel(_1690, (dk_sel(_1691, 0.0078125, 0.00390625)), (dk_sel(_1693, 0.001953125, 0.0009765625)));
        float _1701 = ((_1689 * 261120.0) * _1695) + (dk_sel(_1690, (dk_sel(_1691, (-1024.0), (-256.0))), (dk_sel(_1693, (-64.0), 0.0))));
        vec4 _1716 = vec4(dk_sel(((_1588 & 1u) != 0u), ((_1618 + trunc(_1618 * _1612)) * 0.000977517105638980865478515625), (dk_sel(((_1590 & 1u) != 0u), ((_1603 * 2.0) - 1.0), _1603))), dk_sel((((_1589 >> 1u) & 1u) != 0u), ((_1645 + trunc(_1645 * _1639)) * 0.000977517105638980865478515625), (dk_sel((((_1591 >> 1u) & 1u) != 0u), ((_1629 * 2.0) - 1.0), _1629))), dk_sel((((_1589 >> 2u) & 1u) != 0u), ((_1673 + trunc(_1673 * _1667)) * 0.000977517105638980865478515625), (dk_sel((((_1591 >> 2u) & 1u) != 0u), ((_1657 * 2.0) - 1.0), _1657))), dk_sel((((_1589 >> 3u) & 1u) != 0u), ((_1701 + trunc(_1701 * _1695)) * 0.000977517105638980865478515625), (dk_sel((((_1591 >> 3u) & 1u) != 0u), ((_1685 * 2.0) - 1.0), _1685)))) * exp2(float(_1594));
        _1717 = _1716;
    }
    else
    {
        _1717 = _1587;
    }
    vec4 _1722;
    _1722.y = dot(-_1392.zxy, DK_IN_in_var_TEXCOORD4.zxy);
    float _1726 = 1.0 - _1717.w;
    _191.w = _1726;
    float _1732 = ((((0.5 * _1493) + (0.125 * ((_1488.z + (dot(_1463, _1425.yxzw) + dot(_1463, _1422.wzxy))) + (_1488.y + _1456.x)))) - _1493) * g_UboPixel.v[17u].x) + _1493;
    _1722.x = _1732;
    float _1734 = _1559.y;
    float _1735 = _1734 * _1726;
    vec4 _1737;
    _1737.y = 1.0 - _1427;
    _388.w = _1352.w - _1735;
    _1737.x = 1.0 - _1732;
    vec2 _1745 = _388.xw * _1737.xy;
    vec2 _1749 = _1722.xy + vec4(_1722.x, _1722.y, _1745.x, _1745.y).zy;
    vec4 _1757;
    _1757.x = 0.5 * _1749.x;
    vec4 _1770 = texture(dk_tex_b7, DK_IN_in_var_TEXCOORD6.xy);
    uint _1771 = g_UboShared.v[24u].w >> 16u;
    uint _1772 = _1771 & 15u;
    uint _1773 = g_UboShared.v[24u].w >> 13u;
    uint _1774 = _1773 & 7u;
    int _1777 = g_sasrtConvKnown3 ? (int(g_sasrtConv3 << 19u) >> 26) : (int(g_UboShared.v[0u].w << 6u) >> 26);
    bool _1783;
    if ((_1772 | _1774) == 0u)
    {
        _1783 = _1777 != 0;
    }
    else
    {
        _1783 = true;
    }
    _1783 = _1783 && ((g_sasrtPlainFetch >> 3u) & 1u) == 0u;
    vec4 _1872;
    SPIRV_CROSS_BRANCH
    if (_1783)
    {
        float _1786 = _1770.x;
        float _1789 = clamp(_1786, 0.0, 1.0);
        bool _1790 = _1789 >= 0.3764705955982208251953125;
        bool _1791 = _1789 >= 0.752941191196441650390625;
        bool _1793 = _1789 >= 0.2509804069995880126953125;
        float _1795 = dk_sel(_1790, (dk_sel(_1791, 0.0078125, 0.00390625)), (dk_sel(_1793, 0.001953125, 0.0009765625)));
        float _1801 = ((_1789 * 261120.0) * _1795) + (dk_sel(_1790, (dk_sel(_1791, (-1024.0), (-256.0))), (dk_sel(_1793, (-64.0), 0.0))));
        float _1812 = _1770.y;
        float _1816 = clamp(_1812, 0.0, 1.0);
        bool _1817 = _1816 >= 0.3764705955982208251953125;
        bool _1818 = _1816 >= 0.752941191196441650390625;
        bool _1820 = _1816 >= 0.2509804069995880126953125;
        float _1822 = dk_sel(_1817, (dk_sel(_1818, 0.0078125, 0.00390625)), (dk_sel(_1820, 0.001953125, 0.0009765625)));
        float _1828 = ((_1816 * 261120.0) * _1822) + (dk_sel(_1817, (dk_sel(_1818, (-1024.0), (-256.0))), (dk_sel(_1820, (-64.0), 0.0))));
        float _1840 = _1770.z;
        float _1844 = clamp(_1840, 0.0, 1.0);
        bool _1845 = _1844 >= 0.3764705955982208251953125;
        bool _1846 = _1844 >= 0.752941191196441650390625;
        bool _1848 = _1844 >= 0.2509804069995880126953125;
        float _1850 = dk_sel(_1845, (dk_sel(_1846, 0.0078125, 0.00390625)), (dk_sel(_1848, 0.001953125, 0.0009765625)));
        float _1856 = ((_1844 * 261120.0) * _1850) + (dk_sel(_1845, (dk_sel(_1846, (-1024.0), (-256.0))), (dk_sel(_1848, (-64.0), 0.0))));
        _1872 = vec4(dk_sel(((_1771 & 1u) != 0u), ((_1801 + trunc(_1801 * _1795)) * 0.000977517105638980865478515625), (dk_sel(((_1773 & 1u) != 0u), ((_1786 * 2.0) - 1.0), _1786))), dk_sel((((_1772 >> 1u) & 1u) != 0u), ((_1828 + trunc(_1828 * _1822)) * 0.000977517105638980865478515625), (dk_sel((((_1774 >> 1u) & 1u) != 0u), ((_1812 * 2.0) - 1.0), _1812))), dk_sel((((_1772 >> 2u) & 1u) != 0u), ((_1856 + trunc(_1856 * _1850)) * 0.000977517105638980865478515625), (dk_sel((((_1774 >> 2u) & 1u) != 0u), ((_1840 * 2.0) - 1.0), _1840))), _183) * exp2(float(_1777));
    }
    else
    {
        _1872 = _1770;
    }
    vec4 _1883 = texture(dk_tex_b8, (((-_1749.yyy) * DK_IN_in_var_TEXCOORD4.xyz) - _1399).xyz);
    uint _1884 = g_UboShared.v[25u].w >> 16u;
    uint _1885 = _1884 & 15u;
    uint _1886 = g_UboShared.v[25u].w >> 13u;
    uint _1887 = _1886 & 7u;
    int _1890 = ((g_sasrtExp973 >> 7u) != 0u) ? (int(g_sasrtExp973 << 26u) >> 26) : (int(g_UboShared.v[17u].w << 6u) >> 26);
    bool _1896;
    if ((_1885 | _1887) == 0u)
    {
        _1896 = _1890 != 0;
    }
    else
    {
        _1896 = true;
    }
    _1896 = _1896 && ((g_sasrtPlainFetch >> 7u) & 1u) == 0u;
    vec4 _1985;
    SPIRV_CROSS_BRANCH
    if (_1896)
    {
        float _1899 = _1883.x;
        float _1902 = clamp(_1899, 0.0, 1.0);
        bool _1903 = _1902 >= 0.3764705955982208251953125;
        bool _1904 = _1902 >= 0.752941191196441650390625;
        bool _1906 = _1902 >= 0.2509804069995880126953125;
        float _1908 = dk_sel(_1903, (dk_sel(_1904, 0.0078125, 0.00390625)), (dk_sel(_1906, 0.001953125, 0.0009765625)));
        float _1914 = ((_1902 * 261120.0) * _1908) + (dk_sel(_1903, (dk_sel(_1904, (-1024.0), (-256.0))), (dk_sel(_1906, (-64.0), 0.0))));
        float _1925 = _1883.y;
        float _1929 = clamp(_1925, 0.0, 1.0);
        bool _1930 = _1929 >= 0.3764705955982208251953125;
        bool _1931 = _1929 >= 0.752941191196441650390625;
        bool _1933 = _1929 >= 0.2509804069995880126953125;
        float _1935 = dk_sel(_1930, (dk_sel(_1931, 0.0078125, 0.00390625)), (dk_sel(_1933, 0.001953125, 0.0009765625)));
        float _1941 = ((_1929 * 261120.0) * _1935) + (dk_sel(_1930, (dk_sel(_1931, (-1024.0), (-256.0))), (dk_sel(_1933, (-64.0), 0.0))));
        float _1953 = _1883.z;
        float _1957 = clamp(_1953, 0.0, 1.0);
        bool _1958 = _1957 >= 0.3764705955982208251953125;
        bool _1959 = _1957 >= 0.752941191196441650390625;
        bool _1961 = _1957 >= 0.2509804069995880126953125;
        float _1963 = dk_sel(_1958, (dk_sel(_1959, 0.0078125, 0.00390625)), (dk_sel(_1961, 0.001953125, 0.0009765625)));
        float _1969 = ((_1957 * 261120.0) * _1963) + (dk_sel(_1958, (dk_sel(_1959, (-1024.0), (-256.0))), (dk_sel(_1961, (-64.0), 0.0))));
        _1985 = vec4(dk_sel(((_1884 & 1u) != 0u), ((_1914 + trunc(_1914 * _1908)) * 0.000977517105638980865478515625), (dk_sel(((_1886 & 1u) != 0u), ((_1899 * 2.0) - 1.0), _1899))), dk_sel((((_1885 >> 1u) & 1u) != 0u), ((_1941 + trunc(_1941 * _1935)) * 0.000977517105638980865478515625), (dk_sel((((_1887 >> 1u) & 1u) != 0u), ((_1925 * 2.0) - 1.0), _1925))), dk_sel((((_1885 >> 2u) & 1u) != 0u), ((_1969 + trunc(_1969 * _1963)) * 0.000977517105638980865478515625), (dk_sel((((_1887 >> 2u) & 1u) != 0u), ((_1953 * 2.0) - 1.0), _1953))), _183) * exp2(float(_1890));
    }
    else
    {
        _1985 = _1883;
    }
    vec4 _2003;
    _2003.w = g_UboPixel.v[0u].x;
    vec3 _2004 = (g_UboPixel.v[26u].xyz - _1418.xyz).zxy;
    vec3 _2006 = (g_UboPixel.v[28u].xyz - _1418.xyz).zxy;
    vec3 _2008 = (g_UboPixel.v[27u].zyx - _1418.zyx).xzy;
    vec4 _2025;
    _2025.z = clamp(dot(_1526, -g_UboPixel.v[24u].zxy), 0.0, 1.0);
    vec4 _2027;
    _2027.x = dot(_1526, _2004);
    _2027.y = dot(_1526, _2008);
    _2027.z = dot(_1526, _2006);
    _2025.x = clamp(dot(_1526, -g_UboPixel.v[23u].zxy), 0.0, 1.0);
    vec3 _2050 = (_1872.xyz - _1523.www).xyz;
    vec3 _2058 = (_2025.xxx * g_UboPixel.v[19u].xyz).xzy;
    vec3 _2067 = clamp(_2027.zxy * _205.www, vec3(0.0), vec3(1.0));
    vec4 _2069 = vec4(float(!(_1396)), 1.0 - clamp(dot(_2004, _2004) * g_UboPixel.v[26u].w, 0.0, 1.0), 1.0 - clamp(g_UboPixel.v[28u].w * dot(_2006, _2006), 0.0, 1.0), 1.0 - clamp(g_UboPixel.v[27u].w * dot(_2008, _2008), 0.0, 1.0));
    vec3 _2072 = _2067.xzy * _2069.zwy;
    vec4 _2073 = vec4(_2072.x, _2072.y, 0.0, _2072.z);
    vec4 _2084 = vec4(g_UboPixel.v[33u].x * _1985.x, g_UboPixel.v[33u].x * _1985.y, 0.0, clamp(dot(_1526, -g_UboPixel.v[25u].zxy), 0.0, 1.0));
    _1552.z = clamp(_1735 + _1745.y, 0.0, 1.0);
    _1552.y = _1734 - _1427;
    vec3 _2101 = _1443.yyw * _1552.xyz;
    _2084.z = g_UboPixel.v[33u].x * _1985.z;
    vec3 _2111 = (_2084.www * g_UboPixel.v[21u].xyz) + ((((_1535.xxx * g_UboPixel.v[18u].xzy) - _2058).xyz * _1749.xxx) + _2058).xzy;
    vec4 _2112 = vec4(0.0, _2111.x, _2111.y, _2111.z);
    _2073.z = _2101.y + _1427;
    float _2128 = _2101.z;
    _2112.x = g_UboPixel.v[18u].x * _2128;
    vec3 _2137 = (_2025.zzz * g_UboPixel.v[20u].xzy) + _2112.ywz;
    vec4 _2138 = vec4(_2112.x, 0.0, 0.0, _2137.z);
    _2138.y = g_UboPixel.v[18u].y * _2128;
    _2138.z = g_UboPixel.v[18u].z * _2128;
    vec3 _2190 = ((clamp((_1566.www * DK_IN_in_var_COLOR0.xyz).xzy * (((_1717.xyz - _2050).xyz * _1717.www) + _2050).xzy, vec3(0.0), vec3(1.0)).xyz * ((_2073.www * g_UboPixel.v[29u].xzy) + ((_2073.yyy * g_UboPixel.v[30u].xyz) + ((_2073.xxx * g_UboPixel.v[31u].xzy) + (_2137.xzy + _191.xyz).xzy).xzy).xzy).xyz) + (((_2138.xzy * (_1757.yzx + vec3(1.5, 1.5, 0.5)).zzz).xzy * g_UboPixel.v[18u].www) + ((((_2101.xxx * g_UboPixel.v[34u].xyz).xzy * _2069.xxx).xyz * _1352.www) + ((_2084.xzy * _2073.zzz).xzy * _191.www).xzy).xzy).xzy).xzy;
    vec3 _2196 = ((DK_IN_in_var_COLOR1.xyz - _2190).xyz * DK_IN_in_var_COLOR1.www) + _2190;
    vec4 _2197 = vec4(_2196.x, _2196.y, _2196.z, _2003.w);
    float _2202 = uintBitsToFloat(g_UboShared.v[34u].z);
    if (!((g_banjoAlphaFunc != 0u) ? (dk_sel((DK_ALPHA_FUNC == 0u), false, (dk_sel((DK_ALPHA_FUNC == 1u), (g_UboPixel.v[0u].x < _2202), (dk_sel((DK_ALPHA_FUNC == 2u), (g_UboPixel.v[0u].x == _2202), (dk_sel((DK_ALPHA_FUNC == 3u), (g_UboPixel.v[0u].x <= _2202), (dk_sel((DK_ALPHA_FUNC == 4u), (g_UboPixel.v[0u].x > _2202), (dk_sel((DK_ALPHA_FUNC == 5u), (g_UboPixel.v[0u].x != _2202), (dk_sel((DK_ALPHA_FUNC == 6u), (g_UboPixel.v[0u].x >= _2202), true)))))))))))))) : dk_alpha_pass(g_UboShared.v[34u].w, g_UboPixel.v[0u].x, _2202)))
    {
        discard;
    }
    bool _2229;
    if (_152)
    {
        _2229 = g_UboPixel.v[0u].x <= 0.0;
    }
    else
    {
        _2229 = false;
    }
    bool _2236;
    if (_2229)
    {
        _2236 = !any(isnan(_2196.xyz));
    }
    else
    {
        _2236 = false;
    }
    bool _2245;
    if (!_2236)
    {
        bool _2244;
        if (_153)
        {
            _2244 = all(lessThanEqual(_2197, vec4(0.0)));
        }
        else
        {
            _2244 = false;
        }
        _2245 = _2244;
    }
    else
    {
        _2245 = true;
    }
    if (_2245)
    {
        discard;
    }
    uint _2248 = g_banjoTargetBias & 63u;
    bool _2249 = _2248 != 0u;
    float _2258;
    if (_2249)
    {
        _2258 = pow(2.0, float(int(_2248 << 26u) >> 26));
    }
    else
    {
        _2258 = 1.0;
    }
    vec4 _2265;
    if (dk_sel(_2249, _154, false))
    {
        vec3 _2263 = _2196.xyz * _2258;
        _2265 = vec4(_2263.x, _2263.y, _2263.z, _2003.w);
    }
    else
    {
        _2265 = _2197;
    }
    uint _2266 = g_banjoTargetGamma & 1u;
    vec4 _2287;
    if (_2266 != 0u)
    {
        vec3 _2272 = clamp(_2265.xyz, vec3(0.0), vec3(1.0)) * 1024.0;
        vec3 _2285 = mix(mix(mix(_2272, (_2272 + vec3(64.0)) * vec3(0.5), greaterThanEqual(_2272, vec3(64.0))), (_2272 + vec3(256.0)) * vec3(0.25), greaterThanEqual(_2272, vec3(128.0))), (_2272 + vec3(1024.0)) * vec3(0.125), greaterThanEqual(_2272, vec3(512.0))) * vec3(0.0039215688593685626983642578125);
        _2287 = vec4(_2285.x, _2285.y, _2285.z, _2265.w);
    }
    else
    {
        _2287 = _2265;
    }
    vec4 _2294;
    if (_2249)
    {
        vec4 _2293 = _2287;
        _2293.w = clamp(_2287.w * _2258, 0.0, 1.0);
        _2294 = _2293;
    }
    else
    {
        _2294 = _2287;
    }
    uint _2296 = g_banjoOutputTrim & 1u;
    uint _2298 = g_banjoOutputTrim & 2u;
    uint _2300 = g_banjoOutputTrim & 4u;
    uint _2302 = g_banjoOutputTrim & 8u;
    out_var_SV_Target0 = mix(_2294, vec4(dk_sel(_155, 60000.0, 0.0)), bvec4(_2296 != 0u, _2298 != 0u, _2300 != 0u, _2302 != 0u));
    if (g_banjoTxq == 2u && g_dkTxqBad)
    {
        out_var_SV_Target0 = vec4(1.0, 0.0, 1.0, 1.0);
    }
    if (((g_ult7e3 >> 0u) & 1u) != 0u) { out_var_SV_Target0 = dk_clamp7e3(out_var_SV_Target0); }
}

