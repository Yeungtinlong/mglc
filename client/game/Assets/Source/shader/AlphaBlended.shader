// Compiled shader for Android

//////////////////////////////////////////////////////////////////////////
// 
// NOTE: This is *not* a valid shader file, the contents are provided just
// for information and for debugging purposes only.
// 
//////////////////////////////////////////////////////////////////////////
// Skipping shader variants that would not be included into build of current scene.

Shader "AlphaBlended"
{
    Properties
    {
        _TintColor ("Tint Color", Color) = (0.500000,0.500000,0.500000,0.500000)
        _MainTex ("Particle Texture", 2D) = "white" { }
        _InvFade ("Soft Particles Factor", Range(0.010000,3.000000)) = 1.000000
    }
    SubShader
    {
        Tags
        {
            "QUEUE"="Transparent" "IGNOREPROJECTOR"="true" "RenderType"="Transparent" "PreviewType"="Plane"
        }
                Pass
                {
                    Tags
                    {
                        "QUEUE"="Transparent" "IGNOREPROJECTOR"="true" "RenderType"="Transparent" "PreviewType"="Plane"
                    }
                    ZWrite Off
                    Cull Off
                    Blend SrcAlpha OneMinusSrcAlpha
                    ColorMask RGB
        //////////////////////////////////
        //                              //
        //      Compiled programs       //
        //                              //
        //////////////////////////////////
        //////////////////////////////////////////////////////
//            Keywords: <none>
//            -- Hardware tier variant: Tier 1
//            -- Vertex shader for "gles3":
//            Set 2D Texture "_MainTex" to slot 0
//        
//            Constant Buffer "$Globals" (160 bytes) {
//            Matrix4x4 unity_ObjectToWorld at 0
//            Matrix4x4 unity_MatrixVP at 64
//            Vector4 _TintColor at 128
//            Vector4 _MainTex_ST at 144
//            }
//        
//        Shader Disassembly:
//        #ifdef VERTEX
//        #version 300 es
//        
//        #define HLSLCC_ENABLE_UNIFORM_BUFFERS 1
//        #if HLSLCC_ENABLE_UNIFORM_BUFFERS
//        #define UNITY_UNIFORM
//        #else
//        #define UNITY_UNIFORM uniform
//        #endif
//        #define UNITY_SUPPORTS_UNIFORM_LOCATION 1
//        #if UNITY_SUPPORTS_UNIFORM_LOCATION
//        #define UNITY_LOCATION(x) layout(location = x)
//        #define UNITY_BINDING(x) layout(binding = x, std140)
//        #else
//        #define UNITY_LOCATION(x)
//        #define UNITY_BINDING(x) layout(std140)
//        #endif
        //uniform vec4 hlslcc_mtx4x4unity_ObjectToWorld[4];
        //uniform vec4 hlslcc_mtx4x4unity_MatrixVP[4];
        //uniform mediump vec4 _TintColor;
        //uniform vec4 _MainTex_ST;
        //in highp vec4 in_POSITION0;
        //in mediump vec4 in_COLOR0;
        //in highp vec2 in_TEXCOORD0;
        //out mediump vec4 vs_COLOR0;
        //out highp vec2 vs_TEXCOORD0;
        //vec4 u_xlat0;
        //vec4 u_xlat1;
        //void main()
        //{
        //    u_xlat0 = in_POSITION0.yyyy * hlslcc_mtx4x4unity_ObjectToWorld[1];
        //    u_xlat0 = hlslcc_mtx4x4unity_ObjectToWorld[0] * in_POSITION0.xxxx + u_xlat0;
        //    u_xlat0 = hlslcc_mtx4x4unity_ObjectToWorld[2] * in_POSITION0.zzzz + u_xlat0;
        //    u_xlat0 = u_xlat0 + hlslcc_mtx4x4unity_ObjectToWorld[3];
        //    u_xlat1 = u_xlat0.yyyy * hlslcc_mtx4x4unity_MatrixVP[1];
        //    u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[0] * u_xlat0.xxxx + u_xlat1;
        //    u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[2] * u_xlat0.zzzz + u_xlat1;
        //    gl_Position = hlslcc_mtx4x4unity_MatrixVP[3] * u_xlat0.wwww + u_xlat1;
        //    vs_COLOR0 = in_COLOR0 * _TintColor;
        //    vs_TEXCOORD0.xy = in_TEXCOORD0.xy * _MainTex_ST.xy + _MainTex_ST.zw;
        //    return;
        //}
        //
        //#endif
        //#ifdef FRAGMENT
        //#version 300 es
        //
        //precision highp float;
        //precision highp int;
        //#define UNITY_SUPPORTS_UNIFORM_LOCATION 1
        //#if UNITY_SUPPORTS_UNIFORM_LOCATION
        //#define UNITY_LOCATION(x) layout(location = x)
        //#define UNITY_BINDING(x) layout(binding = x, std140)
        //#else
        //#define UNITY_LOCATION(x)
        //#define UNITY_BINDING(x) layout(std140)
        //#endif
        //UNITY_LOCATION(0) uniform mediump sampler2D _MainTex;
        //in mediump vec4 vs_COLOR0;
        //in highp vec2 vs_TEXCOORD0;
        //layout(location = 0) out mediump vec4 SV_Target0;
        //vec4 u_xlat0;
        //mediump vec4 u_xlat16_1;
        //void main()
        //{
        //u_xlat0 = vs_COLOR0 + vs_COLOR0;
        //u_xlat16_1 = texture(_MainTex, vs_TEXCOORD0.xy);
        //u_xlat0 = u_xlat0 * u_xlat16_1;
        //SV_Target0.w = u_xlat0.w;
        //SV_Target0.w = clamp(SV_Target0.w, 0.0, 1.0);
        //SV_Target0.xyz = u_xlat0.xyz;
        //return;
        //}
        //
        //#endif
        //
        //
        ////////////////////////////////////////////////////////
        //Keywords: <none>
        //-- Hardware tier variant: Tier 2
        //-- Vertex shader for "gles3":
        //Set 2D Texture "_MainTex" to slot 0
        //
        //Constant Buffer "$Globals" (160 bytes) {
        //Matrix4x4 unity_ObjectToWorld at 0
        //Matrix4x4 unity_MatrixVP at 64
        //Vector4 _TintColor at 128
        //Vector4 _MainTex_ST at 144
        //}
        //
        //Shader Disassembly:
        //#ifdef VERTEX
        //#version 300 es
        //
        //#define HLSLCC_ENABLE_UNIFORM_BUFFERS 1
        //#if HLSLCC_ENABLE_UNIFORM_BUFFERS
        //#define UNITY_UNIFORM
        //#else
        //#define UNITY_UNIFORM uniform
        //#endif
        //#define UNITY_SUPPORTS_UNIFORM_LOCATION 1
        //#if UNITY_SUPPORTS_UNIFORM_LOCATION
        //#define UNITY_LOCATION(x) layout(location = x)
        //#define UNITY_BINDING(x) layout(binding = x, std140)
        //#else
        //#define UNITY_LOCATION(x)
        //#define UNITY_BINDING(x) layout(std140)
        //#endif
        //uniform vec4 hlslcc_mtx4x4unity_ObjectToWorld[4];
        //uniform vec4 hlslcc_mtx4x4unity_MatrixVP[4];
        //uniform mediump vec4 _TintColor;
        //uniform vec4 _MainTex_ST;
        //in highp vec4 in_POSITION0;
        //in mediump vec4 in_COLOR0;
        //in highp vec2 in_TEXCOORD0;
        //out mediump vec4 vs_COLOR0;
        //out highp vec2 vs_TEXCOORD0;
        //vec4 u_xlat0;
        //vec4 u_xlat1;
        //void main()
        //{
        //u_xlat0 = in_POSITION0.yyyy * hlslcc_mtx4x4unity_ObjectToWorld[1];
        //u_xlat0 = hlslcc_mtx4x4unity_ObjectToWorld[0] * in_POSITION0.xxxx + u_xlat0;
        //u_xlat0 = hlslcc_mtx4x4unity_ObjectToWorld[2] * in_POSITION0.zzzz + u_xlat0;
        //u_xlat0 = u_xlat0 + hlslcc_mtx4x4unity_ObjectToWorld[3];
        //u_xlat1 = u_xlat0.yyyy * hlslcc_mtx4x4unity_MatrixVP[1];
        //u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[0] * u_xlat0.xxxx + u_xlat1;
        //u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[2] * u_xlat0.zzzz + u_xlat1;
        //gl_Position = hlslcc_mtx4x4unity_MatrixVP[3] * u_xlat0.wwww + u_xlat1;
        //vs_COLOR0 = in_COLOR0 * _TintColor;
        //vs_TEXCOORD0.xy = in_TEXCOORD0.xy * _MainTex_ST.xy + _MainTex_ST.zw;
        //return;
        //}
        //
        //#endif
        //#ifdef FRAGMENT
        //#version 300 es
        //
        //precision highp float;
        //precision highp int;
        //#define UNITY_SUPPORTS_UNIFORM_LOCATION 1
        //#if UNITY_SUPPORTS_UNIFORM_LOCATION
        //#define UNITY_LOCATION(x) layout(location = x)
        //#define UNITY_BINDING(x) layout(binding = x, std140)
        //#else
        //#define UNITY_LOCATION(x)
        //#define UNITY_BINDING(x) layout(std140)
        //#endif
        //UNITY_LOCATION(0) uniform mediump sampler2D _MainTex;
        //in mediump vec4 vs_COLOR0;
        //in highp vec2 vs_TEXCOORD0;
        //layout(location = 0) out mediump vec4 SV_Target0;
        //vec4 u_xlat0;
        //mediump vec4 u_xlat16_1;
        //void main()
        //{
        //u_xlat0 = vs_COLOR0 + vs_COLOR0;
        //u_xlat16_1 = texture(_MainTex, vs_TEXCOORD0.xy);
        //u_xlat0 = u_xlat0 * u_xlat16_1;
        //SV_Target0.w = u_xlat0.w;
        //SV_Target0.w = clamp(SV_Target0.w, 0.0, 1.0);
        //SV_Target0.xyz = u_xlat0.xyz;
        //return;
        //}
        //
        //#endif
        //
        //
        ////////////////////////////////////////////////////////
        //Keywords: <none>
        //-- Hardware tier variant: Tier 3
        //-- Vertex shader for "gles3":
        //Set 2D Texture "_MainTex" to slot 0
        //
        //Constant Buffer "$Globals" (160 bytes) {
        //Matrix4x4 unity_ObjectToWorld at 0
        //Matrix4x4 unity_MatrixVP at 64
        //Vector4 _TintColor at 128
        //Vector4 _MainTex_ST at 144
        //}
        //
        //Shader Disassembly:
        //#ifdef VERTEX
        //#version 300 es
        //
        //#define HLSLCC_ENABLE_UNIFORM_BUFFERS 1
        //#if HLSLCC_ENABLE_UNIFORM_BUFFERS
        //#define UNITY_UNIFORM
        //#else
        //#define UNITY_UNIFORM uniform
        //#endif
        //#define UNITY_SUPPORTS_UNIFORM_LOCATION 1
        //#if UNITY_SUPPORTS_UNIFORM_LOCATION
        //#define UNITY_LOCATION(x) layout(location = x)
        //#define UNITY_BINDING(x) layout(binding = x, std140)
        //#else
        //#define UNITY_LOCATION(x)
        //#define UNITY_BINDING(x) layout(std140)
        //#endif
        //uniform vec4 hlslcc_mtx4x4unity_ObjectToWorld[4];
        //uniform vec4 hlslcc_mtx4x4unity_MatrixVP[4];
        //uniform mediump vec4 _TintColor;
        //uniform vec4 _MainTex_ST;
        //in highp vec4 in_POSITION0;
        //in mediump vec4 in_COLOR0;
        //in highp vec2 in_TEXCOORD0;
        //out mediump vec4 vs_COLOR0;
        //out highp vec2 vs_TEXCOORD0;
        //vec4 u_xlat0;
        //vec4 u_xlat1;
        //void main()
        //{
        //u_xlat0 = in_POSITION0.yyyy * hlslcc_mtx4x4unity_ObjectToWorld[1];
        //u_xlat0 = hlslcc_mtx4x4unity_ObjectToWorld[0] * in_POSITION0.xxxx + u_xlat0;
        //u_xlat0 = hlslcc_mtx4x4unity_ObjectToWorld[2] * in_POSITION0.zzzz + u_xlat0;
        //u_xlat0 = u_xlat0 + hlslcc_mtx4x4unity_ObjectToWorld[3];
        //u_xlat1 = u_xlat0.yyyy * hlslcc_mtx4x4unity_MatrixVP[1];
        //u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[0] * u_xlat0.xxxx + u_xlat1;
        //u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[2] * u_xlat0.zzzz + u_xlat1;
        //gl_Position = hlslcc_mtx4x4unity_MatrixVP[3] * u_xlat0.wwww + u_xlat1;
        //vs_COLOR0 = in_COLOR0 * _TintColor;
        //vs_TEXCOORD0.xy = in_TEXCOORD0.xy * _MainTex_ST.xy + _MainTex_ST.zw;
        //return;
        //}
        //
        //#endif
        //#ifdef FRAGMENT
        //#version 300 es
        //
        //precision highp float;
        //precision highp int;
        //#define UNITY_SUPPORTS_UNIFORM_LOCATION 1
        //#if UNITY_SUPPORTS_UNIFORM_LOCATION
        //#define UNITY_LOCATION(x) layout(location = x)
        //#define UNITY_BINDING(x) layout(binding = x, std140)
        //#else
        //#define UNITY_LOCATION(x)
        //#define UNITY_BINDING(x) layout(std140)
        //#endif
        //UNITY_LOCATION(0) uniform mediump sampler2D _MainTex;
        //in mediump vec4 vs_COLOR0;
        //in highp vec2 vs_TEXCOORD0;
        //layout(location = 0) out mediump vec4 SV_Target0;
        //vec4 u_xlat0;
        //mediump vec4 u_xlat16_1;
        //void main()
        //{
        //u_xlat0 = vs_COLOR0 + vs_COLOR0;
        //u_xlat16_1 = texture(_MainTex, vs_TEXCOORD0.xy);
        //u_xlat0 = u_xlat0 * u_xlat16_1;
        //SV_Target0.w = u_xlat0.w;
        //SV_Target0.w = clamp(SV_Target0.w, 0.0, 1.0);
        //SV_Target0.xyz = u_xlat0.xyz;
        //return;
        //}
        //
        //#endif
        //
        //
        ////////////////////////////////////////////////////////
        //Keywords: SOFTPARTICLES_ON
        //-- Hardware tier variant: Tier 1
        //-- Vertex shader for "gles3":
        //Set 2D Texture "_CameraDepthTexture" to slot 0
        //Set 2D Texture "_MainTex" to slot 1
        //
        //Constant Buffer "$Globals" (20 bytes) {
        //Vector4 _ZBufferParams at 0
        //Float _InvFade at 16
        //}
        //Constant Buffer "$Globals" (240 bytes) {
        //Matrix4x4 unity_ObjectToWorld at 16
        //Matrix4x4 unity_MatrixV at 80
        //Matrix4x4 unity_MatrixVP at 144
        //Vector4 _ProjectionParams at 0
        //Vector4 _TintColor at 208
        //Vector4 _MainTex_ST at 224
        //}
        //
        //Shader Disassembly:
        //#ifdef VERTEX
        //#version 300 es
        //
        //#define HLSLCC_ENABLE_UNIFORM_BUFFERS 1
        //#if HLSLCC_ENABLE_UNIFORM_BUFFERS
        //#define UNITY_UNIFORM
        //#else
        //#define UNITY_UNIFORM uniform
        //#endif
        //#define UNITY_SUPPORTS_UNIFORM_LOCATION 1
        //#if UNITY_SUPPORTS_UNIFORM_LOCATION
        //#define UNITY_LOCATION(x) layout(location = x)
        //#define UNITY_BINDING(x) layout(binding = x, std140)
        //#else
        //#define UNITY_LOCATION(x)
        //#define UNITY_BINDING(x) layout(std140)
        //#endif
        //uniform vec4 _ProjectionParams;
        //uniform vec4 hlslcc_mtx4x4unity_ObjectToWorld[4];
        //uniform vec4 hlslcc_mtx4x4unity_MatrixV[4];
        //uniform vec4 hlslcc_mtx4x4unity_MatrixVP[4];
        //uniform mediump vec4 _TintColor;
        //uniform vec4 _MainTex_ST;
        //in highp vec4 in_POSITION0;
        //in mediump vec4 in_COLOR0;
        //in highp vec2 in_TEXCOORD0;
        //out mediump vec4 vs_COLOR0;
        //out highp vec2 vs_TEXCOORD0;
        //out highp vec4 vs_TEXCOORD2;
        //vec4 u_xlat0;
        //vec4 u_xlat1;
        //float u_xlat2;
        //void main()
        //{
        //u_xlat0 = in_POSITION0.yyyy * hlslcc_mtx4x4unity_ObjectToWorld[1];
        //u_xlat0 = hlslcc_mtx4x4unity_ObjectToWorld[0] * in_POSITION0.xxxx + u_xlat0;
        //u_xlat0 = hlslcc_mtx4x4unity_ObjectToWorld[2] * in_POSITION0.zzzz + u_xlat0;
        //u_xlat0 = u_xlat0 + hlslcc_mtx4x4unity_ObjectToWorld[3];
        //u_xlat1 = u_xlat0.yyyy * hlslcc_mtx4x4unity_MatrixVP[1];
        //u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[0] * u_xlat0.xxxx + u_xlat1;
        //u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[2] * u_xlat0.zzzz + u_xlat1;
        //u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[3] * u_xlat0.wwww + u_xlat1;
        //gl_Position = u_xlat1;
        //vs_COLOR0 = in_COLOR0 * _TintColor;
        //vs_TEXCOORD0.xy = in_TEXCOORD0.xy * _MainTex_ST.xy + _MainTex_ST.zw;
        //u_xlat2 = u_xlat0.y * hlslcc_mtx4x4unity_MatrixV[1].z;
        //u_xlat0.x = hlslcc_mtx4x4unity_MatrixV[0].z * u_xlat0.x + u_xlat2;
        //u_xlat0.x = hlslcc_mtx4x4unity_MatrixV[2].z * u_xlat0.z + u_xlat0.x;
        //u_xlat0.x = hlslcc_mtx4x4unity_MatrixV[3].z * u_xlat0.w + u_xlat0.x;
        //vs_TEXCOORD2.z = (-u_xlat0.x);
        //u_xlat0.x = u_xlat1.y * _ProjectionParams.x;
        //u_xlat0.w = u_xlat0.x * 0.5;
        //u_xlat0.xz = u_xlat1.xw * vec2(0.5, 0.5);
        //vs_TEXCOORD2.w = u_xlat1.w;
        //vs_TEXCOORD2.xy = u_xlat0.zz + u_xlat0.xw;
        //return;
        //}
        //
        //#endif
        //#ifdef FRAGMENT
        //#version 300 es
        //
        //precision highp float;
        //precision highp int;
        //#define HLSLCC_ENABLE_UNIFORM_BUFFERS 1
        //#if HLSLCC_ENABLE_UNIFORM_BUFFERS
        //#define UNITY_UNIFORM
        //#else
        //#define UNITY_UNIFORM uniform
        //#endif
        //#define UNITY_SUPPORTS_UNIFORM_LOCATION 1
        //#if UNITY_SUPPORTS_UNIFORM_LOCATION
        //#define UNITY_LOCATION(x) layout(location = x)
        //#define UNITY_BINDING(x) layout(binding = x, std140)
        //#else
        //#define UNITY_LOCATION(x)
        //#define UNITY_BINDING(x) layout(std140)
        //#endif
        //uniform vec4 _ZBufferParams;
        //uniform float _InvFade;
        //UNITY_LOCATION(0) uniform highp sampler2D _CameraDepthTexture;
        //UNITY_LOCATION(1) uniform mediump sampler2D _MainTex;
        //in mediump vec4 vs_COLOR0;
        //in highp vec2 vs_TEXCOORD0;
        //in highp vec4 vs_TEXCOORD2;
        //layout(location = 0) out mediump vec4 SV_Target0;
        //vec4 u_xlat0;
        //mediump vec4 u_xlat16_1;
        //void main()
        //{
        //u_xlat0.xy = vs_TEXCOORD2.xy / vs_TEXCOORD2.ww;
        //u_xlat0.x = texture(_CameraDepthTexture, u_xlat0.xy).x;
        //u_xlat0.x = _ZBufferParams.z * u_xlat0.x + _ZBufferParams.w;
        //u_xlat0.x = float(1.0) / u_xlat0.x;
        //u_xlat0.x = u_xlat0.x + (-vs_TEXCOORD2.z);
        //u_xlat0.x = u_xlat0.x * _InvFade;
        //u_xlat0.x = clamp(u_xlat0.x, 0.0, 1.0);
        //u_xlat0.w = dot(vs_COLOR0.ww, u_xlat0.xx);
        //u_xlat0.xyz = vs_COLOR0.xyz + vs_COLOR0.xyz;
        //u_xlat16_1 = texture(_MainTex, vs_TEXCOORD0.xy);
        //u_xlat0 = u_xlat0 * u_xlat16_1;
        //SV_Target0.w = u_xlat0.w;
        //SV_Target0.w = clamp(SV_Target0.w, 0.0, 1.0);
        //SV_Target0.xyz = u_xlat0.xyz;
        //return;
        //}
        //
        //#endif
        //
        //
        ////////////////////////////////////////////////////////
        //Keywords: SOFTPARTICLES_ON
        //-- Hardware tier variant: Tier 2
        //-- Vertex shader for "gles3":
        //Set 2D Texture "_CameraDepthTexture" to slot 0
        //Set 2D Texture "_MainTex" to slot 1
        //
        //Constant Buffer "$Globals" (20 bytes) {
        //Vector4 _ZBufferParams at 0
        //Float _InvFade at 16
        //}
        //Constant Buffer "$Globals" (240 bytes) {
        //Matrix4x4 unity_ObjectToWorld at 16
        //Matrix4x4 unity_MatrixV at 80
        //Matrix4x4 unity_MatrixVP at 144
        //Vector4 _ProjectionParams at 0
        //Vector4 _TintColor at 208
        //Vector4 _MainTex_ST at 224
        //}
        //
        //Shader Disassembly:
        //#ifdef VERTEX
        //#version 300 es
        //
        //#define HLSLCC_ENABLE_UNIFORM_BUFFERS 1
        //#if HLSLCC_ENABLE_UNIFORM_BUFFERS
        //#define UNITY_UNIFORM
        //#else
        //#define UNITY_UNIFORM uniform
        //#endif
        //#define UNITY_SUPPORTS_UNIFORM_LOCATION 1
        //#if UNITY_SUPPORTS_UNIFORM_LOCATION
        //#define UNITY_LOCATION(x) layout(location = x)
        //#define UNITY_BINDING(x) layout(binding = x, std140)
        //#else
        //#define UNITY_LOCATION(x)
        //#define UNITY_BINDING(x) layout(std140)
        //#endif
        //uniform vec4 _ProjectionParams;
        //uniform vec4 hlslcc_mtx4x4unity_ObjectToWorld[4];
        //uniform vec4 hlslcc_mtx4x4unity_MatrixV[4];
        //uniform vec4 hlslcc_mtx4x4unity_MatrixVP[4];
        //uniform mediump vec4 _TintColor;
        //uniform vec4 _MainTex_ST;
        //in highp vec4 in_POSITION0;
        //in mediump vec4 in_COLOR0;
        //in highp vec2 in_TEXCOORD0;
        //out mediump vec4 vs_COLOR0;
        //out highp vec2 vs_TEXCOORD0;
        //out highp vec4 vs_TEXCOORD2;
        //vec4 u_xlat0;
        //vec4 u_xlat1;
        //float u_xlat2;
        //void main()
        //{
        //u_xlat0 = in_POSITION0.yyyy * hlslcc_mtx4x4unity_ObjectToWorld[1];
        //u_xlat0 = hlslcc_mtx4x4unity_ObjectToWorld[0] * in_POSITION0.xxxx + u_xlat0;
        //u_xlat0 = hlslcc_mtx4x4unity_ObjectToWorld[2] * in_POSITION0.zzzz + u_xlat0;
        //u_xlat0 = u_xlat0 + hlslcc_mtx4x4unity_ObjectToWorld[3];
        //u_xlat1 = u_xlat0.yyyy * hlslcc_mtx4x4unity_MatrixVP[1];
        //u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[0] * u_xlat0.xxxx + u_xlat1;
        //u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[2] * u_xlat0.zzzz + u_xlat1;
        //u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[3] * u_xlat0.wwww + u_xlat1;
        //gl_Position = u_xlat1;
        //vs_COLOR0 = in_COLOR0 * _TintColor;
        //vs_TEXCOORD0.xy = in_TEXCOORD0.xy * _MainTex_ST.xy + _MainTex_ST.zw;
        //u_xlat2 = u_xlat0.y * hlslcc_mtx4x4unity_MatrixV[1].z;
        //u_xlat0.x = hlslcc_mtx4x4unity_MatrixV[0].z * u_xlat0.x + u_xlat2;
        //u_xlat0.x = hlslcc_mtx4x4unity_MatrixV[2].z * u_xlat0.z + u_xlat0.x;
        //u_xlat0.x = hlslcc_mtx4x4unity_MatrixV[3].z * u_xlat0.w + u_xlat0.x;
        //vs_TEXCOORD2.z = (-u_xlat0.x);
        //u_xlat0.x = u_xlat1.y * _ProjectionParams.x;
        //u_xlat0.w = u_xlat0.x * 0.5;
        //u_xlat0.xz = u_xlat1.xw * vec2(0.5, 0.5);
        //vs_TEXCOORD2.w = u_xlat1.w;
        //vs_TEXCOORD2.xy = u_xlat0.zz + u_xlat0.xw;
        //return;
        //}
        //
        //#endif
        //#ifdef FRAGMENT
        //#version 300 es
        //
        //precision highp float;
        //precision highp int;
        //#define HLSLCC_ENABLE_UNIFORM_BUFFERS 1
        //#if HLSLCC_ENABLE_UNIFORM_BUFFERS
        //#define UNITY_UNIFORM
        //#else
        //#define UNITY_UNIFORM uniform
        //#endif
        //#define UNITY_SUPPORTS_UNIFORM_LOCATION 1
        //#if UNITY_SUPPORTS_UNIFORM_LOCATION
        //#define UNITY_LOCATION(x) layout(location = x)
        //#define UNITY_BINDING(x) layout(binding = x, std140)
        //#else
        //#define UNITY_LOCATION(x)
        //#define UNITY_BINDING(x) layout(std140)
        //#endif
        //uniform vec4 _ZBufferParams;
        //uniform float _InvFade;
        //UNITY_LOCATION(0) uniform highp sampler2D _CameraDepthTexture;
        //UNITY_LOCATION(1) uniform mediump sampler2D _MainTex;
        //in mediump vec4 vs_COLOR0;
        //in highp vec2 vs_TEXCOORD0;
        //in highp vec4 vs_TEXCOORD2;
        //layout(location = 0) out mediump vec4 SV_Target0;
        //vec4 u_xlat0;
        //mediump vec4 u_xlat16_1;
        //void main()
        //{
        //u_xlat0.xy = vs_TEXCOORD2.xy / vs_TEXCOORD2.ww;
        //u_xlat0.x = texture(_CameraDepthTexture, u_xlat0.xy).x;
        //u_xlat0.x = _ZBufferParams.z * u_xlat0.x + _ZBufferParams.w;
        //u_xlat0.x = float(1.0) / u_xlat0.x;
        //u_xlat0.x = u_xlat0.x + (-vs_TEXCOORD2.z);
        //u_xlat0.x = u_xlat0.x * _InvFade;
        //u_xlat0.x = clamp(u_xlat0.x, 0.0, 1.0);
        //u_xlat0.w = dot(vs_COLOR0.ww, u_xlat0.xx);
        //u_xlat0.xyz = vs_COLOR0.xyz + vs_COLOR0.xyz;
        //u_xlat16_1 = texture(_MainTex, vs_TEXCOORD0.xy);
        //u_xlat0 = u_xlat0 * u_xlat16_1;
        //SV_Target0.w = u_xlat0.w;
        //SV_Target0.w = clamp(SV_Target0.w, 0.0, 1.0);
        //SV_Target0.xyz = u_xlat0.xyz;
        //return;
        //}
        //
        //#endif
        //
        //
        ////////////////////////////////////////////////////////
        //Keywords: SOFTPARTICLES_ON
        //-- Hardware tier variant: Tier 3
        //-- Vertex shader for "gles3":
        //Set 2D Texture "_CameraDepthTexture" to slot 0
        //Set 2D Texture "_MainTex" to slot 1
        //
        //Constant Buffer "$Globals" (20 bytes) {
        //Vector4 _ZBufferParams at 0
        //Float _InvFade at 16
        //}
        //Constant Buffer "$Globals" (240 bytes) {
        //Matrix4x4 unity_ObjectToWorld at 16
        //Matrix4x4 unity_MatrixV at 80
        //Matrix4x4 unity_MatrixVP at 144
        //Vector4 _ProjectionParams at 0
        //Vector4 _TintColor at 208
        //Vector4 _MainTex_ST at 224
        //}
        //
        //Shader Disassembly:
        //#ifdef VERTEX
        //#version 300 es
        //
        //#define HLSLCC_ENABLE_UNIFORM_BUFFERS 1
        //#if HLSLCC_ENABLE_UNIFORM_BUFFERS
        //#define UNITY_UNIFORM
        //#else
        //#define UNITY_UNIFORM uniform
        //#endif
        //#define UNITY_SUPPORTS_UNIFORM_LOCATION 1
        //#if UNITY_SUPPORTS_UNIFORM_LOCATION
        //#define UNITY_LOCATION(x) layout(location = x)
        //#define UNITY_BINDING(x) layout(binding = x, std140)
        //#else
        //#define UNITY_LOCATION(x)
        //#define UNITY_BINDING(x) layout(std140)
        //#endif
        //uniform vec4 _ProjectionParams;
        //uniform vec4 hlslcc_mtx4x4unity_ObjectToWorld[4];
        //uniform vec4 hlslcc_mtx4x4unity_MatrixV[4];
        //uniform vec4 hlslcc_mtx4x4unity_MatrixVP[4];
        //uniform mediump vec4 _TintColor;
        //uniform vec4 _MainTex_ST;
        //in highp vec4 in_POSITION0;
        //in mediump vec4 in_COLOR0;
        //in highp vec2 in_TEXCOORD0;
        //out mediump vec4 vs_COLOR0;
        //out highp vec2 vs_TEXCOORD0;
        //out highp vec4 vs_TEXCOORD2;
        //vec4 u_xlat0;
        //vec4 u_xlat1;
        //float u_xlat2;
        //void main()
        //{
        //u_xlat0 = in_POSITION0.yyyy * hlslcc_mtx4x4unity_ObjectToWorld[1];
        //u_xlat0 = hlslcc_mtx4x4unity_ObjectToWorld[0] * in_POSITION0.xxxx + u_xlat0;
        //u_xlat0 = hlslcc_mtx4x4unity_ObjectToWorld[2] * in_POSITION0.zzzz + u_xlat0;
        //u_xlat0 = u_xlat0 + hlslcc_mtx4x4unity_ObjectToWorld[3];
        //u_xlat1 = u_xlat0.yyyy * hlslcc_mtx4x4unity_MatrixVP[1];
        //u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[0] * u_xlat0.xxxx + u_xlat1;
        //u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[2] * u_xlat0.zzzz + u_xlat1;
        //u_xlat1 = hlslcc_mtx4x4unity_MatrixVP[3] * u_xlat0.wwww + u_xlat1;
        //gl_Position = u_xlat1;
        //vs_COLOR0 = in_COLOR0 * _TintColor;
        //vs_TEXCOORD0.xy = in_TEXCOORD0.xy * _MainTex_ST.xy + _MainTex_ST.zw;
        //u_xlat2 = u_xlat0.y * hlslcc_mtx4x4unity_MatrixV[1].z;
        //u_xlat0.x = hlslcc_mtx4x4unity_MatrixV[0].z * u_xlat0.x + u_xlat2;
        //u_xlat0.x = hlslcc_mtx4x4unity_MatrixV[2].z * u_xlat0.z + u_xlat0.x;
        //u_xlat0.x = hlslcc_mtx4x4unity_MatrixV[3].z * u_xlat0.w + u_xlat0.x;
        //vs_TEXCOORD2.z = (-u_xlat0.x);
        //u_xlat0.x = u_xlat1.y * _ProjectionParams.x;
        //u_xlat0.w = u_xlat0.x * 0.5;
        //u_xlat0.xz = u_xlat1.xw * vec2(0.5, 0.5);
        //vs_TEXCOORD2.w = u_xlat1.w;
        //vs_TEXCOORD2.xy = u_xlat0.zz + u_xlat0.xw;
        //return;
        //}
        //
        //#endif
        //#ifdef FRAGMENT
        //#version 300 es
        //
        //precision highp float;
        //precision highp int;
        //#define HLSLCC_ENABLE_UNIFORM_BUFFERS 1
        //#if HLSLCC_ENABLE_UNIFORM_BUFFERS
        //#define UNITY_UNIFORM
        //#else
        //#define UNITY_UNIFORM uniform
        //#endif
        //#define UNITY_SUPPORTS_UNIFORM_LOCATION 1
        //#if UNITY_SUPPORTS_UNIFORM_LOCATION
        //#define UNITY_LOCATION(x) layout(location = x)
        //#define UNITY_BINDING(x) layout(binding = x, std140)
        //#else
        //#define UNITY_LOCATION(x)
        //#define UNITY_BINDING(x) layout(std140)
        //#endif
        //uniform vec4 _ZBufferParams;
        //uniform float _InvFade;
        //UNITY_LOCATION(0) uniform highp sampler2D _CameraDepthTexture;
        //UNITY_LOCATION(1) uniform mediump sampler2D _MainTex;
        //in mediump vec4 vs_COLOR0;
        //in highp vec2 vs_TEXCOORD0;
        //in highp vec4 vs_TEXCOORD2;
        //layout(location = 0) out mediump vec4 SV_Target0;
        //vec4 u_xlat0;
        //mediump vec4 u_xlat16_1;
        //void main()
        //{
        //u_xlat0.xy = vs_TEXCOORD2.xy / vs_TEXCOORD2.ww;
        //u_xlat0.x = texture(_CameraDepthTexture, u_xlat0.xy).x;
        //u_xlat0.x = _ZBufferParams.z * u_xlat0.x + _ZBufferParams.w;
        //u_xlat0.x = float(1.0) / u_xlat0.x;
        //u_xlat0.x = u_xlat0.x + (-vs_TEXCOORD2.z);
        //u_xlat0.x = u_xlat0.x * _InvFade;
        //u_xlat0.x = clamp(u_xlat0.x, 0.0, 1.0);
        //u_xlat0.w = dot(vs_COLOR0.ww, u_xlat0.xx);
        //u_xlat0.xyz = vs_COLOR0.xyz + vs_COLOR0.xyz;
        //u_xlat16_1 = texture(_MainTex, vs_TEXCOORD0.xy);
        //u_xlat0 = u_xlat0 * u_xlat16_1;
        //SV_Target0.w = u_xlat0.w;
        //SV_Target0.w = clamp(SV_Target0.w, 0.0, 1.0);
        //SV_Target0.xyz = u_xlat0.xyz;
        //return;
        //}
        //
        //#endif
        //
        //
        ////////////////////////////////////////////////////////
        //Keywords: <none>
        //-- Hardware tier variant: Tier 1
        //-- Vertex shader for "vulkan":
        //Uses vertex data channel "Vertex"
        //Uses vertex data channel "Color"
        //Uses vertex data channel "TexCoord0"
        //
        //Set 2D Texture "_MainTex" to set: 0, binding: 1, used in: Fragment using sampler in set: 0, binding: 0, used in: Fragment
        //
        //Constant Buffer "VGlobals1490469128" (160 bytes) on set: 1, binding: 0, used in: Vertex {
        //Matrix4x4 unity_MatrixVP at 64
        //Matrix4x4 unity_ObjectToWorld at 0
        //Vector4 _MainTex_ST at 144
        //Vector4 _TintColor at 128
        //}
        //
        //Shader Disassembly:
        //Disassembly for Vertex:
        //// Module Version 10000
        //// Generated by (magic number): 80006
        //// Id's are bound by 120
        //
        //Capability Shader
        //1: ExtInstImport "GLSL.std.450"
        //MemoryModel Logical GLSL450
        //EntryPoint Vertex 4 "main" 11 72 82 83 90 92
        //Name 90 "vs_TEXCOORD0"
        //Decorate 11 Location 0
        //Decorate 16 ArrayStride 16
        //Decorate 17 ArrayStride 16
        //MemberDecorate 18 0 Offset 0
        //MemberDecorate 18 1 Offset 64
        //MemberDecorate 18 2 RelaxedPrecision
        //MemberDecorate 18 2 Offset 128
        //MemberDecorate 18 3 Offset 144
        //Decorate 18 Block
        //Decorate 20 DescriptorSet 1
        //Decorate 20 Binding 0
        //MemberDecorate 70 0 BuiltIn Position
        //MemberDecorate 70 1 BuiltIn PointSize
        //MemberDecorate 70 2 BuiltIn ClipDistance
        //Decorate 70 Block
        //Decorate 82 RelaxedPrecision
        //Decorate 82 Location 0
        //Decorate 83 RelaxedPrecision
        //Decorate 83 Location 1
        //Decorate 84 RelaxedPrecision
        //Decorate 86 RelaxedPrecision
        //Decorate 87 RelaxedPrecision
        //Decorate 90(vs_TEXCOORD0) Location 1
        //Decorate 92 Location 2
        //2: TypeVoid
        //3: TypeFunction 2
        //6: TypeFloat 32
        //7: TypeVector 6(float) 4
        //8: TypePointer Private 7(fvec4)
        //9: 8(ptr) Variable Private
        //10: TypePointer Input 7(fvec4)
        //11: 10(ptr) Variable Input
        //14: TypeInt 32 0
        //15: 14(int) Constant 4
        //16: TypeArray 7(fvec4) 15
        //17: TypeArray 7(fvec4) 15
        //18: TypeStruct 16 17 7(fvec4) 7(fvec4)
        //19: TypePointer Uniform 18(struct)
        //20: 19(ptr) Variable Uniform
        //21: TypeInt 32 1
        //22: 21(int) Constant 0
        //23: 21(int) Constant 1
        //24: TypePointer Uniform 7(fvec4)
        //35: 21(int) Constant 2
        //44: 21(int) Constant 3
        //48: 8(ptr) Variable Private
        //68: 14(int) Constant 1
        //69: TypeArray 6(float) 68
        //70: TypeStruct 7(fvec4) 6(float) 69
        //71: TypePointer Output 70(struct)
        //72: 71(ptr) Variable Output
        //80: TypePointer Output 7(fvec4)
        //82: 80(ptr) Variable Output
        //83: 10(ptr) Variable Input
        //88: TypeVector 6(float) 2
        //89: TypePointer Output 88(fvec2)
        //90(vs_TEXCOORD0): 89(ptr) Variable Output
        //91: TypePointer Input 88(fvec2)
        //92: 91(ptr) Variable Input
        //102: TypePointer Output 6(float)
        //108: TypePointer Function 7(fvec4)
        //110: TypeVector 21(int) 4
        //111: TypePointer Function 110(ivec4)
        //113: TypeBool
        //114: TypeVector 113(bool) 4
        //115: TypePointer Function 114(bvec4)
        //117: TypeVector 14(int) 4
        //118: TypePointer Function 117(ivec4)
        //4: 2 Function None 3
        //5: Label
        //109: 108(ptr) Variable Function
        //112: 111(ptr) Variable Function
        //116: 115(ptr) Variable Function
        //119: 118(ptr) Variable Function
        //12: 7(fvec4) Load 11
        //13: 7(fvec4) VectorShuffle 12 12 1 1 1 1
        //25: 24(ptr) AccessChain 20 22 23
        //26: 7(fvec4) Load 25
        //27: 7(fvec4) FMul 13 26
        //Store 9 27
        //28: 24(ptr) AccessChain 20 22 22
        //29: 7(fvec4) Load 28
        //30: 7(fvec4) Load 11
        //31: 7(fvec4) VectorShuffle 30 30 0 0 0 0
        //32: 7(fvec4) FMul 29 31
        //33: 7(fvec4) Load 9
        //34: 7(fvec4) FAdd 32 33
        //Store 9 34
        //36: 24(ptr) AccessChain 20 22 35
        //37: 7(fvec4) Load 36
        //38: 7(fvec4) Load 11
        //39: 7(fvec4) VectorShuffle 38 38 2 2 2 2
        //40: 7(fvec4) FMul 37 39
        //41: 7(fvec4) Load 9
        //42: 7(fvec4) FAdd 40 41
        //Store 9 42
        //43: 7(fvec4) Load 9
        //45: 24(ptr) AccessChain 20 22 44
        //46: 7(fvec4) Load 45
        //47: 7(fvec4) FAdd 43 46
        //Store 9 47
        //49: 7(fvec4) Load 9
        //50: 7(fvec4) VectorShuffle 49 49 1 1 1 1
        //51: 24(ptr) AccessChain 20 23 23
        //52: 7(fvec4) Load 51
        //53: 7(fvec4) FMul 50 52
        //Store 48 53
        //54: 24(ptr) AccessChain 20 23 22
        //55: 7(fvec4) Load 54
        //56: 7(fvec4) Load 9
        //57: 7(fvec4) VectorShuffle 56 56 0 0 0 0
        //58: 7(fvec4) FMul 55 57
        //59: 7(fvec4) Load 48
        //60: 7(fvec4) FAdd 58 59
        //Store 48 60
        //61: 24(ptr) AccessChain 20 23 35
        //62: 7(fvec4) Load 61
        //63: 7(fvec4) Load 9
        //64: 7(fvec4) VectorShuffle 63 63 2 2 2 2
        //65: 7(fvec4) FMul 62 64
        //66: 7(fvec4) Load 48
        //67: 7(fvec4) FAdd 65 66
        //Store 48 67
        //73: 24(ptr) AccessChain 20 23 44
        //74: 7(fvec4) Load 73
        //75: 7(fvec4) Load 9
        //76: 7(fvec4) VectorShuffle 75 75 3 3 3 3
        //77: 7(fvec4) FMul 74 76
        //78: 7(fvec4) Load 48
        //79: 7(fvec4) FAdd 77 78
        //81: 80(ptr) AccessChain 72 22
        //Store 81 79
        //84: 7(fvec4) Load 83
        //85: 24(ptr) AccessChain 20 35
        //86: 7(fvec4) Load 85
        //87: 7(fvec4) FMul 84 86
        //Store 82 87
        //93: 88(fvec2) Load 92
        //94: 24(ptr) AccessChain 20 44
        //95: 7(fvec4) Load 94
        //96: 88(fvec2) VectorShuffle 95 95 0 1
        //97: 88(fvec2) FMul 93 96
        //98: 24(ptr) AccessChain 20 44
        //99: 7(fvec4) Load 98
        //100: 88(fvec2) VectorShuffle 99 99 2 3
        //101: 88(fvec2) FAdd 97 100
        //Store 90(vs_TEXCOORD0) 101
        //103: 102(ptr) AccessChain 72 22 68
        //104: 6(float) Load 103
        //105: 6(float) FNegate 104
        //106: 102(ptr) AccessChain 72 22 68
        //Store 106 105
        //Return
        //FunctionEnd
        //
        //Disassembly for Fragment:
        //// Module Version 10000
        //// Generated by (magic number): 80006
        //// Id's are bound by 68
        //
        //Capability Shader
        //1: ExtInstImport "GLSL.std.450"
        //MemoryModel Logical GLSL450
        //EntryPoint Fragment 4 "main" 11 28 35
        //ExecutionMode 4 OriginUpperLeft
        //Name 28 "vs_TEXCOORD0"
        //Decorate 11 RelaxedPrecision
        //Decorate 11 Location 0
        //Decorate 12 RelaxedPrecision
        //Decorate 13 RelaxedPrecision
        //Decorate 14 RelaxedPrecision
        //Decorate 15 RelaxedPrecision
        //Decorate 18 RelaxedPrecision
        //Decorate 18 DescriptorSet 0
        //Decorate 18 Binding 1
        //Decorate 19 RelaxedPrecision
        //Decorate 22 RelaxedPrecision
        //Decorate 22 DescriptorSet 0
        //Decorate 22 Binding 0
        //Decorate 23 RelaxedPrecision
        //Decorate 28(vs_TEXCOORD0) Location 1
        //Decorate 32 RelaxedPrecision
        //Decorate 35 RelaxedPrecision
        //Decorate 35 Location 0
        //Decorate 44 RelaxedPrecision
        //Decorate 47 RelaxedPrecision
        //2: TypeVoid
        //3: TypeFunction 2
        //6: TypeFloat 32
        //7: TypeVector 6(float) 4
        //8: TypePointer Private 7(fvec4)
        //9: 8(ptr) Variable Private
        //10: TypePointer Input 7(fvec4)
        //11: 10(ptr) Variable Input
        //15: 8(ptr) Variable Private
        //16: TypeImage 6(float) 2D sampled format:Unknown
        //17: TypePointer UniformConstant 16
        //18: 17(ptr) Variable UniformConstant
        //20: TypeSampler
        //21: TypePointer UniformConstant 20
        //22: 21(ptr) Variable UniformConstant
        //24: TypeSampledImage 16
        //26: TypeVector 6(float) 2
        //27: TypePointer Input 26(fvec2)
        //28(vs_TEXCOORD0): 27(ptr) Variable Input
        //34: TypePointer Output 7(fvec4)
        //35: 34(ptr) Variable Output
        //36: TypeInt 32 0
        //37: 36(int) Constant 3
        //38: TypePointer Private 6(float)
        //41: TypePointer Output 6(float)
        //45: 6(float) Constant 0
        //46: 6(float) Constant 1065353216
        //49: TypeVector 6(float) 3
        //55: TypePointer Function 7(fvec4)
        //57: TypeInt 32 1
        //58: TypeVector 57(int) 4
        //59: TypePointer Function 58(ivec4)
        //61: TypeBool
        //62: TypeVector 61(bool) 4
        //63: TypePointer Function 62(bvec4)
        //65: TypeVector 36(int) 4
        //66: TypePointer Function 65(ivec4)
        //4: 2 Function None 3
        //5: Label
        //56: 55(ptr) Variable Function
        //60: 59(ptr) Variable Function
        //64: 63(ptr) Variable Function
        //67: 66(ptr) Variable Function
        //12: 7(fvec4) Load 11
        //13: 7(fvec4) Load 11
        //14: 7(fvec4) FAdd 12 13
        //Store 9 14
        //19: 16 Load 18
        //23: 20 Load 22
        //25: 24 SampledImage 19 23
        //29: 26(fvec2) Load 28(vs_TEXCOORD0)
        //30: 7(fvec4) ImageSampleImplicitLod 25 29
        //Store 15 30
        //31: 7(fvec4) Load 9
        //32: 7(fvec4) Load 15
        //33: 7(fvec4) FMul 31 32
        //Store 9 33
        //39: 38(ptr) AccessChain 9 37
        //40: 6(float) Load 39
        //42: 41(ptr) AccessChain 35 37
        //Store 42 40
        //43: 41(ptr) AccessChain 35 37
        //44: 6(float) Load 43
        //47: 6(float) ExtInst 1(GLSL.std.450) 43(FClamp) 44 45 46
        //48: 41(ptr) AccessChain 35 37
        //Store 48 47
        //50: 7(fvec4) Load 9
        //51: 49(fvec3) VectorShuffle 50 50 0 1 2
        //52: 7(fvec4) Load 35
        //53: 7(fvec4) VectorShuffle 52 51 4 5 6 3
        //Store 35 53
        //Return
        //FunctionEnd
        //
        //Disassembly for Hull:
        //Not present.
        //
        //
        //
        ////////////////////////////////////////////////////////
        //Keywords: <none>
        //-- Hardware tier variant: Tier 2
        //-- Vertex shader for "vulkan":
        //Uses vertex data channel "Vertex"
        //Uses vertex data channel "Color"
        //Uses vertex data channel "TexCoord0"
        //
        //Set 2D Texture "_MainTex" to set: 0, binding: 1, used in: Fragment using sampler in set: 0, binding: 0, used in: Fragment
        //
        //Constant Buffer "VGlobals1490469128" (160 bytes) on set: 1, binding: 0, used in: Vertex {
        //Matrix4x4 unity_MatrixVP at 64
        //Matrix4x4 unity_ObjectToWorld at 0
        //Vector4 _MainTex_ST at 144
        //Vector4 _TintColor at 128
        //}
        //
        //Shader Disassembly:
        //Disassembly for Vertex:
        //// Module Version 10000
        //// Generated by (magic number): 80006
        //// Id's are bound by 120
        //
        //Capability Shader
        //1: ExtInstImport "GLSL.std.450"
        //MemoryModel Logical GLSL450
        //EntryPoint Vertex 4 "main" 11 72 82 83 90 92
        //Name 90 "vs_TEXCOORD0"
        //Decorate 11 Location 0
        //Decorate 16 ArrayStride 16
        //Decorate 17 ArrayStride 16
        //MemberDecorate 18 0 Offset 0
        //MemberDecorate 18 1 Offset 64
        //MemberDecorate 18 2 RelaxedPrecision
        //MemberDecorate 18 2 Offset 128
        //MemberDecorate 18 3 Offset 144
        //Decorate 18 Block
        //Decorate 20 DescriptorSet 1
        //Decorate 20 Binding 0
        //MemberDecorate 70 0 BuiltIn Position
        //MemberDecorate 70 1 BuiltIn PointSize
        //MemberDecorate 70 2 BuiltIn ClipDistance
        //Decorate 70 Block
        //Decorate 82 RelaxedPrecision
        //Decorate 82 Location 0
        //Decorate 83 RelaxedPrecision
        //Decorate 83 Location 1
        //Decorate 84 RelaxedPrecision
        //Decorate 86 RelaxedPrecision
        //Decorate 87 RelaxedPrecision
        //Decorate 90(vs_TEXCOORD0) Location 1
        //Decorate 92 Location 2
        //2: TypeVoid
        //3: TypeFunction 2
        //6: TypeFloat 32
        //7: TypeVector 6(float) 4
        //8: TypePointer Private 7(fvec4)
        //9: 8(ptr) Variable Private
        //10: TypePointer Input 7(fvec4)
        //11: 10(ptr) Variable Input
        //14: TypeInt 32 0
        //15: 14(int) Constant 4
        //16: TypeArray 7(fvec4) 15
        //17: TypeArray 7(fvec4) 15
        //18: TypeStruct 16 17 7(fvec4) 7(fvec4)
        //19: TypePointer Uniform 18(struct)
        //20: 19(ptr) Variable Uniform
        //21: TypeInt 32 1
        //22: 21(int) Constant 0
        //23: 21(int) Constant 1
        //24: TypePointer Uniform 7(fvec4)
        //35: 21(int) Constant 2
        //44: 21(int) Constant 3
        //48: 8(ptr) Variable Private
        //68: 14(int) Constant 1
        //69: TypeArray 6(float) 68
        //70: TypeStruct 7(fvec4) 6(float) 69
        //71: TypePointer Output 70(struct)
        //72: 71(ptr) Variable Output
        //80: TypePointer Output 7(fvec4)
        //82: 80(ptr) Variable Output
        //83: 10(ptr) Variable Input
        //88: TypeVector 6(float) 2
        //89: TypePointer Output 88(fvec2)
        //90(vs_TEXCOORD0): 89(ptr) Variable Output
        //91: TypePointer Input 88(fvec2)
        //92: 91(ptr) Variable Input
        //102: TypePointer Output 6(float)
        //108: TypePointer Function 7(fvec4)
        //110: TypeVector 21(int) 4
        //111: TypePointer Function 110(ivec4)
        //113: TypeBool
        //114: TypeVector 113(bool) 4
        //115: TypePointer Function 114(bvec4)
        //117: TypeVector 14(int) 4
        //118: TypePointer Function 117(ivec4)
        //4: 2 Function None 3
        //5: Label
        //109: 108(ptr) Variable Function
        //112: 111(ptr) Variable Function
        //116: 115(ptr) Variable Function
        //119: 118(ptr) Variable Function
        //12: 7(fvec4) Load 11
        //13: 7(fvec4) VectorShuffle 12 12 1 1 1 1
        //25: 24(ptr) AccessChain 20 22 23
        //26: 7(fvec4) Load 25
        //27: 7(fvec4) FMul 13 26
        //Store 9 27
        //28: 24(ptr) AccessChain 20 22 22
        //29: 7(fvec4) Load 28
        //30: 7(fvec4) Load 11
        //31: 7(fvec4) VectorShuffle 30 30 0 0 0 0
        //32: 7(fvec4) FMul 29 31
        //33: 7(fvec4) Load 9
        //34: 7(fvec4) FAdd 32 33
        //Store 9 34
        //36: 24(ptr) AccessChain 20 22 35
        //37: 7(fvec4) Load 36
        //38: 7(fvec4) Load 11
        //39: 7(fvec4) VectorShuffle 38 38 2 2 2 2
        //40: 7(fvec4) FMul 37 39
        //41: 7(fvec4) Load 9
        //42: 7(fvec4) FAdd 40 41
        //Store 9 42
        //43: 7(fvec4) Load 9
        //45: 24(ptr) AccessChain 20 22 44
        //46: 7(fvec4) Load 45
        //47: 7(fvec4) FAdd 43 46
        //Store 9 47
        //49: 7(fvec4) Load 9
        //50: 7(fvec4) VectorShuffle 49 49 1 1 1 1
        //51: 24(ptr) AccessChain 20 23 23
        //52: 7(fvec4) Load 51
        //53: 7(fvec4) FMul 50 52
        //Store 48 53
        //54: 24(ptr) AccessChain 20 23 22
        //55: 7(fvec4) Load 54
        //56: 7(fvec4) Load 9
        //57: 7(fvec4) VectorShuffle 56 56 0 0 0 0
        //58: 7(fvec4) FMul 55 57
        //59: 7(fvec4) Load 48
        //60: 7(fvec4) FAdd 58 59
        //Store 48 60
        //61: 24(ptr) AccessChain 20 23 35
        //62: 7(fvec4) Load 61
        //63: 7(fvec4) Load 9
        //64: 7(fvec4) VectorShuffle 63 63 2 2 2 2
        //65: 7(fvec4) FMul 62 64
        //66: 7(fvec4) Load 48
        //67: 7(fvec4) FAdd 65 66
        //Store 48 67
        //73: 24(ptr) AccessChain 20 23 44
        //74: 7(fvec4) Load 73
        //75: 7(fvec4) Load 9
        //76: 7(fvec4) VectorShuffle 75 75 3 3 3 3
        //77: 7(fvec4) FMul 74 76
        //78: 7(fvec4) Load 48
        //79: 7(fvec4) FAdd 77 78
        //81: 80(ptr) AccessChain 72 22
        //Store 81 79
        //84: 7(fvec4) Load 83
        //85: 24(ptr) AccessChain 20 35
        //86: 7(fvec4) Load 85
        //87: 7(fvec4) FMul 84 86
        //Store 82 87
        //93: 88(fvec2) Load 92
        //94: 24(ptr) AccessChain 20 44
        //95: 7(fvec4) Load 94
        //96: 88(fvec2) VectorShuffle 95 95 0 1
        //97: 88(fvec2) FMul 93 96
        //98: 24(ptr) AccessChain 20 44
        //99: 7(fvec4) Load 98
        //100: 88(fvec2) VectorShuffle 99 99 2 3
        //101: 88(fvec2) FAdd 97 100
        //Store 90(vs_TEXCOORD0) 101
        //103: 102(ptr) AccessChain 72 22 68
        //104: 6(float) Load 103
        //105: 6(float) FNegate 104
        //106: 102(ptr) AccessChain 72 22 68
        //Store 106 105
        //Return
        //FunctionEnd
        //
        //Disassembly for Fragment:
        //// Module Version 10000
        //// Generated by (magic number): 80006
        //// Id's are bound by 68
        //
        //Capability Shader
        //1: ExtInstImport "GLSL.std.450"
        //MemoryModel Logical GLSL450
        //EntryPoint Fragment 4 "main" 11 28 35
        //ExecutionMode 4 OriginUpperLeft
        //Name 28 "vs_TEXCOORD0"
        //Decorate 11 RelaxedPrecision
        //Decorate 11 Location 0
        //Decorate 12 RelaxedPrecision
        //Decorate 13 RelaxedPrecision
        //Decorate 14 RelaxedPrecision
        //Decorate 15 RelaxedPrecision
        //Decorate 18 RelaxedPrecision
        //Decorate 18 DescriptorSet 0
        //Decorate 18 Binding 1
        //Decorate 19 RelaxedPrecision
        //Decorate 22 RelaxedPrecision
        //Decorate 22 DescriptorSet 0
        //Decorate 22 Binding 0
        //Decorate 23 RelaxedPrecision
        //Decorate 28(vs_TEXCOORD0) Location 1
        //Decorate 32 RelaxedPrecision
        //Decorate 35 RelaxedPrecision
        //Decorate 35 Location 0
        //Decorate 44 RelaxedPrecision
        //Decorate 47 RelaxedPrecision
        //2: TypeVoid
        //3: TypeFunction 2
        //6: TypeFloat 32
        //7: TypeVector 6(float) 4
        //8: TypePointer Private 7(fvec4)
        //9: 8(ptr) Variable Private
        //10: TypePointer Input 7(fvec4)
        //11: 10(ptr) Variable Input
        //15: 8(ptr) Variable Private
        //16: TypeImage 6(float) 2D sampled format:Unknown
        //17: TypePointer UniformConstant 16
        //18: 17(ptr) Variable UniformConstant
        //20: TypeSampler
        //21: TypePointer UniformConstant 20
        //22: 21(ptr) Variable UniformConstant
        //24: TypeSampledImage 16
        //26: TypeVector 6(float) 2
        //27: TypePointer Input 26(fvec2)
        //28(vs_TEXCOORD0): 27(ptr) Variable Input
        //34: TypePointer Output 7(fvec4)
        //35: 34(ptr) Variable Output
        //36: TypeInt 32 0
        //37: 36(int) Constant 3
        //38: TypePointer Private 6(float)
        //41: TypePointer Output 6(float)
        //45: 6(float) Constant 0
        //46: 6(float) Constant 1065353216
        //49: TypeVector 6(float) 3
        //55: TypePointer Function 7(fvec4)
        //57: TypeInt 32 1
        //58: TypeVector 57(int) 4
        //59: TypePointer Function 58(ivec4)
        //61: TypeBool
        //62: TypeVector 61(bool) 4
        //63: TypePointer Function 62(bvec4)
        //65: TypeVector 36(int) 4
        //66: TypePointer Function 65(ivec4)
        //4: 2 Function None 3
        //5: Label
        //56: 55(ptr) Variable Function
        //60: 59(ptr) Variable Function
        //64: 63(ptr) Variable Function
        //67: 66(ptr) Variable Function
        //12: 7(fvec4) Load 11
        //13: 7(fvec4) Load 11
        //14: 7(fvec4) FAdd 12 13
        //Store 9 14
        //19: 16 Load 18
        //23: 20 Load 22
        //25: 24 SampledImage 19 23
        //29: 26(fvec2) Load 28(vs_TEXCOORD0)
        //30: 7(fvec4) ImageSampleImplicitLod 25 29
        //Store 15 30
        //31: 7(fvec4) Load 9
        //32: 7(fvec4) Load 15
        //33: 7(fvec4) FMul 31 32
        //Store 9 33
        //39: 38(ptr) AccessChain 9 37
        //40: 6(float) Load 39
        //42: 41(ptr) AccessChain 35 37
        //Store 42 40
        //43: 41(ptr) AccessChain 35 37
        //44: 6(float) Load 43
        //47: 6(float) ExtInst 1(GLSL.std.450) 43(FClamp) 44 45 46
        //48: 41(ptr) AccessChain 35 37
        //Store 48 47
        //50: 7(fvec4) Load 9
        //51: 49(fvec3) VectorShuffle 50 50 0 1 2
        //52: 7(fvec4) Load 35
        //53: 7(fvec4) VectorShuffle 52 51 4 5 6 3
        //Store 35 53
        //Return
        //FunctionEnd
        //
        //Disassembly for Hull:
        //Not present.
        //
        //
        //
        ////////////////////////////////////////////////////////
        //Keywords: <none>
        //-- Hardware tier variant: Tier 3
        //-- Vertex shader for "vulkan":
        //Uses vertex data channel "Vertex"
        //Uses vertex data channel "Color"
        //Uses vertex data channel "TexCoord0"
        //
        //Set 2D Texture "_MainTex" to set: 0, binding: 1, used in: Fragment using sampler in set: 0, binding: 0, used in: Fragment
        //
        //Constant Buffer "VGlobals1490469128" (160 bytes) on set: 1, binding: 0, used in: Vertex {
        //Matrix4x4 unity_MatrixVP at 64
        //Matrix4x4 unity_ObjectToWorld at 0
        //Vector4 _MainTex_ST at 144
        //Vector4 _TintColor at 128
        //}
        //
        //Shader Disassembly:
        //Disassembly for Vertex:
        //// Module Version 10000
        //// Generated by (magic number): 80006
        //// Id's are bound by 120
        //
        //Capability Shader
        //1: ExtInstImport "GLSL.std.450"
        //MemoryModel Logical GLSL450
        //EntryPoint Vertex 4 "main" 11 72 82 83 90 92
        //Name 90 "vs_TEXCOORD0"
        //Decorate 11 Location 0
        //Decorate 16 ArrayStride 16
        //Decorate 17 ArrayStride 16
        //MemberDecorate 18 0 Offset 0
        //MemberDecorate 18 1 Offset 64
        //MemberDecorate 18 2 RelaxedPrecision
        //MemberDecorate 18 2 Offset 128
        //MemberDecorate 18 3 Offset 144
        //Decorate 18 Block
        //Decorate 20 DescriptorSet 1
        //Decorate 20 Binding 0
        //MemberDecorate 70 0 BuiltIn Position
        //MemberDecorate 70 1 BuiltIn PointSize
        //MemberDecorate 70 2 BuiltIn ClipDistance
        //Decorate 70 Block
        //Decorate 82 RelaxedPrecision
        //Decorate 82 Location 0
        //Decorate 83 RelaxedPrecision
        //Decorate 83 Location 1
        //Decorate 84 RelaxedPrecision
        //Decorate 86 RelaxedPrecision
        //Decorate 87 RelaxedPrecision
        //Decorate 90(vs_TEXCOORD0) Location 1
        //Decorate 92 Location 2
        //2: TypeVoid
        //3: TypeFunction 2
        //6: TypeFloat 32
        //7: TypeVector 6(float) 4
        //8: TypePointer Private 7(fvec4)
        //9: 8(ptr) Variable Private
        //10: TypePointer Input 7(fvec4)
        //11: 10(ptr) Variable Input
        //14: TypeInt 32 0
        //15: 14(int) Constant 4
        //16: TypeArray 7(fvec4) 15
        //17: TypeArray 7(fvec4) 15
        //18: TypeStruct 16 17 7(fvec4) 7(fvec4)
        //19: TypePointer Uniform 18(struct)
        //20: 19(ptr) Variable Uniform
        //21: TypeInt 32 1
        //22: 21(int) Constant 0
        //23: 21(int) Constant 1
        //24: TypePointer Uniform 7(fvec4)
        //35: 21(int) Constant 2
        //44: 21(int) Constant 3
        //48: 8(ptr) Variable Private
        //68: 14(int) Constant 1
        //69: TypeArray 6(float) 68
        //70: TypeStruct 7(fvec4) 6(float) 69
        //71: TypePointer Output 70(struct)
        //72: 71(ptr) Variable Output
        //80: TypePointer Output 7(fvec4)
        //82: 80(ptr) Variable Output
        //83: 10(ptr) Variable Input
        //88: TypeVector 6(float) 2
        //89: TypePointer Output 88(fvec2)
        //90(vs_TEXCOORD0): 89(ptr) Variable Output
        //91: TypePointer Input 88(fvec2)
        //92: 91(ptr) Variable Input
        //102: TypePointer Output 6(float)
        //108: TypePointer Function 7(fvec4)
        //110: TypeVector 21(int) 4
        //111: TypePointer Function 110(ivec4)
        //113: TypeBool
        //114: TypeVector 113(bool) 4
        //115: TypePointer Function 114(bvec4)
        //117: TypeVector 14(int) 4
        //118: TypePointer Function 117(ivec4)
        //4: 2 Function None 3
        //5: Label
        //109: 108(ptr) Variable Function
        //112: 111(ptr) Variable Function
        //116: 115(ptr) Variable Function
        //119: 118(ptr) Variable Function
        //12: 7(fvec4) Load 11
        //13: 7(fvec4) VectorShuffle 12 12 1 1 1 1
        //25: 24(ptr) AccessChain 20 22 23
        //26: 7(fvec4) Load 25
        //27: 7(fvec4) FMul 13 26
        //Store 9 27
        //28: 24(ptr) AccessChain 20 22 22
        //29: 7(fvec4) Load 28
        //30: 7(fvec4) Load 11
        //31: 7(fvec4) VectorShuffle 30 30 0 0 0 0
        //32: 7(fvec4) FMul 29 31
        //33: 7(fvec4) Load 9
        //34: 7(fvec4) FAdd 32 33
        //Store 9 34
        //36: 24(ptr) AccessChain 20 22 35
        //37: 7(fvec4) Load 36
        //38: 7(fvec4) Load 11
        //39: 7(fvec4) VectorShuffle 38 38 2 2 2 2
        //40: 7(fvec4) FMul 37 39
        //41: 7(fvec4) Load 9
        //42: 7(fvec4) FAdd 40 41
        //Store 9 42
        //43: 7(fvec4) Load 9
        //45: 24(ptr) AccessChain 20 22 44
        //46: 7(fvec4) Load 45
        //47: 7(fvec4) FAdd 43 46
        //Store 9 47
        //49: 7(fvec4) Load 9
        //50: 7(fvec4) VectorShuffle 49 49 1 1 1 1
        //51: 24(ptr) AccessChain 20 23 23
        //52: 7(fvec4) Load 51
        //53: 7(fvec4) FMul 50 52
        //Store 48 53
        //54: 24(ptr) AccessChain 20 23 22
        //55: 7(fvec4) Load 54
        //56: 7(fvec4) Load 9
        //57: 7(fvec4) VectorShuffle 56 56 0 0 0 0
        //58: 7(fvec4) FMul 55 57
        //59: 7(fvec4) Load 48
        //60: 7(fvec4) FAdd 58 59
        //Store 48 60
        //61: 24(ptr) AccessChain 20 23 35
        //62: 7(fvec4) Load 61
        //63: 7(fvec4) Load 9
        //64: 7(fvec4) VectorShuffle 63 63 2 2 2 2
        //65: 7(fvec4) FMul 62 64
        //66: 7(fvec4) Load 48
        //67: 7(fvec4) FAdd 65 66
        //Store 48 67
        //73: 24(ptr) AccessChain 20 23 44
        //74: 7(fvec4) Load 73
        //75: 7(fvec4) Load 9
        //76: 7(fvec4) VectorShuffle 75 75 3 3 3 3
        //77: 7(fvec4) FMul 74 76
        //78: 7(fvec4) Load 48
        //79: 7(fvec4) FAdd 77 78
        //81: 80(ptr) AccessChain 72 22
        //Store 81 79
        //84: 7(fvec4) Load 83
        //85: 24(ptr) AccessChain 20 35
        //86: 7(fvec4) Load 85
        //87: 7(fvec4) FMul 84 86
        //Store 82 87
        //93: 88(fvec2) Load 92
        //94: 24(ptr) AccessChain 20 44
        //95: 7(fvec4) Load 94
        //96: 88(fvec2) VectorShuffle 95 95 0 1
        //97: 88(fvec2) FMul 93 96
        //98: 24(ptr) AccessChain 20 44
        //99: 7(fvec4) Load 98
        //100: 88(fvec2) VectorShuffle 99 99 2 3
        //101: 88(fvec2) FAdd 97 100
        //Store 90(vs_TEXCOORD0) 101
        //103: 102(ptr) AccessChain 72 22 68
        //104: 6(float) Load 103
        //105: 6(float) FNegate 104
        //106: 102(ptr) AccessChain 72 22 68
        //Store 106 105
        //Return
        //FunctionEnd
        //
        //Disassembly for Fragment:
        //// Module Version 10000
        //// Generated by (magic number): 80006
        //// Id's are bound by 68
        //
        //Capability Shader
        //1: ExtInstImport "GLSL.std.450"
        //MemoryModel Logical GLSL450
        //EntryPoint Fragment 4 "main" 11 28 35
        //ExecutionMode 4 OriginUpperLeft
        //Name 28 "vs_TEXCOORD0"
        //Decorate 11 RelaxedPrecision
        //Decorate 11 Location 0
        //Decorate 12 RelaxedPrecision
        //Decorate 13 RelaxedPrecision
        //Decorate 14 RelaxedPrecision
        //Decorate 15 RelaxedPrecision
        //Decorate 18 RelaxedPrecision
        //Decorate 18 DescriptorSet 0
        //Decorate 18 Binding 1
        //Decorate 19 RelaxedPrecision
        //Decorate 22 RelaxedPrecision
        //Decorate 22 DescriptorSet 0
        //Decorate 22 Binding 0
        //Decorate 23 RelaxedPrecision
        //Decorate 28(vs_TEXCOORD0) Location 1
        //Decorate 32 RelaxedPrecision
        //Decorate 35 RelaxedPrecision
        //Decorate 35 Location 0
        //Decorate 44 RelaxedPrecision
        //Decorate 47 RelaxedPrecision
        //2: TypeVoid
        //3: TypeFunction 2
        //6: TypeFloat 32
        //7: TypeVector 6(float) 4
        //8: TypePointer Private 7(fvec4)
        //9: 8(ptr) Variable Private
        //10: TypePointer Input 7(fvec4)
        //11: 10(ptr) Variable Input
        //15: 8(ptr) Variable Private
        //16: TypeImage 6(float) 2D sampled format:Unknown
        //17: TypePointer UniformConstant 16
        //18: 17(ptr) Variable UniformConstant
        //20: TypeSampler
        //21: TypePointer UniformConstant 20
        //22: 21(ptr) Variable UniformConstant
        //24: TypeSampledImage 16
        //26: TypeVector 6(float) 2
        //27: TypePointer Input 26(fvec2)
        //28(vs_TEXCOORD0): 27(ptr) Variable Input
        //34: TypePointer Output 7(fvec4)
        //35: 34(ptr) Variable Output
        //36: TypeInt 32 0
        //37: 36(int) Constant 3
        //38: TypePointer Private 6(float)
        //41: TypePointer Output 6(float)
        //45: 6(float) Constant 0
        //46: 6(float) Constant 1065353216
        //49: TypeVector 6(float) 3
        //55: TypePointer Function 7(fvec4)
        //57: TypeInt 32 1
        //58: TypeVector 57(int) 4
        //59: TypePointer Function 58(ivec4)
        //61: TypeBool
        //62: TypeVector 61(bool) 4
        //63: TypePointer Function 62(bvec4)
        //65: TypeVector 36(int) 4
        //66: TypePointer Function 65(ivec4)
        //4: 2 Function None 3
        //5: Label
        //56: 55(ptr) Variable Function
        //60: 59(ptr) Variable Function
        //64: 63(ptr) Variable Function
        //67: 66(ptr) Variable Function
        //12: 7(fvec4) Load 11
        //13: 7(fvec4) Load 11
        //14: 7(fvec4) FAdd 12 13
        //Store 9 14
        //19: 16 Load 18
        //23: 20 Load 22
        //25: 24 SampledImage 19 23
        //29: 26(fvec2) Load 28(vs_TEXCOORD0)
        //30: 7(fvec4) ImageSampleImplicitLod 25 29
        //Store 15 30
        //31: 7(fvec4) Load 9
        //32: 7(fvec4) Load 15
        //33: 7(fvec4) FMul 31 32
        //Store 9 33
        //39: 38(ptr) AccessChain 9 37
        //40: 6(float) Load 39
        //42: 41(ptr) AccessChain 35 37
        //Store 42 40
        //43: 41(ptr) AccessChain 35 37
        //44: 6(float) Load 43
        //47: 6(float) ExtInst 1(GLSL.std.450) 43(FClamp) 44 45 46
        //48: 41(ptr) AccessChain 35 37
        //Store 48 47
        //50: 7(fvec4) Load 9
        //51: 49(fvec3) VectorShuffle 50 50 0 1 2
        //52: 7(fvec4) Load 35
        //53: 7(fvec4) VectorShuffle 52 51 4 5 6 3
        //Store 35 53
        //Return
        //FunctionEnd
        //
        //Disassembly for Hull:
        //Not present.
        //
        //
        //
        ////////////////////////////////////////////////////////
        //Keywords: SOFTPARTICLES_ON
        //-- Hardware tier variant: Tier 1
        //-- Vertex shader for "vulkan":
        //Uses vertex data channel "Vertex"
        //Uses vertex data channel "Color"
        //Uses vertex data channel "TexCoord0"
        //
        //Set 2D Texture "_CameraDepthTexture" to set: 0, binding: 2, used in: Fragment using sampler in set: 0, binding: 1, used in: Fragment
        //Set 2D Texture "_MainTex" to set: 0, binding: 3, used in: Fragment using sampler in set: 0, binding: 0, used in: Fragment
        //
        //Constant Buffer "PGlobals3348409916" (20 bytes) on set: 1, binding: 0, used in: Fragment {
        //Float _InvFade at 16
        //Vector4 _ZBufferParams at 0
        //}
        //Constant Buffer "VGlobals3348409916" (240 bytes) on set: 1, binding: 1, used in: Vertex {
        //Matrix4x4 unity_MatrixV at 80
        //Matrix4x4 unity_MatrixVP at 144
        //Matrix4x4 unity_ObjectToWorld at 16
        //Vector4 _MainTex_ST at 224
        //Vector4 _ProjectionParams at 0
        //Vector4 _TintColor at 208
        //}
        //
        //Shader Disassembly:
        //Disassembly for Vertex:
        //// Module Version 10000
        //// Generated by (magic number): 80006
        //// Id's are bound by 193
        //
        //Capability Shader
        //1: ExtInstImport "GLSL.std.450"
        //MemoryModel Logical GLSL450
        //EntryPoint Vertex 4 "main" 11 80 84 85 93 95 143
        //Name 93 "vs_TEXCOORD0"
        //Name 143 "vs_TEXCOORD2"
        //Decorate 11 Location 0
        //Decorate 16 ArrayStride 16
        //Decorate 17 ArrayStride 16
        //Decorate 18 ArrayStride 16
        //MemberDecorate 19 0 Offset 0
        //MemberDecorate 19 1 Offset 16
        //MemberDecorate 19 2 Offset 80
        //MemberDecorate 19 3 Offset 144
        //MemberDecorate 19 4 RelaxedPrecision
        //MemberDecorate 19 4 Offset 208
        //MemberDecorate 19 5 Offset 224
        //Decorate 19 Block
        //Decorate 21 DescriptorSet 1
        //Decorate 21 Binding 1
        //MemberDecorate 78 0 BuiltIn Position
        //MemberDecorate 78 1 BuiltIn PointSize
        //MemberDecorate 78 2 BuiltIn ClipDistance
        //Decorate 78 Block
        //Decorate 84 RelaxedPrecision
        //Decorate 84 Location 0
        //Decorate 85 RelaxedPrecision
        //Decorate 85 Location 1
        //Decorate 86 RelaxedPrecision
        //Decorate 89 RelaxedPrecision
        //Decorate 90 RelaxedPrecision
        //Decorate 93(vs_TEXCOORD0) Location 1
        //Decorate 95 Location 2
        //Decorate 143(vs_TEXCOORD2) Location 2
        //2: TypeVoid
        //3: TypeFunction 2
        //6: TypeFloat 32
        //7: TypeVector 6(float) 4
        //8: TypePointer Private 7(fvec4)
        //9: 8(ptr) Variable Private
        //10: TypePointer Input 7(fvec4)
        //11: 10(ptr) Variable Input
        //14: TypeInt 32 0
        //15: 14(int) Constant 4
        //16: TypeArray 7(fvec4) 15
        //17: TypeArray 7(fvec4) 15
        //18: TypeArray 7(fvec4) 15
        //19: TypeStruct 7(fvec4) 16 17 18 7(fvec4) 7(fvec4)
        //20: TypePointer Uniform 19(struct)
        //21: 20(ptr) Variable Uniform
        //22: TypeInt 32 1
        //23: 22(int) Constant 1
        //24: TypePointer Uniform 7(fvec4)
        //28: 22(int) Constant 0
        //36: 22(int) Constant 2
        //45: 22(int) Constant 3
        //49: 8(ptr) Variable Private
        //76: 14(int) Constant 1
        //77: TypeArray 6(float) 76
        //78: TypeStruct 7(fvec4) 6(float) 77
        //79: TypePointer Output 78(struct)
        //80: 79(ptr) Variable Output
        //82: TypePointer Output 7(fvec4)
        //84: 82(ptr) Variable Output
        //85: 10(ptr) Variable Input
        //87: 22(int) Constant 4
        //91: TypeVector 6(float) 2
        //92: TypePointer Output 91(fvec2)
        //93(vs_TEXCOORD0): 92(ptr) Variable Output
        //94: TypePointer Input 91(fvec2)
        //95: 94(ptr) Variable Input
        //97: 22(int) Constant 5
        //106: TypePointer Private 6(float)
        //107: 106(ptr) Variable Private
        //110: 14(int) Constant 2
        //111: TypePointer Uniform 6(float)
        //117: 14(int) Constant 0
        //135: 14(int) Constant 3
        //143(vs_TEXCOORD2): 82(ptr) Variable Output
        //147: TypePointer Output 6(float)
        //157: 6(float) Constant 1056964608
        //162: 91(fvec2) ConstantComposite 157 157
        //181: TypePointer Function 7(fvec4)
        //183: TypeVector 22(int) 4
        //184: TypePointer Function 183(ivec4)
        //186: TypeBool
        //187: TypeVector 186(bool) 4
        //188: TypePointer Function 187(bvec4)
        //190: TypeVector 14(int) 4
        //191: TypePointer Function 190(ivec4)
        //4: 2 Function None 3
        //5: Label
        //182: 181(ptr) Variable Function
        //185: 184(ptr) Variable Function
        //189: 188(ptr) Variable Function
        //192: 191(ptr) Variable Function
        //12: 7(fvec4) Load 11
        //13: 7(fvec4) VectorShuffle 12 12 1 1 1 1
        //25: 24(ptr) AccessChain 21 23 23
        //26: 7(fvec4) Load 25
        //27: 7(fvec4) FMul 13 26
        //Store 9 27
        //29: 24(ptr) AccessChain 21 23 28
        //30: 7(fvec4) Load 29
        //31: 7(fvec4) Load 11
        //32: 7(fvec4) VectorShuffle 31 31 0 0 0 0
        //33: 7(fvec4) FMul 30 32
        //34: 7(fvec4) Load 9
        //35: 7(fvec4) FAdd 33 34
        //Store 9 35
        //37: 24(ptr) AccessChain 21 23 36
        //38: 7(fvec4) Load 37
        //39: 7(fvec4) Load 11
        //40: 7(fvec4) VectorShuffle 39 39 2 2 2 2
        //41: 7(fvec4) FMul 38 40
        //42: 7(fvec4) Load 9
        //43: 7(fvec4) FAdd 41 42
        //Store 9 43
        //44: 7(fvec4) Load 9
        //46: 24(ptr) AccessChain 21 23 45
        //47: 7(fvec4) Load 46
        //48: 7(fvec4) FAdd 44 47
        //Store 9 48
        //50: 7(fvec4) Load 9
        //51: 7(fvec4) VectorShuffle 50 50 1 1 1 1
        //52: 24(ptr) AccessChain 21 45 23
        //53: 7(fvec4) Load 52
        //54: 7(fvec4) FMul 51 53
        //Store 49 54
        //55: 24(ptr) AccessChain 21 45 28
        //56: 7(fvec4) Load 55
        //57: 7(fvec4) Load 9
        //58: 7(fvec4) VectorShuffle 57 57 0 0 0 0
        //59: 7(fvec4) FMul 56 58
        //60: 7(fvec4) Load 49
        //61: 7(fvec4) FAdd 59 60
        //Store 49 61
        //62: 24(ptr) AccessChain 21 45 36
        //63: 7(fvec4) Load 62
        //64: 7(fvec4) Load 9
        //65: 7(fvec4) VectorShuffle 64 64 2 2 2 2
        //66: 7(fvec4) FMul 63 65
        //67: 7(fvec4) Load 49
        //68: 7(fvec4) FAdd 66 67
        //Store 49 68
        //69: 24(ptr) AccessChain 21 45 45
        //70: 7(fvec4) Load 69
        //71: 7(fvec4) Load 9
        //72: 7(fvec4) VectorShuffle 71 71 3 3 3 3
        //73: 7(fvec4) FMul 70 72
        //74: 7(fvec4) Load 49
        //75: 7(fvec4) FAdd 73 74
        //Store 49 75
        //81: 7(fvec4) Load 49
        //83: 82(ptr) AccessChain 80 28
        //Store 83 81
        //86: 7(fvec4) Load 85
        //88: 24(ptr) AccessChain 21 87
        //89: 7(fvec4) Load 88
        //90: 7(fvec4) FMul 86 89
        //Store 84 90
        //96: 91(fvec2) Load 95
        //98: 24(ptr) AccessChain 21 97
        //99: 7(fvec4) Load 98
        //100: 91(fvec2) VectorShuffle 99 99 0 1
        //101: 91(fvec2) FMul 96 100
        //102: 24(ptr) AccessChain 21 97
        //103: 7(fvec4) Load 102
        //104: 91(fvec2) VectorShuffle 103 103 2 3
        //105: 91(fvec2) FAdd 101 104
        //Store 93(vs_TEXCOORD0) 105
        //108: 106(ptr) AccessChain 9 76
        //109: 6(float) Load 108
        //112: 111(ptr) AccessChain 21 36 23 110
        //113: 6(float) Load 112
        //114: 6(float) FMul 109 113
        //Store 107 114
        //115: 111(ptr) AccessChain 21 36 28 110
        //116: 6(float) Load 115
        //118: 106(ptr) AccessChain 9 117
        //119: 6(float) Load 118
        //120: 6(float) FMul 116 119
        //121: 6(float) Load 107
        //122: 6(float) FAdd 120 121
        //123: 106(ptr) AccessChain 9 117
        //Store 123 122
        //124: 111(ptr) AccessChain 21 36 36 110
        //125: 6(float) Load 124
        //126: 106(ptr) AccessChain 9 110
        //127: 6(float) Load 126
        //128: 6(float) FMul 125 127
        //129: 106(ptr) AccessChain 9 117
        //130: 6(float) Load 129
        //131: 6(float) FAdd 128 130
        //132: 106(ptr) AccessChain 9 117
        //Store 132 131
        //133: 111(ptr) AccessChain 21 36 45 110
        //134: 6(float) Load 133
        //136: 106(ptr) AccessChain 9 135
        //137: 6(float) Load 136
        //138: 6(float) FMul 134 137
        //139: 106(ptr) AccessChain 9 117
        //140: 6(float) Load 139
        //141: 6(float) FAdd 138 140
        //142: 106(ptr) AccessChain 9 117
        //Store 142 141
        //144: 106(ptr) AccessChain 9 117
        //145: 6(float) Load 144
        //146: 6(float) FNegate 145
        //148: 147(ptr) AccessChain 143(vs_TEXCOORD2) 110
        //Store 148 146
        //149: 106(ptr) AccessChain 49 76
        //150: 6(float) Load 149
        //151: 111(ptr) AccessChain 21 28 117
        //152: 6(float) Load 151
        //153: 6(float) FMul 150 152
        //154: 106(ptr) AccessChain 9 117
        //Store 154 153
        //155: 106(ptr) AccessChain 9 117
        //156: 6(float) Load 155
        //158: 6(float) FMul 156 157
        //159: 106(ptr) AccessChain 9 135
        //Store 159 158
        //160: 7(fvec4) Load 49
        //161: 91(fvec2) VectorShuffle 160 160 0 3
        //163: 91(fvec2) FMul 161 162
        //164: 7(fvec4) Load 9
        //165: 7(fvec4) VectorShuffle 164 163 4 1 5 3
        //Store 9 165
        //166: 106(ptr) AccessChain 49 135
        //167: 6(float) Load 166
        //168: 147(ptr) AccessChain 143(vs_TEXCOORD2) 135
        //Store 168 167
        //169: 7(fvec4) Load 9
        //170: 91(fvec2) VectorShuffle 169 169 2 2
        //171: 7(fvec4) Load 9
        //172: 91(fvec2) VectorShuffle 171 171 0 3
        //173: 91(fvec2) FAdd 170 172
        //174: 7(fvec4) Load 143(vs_TEXCOORD2)
        //175: 7(fvec4) VectorShuffle 174 173 4 5 2 3
        //Store 143(vs_TEXCOORD2) 175
        //176: 147(ptr) AccessChain 80 28 76
        //177: 6(float) Load 176
        //178: 6(float) FNegate 177
        //179: 147(ptr) AccessChain 80 28 76
        //Store 179 178
        //Return
        //FunctionEnd
        //
        //Disassembly for Fragment:
        //// Module Version 10000
        //// Generated by (magic number): 80006
        //// Id's are bound by 135
        //
        //Capability Shader
        //1: ExtInstImport "GLSL.std.450"
        //MemoryModel Logical GLSL450
        //EntryPoint Fragment 4 "main" 11 80 102 109
        //ExecutionMode 4 OriginUpperLeft
        //Name 11 "vs_TEXCOORD2"
        //Name 102 "vs_TEXCOORD0"
        //Decorate 11(vs_TEXCOORD2) Location 2
        //Decorate 22 DescriptorSet 0
        //Decorate 22 Binding 2
        //Decorate 26 DescriptorSet 0
        //Decorate 26 Binding 1
        //MemberDecorate 38 0 Offset 0
        //MemberDecorate 38 1 Offset 16
        //Decorate 38 Block
        //Decorate 40 DescriptorSet 1
        //Decorate 40 Binding 0
        //Decorate 80 RelaxedPrecision
        //Decorate 80 Location 0
        //Decorate 81 RelaxedPrecision
        //Decorate 82 RelaxedPrecision
        //Decorate 88 RelaxedPrecision
        //Decorate 89 RelaxedPrecision
        //Decorate 90 RelaxedPrecision
        //Decorate 91 RelaxedPrecision
        //Decorate 92 RelaxedPrecision
        //Decorate 95 RelaxedPrecision
        //Decorate 96 RelaxedPrecision
        //Decorate 96 DescriptorSet 0
        //Decorate 96 Binding 3
        //Decorate 97 RelaxedPrecision
        //Decorate 98 RelaxedPrecision
        //Decorate 98 DescriptorSet 0
        //Decorate 98 Binding 0
        //Decorate 99 RelaxedPrecision
        //Decorate 102(vs_TEXCOORD0) Location 1
        //Decorate 106 RelaxedPrecision
        //Decorate 109 RelaxedPrecision
        //Decorate 109 Location 0
        //Decorate 115 RelaxedPrecision
        //Decorate 116 RelaxedPrecision
        //2: TypeVoid
        //3: TypeFunction 2
        //6: TypeFloat 32
        //7: TypeVector 6(float) 4
        //8: TypePointer Private 7(fvec4)
        //9: 8(ptr) Variable Private
        //10: TypePointer Input 7(fvec4)
        //11(vs_TEXCOORD2): 10(ptr) Variable Input
        //12: TypeVector 6(float) 2
        //20: TypeImage 6(float) 2D sampled format:Unknown
        //21: TypePointer UniformConstant 20
        //22: 21(ptr) Variable UniformConstant
        //24: TypeSampler
        //25: TypePointer UniformConstant 24
        //26: 25(ptr) Variable UniformConstant
        //28: TypeSampledImage 20
        //33: TypeInt 32 0
        //34: 33(int) Constant 0
        //36: TypePointer Private 6(float)
        //38: TypeStruct 7(fvec4) 6(float)
        //39: TypePointer Uniform 38(struct)
        //40: 39(ptr) Variable Uniform
        //41: TypeInt 32 1
        //42: 41(int) Constant 0
        //43: 33(int) Constant 2
        //44: TypePointer Uniform 6(float)
        //50: 33(int) Constant 3
        //55: 6(float) Constant 1065353216
        //62: TypePointer Input 6(float)
        //70: 41(int) Constant 1
        //77: 6(float) Constant 0
        //80: 10(ptr) Variable Input
        //87: TypeVector 6(float) 3
        //95: 8(ptr) Variable Private
        //96: 21(ptr) Variable UniformConstant
        //98: 25(ptr) Variable UniformConstant
        //101: TypePointer Input 12(fvec2)
        //102(vs_TEXCOORD0): 101(ptr) Variable Input
        //108: TypePointer Output 7(fvec4)
        //109: 108(ptr) Variable Output
        //112: TypePointer Output 6(float)
        //123: TypePointer Function 7(fvec4)
        //125: TypeVector 41(int) 4
        //126: TypePointer Function 125(ivec4)
        //128: TypeBool
        //129: TypeVector 128(bool) 4
        //130: TypePointer Function 129(bvec4)
        //132: TypeVector 33(int) 4
        //133: TypePointer Function 132(ivec4)
        //4: 2 Function None 3
        //5: Label
        //124: 123(ptr) Variable Function
        //127: 126(ptr) Variable Function
        //131: 130(ptr) Variable Function
        //134: 133(ptr) Variable Function
        //13: 7(fvec4) Load 11(vs_TEXCOORD2)
        //14: 12(fvec2) VectorShuffle 13 13 0 1
        //15: 7(fvec4) Load 11(vs_TEXCOORD2)
        //16: 12(fvec2) VectorShuffle 15 15 3 3
        //17: 12(fvec2) FDiv 14 16
        //18: 7(fvec4) Load 9
        //19: 7(fvec4) VectorShuffle 18 17 4 5 2 3
        //Store 9 19
        //23: 20 Load 22
        //27: 24 Load 26
        //29: 28 SampledImage 23 27
        //30: 7(fvec4) Load 9
        //31: 12(fvec2) VectorShuffle 30 30 0 1
        //32: 7(fvec4) ImageSampleImplicitLod 29 31
        //35: 6(float) CompositeExtract 32 0
        //37: 36(ptr) AccessChain 9 34
        //Store 37 35
        //45: 44(ptr) AccessChain 40 42 43
        //46: 6(float) Load 45
        //47: 36(ptr) AccessChain 9 34
        //48: 6(float) Load 47
        //49: 6(float) FMul 46 48
        //51: 44(ptr) AccessChain 40 42 50
        //52: 6(float) Load 51
        //53: 6(float) FAdd 49 52
        //54: 36(ptr) AccessChain 9 34
        //Store 54 53
        //56: 36(ptr) AccessChain 9 34
        //57: 6(float) Load 56
        //58: 6(float) FDiv 55 57
        //59: 36(ptr) AccessChain 9 34
        //Store 59 58
        //60: 36(ptr) AccessChain 9 34
        //61: 6(float) Load 60
        //63: 62(ptr) AccessChain 11(vs_TEXCOORD2) 43
        //64: 6(float) Load 63
        //65: 6(float) FNegate 64
        //66: 6(float) FAdd 61 65
        //67: 36(ptr) AccessChain 9 34
        //Store 67 66
        //68: 36(ptr) AccessChain 9 34
        //69: 6(float) Load 68
        //71: 44(ptr) AccessChain 40 70
        //72: 6(float) Load 71
        //73: 6(float) FMul 69 72
        //74: 36(ptr) AccessChain 9 34
        //Store 74 73
        //75: 36(ptr) AccessChain 9 34
        //76: 6(float) Load 75
        //78: 6(float) ExtInst 1(GLSL.std.450) 43(FClamp) 76 77 55
        //79: 36(ptr) AccessChain 9 34
        //Store 79 78
        //81: 7(fvec4) Load 80
        //82: 12(fvec2) VectorShuffle 81 81 3 3
        //83: 7(fvec4) Load 9
        //84: 12(fvec2) VectorShuffle 83 83 0 0
        //85: 6(float) Dot 82 84
        //86: 36(ptr) AccessChain 9 50
        //Store 86 85
        //88: 7(fvec4) Load 80
        //89: 87(fvec3) VectorShuffle 88 88 0 1 2
        //90: 7(fvec4) Load 80
        //91: 87(fvec3) VectorShuffle 90 90 0 1 2
        //92: 87(fvec3) FAdd 89 91
        //93: 7(fvec4) Load 9
        //94: 7(fvec4) VectorShuffle 93 92 4 5 6 3
        //Store 9 94
        //97: 20 Load 96
        //99: 24 Load 98
        //100: 28 SampledImage 97 99
        //103: 12(fvec2) Load 102(vs_TEXCOORD0)
        //104: 7(fvec4) ImageSampleImplicitLod 100 103
        //Store 95 104
        //105: 7(fvec4) Load 9
        //106: 7(fvec4) Load 95
        //107: 7(fvec4) FMul 105 106
        //Store 9 107
        //110: 36(ptr) AccessChain 9 50
        //111: 6(float) Load 110
        //113: 112(ptr) AccessChain 109 50
        //Store 113 111
        //114: 112(ptr) AccessChain 109 50
        //115: 6(float) Load 114
        //116: 6(float) ExtInst 1(GLSL.std.450) 43(FClamp) 115 77 55
        //117: 112(ptr) AccessChain 109 50
        //Store 117 116
        //118: 7(fvec4) Load 9
        //119: 87(fvec3) VectorShuffle 118 118 0 1 2
        //120: 7(fvec4) Load 109
        //121: 7(fvec4) VectorShuffle 120 119 4 5 6 3
        //Store 109 121
        //Return
        //FunctionEnd
        //
        //Disassembly for Hull:
        //Not present.
        //
        //
        //
        ////////////////////////////////////////////////////////
        //Keywords: SOFTPARTICLES_ON
        //-- Hardware tier variant: Tier 2
        //-- Vertex shader for "vulkan":
        //Uses vertex data channel "Vertex"
        //Uses vertex data channel "Color"
        //Uses vertex data channel "TexCoord0"
        //
        //Set 2D Texture "_CameraDepthTexture" to set: 0, binding: 2, used in: Fragment using sampler in set: 0, binding: 1, used in: Fragment
        //Set 2D Texture "_MainTex" to set: 0, binding: 3, used in: Fragment using sampler in set: 0, binding: 0, used in: Fragment
        //
        //Constant Buffer "PGlobals3348409916" (20 bytes) on set: 1, binding: 0, used in: Fragment {
        //Float _InvFade at 16
        //Vector4 _ZBufferParams at 0
        //}
        //Constant Buffer "VGlobals3348409916" (240 bytes) on set: 1, binding: 1, used in: Vertex {
        //Matrix4x4 unity_MatrixV at 80
        //Matrix4x4 unity_MatrixVP at 144
        //Matrix4x4 unity_ObjectToWorld at 16
        //Vector4 _MainTex_ST at 224
        //Vector4 _ProjectionParams at 0
        //Vector4 _TintColor at 208
        //}
        //
        //Shader Disassembly:
        //Disassembly for Vertex:
        //// Module Version 10000
        //// Generated by (magic number): 80006
        //// Id's are bound by 193
        //
        //Capability Shader
        //1: ExtInstImport "GLSL.std.450"
        //MemoryModel Logical GLSL450
        //EntryPoint Vertex 4 "main" 11 80 84 85 93 95 143
        //Name 93 "vs_TEXCOORD0"
        //Name 143 "vs_TEXCOORD2"
        //Decorate 11 Location 0
        //Decorate 16 ArrayStride 16
        //Decorate 17 ArrayStride 16
        //Decorate 18 ArrayStride 16
        //MemberDecorate 19 0 Offset 0
        //MemberDecorate 19 1 Offset 16
        //MemberDecorate 19 2 Offset 80
        //MemberDecorate 19 3 Offset 144
        //MemberDecorate 19 4 RelaxedPrecision
        //MemberDecorate 19 4 Offset 208
        //MemberDecorate 19 5 Offset 224
        //Decorate 19 Block
        //Decorate 21 DescriptorSet 1
        //Decorate 21 Binding 1
        //MemberDecorate 78 0 BuiltIn Position
        //MemberDecorate 78 1 BuiltIn PointSize
        //MemberDecorate 78 2 BuiltIn ClipDistance
        //Decorate 78 Block
        //Decorate 84 RelaxedPrecision
        //Decorate 84 Location 0
        //Decorate 85 RelaxedPrecision
        //Decorate 85 Location 1
        //Decorate 86 RelaxedPrecision
        //Decorate 89 RelaxedPrecision
        //Decorate 90 RelaxedPrecision
        //Decorate 93(vs_TEXCOORD0) Location 1
        //Decorate 95 Location 2
        //Decorate 143(vs_TEXCOORD2) Location 2
        //2: TypeVoid
        //3: TypeFunction 2
        //6: TypeFloat 32
        //7: TypeVector 6(float) 4
        //8: TypePointer Private 7(fvec4)
        //9: 8(ptr) Variable Private
        //10: TypePointer Input 7(fvec4)
        //11: 10(ptr) Variable Input
        //14: TypeInt 32 0
        //15: 14(int) Constant 4
        //16: TypeArray 7(fvec4) 15
        //17: TypeArray 7(fvec4) 15
        //18: TypeArray 7(fvec4) 15
        //19: TypeStruct 7(fvec4) 16 17 18 7(fvec4) 7(fvec4)
        //20: TypePointer Uniform 19(struct)
        //21: 20(ptr) Variable Uniform
        //22: TypeInt 32 1
        //23: 22(int) Constant 1
        //24: TypePointer Uniform 7(fvec4)
        //28: 22(int) Constant 0
        //36: 22(int) Constant 2
        //45: 22(int) Constant 3
        //49: 8(ptr) Variable Private
        //76: 14(int) Constant 1
        //77: TypeArray 6(float) 76
        //78: TypeStruct 7(fvec4) 6(float) 77
        //79: TypePointer Output 78(struct)
        //80: 79(ptr) Variable Output
        //82: TypePointer Output 7(fvec4)
        //84: 82(ptr) Variable Output
        //85: 10(ptr) Variable Input
        //87: 22(int) Constant 4
        //91: TypeVector 6(float) 2
        //92: TypePointer Output 91(fvec2)
        //93(vs_TEXCOORD0): 92(ptr) Variable Output
        //94: TypePointer Input 91(fvec2)
        //95: 94(ptr) Variable Input
        //97: 22(int) Constant 5
        //106: TypePointer Private 6(float)
        //107: 106(ptr) Variable Private
        //110: 14(int) Constant 2
        //111: TypePointer Uniform 6(float)
        //117: 14(int) Constant 0
        //135: 14(int) Constant 3
        //143(vs_TEXCOORD2): 82(ptr) Variable Output
        //147: TypePointer Output 6(float)
        //157: 6(float) Constant 1056964608
        //162: 91(fvec2) ConstantComposite 157 157
        //181: TypePointer Function 7(fvec4)
        //183: TypeVector 22(int) 4
        //184: TypePointer Function 183(ivec4)
        //186: TypeBool
        //187: TypeVector 186(bool) 4
        //188: TypePointer Function 187(bvec4)
        //190: TypeVector 14(int) 4
        //191: TypePointer Function 190(ivec4)
        //4: 2 Function None 3
        //5: Label
        //182: 181(ptr) Variable Function
        //185: 184(ptr) Variable Function
        //189: 188(ptr) Variable Function
        //192: 191(ptr) Variable Function
        //12: 7(fvec4) Load 11
        //13: 7(fvec4) VectorShuffle 12 12 1 1 1 1
        //25: 24(ptr) AccessChain 21 23 23
        //26: 7(fvec4) Load 25
        //27: 7(fvec4) FMul 13 26
        //Store 9 27
        //29: 24(ptr) AccessChain 21 23 28
        //30: 7(fvec4) Load 29
        //31: 7(fvec4) Load 11
        //32: 7(fvec4) VectorShuffle 31 31 0 0 0 0
        //33: 7(fvec4) FMul 30 32
        //34: 7(fvec4) Load 9
        //35: 7(fvec4) FAdd 33 34
        //Store 9 35
        //37: 24(ptr) AccessChain 21 23 36
        //38: 7(fvec4) Load 37
        //39: 7(fvec4) Load 11
        //40: 7(fvec4) VectorShuffle 39 39 2 2 2 2
        //41: 7(fvec4) FMul 38 40
        //42: 7(fvec4) Load 9
        //43: 7(fvec4) FAdd 41 42
        //Store 9 43
        //44: 7(fvec4) Load 9
        //46: 24(ptr) AccessChain 21 23 45
        //47: 7(fvec4) Load 46
        //48: 7(fvec4) FAdd 44 47
        //Store 9 48
        //50: 7(fvec4) Load 9
        //51: 7(fvec4) VectorShuffle 50 50 1 1 1 1
        //52: 24(ptr) AccessChain 21 45 23
        //53: 7(fvec4) Load 52
        //54: 7(fvec4) FMul 51 53
        //Store 49 54
        //55: 24(ptr) AccessChain 21 45 28
        //56: 7(fvec4) Load 55
        //57: 7(fvec4) Load 9
        //58: 7(fvec4) VectorShuffle 57 57 0 0 0 0
        //59: 7(fvec4) FMul 56 58
        //60: 7(fvec4) Load 49
        //61: 7(fvec4) FAdd 59 60
        //Store 49 61
        //62: 24(ptr) AccessChain 21 45 36
        //63: 7(fvec4) Load 62
        //64: 7(fvec4) Load 9
        //65: 7(fvec4) VectorShuffle 64 64 2 2 2 2
        //66: 7(fvec4) FMul 63 65
        //67: 7(fvec4) Load 49
        //68: 7(fvec4) FAdd 66 67
        //Store 49 68
        //69: 24(ptr) AccessChain 21 45 45
        //70: 7(fvec4) Load 69
        //71: 7(fvec4) Load 9
        //72: 7(fvec4) VectorShuffle 71 71 3 3 3 3
        //73: 7(fvec4) FMul 70 72
        //74: 7(fvec4) Load 49
        //75: 7(fvec4) FAdd 73 74
        //Store 49 75
        //81: 7(fvec4) Load 49
        //83: 82(ptr) AccessChain 80 28
        //Store 83 81
        //86: 7(fvec4) Load 85
        //88: 24(ptr) AccessChain 21 87
        //89: 7(fvec4) Load 88
        //90: 7(fvec4) FMul 86 89
        //Store 84 90
        //96: 91(fvec2) Load 95
        //98: 24(ptr) AccessChain 21 97
        //99: 7(fvec4) Load 98
        //100: 91(fvec2) VectorShuffle 99 99 0 1
        //101: 91(fvec2) FMul 96 100
        //102: 24(ptr) AccessChain 21 97
        //103: 7(fvec4) Load 102
        //104: 91(fvec2) VectorShuffle 103 103 2 3
        //105: 91(fvec2) FAdd 101 104
        //Store 93(vs_TEXCOORD0) 105
        //108: 106(ptr) AccessChain 9 76
        //109: 6(float) Load 108
        //112: 111(ptr) AccessChain 21 36 23 110
        //113: 6(float) Load 112
        //114: 6(float) FMul 109 113
        //Store 107 114
        //115: 111(ptr) AccessChain 21 36 28 110
        //116: 6(float) Load 115
        //118: 106(ptr) AccessChain 9 117
        //119: 6(float) Load 118
        //120: 6(float) FMul 116 119
        //121: 6(float) Load 107
        //122: 6(float) FAdd 120 121
        //123: 106(ptr) AccessChain 9 117
        //Store 123 122
        //124: 111(ptr) AccessChain 21 36 36 110
        //125: 6(float) Load 124
        //126: 106(ptr) AccessChain 9 110
        //127: 6(float) Load 126
        //128: 6(float) FMul 125 127
        //129: 106(ptr) AccessChain 9 117
        //130: 6(float) Load 129
        //131: 6(float) FAdd 128 130
        //132: 106(ptr) AccessChain 9 117
        //Store 132 131
        //133: 111(ptr) AccessChain 21 36 45 110
        //134: 6(float) Load 133
        //136: 106(ptr) AccessChain 9 135
        //137: 6(float) Load 136
        //138: 6(float) FMul 134 137
        //139: 106(ptr) AccessChain 9 117
        //140: 6(float) Load 139
        //141: 6(float) FAdd 138 140
        //142: 106(ptr) AccessChain 9 117
        //Store 142 141
        //144: 106(ptr) AccessChain 9 117
        //145: 6(float) Load 144
        //146: 6(float) FNegate 145
        //148: 147(ptr) AccessChain 143(vs_TEXCOORD2) 110
        //Store 148 146
        //149: 106(ptr) AccessChain 49 76
        //150: 6(float) Load 149
        //151: 111(ptr) AccessChain 21 28 117
        //152: 6(float) Load 151
        //153: 6(float) FMul 150 152
        //154: 106(ptr) AccessChain 9 117
        //Store 154 153
        //155: 106(ptr) AccessChain 9 117
        //156: 6(float) Load 155
        //158: 6(float) FMul 156 157
        //159: 106(ptr) AccessChain 9 135
        //Store 159 158
        //160: 7(fvec4) Load 49
        //161: 91(fvec2) VectorShuffle 160 160 0 3
        //163: 91(fvec2) FMul 161 162
        //164: 7(fvec4) Load 9
        //165: 7(fvec4) VectorShuffle 164 163 4 1 5 3
        //Store 9 165
        //166: 106(ptr) AccessChain 49 135
        //167: 6(float) Load 166
        //168: 147(ptr) AccessChain 143(vs_TEXCOORD2) 135
        //Store 168 167
        //169: 7(fvec4) Load 9
        //170: 91(fvec2) VectorShuffle 169 169 2 2
        //171: 7(fvec4) Load 9
        //172: 91(fvec2) VectorShuffle 171 171 0 3
        //173: 91(fvec2) FAdd 170 172
        //174: 7(fvec4) Load 143(vs_TEXCOORD2)
        //175: 7(fvec4) VectorShuffle 174 173 4 5 2 3
        //Store 143(vs_TEXCOORD2) 175
        //176: 147(ptr) AccessChain 80 28 76
        //177: 6(float) Load 176
        //178: 6(float) FNegate 177
        //179: 147(ptr) AccessChain 80 28 76
        //Store 179 178
        //Return
        //FunctionEnd
        //
        //Disassembly for Fragment:
        //// Module Version 10000
        //// Generated by (magic number): 80006
        //// Id's are bound by 135
        //
        //Capability Shader
        //1: ExtInstImport "GLSL.std.450"
        //MemoryModel Logical GLSL450
        //EntryPoint Fragment 4 "main" 11 80 102 109
        //ExecutionMode 4 OriginUpperLeft
        //Name 11 "vs_TEXCOORD2"
        //Name 102 "vs_TEXCOORD0"
        //Decorate 11(vs_TEXCOORD2) Location 2
        //Decorate 22 DescriptorSet 0
        //Decorate 22 Binding 2
        //Decorate 26 DescriptorSet 0
        //Decorate 26 Binding 1
        //MemberDecorate 38 0 Offset 0
        //MemberDecorate 38 1 Offset 16
        //Decorate 38 Block
        //Decorate 40 DescriptorSet 1
        //Decorate 40 Binding 0
        //Decorate 80 RelaxedPrecision
        //Decorate 80 Location 0
        //Decorate 81 RelaxedPrecision
        //Decorate 82 RelaxedPrecision
        //Decorate 88 RelaxedPrecision
        //Decorate 89 RelaxedPrecision
        //Decorate 90 RelaxedPrecision
        //Decorate 91 RelaxedPrecision
        //Decorate 92 RelaxedPrecision
        //Decorate 95 RelaxedPrecision
        //Decorate 96 RelaxedPrecision
        //Decorate 96 DescriptorSet 0
        //Decorate 96 Binding 3
        //Decorate 97 RelaxedPrecision
        //Decorate 98 RelaxedPrecision
        //Decorate 98 DescriptorSet 0
        //Decorate 98 Binding 0
        //Decorate 99 RelaxedPrecision
        //Decorate 102(vs_TEXCOORD0) Location 1
        //Decorate 106 RelaxedPrecision
        //Decorate 109 RelaxedPrecision
        //Decorate 109 Location 0
        //Decorate 115 RelaxedPrecision
        //Decorate 116 RelaxedPrecision
        //2: TypeVoid
        //3: TypeFunction 2
        //6: TypeFloat 32
        //7: TypeVector 6(float) 4
        //8: TypePointer Private 7(fvec4)
        //9: 8(ptr) Variable Private
        //10: TypePointer Input 7(fvec4)
        //11(vs_TEXCOORD2): 10(ptr) Variable Input
        //12: TypeVector 6(float) 2
        //20: TypeImage 6(float) 2D sampled format:Unknown
        //21: TypePointer UniformConstant 20
        //22: 21(ptr) Variable UniformConstant
        //24: TypeSampler
        //25: TypePointer UniformConstant 24
        //26: 25(ptr) Variable UniformConstant
        //28: TypeSampledImage 20
        //33: TypeInt 32 0
        //34: 33(int) Constant 0
        //36: TypePointer Private 6(float)
        //38: TypeStruct 7(fvec4) 6(float)
        //39: TypePointer Uniform 38(struct)
        //40: 39(ptr) Variable Uniform
        //41: TypeInt 32 1
        //42: 41(int) Constant 0
        //43: 33(int) Constant 2
        //44: TypePointer Uniform 6(float)
        //50: 33(int) Constant 3
        //55: 6(float) Constant 1065353216
        //62: TypePointer Input 6(float)
        //70: 41(int) Constant 1
        //77: 6(float) Constant 0
        //80: 10(ptr) Variable Input
        //87: TypeVector 6(float) 3
        //95: 8(ptr) Variable Private
        //96: 21(ptr) Variable UniformConstant
        //98: 25(ptr) Variable UniformConstant
        //101: TypePointer Input 12(fvec2)
        //102(vs_TEXCOORD0): 101(ptr) Variable Input
        //108: TypePointer Output 7(fvec4)
        //109: 108(ptr) Variable Output
        //112: TypePointer Output 6(float)
        //123: TypePointer Function 7(fvec4)
        //125: TypeVector 41(int) 4
        //126: TypePointer Function 125(ivec4)
        //128: TypeBool
        //129: TypeVector 128(bool) 4
        //130: TypePointer Function 129(bvec4)
        //132: TypeVector 33(int) 4
        //133: TypePointer Function 132(ivec4)
        //4: 2 Function None 3
        //5: Label
        //124: 123(ptr) Variable Function
        //127: 126(ptr) Variable Function
        //131: 130(ptr) Variable Function
        //134: 133(ptr) Variable Function
        //13: 7(fvec4) Load 11(vs_TEXCOORD2)
        //14: 12(fvec2) VectorShuffle 13 13 0 1
        //15: 7(fvec4) Load 11(vs_TEXCOORD2)
        //16: 12(fvec2) VectorShuffle 15 15 3 3
        //17: 12(fvec2) FDiv 14 16
        //18: 7(fvec4) Load 9
        //19: 7(fvec4) VectorShuffle 18 17 4 5 2 3
        //Store 9 19
        //23: 20 Load 22
        //27: 24 Load 26
        //29: 28 SampledImage 23 27
        //30: 7(fvec4) Load 9
        //31: 12(fvec2) VectorShuffle 30 30 0 1
        //32: 7(fvec4) ImageSampleImplicitLod 29 31
        //35: 6(float) CompositeExtract 32 0
        //37: 36(ptr) AccessChain 9 34
        //Store 37 35
        //45: 44(ptr) AccessChain 40 42 43
        //46: 6(float) Load 45
        //47: 36(ptr) AccessChain 9 34
        //48: 6(float) Load 47
        //49: 6(float) FMul 46 48
        //51: 44(ptr) AccessChain 40 42 50
        //52: 6(float) Load 51
        //53: 6(float) FAdd 49 52
        //54: 36(ptr) AccessChain 9 34
        //Store 54 53
        //56: 36(ptr) AccessChain 9 34
        //57: 6(float) Load 56
        //58: 6(float) FDiv 55 57
        //59: 36(ptr) AccessChain 9 34
        //Store 59 58
        //60: 36(ptr) AccessChain 9 34
        //61: 6(float) Load 60
        //63: 62(ptr) AccessChain 11(vs_TEXCOORD2) 43
        //64: 6(float) Load 63
        //65: 6(float) FNegate 64
        //66: 6(float) FAdd 61 65
        //67: 36(ptr) AccessChain 9 34
        //Store 67 66
        //68: 36(ptr) AccessChain 9 34
        //69: 6(float) Load 68
        //71: 44(ptr) AccessChain 40 70
        //72: 6(float) Load 71
        //73: 6(float) FMul 69 72
        //74: 36(ptr) AccessChain 9 34
        //Store 74 73
        //75: 36(ptr) AccessChain 9 34
        //76: 6(float) Load 75
        //78: 6(float) ExtInst 1(GLSL.std.450) 43(FClamp) 76 77 55
        //79: 36(ptr) AccessChain 9 34
        //Store 79 78
        //81: 7(fvec4) Load 80
        //82: 12(fvec2) VectorShuffle 81 81 3 3
        //83: 7(fvec4) Load 9
        //84: 12(fvec2) VectorShuffle 83 83 0 0
        //85: 6(float) Dot 82 84
        //86: 36(ptr) AccessChain 9 50
        //Store 86 85
        //88: 7(fvec4) Load 80
        //89: 87(fvec3) VectorShuffle 88 88 0 1 2
        //90: 7(fvec4) Load 80
        //91: 87(fvec3) VectorShuffle 90 90 0 1 2
        //92: 87(fvec3) FAdd 89 91
        //93: 7(fvec4) Load 9
        //94: 7(fvec4) VectorShuffle 93 92 4 5 6 3
        //Store 9 94
        //97: 20 Load 96
        //99: 24 Load 98
        //100: 28 SampledImage 97 99
        //103: 12(fvec2) Load 102(vs_TEXCOORD0)
        //104: 7(fvec4) ImageSampleImplicitLod 100 103
        //Store 95 104
        //105: 7(fvec4) Load 9
        //106: 7(fvec4) Load 95
        //107: 7(fvec4) FMul 105 106
        //Store 9 107
        //110: 36(ptr) AccessChain 9 50
        //111: 6(float) Load 110
        //113: 112(ptr) AccessChain 109 50
        //Store 113 111
        //114: 112(ptr) AccessChain 109 50
        //115: 6(float) Load 114
        //116: 6(float) ExtInst 1(GLSL.std.450) 43(FClamp) 115 77 55
        //117: 112(ptr) AccessChain 109 50
        //Store 117 116
        //118: 7(fvec4) Load 9
        //119: 87(fvec3) VectorShuffle 118 118 0 1 2
        //120: 7(fvec4) Load 109
        //121: 7(fvec4) VectorShuffle 120 119 4 5 6 3
        //Store 109 121
        //Return
        //FunctionEnd
        //
        //Disassembly for Hull:
        //Not present.
        //
        //
        //
        ////////////////////////////////////////////////////////
        //Keywords: SOFTPARTICLES_ON
        //-- Hardware tier variant: Tier 3
        //-- Vertex shader for "vulkan":
        //Uses vertex data channel "Vertex"
        //Uses vertex data channel "Color"
        //Uses vertex data channel "TexCoord0"
        //
        //Set 2D Texture "_CameraDepthTexture" to set: 0, binding: 2, used in: Fragment using sampler in set: 0, binding: 1, used in: Fragment
        //Set 2D Texture "_MainTex" to set: 0, binding: 3, used in: Fragment using sampler in set: 0, binding: 0, used in: Fragment
        //
        //Constant Buffer "PGlobals3348409916" (20 bytes) on set: 1, binding: 0, used in: Fragment {
        //Float _InvFade at 16
        //Vector4 _ZBufferParams at 0
        //}
        //Constant Buffer "VGlobals3348409916" (240 bytes) on set: 1, binding: 1, used in: Vertex {
        //Matrix4x4 unity_MatrixV at 80
        //Matrix4x4 unity_MatrixVP at 144
        //Matrix4x4 unity_ObjectToWorld at 16
        //Vector4 _MainTex_ST at 224
        //Vector4 _ProjectionParams at 0
        //Vector4 _TintColor at 208
        //}
        //
        //Shader Disassembly:
        //Disassembly for Vertex:
        //// Module Version 10000
        //// Generated by (magic number): 80006
        //// Id's are bound by 193
        //
        //Capability Shader
        //1: ExtInstImport "GLSL.std.450"
        //MemoryModel Logical GLSL450
        //EntryPoint Vertex 4 "main" 11 80 84 85 93 95 143
        //Name 93 "vs_TEXCOORD0"
        //Name 143 "vs_TEXCOORD2"
        //Decorate 11 Location 0
        //Decorate 16 ArrayStride 16
        //Decorate 17 ArrayStride 16
        //Decorate 18 ArrayStride 16
        //MemberDecorate 19 0 Offset 0
        //MemberDecorate 19 1 Offset 16
        //MemberDecorate 19 2 Offset 80
        //MemberDecorate 19 3 Offset 144
        //MemberDecorate 19 4 RelaxedPrecision
        //MemberDecorate 19 4 Offset 208
        //MemberDecorate 19 5 Offset 224
        //Decorate 19 Block
        //Decorate 21 DescriptorSet 1
        //Decorate 21 Binding 1
        //MemberDecorate 78 0 BuiltIn Position
        //MemberDecorate 78 1 BuiltIn PointSize
        //MemberDecorate 78 2 BuiltIn ClipDistance
        //Decorate 78 Block
        //Decorate 84 RelaxedPrecision
        //Decorate 84 Location 0
        //Decorate 85 RelaxedPrecision
        //Decorate 85 Location 1
        //Decorate 86 RelaxedPrecision
        //Decorate 89 RelaxedPrecision
        //Decorate 90 RelaxedPrecision
        //Decorate 93(vs_TEXCOORD0) Location 1
        //Decorate 95 Location 2
        //Decorate 143(vs_TEXCOORD2) Location 2
        //2: TypeVoid
        //3: TypeFunction 2
        //6: TypeFloat 32
        //7: TypeVector 6(float) 4
        //8: TypePointer Private 7(fvec4)
        //9: 8(ptr) Variable Private
        //10: TypePointer Input 7(fvec4)
        //11: 10(ptr) Variable Input
        //14: TypeInt 32 0
        //15: 14(int) Constant 4
        //16: TypeArray 7(fvec4) 15
        //17: TypeArray 7(fvec4) 15
        //18: TypeArray 7(fvec4) 15
        //19: TypeStruct 7(fvec4) 16 17 18 7(fvec4) 7(fvec4)
        //20: TypePointer Uniform 19(struct)
        //21: 20(ptr) Variable Uniform
        //22: TypeInt 32 1
        //23: 22(int) Constant 1
        //24: TypePointer Uniform 7(fvec4)
        //28: 22(int) Constant 0
        //36: 22(int) Constant 2
        //45: 22(int) Constant 3
        //49: 8(ptr) Variable Private
        //76: 14(int) Constant 1
        //77: TypeArray 6(float) 76
        //78: TypeStruct 7(fvec4) 6(float) 77
        //79: TypePointer Output 78(struct)
        //80: 79(ptr) Variable Output
        //82: TypePointer Output 7(fvec4)
        //84: 82(ptr) Variable Output
        //85: 10(ptr) Variable Input
        //87: 22(int) Constant 4
        //91: TypeVector 6(float) 2
        //92: TypePointer Output 91(fvec2)
        //93(vs_TEXCOORD0): 92(ptr) Variable Output
        //94: TypePointer Input 91(fvec2)
        //95: 94(ptr) Variable Input
        //97: 22(int) Constant 5
        //106: TypePointer Private 6(float)
        //107: 106(ptr) Variable Private
        //110: 14(int) Constant 2
        //111: TypePointer Uniform 6(float)
        //117: 14(int) Constant 0
        //135: 14(int) Constant 3
        //143(vs_TEXCOORD2): 82(ptr) Variable Output
        //147: TypePointer Output 6(float)
        //157: 6(float) Constant 1056964608
        //162: 91(fvec2) ConstantComposite 157 157
        //181: TypePointer Function 7(fvec4)
        //183: TypeVector 22(int) 4
        //184: TypePointer Function 183(ivec4)
        //186: TypeBool
        //187: TypeVector 186(bool) 4
        //188: TypePointer Function 187(bvec4)
        //190: TypeVector 14(int) 4
        //191: TypePointer Function 190(ivec4)
        //4: 2 Function None 3
        //5: Label
        //182: 181(ptr) Variable Function
        //185: 184(ptr) Variable Function
        //189: 188(ptr) Variable Function
        //192: 191(ptr) Variable Function
        //12: 7(fvec4) Load 11
        //13: 7(fvec4) VectorShuffle 12 12 1 1 1 1
        //25: 24(ptr) AccessChain 21 23 23
        //26: 7(fvec4) Load 25
        //27: 7(fvec4) FMul 13 26
        //Store 9 27
        //29: 24(ptr) AccessChain 21 23 28
        //30: 7(fvec4) Load 29
        //31: 7(fvec4) Load 11
        //32: 7(fvec4) VectorShuffle 31 31 0 0 0 0
        //33: 7(fvec4) FMul 30 32
        //34: 7(fvec4) Load 9
        //35: 7(fvec4) FAdd 33 34
        //Store 9 35
        //37: 24(ptr) AccessChain 21 23 36
        //38: 7(fvec4) Load 37
        //39: 7(fvec4) Load 11
        //40: 7(fvec4) VectorShuffle 39 39 2 2 2 2
        //41: 7(fvec4) FMul 38 40
        //42: 7(fvec4) Load 9
        //43: 7(fvec4) FAdd 41 42
        //Store 9 43
        //44: 7(fvec4) Load 9
        //46: 24(ptr) AccessChain 21 23 45
        //47: 7(fvec4) Load 46
        //48: 7(fvec4) FAdd 44 47
        //Store 9 48
        //50: 7(fvec4) Load 9
        //51: 7(fvec4) VectorShuffle 50 50 1 1 1 1
        //52: 24(ptr) AccessChain 21 45 23
        //53: 7(fvec4) Load 52
        //54: 7(fvec4) FMul 51 53
        //Store 49 54
        //55: 24(ptr) AccessChain 21 45 28
        //56: 7(fvec4) Load 55
        //57: 7(fvec4) Load 9
        //58: 7(fvec4) VectorShuffle 57 57 0 0 0 0
        //59: 7(fvec4) FMul 56 58
        //60: 7(fvec4) Load 49
        //61: 7(fvec4) FAdd 59 60
        //Store 49 61
        //62: 24(ptr) AccessChain 21 45 36
        //63: 7(fvec4) Load 62
        //64: 7(fvec4) Load 9
        //65: 7(fvec4) VectorShuffle 64 64 2 2 2 2
        //66: 7(fvec4) FMul 63 65
        //67: 7(fvec4) Load 49
        //68: 7(fvec4) FAdd 66 67
        //Store 49 68
        //69: 24(ptr) AccessChain 21 45 45
        //70: 7(fvec4) Load 69
        //71: 7(fvec4) Load 9
        //72: 7(fvec4) VectorShuffle 71 71 3 3 3 3
        //73: 7(fvec4) FMul 70 72
        //74: 7(fvec4) Load 49
        //75: 7(fvec4) FAdd 73 74
        //Store 49 75
        //81: 7(fvec4) Load 49
        //83: 82(ptr) AccessChain 80 28
        //Store 83 81
        //86: 7(fvec4) Load 85
        //88: 24(ptr) AccessChain 21 87
        //89: 7(fvec4) Load 88
        //90: 7(fvec4) FMul 86 89
        //Store 84 90
        //96: 91(fvec2) Load 95
        //98: 24(ptr) AccessChain 21 97
        //99: 7(fvec4) Load 98
        //100: 91(fvec2) VectorShuffle 99 99 0 1
        //101: 91(fvec2) FMul 96 100
        //102: 24(ptr) AccessChain 21 97
        //103: 7(fvec4) Load 102
        //104: 91(fvec2) VectorShuffle 103 103 2 3
        //105: 91(fvec2) FAdd 101 104
        //Store 93(vs_TEXCOORD0) 105
        //108: 106(ptr) AccessChain 9 76
        //109: 6(float) Load 108
        //112: 111(ptr) AccessChain 21 36 23 110
        //113: 6(float) Load 112
        //114: 6(float) FMul 109 113
        //Store 107 114
        //115: 111(ptr) AccessChain 21 36 28 110
        //116: 6(float) Load 115
        //118: 106(ptr) AccessChain 9 117
        //119: 6(float) Load 118
        //120: 6(float) FMul 116 119
        //121: 6(float) Load 107
        //122: 6(float) FAdd 120 121
        //123: 106(ptr) AccessChain 9 117
        //Store 123 122
        //124: 111(ptr) AccessChain 21 36 36 110
        //125: 6(float) Load 124
        //126: 106(ptr) AccessChain 9 110
        //127: 6(float) Load 126
        //128: 6(float) FMul 125 127
        //129: 106(ptr) AccessChain 9 117
        //130: 6(float) Load 129
        //131: 6(float) FAdd 128 130
        //132: 106(ptr) AccessChain 9 117
        //Store 132 131
        //133: 111(ptr) AccessChain 21 36 45 110
        //134: 6(float) Load 133
        //136: 106(ptr) AccessChain 9 135
        //137: 6(float) Load 136
        //138: 6(float) FMul 134 137
        //139: 106(ptr) AccessChain 9 117
        //140: 6(float) Load 139
        //141: 6(float) FAdd 138 140
        //142: 106(ptr) AccessChain 9 117
        //Store 142 141
        //144: 106(ptr) AccessChain 9 117
        //145: 6(float) Load 144
        //146: 6(float) FNegate 145
        //148: 147(ptr) AccessChain 143(vs_TEXCOORD2) 110
        //Store 148 146
        //149: 106(ptr) AccessChain 49 76
        //150: 6(float) Load 149
        //151: 111(ptr) AccessChain 21 28 117
        //152: 6(float) Load 151
        //153: 6(float) FMul 150 152
        //154: 106(ptr) AccessChain 9 117
        //Store 154 153
        //155: 106(ptr) AccessChain 9 117
        //156: 6(float) Load 155
        //158: 6(float) FMul 156 157
        //159: 106(ptr) AccessChain 9 135
        //Store 159 158
        //160: 7(fvec4) Load 49
        //161: 91(fvec2) VectorShuffle 160 160 0 3
        //163: 91(fvec2) FMul 161 162
        //164: 7(fvec4) Load 9
        //165: 7(fvec4) VectorShuffle 164 163 4 1 5 3
        //Store 9 165
        //166: 106(ptr) AccessChain 49 135
        //167: 6(float) Load 166
        //168: 147(ptr) AccessChain 143(vs_TEXCOORD2) 135
        //Store 168 167
        //169: 7(fvec4) Load 9
        //170: 91(fvec2) VectorShuffle 169 169 2 2
        //171: 7(fvec4) Load 9
        //172: 91(fvec2) VectorShuffle 171 171 0 3
        //173: 91(fvec2) FAdd 170 172
        //174: 7(fvec4) Load 143(vs_TEXCOORD2)
        //175: 7(fvec4) VectorShuffle 174 173 4 5 2 3
        //Store 143(vs_TEXCOORD2) 175
        //176: 147(ptr) AccessChain 80 28 76
        //177: 6(float) Load 176
        //178: 6(float) FNegate 177
        //179: 147(ptr) AccessChain 80 28 76
        //Store 179 178
        //Return
        //FunctionEnd
        //
        //Disassembly for Fragment:
        //// Module Version 10000
        //// Generated by (magic number): 80006
        //// Id's are bound by 135
        //
        //Capability Shader
        //1: ExtInstImport "GLSL.std.450"
        //MemoryModel Logical GLSL450
        //EntryPoint Fragment 4 "main" 11 80 102 109
        //ExecutionMode 4 OriginUpperLeft
        //Name 11 "vs_TEXCOORD2"
        //Name 102 "vs_TEXCOORD0"
        //Decorate 11(vs_TEXCOORD2) Location 2
        //Decorate 22 DescriptorSet 0
        //Decorate 22 Binding 2
        //Decorate 26 DescriptorSet 0
        //Decorate 26 Binding 1
        //MemberDecorate 38 0 Offset 0
        //MemberDecorate 38 1 Offset 16
        //Decorate 38 Block
        //Decorate 40 DescriptorSet 1
        //Decorate 40 Binding 0
        //Decorate 80 RelaxedPrecision
        //Decorate 80 Location 0
        //Decorate 81 RelaxedPrecision
        //Decorate 82 RelaxedPrecision
        //Decorate 88 RelaxedPrecision
        //Decorate 89 RelaxedPrecision
        //Decorate 90 RelaxedPrecision
        //Decorate 91 RelaxedPrecision
        //Decorate 92 RelaxedPrecision
        //Decorate 95 RelaxedPrecision
        //Decorate 96 RelaxedPrecision
        //Decorate 96 DescriptorSet 0
        //Decorate 96 Binding 3
        //Decorate 97 RelaxedPrecision
        //Decorate 98 RelaxedPrecision
        //Decorate 98 DescriptorSet 0
        //Decorate 98 Binding 0
        //Decorate 99 RelaxedPrecision
        //Decorate 102(vs_TEXCOORD0) Location 1
        //Decorate 106 RelaxedPrecision
        //Decorate 109 RelaxedPrecision
        //Decorate 109 Location 0
        //Decorate 115 RelaxedPrecision
        //Decorate 116 RelaxedPrecision
        //2: TypeVoid
        //3: TypeFunction 2
        //6: TypeFloat 32
        //7: TypeVector 6(float) 4
        //8: TypePointer Private 7(fvec4)
        //9: 8(ptr) Variable Private
        //10: TypePointer Input 7(fvec4)
        //11(vs_TEXCOORD2): 10(ptr) Variable Input
        //12: TypeVector 6(float) 2
        //20: TypeImage 6(float) 2D sampled format:Unknown
        //21: TypePointer UniformConstant 20
        //22: 21(ptr) Variable UniformConstant
        //24: TypeSampler
        //25: TypePointer UniformConstant 24
        //26: 25(ptr) Variable UniformConstant
        //28: TypeSampledImage 20
        //33: TypeInt 32 0
        //34: 33(int) Constant 0
        //36: TypePointer Private 6(float)
        //38: TypeStruct 7(fvec4) 6(float)
        //39: TypePointer Uniform 38(struct)
        //40: 39(ptr) Variable Uniform
        //41: TypeInt 32 1
        //42: 41(int) Constant 0
        //43: 33(int) Constant 2
        //44: TypePointer Uniform 6(float)
        //50: 33(int) Constant 3
        //55: 6(float) Constant 1065353216
        //62: TypePointer Input 6(float)
        //70: 41(int) Constant 1
        //77: 6(float) Constant 0
        //80: 10(ptr) Variable Input
        //87: TypeVector 6(float) 3
        //95: 8(ptr) Variable Private
        //96: 21(ptr) Variable UniformConstant
        //98: 25(ptr) Variable UniformConstant
        //101: TypePointer Input 12(fvec2)
        //102(vs_TEXCOORD0): 101(ptr) Variable Input
        //108: TypePointer Output 7(fvec4)
        //109: 108(ptr) Variable Output
        //112: TypePointer Output 6(float)
        //123: TypePointer Function 7(fvec4)
        //125: TypeVector 41(int) 4
        //126: TypePointer Function 125(ivec4)
        //128: TypeBool
        //129: TypeVector 128(bool) 4
        //130: TypePointer Function 129(bvec4)
        //132: TypeVector 33(int) 4
        //133: TypePointer Function 132(ivec4)
        //4: 2 Function None 3
        //5: Label
        //124: 123(ptr) Variable Function
        //127: 126(ptr) Variable Function
        //131: 130(ptr) Variable Function
        //134: 133(ptr) Variable Function
        //13: 7(fvec4) Load 11(vs_TEXCOORD2)
        //14: 12(fvec2) VectorShuffle 13 13 0 1
        //15: 7(fvec4) Load 11(vs_TEXCOORD2)
        //16: 12(fvec2) VectorShuffle 15 15 3 3
        //17: 12(fvec2) FDiv 14 16
        //18: 7(fvec4) Load 9
        //19: 7(fvec4) VectorShuffle 18 17 4 5 2 3
        //Store 9 19
        //23: 20 Load 22
        //27: 24 Load 26
        //29: 28 SampledImage 23 27
        //30: 7(fvec4) Load 9
        //31: 12(fvec2) VectorShuffle 30 30 0 1
        //32: 7(fvec4) ImageSampleImplicitLod 29 31
        //35: 6(float) CompositeExtract 32 0
        //37: 36(ptr) AccessChain 9 34
        //Store 37 35
        //45: 44(ptr) AccessChain 40 42 43
        //46: 6(float) Load 45
        //47: 36(ptr) AccessChain 9 34
        //48: 6(float) Load 47
        //49: 6(float) FMul 46 48
        //51: 44(ptr) AccessChain 40 42 50
        //52: 6(float) Load 51
        //53: 6(float) FAdd 49 52
        //54: 36(ptr) AccessChain 9 34
        //Store 54 53
        //56: 36(ptr) AccessChain 9 34
        //57: 6(float) Load 56
        //58: 6(float) FDiv 55 57
        //59: 36(ptr) AccessChain 9 34
        //Store 59 58
        //60: 36(ptr) AccessChain 9 34
        //61: 6(float) Load 60
        //63: 62(ptr) AccessChain 11(vs_TEXCOORD2) 43
        //64: 6(float) Load 63
        //65: 6(float) FNegate 64
        //66: 6(float) FAdd 61 65
        //67: 36(ptr) AccessChain 9 34
        //Store 67 66
        //68: 36(ptr) AccessChain 9 34
        //69: 6(float) Load 68
        //71: 44(ptr) AccessChain 40 70
        //72: 6(float) Load 71
        //73: 6(float) FMul 69 72
        //74: 36(ptr) AccessChain 9 34
        //Store 74 73
        //75: 36(ptr) AccessChain 9 34
        //76: 6(float) Load 75
        //78: 6(float) ExtInst 1(GLSL.std.450) 43(FClamp) 76 77 55
        //79: 36(ptr) AccessChain 9 34
        //Store 79 78
        //81: 7(fvec4) Load 80
        //82: 12(fvec2) VectorShuffle 81 81 3 3
        //83: 7(fvec4) Load 9
        //84: 12(fvec2) VectorShuffle 83 83 0 0
        //85: 6(float) Dot 82 84
        //86: 36(ptr) AccessChain 9 50
        //Store 86 85
        //88: 7(fvec4) Load 80
        //89: 87(fvec3) VectorShuffle 88 88 0 1 2
        //90: 7(fvec4) Load 80
        //91: 87(fvec3) VectorShuffle 90 90 0 1 2
        //92: 87(fvec3) FAdd 89 91
        //93: 7(fvec4) Load 9
        //94: 7(fvec4) VectorShuffle 93 92 4 5 6 3
        //Store 9 94
        //97: 20 Load 96
        //99: 24 Load 98
        //100: 28 SampledImage 97 99
        //103: 12(fvec2) Load 102(vs_TEXCOORD0)
        //104: 7(fvec4) ImageSampleImplicitLod 100 103
        //Store 95 104
        //105: 7(fvec4) Load 9
        //106: 7(fvec4) Load 95
        //107: 7(fvec4) FMul 105 106
        //Store 9 107
        //110: 36(ptr) AccessChain 9 50
        //111: 6(float) Load 110
        //113: 112(ptr) AccessChain 109 50
        //Store 113 111
        //114: 112(ptr) AccessChain 109 50
        //115: 6(float) Load 114
        //116: 6(float) ExtInst 1(GLSL.std.450) 43(FClamp) 115 77 55
        //117: 112(ptr) AccessChain 109 50
        //Store 117 116
        //118: 7(fvec4) Load 9
        //119: 87(fvec3) VectorShuffle 118 118 0 1 2
        //120: 7(fvec4) Load 109
        //121: 7(fvec4) VectorShuffle 120 119 4 5 6 3
        //Store 109 121
        //Return
        //FunctionEnd
        //
        //Disassembly for Hull:
        //Not present.
        //
        //
        //
        }
    }
}