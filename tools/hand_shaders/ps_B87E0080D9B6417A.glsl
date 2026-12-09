#version 460
// =====================================================================================================================
// ps_B87E0080D9B6417A, hand-written shadow footprint (prototype-nx, 2026-11-29). run34: in the heaviest list
// =====================================================================================================================
// banjo-dk ubo=0xe ssbo=0x0 tex=0 texb=0:4:388,1:16:400,2:0:384,3:0:384:2,4:20:404,5:8:392,6:12:396,7:0:65535 txq=0x80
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
vec4 _165;
float _166;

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
    vec4 _174 = DK_IN_in_var_TEXCOORD7;
    vec4 _175 = DK_IN_in_var_TEXCOORD8;
    vec4 _181 = vec4(1.0, 0.125, -3.0, g_UboPixel.v[254u].w);
    vec4 _185 = vec4(0.5, 0.0078125, -1.0, g_UboPixel.v[255u].w);
    vec2 _207 = floor((DK_IN_in_var_TEXCOORD6.xy * g_UboPixel.v[30u].xy).xy);
    vec4 _208 = vec4(0.0, 0.0, _207.x, _207.y);
    float _213 = uintBitsToFloat(g_UboShared.v[83u].w);
    float _214 = -_213;
    _174.w = clamp(inversesqrt(abs(dot(DK_IN_in_var_TEXCOORD4.zxy, DK_IN_in_var_TEXCOORD4.zxy))), _214, _213);
    _175.w = clamp(inversesqrt(abs(dot(DK_IN_in_var_TEXCOORD3.zxy, DK_IN_in_var_TEXCOORD3.zxy))), _214, _213);
    vec3 _237 = (_175.www * DK_IN_in_var_TEXCOORD3.xyz) - g_UboPixel.v[17u].xyz;
    vec3 _238 = _237.zxy;
    vec4 _246 = (DK_IN_in_var_TEXCOORD1.xxxx * g_UboPixel.v[11u].yzxw) + ((DK_IN_in_var_TEXCOORD1.yyyy * g_UboPixel.v[12u].yxzw) + ((DK_IN_in_var_TEXCOORD1.zzzz * g_UboPixel.v[13u].yxwz) + (DK_IN_in_var_TEXCOORD1.wwww * g_UboPixel.v[14u].yxwz)).xywz).xzyw;
    vec4 _260 = _175;
    _260.w = clamp(inversesqrt(abs(dot(_238, _238))), _214, _213);
    vec3 _271 = (_174.www * DK_IN_in_var_TEXCOORD4.xyz).zxy;
    _208.x = clamp(1.0 / DK_IN_in_var_TEXCOORD0.w, _214, _213);
    vec4 _284 = vec4(greaterThan(g_UboPixel.v[3u].zyxw, max(abs(g_UboPixel.v[1u].wzyx - _246.zzzz), abs(g_UboPixel.v[2u].wzyx - _246.xxxx) * g_UboPixel.v[10u].xxxx).yzwx));
    _208.y = clamp(log2(clamp(dot(_271, (_237.xyz * _260.www).zxy), 0.0, 1.0)), _214, _213);
    vec3 _299 = _208.xwz * _185.xyy;
    vec3 _320 = mix(mix(mix(mix(g_UboPixel.v[4u].yxz, g_UboPixel.v[5u].yxz, greaterThan(_284.zzz, vec3(0.0))).xyz, g_UboPixel.v[6u].yxz, greaterThan(_284.yyy, vec3(0.0))).xyz, g_UboPixel.v[7u].yxz, greaterThan(_284.xxx, vec3(0.0))).xyz, g_UboPixel.v[8u].yxz, greaterThan(_284.www, vec3(0.0)));
    float _329 = clamp(1.0 / _246.w, _214, _213);
    _260.w = _329;
    vec2 _333 = ((_246.xz + _320.xy).xy * _320.zz).xy * _260.ww;
    vec4 _348 = texture(dk_tex_b0, _299.zy);
    uint _350 = g_sasrtConvKnown1 ? (g_sasrtConv1 & 15u) : ((g_UboShared.v[24u].y >> 16u) & 15u);
    uint _352 = g_sasrtConvKnown1 ? ((g_sasrtConv1 >> 4u) & 7u) : ((g_UboShared.v[24u].y >> 13u) & 7u);
    int _355 = g_sasrtConvKnown1 ? (int(g_sasrtConv1 << 19u) >> 26) : (int(g_UboShared.v[0u].y << 6u) >> 26);
    bool _361;
    if ((_350 | _352) == 0u)
    {
        _361 = _355 != 0;
    }
    else
    {
        _361 = true;
    }
    _361 = _361 && ((g_sasrtPlainFetch >> 1u) & 1u) == 0u;
    vec4 _396;
    SPIRV_CROSS_BRANCH
    if (_361)
    {
        float _364 = _348.w;
        float _368 = clamp(_364, 0.0, 1.0);
        bool _369 = _368 >= 0.3764705955982208251953125;
        bool _370 = _368 >= 0.752941191196441650390625;
        bool _372 = _368 >= 0.2509804069995880126953125;
        float _374 = dk_sel(_369, (dk_sel(_370, 0.0078125, 0.00390625)), (dk_sel(_372, 0.001953125, 0.0009765625)));
        float _380 = ((_368 * 261120.0) * _374) + (dk_sel(_369, (dk_sel(_370, (-1024.0), (-256.0))), (dk_sel(_372, (-64.0), 0.0))));
        _396 = vec4(_166, _166, _166, dk_sel((((_350 >> 3u) & 1u) != 0u), ((_380 + trunc(_380 * _374)) * 0.000977517105638980865478515625), (dk_sel((((_352 >> 3u) & 1u) != 0u), ((_364 * 2.0) - 1.0), _364)))) * exp2(float(_355));
    }
    else
    {
        _396 = _348;
    }
    vec4 _398;
    _398.x = _396.w;
    vec4 _410 = texture(dk_tex_b1, DK_IN_in_var_TEXCOORD6.zw);
    uint _411 = g_UboShared.v[25u].x >> 16u;
    uint _412 = _411 & 15u;
    uint _413 = g_UboShared.v[25u].x >> 13u;
    uint _414 = _413 & 7u;
    int _417 = g_sasrtConvKnown4 ? (int(g_sasrtConv4 << 19u) >> 26) : (int(g_UboShared.v[1u].x << 6u) >> 26);
    bool _423;
    if ((_412 | _414) == 0u)
    {
        _423 = _417 != 0;
    }
    else
    {
        _423 = true;
    }
    _423 = _423 && ((g_sasrtPlainFetch >> 4u) & 1u) == 0u;
    vec4 _512;
    SPIRV_CROSS_BRANCH
    if (_423)
    {
        float _426 = _410.x;
        float _429 = clamp(_426, 0.0, 1.0);
        bool _430 = _429 >= 0.3764705955982208251953125;
        bool _431 = _429 >= 0.752941191196441650390625;
        bool _433 = _429 >= 0.2509804069995880126953125;
        float _435 = dk_sel(_430, (dk_sel(_431, 0.0078125, 0.00390625)), (dk_sel(_433, 0.001953125, 0.0009765625)));
        float _441 = ((_429 * 261120.0) * _435) + (dk_sel(_430, (dk_sel(_431, (-1024.0), (-256.0))), (dk_sel(_433, (-64.0), 0.0))));
        float _452 = _410.y;
        float _456 = clamp(_452, 0.0, 1.0);
        bool _457 = _456 >= 0.3764705955982208251953125;
        bool _458 = _456 >= 0.752941191196441650390625;
        bool _460 = _456 >= 0.2509804069995880126953125;
        float _462 = dk_sel(_457, (dk_sel(_458, 0.0078125, 0.00390625)), (dk_sel(_460, 0.001953125, 0.0009765625)));
        float _468 = ((_456 * 261120.0) * _462) + (dk_sel(_457, (dk_sel(_458, (-1024.0), (-256.0))), (dk_sel(_460, (-64.0), 0.0))));
        float _480 = _410.z;
        float _484 = clamp(_480, 0.0, 1.0);
        bool _485 = _484 >= 0.3764705955982208251953125;
        bool _486 = _484 >= 0.752941191196441650390625;
        bool _488 = _484 >= 0.2509804069995880126953125;
        float _490 = dk_sel(_485, (dk_sel(_486, 0.0078125, 0.00390625)), (dk_sel(_488, 0.001953125, 0.0009765625)));
        float _496 = ((_484 * 261120.0) * _490) + (dk_sel(_485, (dk_sel(_486, (-1024.0), (-256.0))), (dk_sel(_488, (-64.0), 0.0))));
        _512 = vec4(dk_sel(((_411 & 1u) != 0u), ((_441 + trunc(_441 * _435)) * 0.000977517105638980865478515625), (dk_sel(((_413 & 1u) != 0u), ((_426 * 2.0) - 1.0), _426))), dk_sel((((_412 >> 1u) & 1u) != 0u), ((_468 + trunc(_468 * _462)) * 0.000977517105638980865478515625), (dk_sel((((_414 >> 1u) & 1u) != 0u), ((_452 * 2.0) - 1.0), _452))), dk_sel((((_412 >> 2u) & 1u) != 0u), ((_496 + trunc(_496 * _490)) * 0.000977517105638980865478515625), (dk_sel((((_414 >> 2u) & 1u) != 0u), ((_480 * 2.0) - 1.0), _480))), _166) * exp2(float(_417));
    }
    else
    {
        _512 = _410;
    }
    vec4 _513 = vec4(vec4(0.0).x, _512.x, _512.y, _512.z);
    vec2 _518 = _333.yx;
    uint _519 = g_UboShared.v[0u].x & 67108863u;
    uint _528 = g_sasrtOneX ? 0u : ((g_UboShared.v[0u].x >> 26u) & 7u);
    vec2 _543 = vec2(dk_sel((_528 == 1u), 0.666666686534881591796875, (dk_sel((_528 == 2u), 1.5, (dk_sel((_528 == 3u), 2.0, (dk_sel((_528 == 4u), (float(g_UboShared.v[84u].w & 65535u) / 720.0), (dk_sel((_528 == 5u), 4.0, (dk_sel((_528 == 6u), (float(g_UboShared.v[84u].w >> 16u) / 720.0), (dk_sel((_528 == 7u), 1.33333337306976318359375, 1.0))))))))))))));
    // ---- hand-written (prototype-nx 2026-11-29, tools/hand_shadow_taps.py): the soft-shadow footprint, 12 taps at the texel
    // size worked out once, issued together, then converted under one uniform branch per group (same values as the translation).
    vec2 hs_ts = vec2(uvec2(roundEven(vec2(uvec2(((g_banjoTxq == 1u) ? ivec2(g_UboTexSize.v[7u].xy) : ((g_banjoTxq == 2u) ? dk_txq_check(ivec2(g_UboTexSize.v[7u].xy), textureSize(dk_tex_b7, 0)) : textureSize(dk_tex_b7, 0))))) / _543)));
    vec4 _551 = texture(dk_tex_b2, _518 + (vec2(-1.5, -0.5) / hs_ts));
    vec4 _611 = texture(dk_tex_b2, _518 + (vec2(-1.5, 0.5) / hs_ts));
    vec4 _662 = texture(dk_tex_b2, _518 + (vec2(1.5, 0.5) / hs_ts));
    vec4 _713 = texture(dk_tex_b2, _518 + (vec2(1.5, -0.5) / hs_ts));
    vec4 _767 = texture(dk_tex_b3, _518 + (vec2(-0.5, 0.5) / hs_ts));
    vec4 _824 = texture(dk_tex_b3, _518 + (vec2(0.5) / hs_ts));
    vec4 _875 = texture(dk_tex_b2, _518 + (vec2(-0.5, 1.5) / hs_ts));
    vec4 _926 = texture(dk_tex_b2, _518 + (vec2(0.5, 1.5) / hs_ts));
    vec4 _978 = texture(dk_tex_b3, _518 + (vec2(-0.5) / hs_ts));
    vec4 _1029 = texture(dk_tex_b3, _518 + (vec2(0.5, -0.5) / hs_ts));
    vec4 _1080 = texture(dk_tex_b2, _518 + (vec2(-0.5, -1.5) / hs_ts));
    vec4 _1131 = texture(dk_tex_b2, _518 + (vec2(0.5, -1.5) / hs_ts));
    uint _552 = g_UboShared.v[24u].x >> 16u;
    uint _554 = g_UboShared.v[24u].x >> 13u;
    int _558 = g_sasrtConvKnown0 ? (int(g_sasrtConv0 << 19u) >> 26) : (int(g_UboShared.v[0u].x << 6u) >> 26);
    bool _560 = ((_552 & 15u) | (_554 & 7u)) == 0u;
    uint _768 = g_UboShared.v[24u].x >> 16u;
    uint _770 = g_UboShared.v[24u].x >> 13u;
    bool _773 = ((_768 & 15u) | (_770 & 7u)) == 0u;
    vec4 _597 = _551;
    vec4 _648 = _611;
    vec4 _699 = _662;
    vec4 _750 = _713;
    vec4 _810 = _767;
    vec4 _861 = _824;
    vec4 _912 = _875;
    vec4 _963 = _926;
    vec4 _1015 = _978;
    vec4 _1066 = _1029;
    vec4 _1117 = _1080;
    vec4 _1168 = _1131;
    SPIRV_CROSS_BRANCH
    if (((_560) ? (_558 != 0) : true) && ((g_sasrtPlainFetch >> 0u) & 1u) == 0u)
    {
        _597.x = hs_conv1(_551.x, ((_552 & 1u) != 0u), ((_554 & 1u) != 0u)) * exp2(float(_558));
        _648.x = hs_conv1(_611.x, ((_552 & 1u) != 0u), ((_554 & 1u) != 0u)) * exp2(float(_558));
        _699.x = hs_conv1(_662.x, ((_552 & 1u) != 0u), ((_554 & 1u) != 0u)) * exp2(float(_558));
        _750.x = hs_conv1(_713.x, ((_552 & 1u) != 0u), ((_554 & 1u) != 0u)) * exp2(float(_558));
        _912.x = hs_conv1(_875.x, ((_552 & 1u) != 0u), ((_554 & 1u) != 0u)) * exp2(float(_558));
        _963.x = hs_conv1(_926.x, ((_552 & 1u) != 0u), ((_554 & 1u) != 0u)) * exp2(float(_558));
        _1117.x = hs_conv1(_1080.x, ((_552 & 1u) != 0u), ((_554 & 1u) != 0u)) * exp2(float(_558));
        _1168.x = hs_conv1(_1131.x, ((_552 & 1u) != 0u), ((_554 & 1u) != 0u)) * exp2(float(_558));
    }
    SPIRV_CROSS_BRANCH
    if (((_773) ? (_558 != 0) : true) && (!g_vivaRound || ((g_sasrtPlainFetch >> 0u) & 1u) == 0u))
    {
        _810.x = hs_conv1(_767.x, ((_768 & 1u) != 0u), ((_770 & 1u) != 0u)) * exp2(float(_558));
        _861.x = hs_conv1(_824.x, ((_768 & 1u) != 0u), ((_770 & 1u) != 0u)) * exp2(float(_558));
        _1015.x = hs_conv1(_978.x, ((_768 & 1u) != 0u), ((_770 & 1u) != 0u)) * exp2(float(_558));
        _1066.x = hs_conv1(_1029.x, ((_768 & 1u) != 0u), ((_770 & 1u) != 0u)) * exp2(float(_558));
    }
    uint _753 = g_UboShared.v[24u].x + 2u;
    vec4 _1181 = textureLod(dk_tex_b4, DK_IN_in_var_TEXCOORD6.xy, g_UboPixel.v[26u].x);
    uint _1183 = g_sasrtConvKnown5 ? (g_sasrtConv5 & 15u) : ((g_UboShared.v[25u].y >> 16u) & 15u);
    uint _1185 = g_sasrtConvKnown5 ? ((g_sasrtConv5 >> 4u) & 7u) : ((g_UboShared.v[25u].y >> 13u) & 7u);
    int _1188 = g_sasrtConvKnown5 ? (int(g_sasrtConv5 << 19u) >> 26) : (int(g_UboShared.v[1u].y << 6u) >> 26);
    bool _1194;
    if ((_1183 | _1185) == 0u)
    {
        _1194 = _1188 != 0;
    }
    else
    {
        _1194 = true;
    }
    _1194 = _1194 && ((g_sasrtPlainFetch >> 5u) & 1u) == 0u;
    vec4 _1257;
    SPIRV_CROSS_BRANCH
    if (_1194)
    {
        float _1197 = _1181.z;
        float _1201 = clamp(_1197, 0.0, 1.0);
        bool _1202 = _1201 >= 0.3764705955982208251953125;
        bool _1203 = _1201 >= 0.752941191196441650390625;
        bool _1205 = _1201 >= 0.2509804069995880126953125;
        float _1207 = dk_sel(_1202, (dk_sel(_1203, 0.0078125, 0.00390625)), (dk_sel(_1205, 0.001953125, 0.0009765625)));
        float _1213 = ((_1201 * 261120.0) * _1207) + (dk_sel(_1202, (dk_sel(_1203, (-1024.0), (-256.0))), (dk_sel(_1205, (-64.0), 0.0))));
        float _1225 = _1181.w;
        float _1229 = clamp(_1225, 0.0, 1.0);
        bool _1230 = _1229 >= 0.3764705955982208251953125;
        bool _1231 = _1229 >= 0.752941191196441650390625;
        bool _1233 = _1229 >= 0.2509804069995880126953125;
        float _1235 = dk_sel(_1230, (dk_sel(_1231, 0.0078125, 0.00390625)), (dk_sel(_1233, 0.001953125, 0.0009765625)));
        float _1241 = ((_1229 * 261120.0) * _1235) + (dk_sel(_1230, (dk_sel(_1231, (-1024.0), (-256.0))), (dk_sel(_1233, (-64.0), 0.0))));
        _1257 = vec4(_166, _166, dk_sel((((_1183 >> 2u) & 1u) != 0u), ((_1213 + trunc(_1213 * _1207)) * 0.000977517105638980865478515625), (dk_sel((((_1185 >> 2u) & 1u) != 0u), ((_1197 * 2.0) - 1.0), _1197))), dk_sel((((_1183 >> 3u) & 1u) != 0u), ((_1241 + trunc(_1241 * _1235)) * 0.000977517105638980865478515625), (dk_sel((((_1185 >> 3u) & 1u) != 0u), ((_1225 * 2.0) - 1.0), _1225)))) * exp2(float(_1188));
    }
    else
    {
        _1257 = _1181;
    }
    vec4 _1262;
    _1262.z = clamp((DK_IN_in_var_TEXCOORD3.w * g_UboPixel.v[254u].w) + (-3.0), 0.0, 1.0);
    vec3 _1277 = (g_UboPixel.v[20u].xyz - DK_IN_in_var_TEXCOORD1.xyz).zxy;
    vec3 _1281 = (g_UboPixel.v[19u].zyx - DK_IN_in_var_TEXCOORD1.zyx).xzy;
    vec3 _1285 = (g_UboPixel.v[18u].xyz - DK_IN_in_var_TEXCOORD1.xyz).zxy;
    vec4 _1300 = vec4(dot(_271, _1281), dot(_271, _1285), dot(_271, _1277), 0.5 * DK_IN_in_var_TEXCOORD0.y);
    vec4 _1304 = vec4(clamp(g_UboPixel.v[19u].w * dot(_1281, _1281), 0.0, 1.0), clamp(g_UboPixel.v[18u].w * dot(_1285, _1285), 0.0, 1.0), g_UboPixel.v[27u].x * (1.0 - _1257.w), clamp(g_UboPixel.v[20u].w * dot(_1277, _1277), 0.0, 1.0));
    vec4 _1307 = _181.xxxx - _1304.wzxy;
    vec3 _1313 = clamp(_1300.zxy * vec3(0.25), vec3(0.0), vec3(1.0)).zxy * _1307.wxz;
    vec3 _1318 = _1313.xxx * g_UboPixel.v[21u].xyz;
    vec3 _1327 = (_1313.zzz * g_UboPixel.v[22u].xzy) + _1318.xzy;
    vec4 _1328 = vec4(_1327.x, _1327.y, _1327.z, 0.0);
    _398.z = _299.x * DK_IN_in_var_TEXCOORD0.x;
    vec4 _1334;
    _1334.x = _329 * _246.y;
    vec4 _1337 = vec4(greaterThanEqual(_1334.xxxx, vec4(_1015.x, _1066.x, _1117.x, _1168.x)));
    vec4 _1339 = vec4(greaterThanEqual(_1334.xxxx, vec4(_810.x, _861.x, _912.x, _963.x)));
    vec4 _1342 = vec4(greaterThanEqual(_1334.xxxx, vec4(_597.x, _648.x, _699.x, _750.x).xzwy));
    vec2 _1348 = (_333.xy * g_UboPixel.v[9u].yx) + vec2(-0.5);
    vec4 _1349 = vec4(0.0, _1257.w, _1257.z, 0.0);
    vec2 _1351 = fract(_1348.xy);
    vec2 _1353 = _181.xx;
    vec2 _1354 = _1353 - _1351.xy;
    vec4 _1355 = vec4(_1354.x, _1354.y, _1351.x, _1351.y);
    vec4 _1358 = _1355.xxyz * _1355.ywzw;
    vec4 _1361 = _1358.zwzw * _1339.xyyx;
    float _1365 = dot(_1358.zx, _1342.wx);
    vec4 _1366;
    _1366.x = _1365;
    vec4 _1367 = _1358.wzxy;
    float _1371 = _1342.y * _1358.w;
    vec4 _1377 = _1358.xyyx * _1337.xyxy;
    float _1379 = _1342.z * _1358.y;
    _1366.w = _1379;
    vec2 _1383 = _1377.zw + _1366.xw;
    vec4 _1384 = vec4(0.0, _1383.x, _1383.y, vec4(_1318.x, _1318.y, _1318.z, _1300.w).w);
    _1384.x = _1377.x + _1377.y;
    vec3 _1391 = _1384.xyz + _1361.xwz;
    vec4 _1392 = vec4(_1391.x, _1391.y, _1391.z, _1384.w);
    float _1395 = _1391.x + _1361.y;
    vec4 _1396 = vec4(_1365, _1371, _1395, _1379);
    vec3 _1398 = _174.www * (-g_UboPixel.v[17u].xyz);
    vec4 _1399 = vec4(0.0, 0.0, _1262.z, 0.0);
    _1328.w = (dot(_1367, _1339.wzxy) + dot(_1367, _1337.yxzw)) + _1391.y;
    float _1408 = float(clamp(dot(_1398.zxy, DK_IN_in_var_TEXCOORD4.zxy), 0.0, 1.0) > g_UboPixel.v[255u].w);
    _1399.x = _1408;
    vec3 _1415 = _1313.yyy * g_UboPixel.v[23u].xyz;
    vec4 _1416 = vec4(_1415.x, _1415.y, _1415.z, 0.0);
    _1416.w = _1371 + _1391.z;
    vec4 _1420 = _1328.xzyw + _1416;
    _1349.w = _1420.w * 0.125;
    _1349.x = 0.5 * _1395;
    vec2 _1428 = _1349.xz + _1349.wz;
    vec4 _1429 = vec4(0.0, _1428.y, _1396.z, 0.0);
    float _1432 = _1307.y;
    _1429.w = (_1428.x - _1395) * g_UboPixel.v[15u].x;
    _1429.x = clamp(1.0 / (_1432 * _1432), _214, _213);
    vec2 _1444 = _1429.zx + _1429.wx;
    vec4 _1445 = vec4(_1444.x, _1444.y, 0.0, _1392.w);
    _1445.z = _1428.y - 1.0;
    vec2 _1450 = _1353 - _1445.xz;
    vec2 _1453 = _1445.yw * _208.yx;
    _513.x = _1450.y * 0.5;
    float _1458 = exp2(_1453.x);
    vec2 _1460 = _1353 - _513.xy;
    vec4 _1461 = vec4(_208.x, _1460.x, _1460.y, _208.w);
    float _1463 = clamp(_1458 + _1458, 0.0, 1.0);
    _1399.w = clamp((_1460.y * _1257.w) * g_UboPixel.v[28u].x, 0.0, 1.0);
    _1399.y = _1408 * _1463;
    vec3 _1476 = _1399.wwz * _1399.yxz;
    vec4 _1477 = vec4(_1328.x, _1476.x, _1476.y, _1476.z);
    float _1482 = (_1476.z * _1450.x) + _1444.x;
    vec4 _1483;
    _1483.w = _1482;
    _398.y = _1482 * 0.5;
    vec3 _1489 = _398.zxy + _185.xzx;
    vec4 _1490 = vec4(_1489.x, 0.0, _1489.y, _1489.z);
    _1490.y = 0.5 - _1453.y;
    vec4 _1504 = texture(dk_tex_b5, _1490.xy);
    uint _1505 = g_UboShared.v[24u].z >> 16u;
    uint _1506 = _1505 & 15u;
    uint _1507 = g_UboShared.v[24u].z >> 13u;
    uint _1508 = _1507 & 7u;
    int _1511 = g_sasrtConvKnown2 ? (int(g_sasrtConv2 << 19u) >> 26) : (int(g_UboShared.v[0u].z << 6u) >> 26);
    bool _1517;
    if ((_1506 | _1508) == 0u)
    {
        _1517 = _1511 != 0;
    }
    else
    {
        _1517 = true;
    }
    _1517 = _1517 && ((g_sasrtPlainFetch >> 2u) & 1u) == 0u;
    vec4 _1634;
    SPIRV_CROSS_BRANCH
    if (_1517)
    {
        float _1520 = _1504.x;
        float _1523 = clamp(_1520, 0.0, 1.0);
        bool _1524 = _1523 >= 0.3764705955982208251953125;
        bool _1525 = _1523 >= 0.752941191196441650390625;
        bool _1527 = _1523 >= 0.2509804069995880126953125;
        float _1529 = dk_sel(_1524, (dk_sel(_1525, 0.0078125, 0.00390625)), (dk_sel(_1527, 0.001953125, 0.0009765625)));
        float _1535 = ((_1523 * 261120.0) * _1529) + (dk_sel(_1524, (dk_sel(_1525, (-1024.0), (-256.0))), (dk_sel(_1527, (-64.0), 0.0))));
        float _1546 = _1504.y;
        float _1550 = clamp(_1546, 0.0, 1.0);
        bool _1551 = _1550 >= 0.3764705955982208251953125;
        bool _1552 = _1550 >= 0.752941191196441650390625;
        bool _1554 = _1550 >= 0.2509804069995880126953125;
        float _1556 = dk_sel(_1551, (dk_sel(_1552, 0.0078125, 0.00390625)), (dk_sel(_1554, 0.001953125, 0.0009765625)));
        float _1562 = ((_1550 * 261120.0) * _1556) + (dk_sel(_1551, (dk_sel(_1552, (-1024.0), (-256.0))), (dk_sel(_1554, (-64.0), 0.0))));
        float _1574 = _1504.z;
        float _1578 = clamp(_1574, 0.0, 1.0);
        bool _1579 = _1578 >= 0.3764705955982208251953125;
        bool _1580 = _1578 >= 0.752941191196441650390625;
        bool _1582 = _1578 >= 0.2509804069995880126953125;
        float _1584 = dk_sel(_1579, (dk_sel(_1580, 0.0078125, 0.00390625)), (dk_sel(_1582, 0.001953125, 0.0009765625)));
        float _1590 = ((_1578 * 261120.0) * _1584) + (dk_sel(_1579, (dk_sel(_1580, (-1024.0), (-256.0))), (dk_sel(_1582, (-64.0), 0.0))));
        float _1602 = _1504.w;
        float _1606 = clamp(_1602, 0.0, 1.0);
        bool _1607 = _1606 >= 0.3764705955982208251953125;
        bool _1608 = _1606 >= 0.752941191196441650390625;
        bool _1610 = _1606 >= 0.2509804069995880126953125;
        float _1612 = dk_sel(_1607, (dk_sel(_1608, 0.0078125, 0.00390625)), (dk_sel(_1610, 0.001953125, 0.0009765625)));
        float _1618 = ((_1606 * 261120.0) * _1612) + (dk_sel(_1607, (dk_sel(_1608, (-1024.0), (-256.0))), (dk_sel(_1610, (-64.0), 0.0))));
        vec4 _1633 = vec4(dk_sel(((_1505 & 1u) != 0u), ((_1535 + trunc(_1535 * _1529)) * 0.000977517105638980865478515625), (dk_sel(((_1507 & 1u) != 0u), ((_1520 * 2.0) - 1.0), _1520))), dk_sel((((_1506 >> 1u) & 1u) != 0u), ((_1562 + trunc(_1562 * _1556)) * 0.000977517105638980865478515625), (dk_sel((((_1508 >> 1u) & 1u) != 0u), ((_1546 * 2.0) - 1.0), _1546))), dk_sel((((_1506 >> 2u) & 1u) != 0u), ((_1590 + trunc(_1590 * _1584)) * 0.000977517105638980865478515625), (dk_sel((((_1508 >> 2u) & 1u) != 0u), ((_1574 * 2.0) - 1.0), _1574))), dk_sel((((_1506 >> 3u) & 1u) != 0u), ((_1618 + trunc(_1618 * _1612)) * 0.000977517105638980865478515625), (dk_sel((((_1508 >> 3u) & 1u) != 0u), ((_1602 * 2.0) - 1.0), _1602)))) * exp2(float(_1511));
        _1634 = _1633;
    }
    else
    {
        _1634 = _1504;
    }
    vec4 _1645 = texture(dk_tex_b6, DK_IN_in_var_TEXCOORD6.xy);
    uint _1646 = g_UboShared.v[24u].w >> 16u;
    uint _1647 = _1646 & 15u;
    uint _1648 = g_UboShared.v[24u].w >> 13u;
    uint _1649 = _1648 & 7u;
    int _1652 = g_sasrtConvKnown3 ? (int(g_sasrtConv3 << 19u) >> 26) : (int(g_UboShared.v[0u].w << 6u) >> 26);
    bool _1658;
    if ((_1647 | _1649) == 0u)
    {
        _1658 = _1652 != 0;
    }
    else
    {
        _1658 = true;
    }
    _1658 = _1658 && ((g_sasrtPlainFetch >> 3u) & 1u) == 0u;
    vec4 _1747;
    SPIRV_CROSS_BRANCH
    if (_1658)
    {
        float _1661 = _1645.x;
        float _1664 = clamp(_1661, 0.0, 1.0);
        bool _1665 = _1664 >= 0.3764705955982208251953125;
        bool _1666 = _1664 >= 0.752941191196441650390625;
        bool _1668 = _1664 >= 0.2509804069995880126953125;
        float _1670 = dk_sel(_1665, (dk_sel(_1666, 0.0078125, 0.00390625)), (dk_sel(_1668, 0.001953125, 0.0009765625)));
        float _1676 = ((_1664 * 261120.0) * _1670) + (dk_sel(_1665, (dk_sel(_1666, (-1024.0), (-256.0))), (dk_sel(_1668, (-64.0), 0.0))));
        float _1687 = _1645.y;
        float _1691 = clamp(_1687, 0.0, 1.0);
        bool _1692 = _1691 >= 0.3764705955982208251953125;
        bool _1693 = _1691 >= 0.752941191196441650390625;
        bool _1695 = _1691 >= 0.2509804069995880126953125;
        float _1697 = dk_sel(_1692, (dk_sel(_1693, 0.0078125, 0.00390625)), (dk_sel(_1695, 0.001953125, 0.0009765625)));
        float _1703 = ((_1691 * 261120.0) * _1697) + (dk_sel(_1692, (dk_sel(_1693, (-1024.0), (-256.0))), (dk_sel(_1695, (-64.0), 0.0))));
        float _1715 = _1645.z;
        float _1719 = clamp(_1715, 0.0, 1.0);
        bool _1720 = _1719 >= 0.3764705955982208251953125;
        bool _1721 = _1719 >= 0.752941191196441650390625;
        bool _1723 = _1719 >= 0.2509804069995880126953125;
        float _1725 = dk_sel(_1720, (dk_sel(_1721, 0.0078125, 0.00390625)), (dk_sel(_1723, 0.001953125, 0.0009765625)));
        float _1731 = ((_1719 * 261120.0) * _1725) + (dk_sel(_1720, (dk_sel(_1721, (-1024.0), (-256.0))), (dk_sel(_1723, (-64.0), 0.0))));
        _1747 = vec4(dk_sel(((_1646 & 1u) != 0u), ((_1676 + trunc(_1676 * _1670)) * 0.000977517105638980865478515625), (dk_sel(((_1648 & 1u) != 0u), ((_1661 * 2.0) - 1.0), _1661))), dk_sel((((_1647 >> 1u) & 1u) != 0u), ((_1703 + trunc(_1703 * _1697)) * 0.000977517105638980865478515625), (dk_sel((((_1649 >> 1u) & 1u) != 0u), ((_1687 * 2.0) - 1.0), _1687))), dk_sel((((_1647 >> 2u) & 1u) != 0u), ((_1731 + trunc(_1731 * _1725)) * 0.000977517105638980865478515625), (dk_sel((((_1649 >> 2u) & 1u) != 0u), ((_1715 * 2.0) - 1.0), _1715))), _166) * exp2(float(_1652));
    }
    else
    {
        _1747 = _1645;
    }
    vec4 _1751;
    _1751.w = g_UboPixel.v[0u].x;
    vec3 _1757 = ((-_513.yzw) * DK_IN_in_var_TEXCOORD5.www) + _1747.xyz;
    vec4 _1758 = vec4(0.0, _1757.x, _1757.y, _1757.z);
    vec3 _1766 = ((_513.yzw * g_UboPixel.v[31u].xyz).xzy * DK_IN_in_var_TEXCOORD5.www) + _1757.xzy;
    vec4 _1767 = vec4(0.0, _1766.x, _1766.y, _1766.z);
    vec3 _1768 = _1460.xxx;
    vec3 _1771 = (_1768 * _260.xyz).xzy;
    _1477.x = _1476.y * _1463;
    vec3 _1788 = _1477.xyy * g_UboPixel.v[16u].xyz;
    _1767.x = 0.5 * g_UboPixel.v[29u].x;
    _1461.x = _1489.y + _396.w;
    vec4 _1809 = _1767.xywz * _1461.xzzz;
    float _1810 = _1489.z;
    _1758.x = _1810 * _1788.x;
    vec3 _1834 = ((((((_1809.ywz * g_UboPixel.v[25u].xxx) - _1767.yzw).xzy * g_UboPixel.v[24u].xxx) + _1767.ywz).xzy - _1758.ywz).xyz * DK_IN_in_var_TEXCOORD4.www) + _1758.ywz;
    vec4 _1835 = vec4(_1758.x, 0.0, 0.0, _1834.z);
    vec3 _1839 = clamp(_1834.xzy + _1809.xxx, vec3(0.0), vec3(1.0));
    _1835.y = _1810 * _1788.y;
    _1835.z = _1810 * _1788.z;
    vec3 _1861 = (_1835.xzy * g_UboPixel.v[16u].www) + (((_1768 * DK_IN_in_var_TEXCOORD5.xyz) + ((_1768 * _1420.xzy) + ((_1768 * DK_IN_in_var_COLOR0.xyz) + (((_174.xzy - _1771).xyz * _1483.www) + _1771).xzy).xzy).xzy).xzy * clamp(((_1634.xyz - _1839.xyz).xzy * _1634.www) + _1839.xzy, vec3(0.0), vec3(1.0)).xyz).xyz;
    vec3 _1869 = ((DK_IN_in_var_COLOR1.xzy - _1861.xyz).xzy * DK_IN_in_var_COLOR1.www) + _1861.xzy;
    vec4 _1870 = vec4(_1869.x, _1869.y, _1869.z, _1751.w);
    float _1875 = uintBitsToFloat(g_UboShared.v[34u].z);
    if (!((g_banjoAlphaFunc != 0u) ? (dk_sel((DK_ALPHA_FUNC == 0u), false, (dk_sel((DK_ALPHA_FUNC == 1u), (g_UboPixel.v[0u].x < _1875), (dk_sel((DK_ALPHA_FUNC == 2u), (g_UboPixel.v[0u].x == _1875), (dk_sel((DK_ALPHA_FUNC == 3u), (g_UboPixel.v[0u].x <= _1875), (dk_sel((DK_ALPHA_FUNC == 4u), (g_UboPixel.v[0u].x > _1875), (dk_sel((DK_ALPHA_FUNC == 5u), (g_UboPixel.v[0u].x != _1875), (dk_sel((DK_ALPHA_FUNC == 6u), (g_UboPixel.v[0u].x >= _1875), true)))))))))))))) : dk_alpha_pass(g_UboShared.v[34u].w, g_UboPixel.v[0u].x, _1875)))
    {
        discard;
    }
    bool _1902;
    if (_139)
    {
        _1902 = g_UboPixel.v[0u].x <= 0.0;
    }
    else
    {
        _1902 = false;
    }
    bool _1909;
    if (_1902)
    {
        _1909 = !any(isnan(_1869.xyz));
    }
    else
    {
        _1909 = false;
    }
    bool _1918;
    if (!_1909)
    {
        bool _1917;
        if (_140)
        {
            _1917 = all(lessThanEqual(_1870, vec4(0.0)));
        }
        else
        {
            _1917 = false;
        }
        _1918 = _1917;
    }
    else
    {
        _1918 = true;
    }
    if (_1918)
    {
        discard;
    }
    uint _1921 = g_banjoTargetBias & 63u;
    bool _1922 = _1921 != 0u;
    float _1931;
    if (_1922)
    {
        _1931 = pow(2.0, float(int(_1921 << 26u) >> 26));
    }
    else
    {
        _1931 = 1.0;
    }
    vec4 _1938;
    if (dk_sel(_1922, _141, false))
    {
        vec3 _1936 = _1869.xyz * _1931;
        _1938 = vec4(_1936.x, _1936.y, _1936.z, _1751.w);
    }
    else
    {
        _1938 = _1870;
    }
    uint _1939 = g_banjoTargetGamma & 1u;
    vec4 _1960;
    if (_1939 != 0u)
    {
        vec3 _1945 = clamp(_1938.xyz, vec3(0.0), vec3(1.0)) * 1024.0;
        vec3 _1958 = mix(mix(mix(_1945, (_1945 + vec3(64.0)) * vec3(0.5), greaterThanEqual(_1945, vec3(64.0))), (_1945 + vec3(256.0)) * vec3(0.25), greaterThanEqual(_1945, vec3(128.0))), (_1945 + vec3(1024.0)) * vec3(0.125), greaterThanEqual(_1945, vec3(512.0))) * vec3(0.0039215688593685626983642578125);
        _1960 = vec4(_1958.x, _1958.y, _1958.z, _1938.w);
    }
    else
    {
        _1960 = _1938;
    }
    vec4 _1967;
    if (_1922)
    {
        vec4 _1966 = _1960;
        _1966.w = clamp(_1960.w * _1931, 0.0, 1.0);
        _1967 = _1966;
    }
    else
    {
        _1967 = _1960;
    }
    uint _1969 = g_banjoOutputTrim & 1u;
    uint _1971 = g_banjoOutputTrim & 2u;
    uint _1973 = g_banjoOutputTrim & 4u;
    uint _1975 = g_banjoOutputTrim & 8u;
    out_var_SV_Target0 = mix(_1967, vec4(dk_sel(_142, 60000.0, 0.0)), bvec4(_1969 != 0u, _1971 != 0u, _1973 != 0u, _1975 != 0u));
    if (g_banjoTxq == 2u && g_dkTxqBad)
    {
        out_var_SV_Target0 = vec4(1.0, 0.0, 1.0, 1.0);
    }
    if (((g_ult7e3 >> 0u) & 1u) != 0u) { out_var_SV_Target0 = dk_clamp7e3(out_var_SV_Target0); }
}

