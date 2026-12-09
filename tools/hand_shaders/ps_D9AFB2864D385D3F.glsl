#version 460
// =====================================================================================================================
// ps_D9AFB2864D385D3F, hand-written shadow footprint (prototype-nx, 2026-11-29). run34 GPU list
// =====================================================================================================================
// banjo-dk ubo=0xe ssbo=0x0 tex=0 texb=0:0:384,1:0:384:2,2:4:388,3:12:396,4:16:400,5:20:404,6:8:392,7:0:65535 txq=0x80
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
const bool _138 = (g_banjoBlendSkip == 1u);
const bool _139 = (g_banjoBlendSkip == 2u);
const bool _140 = (g_banjoTargetBiasRgb != 0u);
const bool _141 = (g_banjoTrimPoison != 0u);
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
    vec4 _174 = DK_IN_in_var_TEXCOORD4;
    vec4 _183 = vec4(2.0, g_UboPixel.v[252u].yz, 0.25);
    float _195 = 0.5 * DK_IN_in_var_TEXCOORD0.y;
    vec4 _216 = (DK_IN_in_var_TEXCOORD1.xxxx * g_UboPixel.v[11u].yxwz) + ((DK_IN_in_var_TEXCOORD1.yyyy * g_UboPixel.v[12u].yxzw) + ((DK_IN_in_var_TEXCOORD1.zzzz * g_UboPixel.v[13u].yxwz) + (DK_IN_in_var_TEXCOORD1.wwww * g_UboPixel.v[14u].yxzw).xywz).xywz).xywz;
    vec4 _239 = vec4(greaterThan(g_UboPixel.v[3u].zyxw, max(abs(g_UboPixel.v[1u].wzyx - _216.yyyy), abs(g_UboPixel.v[2u].wzyx - _216.xxxx) * g_UboPixel.v[10u].xxxx).yzwx));
    vec3 _269 = mix(mix(mix(mix(g_UboPixel.v[4u].yxz, g_UboPixel.v[5u].yxz, greaterThan(_239.zzz, vec3(0.0))).xyz, g_UboPixel.v[6u].yxz, greaterThan(_239.yyy, vec3(0.0))).xyz, g_UboPixel.v[7u].yxz, greaterThan(_239.xxx, vec3(0.0))).xyz, g_UboPixel.v[8u].yxz, greaterThan(_239.www, vec3(0.0)));
    float _280 = uintBitsToFloat(g_UboShared.v[83u].w);
    float _281 = -_280;
    float _282 = clamp(1.0 / _216.z, _281, _280);
    _174.w = _282;
    vec2 _286 = ((_216.xy + _269.xy).xy * _269.zz).xy * _174.ww;
    vec2 _291 = _286.yx;
    uint _292 = g_UboShared.v[0u].x & 67108863u;
    uint _301 = g_sasrtOneX ? 0u : ((g_UboShared.v[0u].x >> 26u) & 7u);
    vec2 _316 = vec2(dk_sel((_301 == 1u), 0.666666686534881591796875, (dk_sel((_301 == 2u), 1.5, (dk_sel((_301 == 3u), 2.0, (dk_sel((_301 == 4u), (float(g_UboShared.v[84u].w & 65535u) / 720.0), (dk_sel((_301 == 5u), 4.0, (dk_sel((_301 == 6u), (float(g_UboShared.v[84u].w >> 16u) / 720.0), (dk_sel((_301 == 7u), 1.33333337306976318359375, 1.0))))))))))))));
    // ---- hand-written (prototype-nx 2026-11-29, tools/hand_shadow_taps.py): the soft-shadow footprint, 12 taps at the texel
    // size worked out once, issued together, then converted under one uniform branch per group (same values as the translation).
    vec2 hs_ts = vec2(uvec2(roundEven(vec2(uvec2(((g_banjoTxq == 1u) ? ivec2(g_UboTexSize.v[7u].xy) : ((g_banjoTxq == 2u) ? dk_txq_check(ivec2(g_UboTexSize.v[7u].xy), textureSize(dk_tex_b7, 0)) : textureSize(dk_tex_b7, 0))))) / _316)));
    vec4 _324 = texture(dk_tex_b0, _291 + (vec2(-1.5, -0.5) / hs_ts));
    vec4 _384 = texture(dk_tex_b0, _291 + (vec2(-1.5, 0.5) / hs_ts));
    vec4 _435 = texture(dk_tex_b0, _291 + (vec2(1.5, 0.5) / hs_ts));
    vec4 _486 = texture(dk_tex_b0, _291 + (vec2(1.5, -0.5) / hs_ts));
    vec4 _540 = texture(dk_tex_b1, _291 + (vec2(-0.5, 0.5) / hs_ts));
    vec4 _597 = texture(dk_tex_b1, _291 + (vec2(0.5) / hs_ts));
    vec4 _648 = texture(dk_tex_b0, _291 + (vec2(-0.5, 1.5) / hs_ts));
    vec4 _699 = texture(dk_tex_b0, _291 + (vec2(0.5, 1.5) / hs_ts));
    vec4 _751 = texture(dk_tex_b1, _291 + (vec2(-0.5) / hs_ts));
    vec4 _802 = texture(dk_tex_b1, _291 + (vec2(0.5, -0.5) / hs_ts));
    vec4 _853 = texture(dk_tex_b0, _291 + (vec2(-0.5, -1.5) / hs_ts));
    vec4 _904 = texture(dk_tex_b0, _291 + (vec2(0.5, -1.5) / hs_ts));
    uint _325 = g_UboShared.v[24u].x >> 16u;
    uint _327 = g_UboShared.v[24u].x >> 13u;
    int _331 = g_sasrtConvKnown0 ? (int(g_sasrtConv0 << 19u) >> 26) : (int(g_UboShared.v[0u].x << 6u) >> 26);
    bool _333 = ((_325 & 15u) | (_327 & 7u)) == 0u;
    uint _541 = g_UboShared.v[24u].x >> 16u;
    uint _543 = g_UboShared.v[24u].x >> 13u;
    bool _546 = ((_541 & 15u) | (_543 & 7u)) == 0u;
    vec4 _370 = _324;
    vec4 _421 = _384;
    vec4 _472 = _435;
    vec4 _523 = _486;
    vec4 _583 = _540;
    vec4 _634 = _597;
    vec4 _685 = _648;
    vec4 _736 = _699;
    vec4 _788 = _751;
    vec4 _839 = _802;
    vec4 _890 = _853;
    vec4 _941 = _904;
    SPIRV_CROSS_BRANCH
    if (((_333) ? (_331 != 0) : true) && ((g_sasrtPlainFetch >> 0u) & 1u) == 0u)
    {
        _370.x = hs_conv1(_324.x, ((_325 & 1u) != 0u), ((_327 & 1u) != 0u)) * exp2(float(_331));
        _421.x = hs_conv1(_384.x, ((_325 & 1u) != 0u), ((_327 & 1u) != 0u)) * exp2(float(_331));
        _472.x = hs_conv1(_435.x, ((_325 & 1u) != 0u), ((_327 & 1u) != 0u)) * exp2(float(_331));
        _523.x = hs_conv1(_486.x, ((_325 & 1u) != 0u), ((_327 & 1u) != 0u)) * exp2(float(_331));
        _685.x = hs_conv1(_648.x, ((_325 & 1u) != 0u), ((_327 & 1u) != 0u)) * exp2(float(_331));
        _736.x = hs_conv1(_699.x, ((_325 & 1u) != 0u), ((_327 & 1u) != 0u)) * exp2(float(_331));
        _890.x = hs_conv1(_853.x, ((_325 & 1u) != 0u), ((_327 & 1u) != 0u)) * exp2(float(_331));
        _941.x = hs_conv1(_904.x, ((_325 & 1u) != 0u), ((_327 & 1u) != 0u)) * exp2(float(_331));
    }
    SPIRV_CROSS_BRANCH
    if (((_546) ? (_331 != 0) : true) && (!g_vivaRound || ((g_sasrtPlainFetch >> 0u) & 1u) == 0u))
    {
        _583.x = hs_conv1(_540.x, ((_541 & 1u) != 0u), ((_543 & 1u) != 0u)) * exp2(float(_331));
        _634.x = hs_conv1(_597.x, ((_541 & 1u) != 0u), ((_543 & 1u) != 0u)) * exp2(float(_331));
        _788.x = hs_conv1(_751.x, ((_541 & 1u) != 0u), ((_543 & 1u) != 0u)) * exp2(float(_331));
        _839.x = hs_conv1(_802.x, ((_541 & 1u) != 0u), ((_543 & 1u) != 0u)) * exp2(float(_331));
    }
    uint _526 = g_UboShared.v[24u].x + 2u;
    float _947 = clamp((DK_IN_in_var_TEXCOORD3.w * g_UboPixel.v[252u].z) + (-3.0), 0.0, 1.0);
    vec4 _950;
    _950.x = _216.w * _282;
    vec4 _953 = vec4(greaterThanEqual(_950.xxxx, vec4(_788.x, _839.x, _890.x, _941.x)));
    vec4 _955 = vec4(greaterThanEqual(_950.xxxx, vec4(_583.x, _634.x, _685.x, _736.x)));
    vec4 _957 = vec4(greaterThanEqual(_950.xxxx, vec4(_370.x, _421.x, _472.x, _523.x)));
    vec2 _965 = fract(((_286.xy * g_UboPixel.v[9u].yx) + vec2(-0.5)).xy);
    vec2 _967 = vec2(1.0) - _965.xy;
    vec4 _968 = vec4(_967.x, _967.y, _965.x, _965.y);
    vec4 _971 = _968.xxyz * _968.ywzw;
    vec2 _974 = _971.wy * _957.zw;
    vec4 _975 = vec4(0.0, _974.x, _974.y, vec4(0.0).w);
    vec4 _978 = _971.zwzw * _955.xyyx;
    _975.x = dot(_971.zx, _957.yx);
    vec4 _985 = _971.xyxy * _953.xxyy;
    vec2 _988 = _985.yz + _975.xz;
    vec4 _989 = vec4(0.0, _988.x, _988.y, _985.w);
    _989.x = _985.x + _985.w;
    vec3 _996 = _989.xyz + _978.xwz;
    float _999 = _996.x + _978.y;
    float _1002 = clamp(1.0 / DK_IN_in_var_TEXCOORD0.w, _281, _280);
    vec2 _1005 = vec4(_195, _947, _1002, _999).zw * vec2(0.5);
    vec4 _1007;
    _1007.x = _195 * _1002;
    _1007.z = _1005.x * DK_IN_in_var_TEXCOORD0.x;
    vec2 _1014 = _1007.zx + vec2(0.5);
    vec4 _1015 = vec4(_1014.x, 0.0, _1014.y, DK_IN_in_var_TEXCOORD0.w);
    _1015.y = 1.0 - _1014.y;
    vec4 _1033 = texture(dk_tex_b2, _1015.xy);
    uint _1034 = g_UboShared.v[24u].y >> 16u;
    uint _1035 = _1034 & 15u;
    uint _1036 = g_UboShared.v[24u].y >> 13u;
    uint _1037 = _1036 & 7u;
    int _1040 = g_sasrtConvKnown1 ? (int(g_sasrtConv1 << 19u) >> 26) : (int(g_UboShared.v[0u].y << 6u) >> 26);
    bool _1046;
    if ((_1035 | _1037) == 0u)
    {
        _1046 = _1040 != 0;
    }
    else
    {
        _1046 = true;
    }
    _1046 = _1046 && ((g_sasrtPlainFetch >> 1u) & 1u) == 0u;
    vec4 _1163;
    SPIRV_CROSS_BRANCH
    if (_1046)
    {
        float _1049 = _1033.x;
        float _1052 = clamp(_1049, 0.0, 1.0);
        bool _1053 = _1052 >= 0.3764705955982208251953125;
        bool _1054 = _1052 >= 0.752941191196441650390625;
        bool _1056 = _1052 >= 0.2509804069995880126953125;
        float _1058 = dk_sel(_1053, (dk_sel(_1054, 0.0078125, 0.00390625)), (dk_sel(_1056, 0.001953125, 0.0009765625)));
        float _1064 = ((_1052 * 261120.0) * _1058) + (dk_sel(_1053, (dk_sel(_1054, (-1024.0), (-256.0))), (dk_sel(_1056, (-64.0), 0.0))));
        float _1075 = _1033.y;
        float _1079 = clamp(_1075, 0.0, 1.0);
        bool _1080 = _1079 >= 0.3764705955982208251953125;
        bool _1081 = _1079 >= 0.752941191196441650390625;
        bool _1083 = _1079 >= 0.2509804069995880126953125;
        float _1085 = dk_sel(_1080, (dk_sel(_1081, 0.0078125, 0.00390625)), (dk_sel(_1083, 0.001953125, 0.0009765625)));
        float _1091 = ((_1079 * 261120.0) * _1085) + (dk_sel(_1080, (dk_sel(_1081, (-1024.0), (-256.0))), (dk_sel(_1083, (-64.0), 0.0))));
        float _1103 = _1033.z;
        float _1107 = clamp(_1103, 0.0, 1.0);
        bool _1108 = _1107 >= 0.3764705955982208251953125;
        bool _1109 = _1107 >= 0.752941191196441650390625;
        bool _1111 = _1107 >= 0.2509804069995880126953125;
        float _1113 = dk_sel(_1108, (dk_sel(_1109, 0.0078125, 0.00390625)), (dk_sel(_1111, 0.001953125, 0.0009765625)));
        float _1119 = ((_1107 * 261120.0) * _1113) + (dk_sel(_1108, (dk_sel(_1109, (-1024.0), (-256.0))), (dk_sel(_1111, (-64.0), 0.0))));
        float _1131 = _1033.w;
        float _1135 = clamp(_1131, 0.0, 1.0);
        bool _1136 = _1135 >= 0.3764705955982208251953125;
        bool _1137 = _1135 >= 0.752941191196441650390625;
        bool _1139 = _1135 >= 0.2509804069995880126953125;
        float _1141 = dk_sel(_1136, (dk_sel(_1137, 0.0078125, 0.00390625)), (dk_sel(_1139, 0.001953125, 0.0009765625)));
        float _1147 = ((_1135 * 261120.0) * _1141) + (dk_sel(_1136, (dk_sel(_1137, (-1024.0), (-256.0))), (dk_sel(_1139, (-64.0), 0.0))));
        vec4 _1162 = vec4(dk_sel(((_1034 & 1u) != 0u), ((_1064 + trunc(_1064 * _1058)) * 0.000977517105638980865478515625), (dk_sel(((_1036 & 1u) != 0u), ((_1049 * 2.0) - 1.0), _1049))), dk_sel((((_1035 >> 1u) & 1u) != 0u), ((_1091 + trunc(_1091 * _1085)) * 0.000977517105638980865478515625), (dk_sel((((_1037 >> 1u) & 1u) != 0u), ((_1075 * 2.0) - 1.0), _1075))), dk_sel((((_1035 >> 2u) & 1u) != 0u), ((_1119 + trunc(_1119 * _1113)) * 0.000977517105638980865478515625), (dk_sel((((_1037 >> 2u) & 1u) != 0u), ((_1103 * 2.0) - 1.0), _1103))), dk_sel((((_1035 >> 3u) & 1u) != 0u), ((_1147 + trunc(_1147 * _1141)) * 0.000977517105638980865478515625), (dk_sel((((_1037 >> 3u) & 1u) != 0u), ((_1131 * 2.0) - 1.0), _1131)))) * exp2(float(_1040));
        _1163 = _1162;
    }
    else
    {
        _1163 = _1033;
    }
    vec4 _1175 = texture(dk_tex_b3, DK_IN_in_var_TEXCOORD6.xy);
    uint _1176 = g_UboShared.v[24u].w >> 16u;
    uint _1177 = _1176 & 15u;
    uint _1178 = g_UboShared.v[24u].w >> 13u;
    uint _1179 = _1178 & 7u;
    int _1182 = g_sasrtConvKnown3 ? (int(g_sasrtConv3 << 19u) >> 26) : (int(g_UboShared.v[0u].w << 6u) >> 26);
    bool _1188;
    if ((_1177 | _1179) == 0u)
    {
        _1188 = _1182 != 0;
    }
    else
    {
        _1188 = true;
    }
    _1188 = _1188 && ((g_sasrtPlainFetch >> 3u) & 1u) == 0u;
    vec4 _1277;
    SPIRV_CROSS_BRANCH
    if (_1188)
    {
        float _1191 = _1175.x;
        float _1194 = clamp(_1191, 0.0, 1.0);
        bool _1195 = _1194 >= 0.3764705955982208251953125;
        bool _1196 = _1194 >= 0.752941191196441650390625;
        bool _1198 = _1194 >= 0.2509804069995880126953125;
        float _1200 = dk_sel(_1195, (dk_sel(_1196, 0.0078125, 0.00390625)), (dk_sel(_1198, 0.001953125, 0.0009765625)));
        float _1206 = ((_1194 * 261120.0) * _1200) + (dk_sel(_1195, (dk_sel(_1196, (-1024.0), (-256.0))), (dk_sel(_1198, (-64.0), 0.0))));
        float _1217 = _1175.y;
        float _1221 = clamp(_1217, 0.0, 1.0);
        bool _1222 = _1221 >= 0.3764705955982208251953125;
        bool _1223 = _1221 >= 0.752941191196441650390625;
        bool _1225 = _1221 >= 0.2509804069995880126953125;
        float _1227 = dk_sel(_1222, (dk_sel(_1223, 0.0078125, 0.00390625)), (dk_sel(_1225, 0.001953125, 0.0009765625)));
        float _1233 = ((_1221 * 261120.0) * _1227) + (dk_sel(_1222, (dk_sel(_1223, (-1024.0), (-256.0))), (dk_sel(_1225, (-64.0), 0.0))));
        float _1245 = _1175.z;
        float _1249 = clamp(_1245, 0.0, 1.0);
        bool _1250 = _1249 >= 0.3764705955982208251953125;
        bool _1251 = _1249 >= 0.752941191196441650390625;
        bool _1253 = _1249 >= 0.2509804069995880126953125;
        float _1255 = dk_sel(_1250, (dk_sel(_1251, 0.0078125, 0.00390625)), (dk_sel(_1253, 0.001953125, 0.0009765625)));
        float _1261 = ((_1249 * 261120.0) * _1255) + (dk_sel(_1250, (dk_sel(_1251, (-1024.0), (-256.0))), (dk_sel(_1253, (-64.0), 0.0))));
        _1277 = vec4(dk_sel(((_1176 & 1u) != 0u), ((_1206 + trunc(_1206 * _1200)) * 0.000977517105638980865478515625), (dk_sel(((_1178 & 1u) != 0u), ((_1191 * 2.0) - 1.0), _1191))), dk_sel((((_1177 >> 1u) & 1u) != 0u), ((_1233 + trunc(_1233 * _1227)) * 0.000977517105638980865478515625), (dk_sel((((_1179 >> 1u) & 1u) != 0u), ((_1217 * 2.0) - 1.0), _1217))), dk_sel((((_1177 >> 2u) & 1u) != 0u), ((_1261 + trunc(_1261 * _1255)) * 0.000977517105638980865478515625), (dk_sel((((_1179 >> 2u) & 1u) != 0u), ((_1245 * 2.0) - 1.0), _1245))), _167) * exp2(float(_1182));
    }
    else
    {
        _1277 = _1175;
    }
    vec4 _1288 = texture(dk_tex_b4, DK_IN_in_var_TEXCOORD6.xy);
    uint _1289 = g_UboShared.v[25u].x >> 16u;
    uint _1290 = _1289 & 15u;
    uint _1291 = g_UboShared.v[25u].x >> 13u;
    uint _1292 = _1291 & 7u;
    int _1295 = g_sasrtConvKnown4 ? (int(g_sasrtConv4 << 19u) >> 26) : (int(g_UboShared.v[1u].x << 6u) >> 26);
    bool _1301;
    if ((_1290 | _1292) == 0u)
    {
        _1301 = _1295 != 0;
    }
    else
    {
        _1301 = true;
    }
    _1301 = _1301 && ((g_sasrtPlainFetch >> 4u) & 1u) == 0u;
    vec4 _1390;
    SPIRV_CROSS_BRANCH
    if (_1301)
    {
        float _1304 = _1288.x;
        float _1307 = clamp(_1304, 0.0, 1.0);
        bool _1308 = _1307 >= 0.3764705955982208251953125;
        bool _1309 = _1307 >= 0.752941191196441650390625;
        bool _1311 = _1307 >= 0.2509804069995880126953125;
        float _1313 = dk_sel(_1308, (dk_sel(_1309, 0.0078125, 0.00390625)), (dk_sel(_1311, 0.001953125, 0.0009765625)));
        float _1319 = ((_1307 * 261120.0) * _1313) + (dk_sel(_1308, (dk_sel(_1309, (-1024.0), (-256.0))), (dk_sel(_1311, (-64.0), 0.0))));
        float _1330 = _1288.y;
        float _1334 = clamp(_1330, 0.0, 1.0);
        bool _1335 = _1334 >= 0.3764705955982208251953125;
        bool _1336 = _1334 >= 0.752941191196441650390625;
        bool _1338 = _1334 >= 0.2509804069995880126953125;
        float _1340 = dk_sel(_1335, (dk_sel(_1336, 0.0078125, 0.00390625)), (dk_sel(_1338, 0.001953125, 0.0009765625)));
        float _1346 = ((_1334 * 261120.0) * _1340) + (dk_sel(_1335, (dk_sel(_1336, (-1024.0), (-256.0))), (dk_sel(_1338, (-64.0), 0.0))));
        float _1358 = _1288.z;
        float _1362 = clamp(_1358, 0.0, 1.0);
        bool _1363 = _1362 >= 0.3764705955982208251953125;
        bool _1364 = _1362 >= 0.752941191196441650390625;
        bool _1366 = _1362 >= 0.2509804069995880126953125;
        float _1368 = dk_sel(_1363, (dk_sel(_1364, 0.0078125, 0.00390625)), (dk_sel(_1366, 0.001953125, 0.0009765625)));
        float _1374 = ((_1362 * 261120.0) * _1368) + (dk_sel(_1363, (dk_sel(_1364, (-1024.0), (-256.0))), (dk_sel(_1366, (-64.0), 0.0))));
        _1390 = vec4(dk_sel(((_1289 & 1u) != 0u), ((_1319 + trunc(_1319 * _1313)) * 0.000977517105638980865478515625), (dk_sel(((_1291 & 1u) != 0u), ((_1304 * 2.0) - 1.0), _1304))), dk_sel((((_1290 >> 1u) & 1u) != 0u), ((_1346 + trunc(_1346 * _1340)) * 0.000977517105638980865478515625), (dk_sel((((_1292 >> 1u) & 1u) != 0u), ((_1330 * 2.0) - 1.0), _1330))), dk_sel((((_1290 >> 2u) & 1u) != 0u), ((_1374 + trunc(_1374 * _1368)) * 0.000977517105638980865478515625), (dk_sel((((_1292 >> 2u) & 1u) != 0u), ((_1358 * 2.0) - 1.0), _1358))), _167) * exp2(float(_1295));
    }
    else
    {
        _1390 = _1288;
    }
    vec4 _1401 = textureLod(dk_tex_b5, DK_IN_in_var_TEXCOORD6.xy, g_UboPixel.v[30u].x);
    uint _1402 = g_UboShared.v[25u].y >> 16u;
    uint _1403 = _1402 & 15u;
    uint _1404 = g_UboShared.v[25u].y >> 13u;
    uint _1405 = _1404 & 7u;
    int _1408 = g_sasrtConvKnown5 ? (int(g_sasrtConv5 << 19u) >> 26) : (int(g_UboShared.v[1u].y << 6u) >> 26);
    bool _1414;
    if ((_1403 | _1405) == 0u)
    {
        _1414 = _1408 != 0;
    }
    else
    {
        _1414 = true;
    }
    _1414 = _1414 && ((g_sasrtPlainFetch >> 5u) & 1u) == 0u;
    vec4 _1503;
    SPIRV_CROSS_BRANCH
    if (_1414)
    {
        float _1417 = _1401.x;
        float _1420 = clamp(_1417, 0.0, 1.0);
        bool _1421 = _1420 >= 0.3764705955982208251953125;
        bool _1422 = _1420 >= 0.752941191196441650390625;
        bool _1424 = _1420 >= 0.2509804069995880126953125;
        float _1426 = dk_sel(_1421, (dk_sel(_1422, 0.0078125, 0.00390625)), (dk_sel(_1424, 0.001953125, 0.0009765625)));
        float _1432 = ((_1420 * 261120.0) * _1426) + (dk_sel(_1421, (dk_sel(_1422, (-1024.0), (-256.0))), (dk_sel(_1424, (-64.0), 0.0))));
        float _1443 = _1401.y;
        float _1447 = clamp(_1443, 0.0, 1.0);
        bool _1448 = _1447 >= 0.3764705955982208251953125;
        bool _1449 = _1447 >= 0.752941191196441650390625;
        bool _1451 = _1447 >= 0.2509804069995880126953125;
        float _1453 = dk_sel(_1448, (dk_sel(_1449, 0.0078125, 0.00390625)), (dk_sel(_1451, 0.001953125, 0.0009765625)));
        float _1459 = ((_1447 * 261120.0) * _1453) + (dk_sel(_1448, (dk_sel(_1449, (-1024.0), (-256.0))), (dk_sel(_1451, (-64.0), 0.0))));
        float _1471 = _1401.z;
        float _1475 = clamp(_1471, 0.0, 1.0);
        bool _1476 = _1475 >= 0.3764705955982208251953125;
        bool _1477 = _1475 >= 0.752941191196441650390625;
        bool _1479 = _1475 >= 0.2509804069995880126953125;
        float _1481 = dk_sel(_1476, (dk_sel(_1477, 0.0078125, 0.00390625)), (dk_sel(_1479, 0.001953125, 0.0009765625)));
        float _1487 = ((_1475 * 261120.0) * _1481) + (dk_sel(_1476, (dk_sel(_1477, (-1024.0), (-256.0))), (dk_sel(_1479, (-64.0), 0.0))));
        _1503 = vec4(dk_sel(((_1402 & 1u) != 0u), ((_1432 + trunc(_1432 * _1426)) * 0.000977517105638980865478515625), (dk_sel(((_1404 & 1u) != 0u), ((_1417 * 2.0) - 1.0), _1417))), dk_sel((((_1403 >> 1u) & 1u) != 0u), ((_1459 + trunc(_1459 * _1453)) * 0.000977517105638980865478515625), (dk_sel((((_1405 >> 1u) & 1u) != 0u), ((_1443 * 2.0) - 1.0), _1443))), dk_sel((((_1403 >> 2u) & 1u) != 0u), ((_1487 + trunc(_1487 * _1481)) * 0.000977517105638980865478515625), (dk_sel((((_1405 >> 2u) & 1u) != 0u), ((_1471 * 2.0) - 1.0), _1471))), _167) * exp2(float(_1408));
    }
    else
    {
        _1503 = _1401;
    }
    vec4 _1504 = vec4(_978.x, _1503.x, _1503.y, _1503.z);
    vec4 _1515 = textureLod(dk_tex_b6, DK_IN_in_var_TEXCOORD6.xy, g_UboPixel.v[30u].x);
    uint _1516 = g_UboShared.v[24u].z >> 16u;
    uint _1517 = _1516 & 15u;
    uint _1518 = g_UboShared.v[24u].z >> 13u;
    uint _1519 = _1518 & 7u;
    int _1522 = g_sasrtConvKnown2 ? (int(g_sasrtConv2 << 19u) >> 26) : (int(g_UboShared.v[0u].z << 6u) >> 26);
    bool _1528;
    if ((_1517 | _1519) == 0u)
    {
        _1528 = _1522 != 0;
    }
    else
    {
        _1528 = true;
    }
    _1528 = _1528 && ((g_sasrtPlainFetch >> 2u) & 1u) == 0u;
    vec4 _1617;
    SPIRV_CROSS_BRANCH
    if (_1528)
    {
        float _1531 = _1515.x;
        float _1534 = clamp(_1531, 0.0, 1.0);
        bool _1535 = _1534 >= 0.3764705955982208251953125;
        bool _1536 = _1534 >= 0.752941191196441650390625;
        bool _1538 = _1534 >= 0.2509804069995880126953125;
        float _1540 = dk_sel(_1535, (dk_sel(_1536, 0.0078125, 0.00390625)), (dk_sel(_1538, 0.001953125, 0.0009765625)));
        float _1546 = ((_1534 * 261120.0) * _1540) + (dk_sel(_1535, (dk_sel(_1536, (-1024.0), (-256.0))), (dk_sel(_1538, (-64.0), 0.0))));
        float _1557 = _1515.y;
        float _1561 = clamp(_1557, 0.0, 1.0);
        bool _1562 = _1561 >= 0.3764705955982208251953125;
        bool _1563 = _1561 >= 0.752941191196441650390625;
        bool _1565 = _1561 >= 0.2509804069995880126953125;
        float _1567 = dk_sel(_1562, (dk_sel(_1563, 0.0078125, 0.00390625)), (dk_sel(_1565, 0.001953125, 0.0009765625)));
        float _1573 = ((_1561 * 261120.0) * _1567) + (dk_sel(_1562, (dk_sel(_1563, (-1024.0), (-256.0))), (dk_sel(_1565, (-64.0), 0.0))));
        float _1585 = _1515.z;
        float _1589 = clamp(_1585, 0.0, 1.0);
        bool _1590 = _1589 >= 0.3764705955982208251953125;
        bool _1591 = _1589 >= 0.752941191196441650390625;
        bool _1593 = _1589 >= 0.2509804069995880126953125;
        float _1595 = dk_sel(_1590, (dk_sel(_1591, 0.0078125, 0.00390625)), (dk_sel(_1593, 0.001953125, 0.0009765625)));
        float _1601 = ((_1589 * 261120.0) * _1595) + (dk_sel(_1590, (dk_sel(_1591, (-1024.0), (-256.0))), (dk_sel(_1593, (-64.0), 0.0))));
        _1617 = vec4(dk_sel(((_1516 & 1u) != 0u), ((_1546 + trunc(_1546 * _1540)) * 0.000977517105638980865478515625), (dk_sel(((_1518 & 1u) != 0u), ((_1531 * 2.0) - 1.0), _1531))), dk_sel((((_1517 >> 1u) & 1u) != 0u), ((_1573 + trunc(_1573 * _1567)) * 0.000977517105638980865478515625), (dk_sel((((_1519 >> 1u) & 1u) != 0u), ((_1557 * 2.0) - 1.0), _1557))), dk_sel((((_1517 >> 2u) & 1u) != 0u), ((_1601 + trunc(_1601 * _1595)) * 0.000977517105638980865478515625), (dk_sel((((_1519 >> 2u) & 1u) != 0u), ((_1585 * 2.0) - 1.0), _1585))), _167) * exp2(float(_1522));
    }
    else
    {
        _1617 = _1515;
    }
    float _1632 = g_UboPixel.v[24u].x - DK_IN_in_var_TEXCOORD1.x;
    _1504.x = _1632;
    vec4 _1641;
    _1641.w = g_UboPixel.v[0u].x;
    float _1651 = g_UboPixel.v[24u].y - DK_IN_in_var_TEXCOORD1.y;
    vec4 _1652 = _1504;
    _1652.y = _1651;
    vec3 _1654 = _183.xxx;
    vec3 _1659 = (_1277.xyz * _1654) + vec3(-1.0);
    vec3 _1663 = (g_UboPixel.v[26u].xyz - DK_IN_in_var_TEXCOORD1.xyz).zxy;
    float _1666 = g_UboPixel.v[24u].z - DK_IN_in_var_TEXCOORD1.z;
    _1652.z = _1666;
    vec3 _1670 = (g_UboPixel.v[25u].zyx - DK_IN_in_var_TEXCOORD1.zyx).xzy;
    vec4 _1672 = _971.wzxy;
    float _1685 = _996.y + (dot(_1672, _953.yxzw) + dot(_1672, _955.wzxy));
    vec4 _1688;
    _1688.x = _1685 + (_996.z + _974.x);
    _1688.y = clamp(0.5 * dot(_1617.zxy, vec3(1.0)), 0.0, 1.0);
    vec2 _1694 = _1688.xy * vec4(0.125, g_UboPixel.v[254u].yz, 0.0).xy;
    vec4 _1705;
    _1705.y = clamp((DK_IN_in_var_COLOR0.w * g_UboPixel.v[254u].z) - (g_UboPixel.v[252u].y + _1694.y), 0.0, 1.0);
    float _1714 = (((_1005.y + _1694.x) - _999) * g_UboPixel.v[15u].x) + _999;
    vec3 _1719 = ((((_1390.xyz * _1654) + vec3(-1.0)).xzy - _1659.xzy).xzy * _1705.yyy) + _1659.xyz;
    vec3 _1723 = (((_1504.yzw - _1617.xyz).xyz * _1705.yyy) + _1617.xyz).xyz;
    vec4 _1730 = _1719.xxxy * DK_IN_in_var_TEXCOORD2;
    vec3 _1743 = (_1730.www * ((DK_IN_in_var_TEXCOORD2.yxz * _174.zyx) - (DK_IN_in_var_TEXCOORD2.zxy * _174.yzx).xzy).xyz) + _1730.xzy;
    vec4 _1744 = vec4(_1743.x, _1743.y, _1743.z, 0.0);
    vec4 _1746 = vec4(1.0) - vec4(clamp(g_UboPixel.v[25u].w * dot(_1670, _1670), 0.0, 1.0), clamp(g_UboPixel.v[24u].w * dot(_1652.zxy, _1652.zxy), 0.0, 1.0), _1714, clamp(g_UboPixel.v[26u].w * dot(_1663, _1663), 0.0, 1.0)).wxzy;
    _1744.w = ((_947 * _947) * _1746.z) + _1714;
    vec3 _1755 = (_1719.zzz * _174.xyz) + _1744.xzy;
    vec3 _1756 = _1755.zxy;
    vec3 _1761 = clamp((((_1163.xyz - _1723).xyz * _1163.www) + _1723).xyz * DK_IN_in_var_COLOR0.xyz, vec3(0.0), vec3(1.0));
    vec4 _1762 = vec4(_1761.x, _1761.y, _1761.z, 0.0);
    _1762.w = clamp(inversesqrt(abs(dot(_1756, _1756))), _281, _280);
    vec3 _1769 = _1755.xyz * _1762.www;
    vec4 _1770 = vec4(0.0, _1769.y, _1769.z, _1744.w);
    vec3 _1771 = _1769.zxy;
    _1746.z = clamp(dot(_1771, -g_UboPixel.v[22u].zxy), 0.0, 1.0);
    vec4 _1785 = _1762;
    _1785.w = clamp(dot(_1771, -g_UboPixel.v[23u].zxy), 0.0, 1.0);
    vec4 _1797;
    _1797.x = clamp(dot(_1771, -g_UboPixel.v[20u].zxy), 0.0, 1.0);
    _1770.x = clamp(dot(_1771, -g_UboPixel.v[21u].zxy), 0.0, 1.0);
    vec3 _1815 = (_1770.xxx * g_UboPixel.v[17u].xyz).xzy;
    vec3 _1823 = clamp(vec4(dot(_1771, _1663), dot(_1771, _1670), dot(_1771, vec4(_1632, _1651, _1666, _1685).zxy), _282).zxy * _183.www, vec3(0.0), vec3(1.0)).yzx * _1746.xyw;
    vec3 _1869 = (_1785.xyz * ((_1823.zzz * g_UboPixel.v[27u].xzy) + ((_1823.yyy * g_UboPixel.v[28u].xyz) + ((_1823.xxx * g_UboPixel.v[29u].xyz) + (((_1746.zzz * g_UboPixel.v[18u].xzy) + ((_1785.www * g_UboPixel.v[19u].xyz) + ((((_1797.xxx * g_UboPixel.v[16u].xzy) - _1815).xyz * _1770.www) + _1815).xzy).xzy).xzy + DK_IN_in_var_TEXCOORD5.xyz).xyz).xyz).xzy).xzy).xyz;
    vec3 _1875 = ((DK_IN_in_var_COLOR1.xyz - _1869).xyz * DK_IN_in_var_COLOR1.www) + _1869;
    vec4 _1876 = vec4(_1875.x, _1875.y, _1875.z, _1641.w);
    float _1881 = uintBitsToFloat(g_UboShared.v[34u].z);
    if (!((g_banjoAlphaFunc != 0u) ? (dk_sel((DK_ALPHA_FUNC == 0u), false, (dk_sel((DK_ALPHA_FUNC == 1u), (g_UboPixel.v[0u].x < _1881), (dk_sel((DK_ALPHA_FUNC == 2u), (g_UboPixel.v[0u].x == _1881), (dk_sel((DK_ALPHA_FUNC == 3u), (g_UboPixel.v[0u].x <= _1881), (dk_sel((DK_ALPHA_FUNC == 4u), (g_UboPixel.v[0u].x > _1881), (dk_sel((DK_ALPHA_FUNC == 5u), (g_UboPixel.v[0u].x != _1881), (dk_sel((DK_ALPHA_FUNC == 6u), (g_UboPixel.v[0u].x >= _1881), true)))))))))))))) : dk_alpha_pass(g_UboShared.v[34u].w, g_UboPixel.v[0u].x, _1881)))
    {
        discard;
    }
    bool _1908;
    if (_138)
    {
        _1908 = g_UboPixel.v[0u].x <= 0.0;
    }
    else
    {
        _1908 = false;
    }
    bool _1915;
    if (_1908)
    {
        _1915 = !any(isnan(_1875.xyz));
    }
    else
    {
        _1915 = false;
    }
    bool _1924;
    if (!_1915)
    {
        bool _1923;
        if (_139)
        {
            _1923 = all(lessThanEqual(_1876, vec4(0.0)));
        }
        else
        {
            _1923 = false;
        }
        _1924 = _1923;
    }
    else
    {
        _1924 = true;
    }
    if (_1924)
    {
        discard;
    }
    uint _1927 = g_banjoTargetBias & 63u;
    bool _1928 = _1927 != 0u;
    float _1937;
    if (_1928)
    {
        _1937 = pow(2.0, float(int(_1927 << 26u) >> 26));
    }
    else
    {
        _1937 = 1.0;
    }
    vec4 _1944;
    if (dk_sel(_1928, _140, false))
    {
        vec3 _1942 = _1875.xyz * _1937;
        _1944 = vec4(_1942.x, _1942.y, _1942.z, _1641.w);
    }
    else
    {
        _1944 = _1876;
    }
    uint _1945 = g_banjoTargetGamma & 1u;
    vec4 _1966;
    if (_1945 != 0u)
    {
        vec3 _1951 = clamp(_1944.xyz, vec3(0.0), vec3(1.0)) * 1024.0;
        vec3 _1964 = mix(mix(mix(_1951, (_1951 + vec3(64.0)) * vec3(0.5), greaterThanEqual(_1951, vec3(64.0))), (_1951 + vec3(256.0)) * vec3(0.25), greaterThanEqual(_1951, vec3(128.0))), (_1951 + vec3(1024.0)) * vec3(0.125), greaterThanEqual(_1951, vec3(512.0))) * vec3(0.0039215688593685626983642578125);
        _1966 = vec4(_1964.x, _1964.y, _1964.z, _1944.w);
    }
    else
    {
        _1966 = _1944;
    }
    vec4 _1973;
    if (_1928)
    {
        vec4 _1972 = _1966;
        _1972.w = clamp(_1966.w * _1937, 0.0, 1.0);
        _1973 = _1972;
    }
    else
    {
        _1973 = _1966;
    }
    uint _1975 = g_banjoOutputTrim & 1u;
    uint _1977 = g_banjoOutputTrim & 2u;
    uint _1979 = g_banjoOutputTrim & 4u;
    uint _1981 = g_banjoOutputTrim & 8u;
    out_var_SV_Target0 = mix(_1973, vec4(dk_sel(_141, 60000.0, 0.0)), bvec4(_1975 != 0u, _1977 != 0u, _1979 != 0u, _1981 != 0u));
    if (g_banjoTxq == 2u && g_dkTxqBad)
    {
        out_var_SV_Target0 = vec4(1.0, 0.0, 1.0, 1.0);
    }
    if (((g_ult7e3 >> 0u) & 1u) != 0u) { out_var_SV_Target0 = dk_clamp7e3(out_var_SV_Target0); }
}

