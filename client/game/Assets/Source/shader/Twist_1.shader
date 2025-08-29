// Made with Amplify Shader Editor v1.9.0.2
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Effects Shader/Twist_01"
{
    Properties
    {
        [HDR]_Color("Color", Color) = (0,0,0,0)
        _MainTexture("Main Texture", 2D) = "white" {}
        [KeywordEnum(R,A)] _TwistAlpha("Twist Alpha", Float) = 0
        _TwistTexture("Twist Texture", 2D) = "white" {}
        _NoiseStrength("Noise Strength", Float) = 0.5
        _Tex_U_Speed("Tex_U_Speed", Float) = 0
        _Tex_V_Speed("Tex_V_Speed", Float) = 0
        [KeywordEnum(R,A)] _MaskAlpha("Mask Alpha", Float) = 0
        _Mask("Mask", 2D) = "white" {}
        [HideInInspector] _texcoord( "", 2D ) = "white" {}
        [HideInInspector] __dirty( "", Int ) = 1

        //FGUI裁剪处理
        _StencilComp ("Stencil Comparison", Float) = 8
        _Stencil ("Stencil ID", Float) = 0
        _StencilOp ("Stencil Operation", Float) = 0
        _StencilWriteMask ("Stencil Write Mask", Float) = 255
        _StencilReadMask ("Stencil Read Mask", Float) = 255

    }

    SubShader
    {
        //FGUI裁剪处理
        Stencil
        {
            Ref [_Stencil]
            Comp [_StencilComp]
            Pass [_StencilOp]
            ReadMask [_StencilReadMask]
            WriteMask [_StencilWriteMask]
        }

        Tags
        {
            "RenderType" = "Custom" "Queue" = "Transparent+0" "IsEmissive" = "true"
        }
        Cull Off
        ZWrite Off
        Blend SrcAlpha OneMinusSrcAlpha

        CGPROGRAM
        #include "UnityShaderVariables.cginc"
        #pragma target 3.0
        #pragma shader_feature_local _TWISTALPHA_R _TWISTALPHA_A
        #pragma shader_feature_local _MASKALPHA_R _MASKALPHA_A
        #pragma surface surf Unlit keepalpha noshadow noambient novertexlights nolightmap  nodynlightmap nodirlightmap nofog nometa noforwardadd
        struct Input
        {
            float2 uv_texcoord;
            float4 vertexColor : COLOR;
        };

        uniform sampler2D _MainTexture;
        uniform float _NoiseStrength;
        uniform sampler2D _TwistTexture;
        uniform float4 _TwistTexture_ST;
        uniform float _Tex_U_Speed;
        uniform float _Tex_V_Speed;
        uniform float4 _Color;
        uniform sampler2D _Mask;
        uniform float4 _Mask_ST;

        inline half4 LightingUnlit(SurfaceOutput s, half3 lightDir, half atten)
        {
            return half4(0, 0, 0, s.Alpha);
        }

        void surf(Input i, inout SurfaceOutput o)
        {
            float2 uv_TwistTexture = i.uv_texcoord * _TwistTexture_ST.xy + _TwistTexture_ST.zw;
            float4 appendResult6 = (float4(_Tex_U_Speed, _Tex_V_Speed, 0.0, 0.0));
            float4 tex2DNode11 = tex2D(_TwistTexture,
                  (float4(uv_TwistTexture, 0.0, 0.0) + (appendResult6 * _Time.y)).xy);
            #if defined(_TWISTALPHA_R)
            float staticSwitch26 = tex2DNode11.r;
            #elif defined(_TWISTALPHA_A)
				float staticSwitch26 = tex2DNode11.a;
            #else
				float staticSwitch26 = tex2DNode11.r;
            #endif
            float2 appendResult25 = (float2(i.uv_texcoord.x,
                         ((_NoiseStrength * staticSwitch26 * i.uv_texcoord.y) + i.uv_texcoord.y)));
            float4 tex2DNode1 = tex2D(_MainTexture, appendResult25);
            o.Emission = (tex2DNode1 * _Color * i.vertexColor).rgb;
            float2 uv_Mask = i.uv_texcoord * _Mask_ST.xy + _Mask_ST.zw;
            float4 tex2DNode27 = tex2D(_Mask, uv_Mask);
            #if defined(_MASKALPHA_R)
            float staticSwitch28 = tex2DNode27.r;
            #elif defined(_MASKALPHA_A)
				float staticSwitch28 = tex2DNode27.a;
            #else
				float staticSwitch28 = tex2DNode27.r;
            #endif
            o.Alpha = (tex2DNode1.a * _Color.a * i.vertexColor.a * tex2DNode11.a * staticSwitch28);
        }
        ENDCG
    }
    CustomEditor "ASEMaterialInspector"
}
/*ASEBEGIN
Version=19002
634;230;1127;732;3440.201;921.3474;2.818106;True;True
Node;AmplifyShaderEditor.RangedFloatNode;5;-3251.165,-287.5216;Inherit;False;Property;_Tex_U_Speed;Tex_U_Speed;6;0;Create;True;0;0;0;False;0;False;0;-0.81;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;4;-3251.165,-159.5216;Inherit;False;Property;_Tex_V_Speed;Tex_V_Speed;7;0;Create;True;0;0;0;False;0;False;0;10.17;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleTimeNode;7;-3059.165,-31.52162;Inherit;False;1;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;6;-3027.165,-223.5216;Inherit;False;FLOAT4;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;3;-2819.165,-319.5216;Inherit;False;0;11;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;8;-2739.165,-143.5216;Inherit;False;2;2;0;FLOAT4;0,0,0,0;False;1;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleAddOpNode;12;-2515.165,-223.5216;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SamplerNode;11;-2323.165,-255.5215;Inherit;True;Property;_TwistTexture;Twist Texture;4;0;Create;True;0;0;0;False;0;False;-1;None;5006e2775d31ecf4b9d93c8894349137;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;14;-1952.249,-421.0294;Inherit;False;Property;_NoiseStrength;Noise Strength;5;0;Create;True;0;0;0;False;0;False;0.5;-0.05;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;26;-1939.165,-239.5216;Inherit;False;Property;_TwistAlpha;Twist Alpha;3;0;Create;True;0;0;0;False;0;False;0;0;0;True;;KeywordEnum;2;R;A;Create;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;15;-1942.818,-62.42739;Inherit;False;0;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;13;-1649.745,-319.3176;Inherit;False;3;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;16;-1433.787,-173.6419;Inherit;True;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;27;-934.418,531.0566;Inherit;True;Property;_Mask;Mask;9;0;Create;True;0;0;0;False;0;False;-1;None;None;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.DynamicAppendNode;25;-1161.787,-93.31545;Inherit;True;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.StaticSwitch;28;-535.3182,557.0566;Inherit;False;Property;_MaskAlpha;Mask Alpha;8;0;Create;True;0;0;0;False;0;False;0;0;0;True;;KeywordEnum;2;R;A;Create;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;19;-568.7922,137.4828;Inherit;False;Property;_Color;Color;1;1;[HDR];Create;True;0;0;0;False;0;False;0,0,0,0;1,1,1,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.VertexColorNode;20;-527.9597,350.4582;Inherit;False;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SamplerNode;1;-682.9659,-168.0403;Inherit;True;Property;_MainTexture;Main Texture;2;0;Create;True;0;0;0;False;0;False;-1;None;None;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;21;-133.0062,225.9987;Inherit;False;5;5;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;22;-132.6572,39.82021;Inherit;False;3;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;167.8364,7.386833;Float;False;True;-1;2;ASEMaterialInspector;0;0;Unlit;Effects Shader/Twist_01;False;False;False;False;True;True;True;True;True;True;True;True;False;False;False;False;False;False;False;False;False;Off;2;False;;0;False;;False;0;False;;0;False;;False;0;Custom;0.5;True;False;0;True;Custom;;Transparent;All;18;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;False;2;5;False;;10;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;0;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;15;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;6;0;5;0
WireConnection;6;1;4;0
WireConnection;8;0;6;0
WireConnection;8;1;7;0
WireConnection;12;0;3;0
WireConnection;12;1;8;0
WireConnection;11;1;12;0
WireConnection;26;1;11;1
WireConnection;26;0;11;4
WireConnection;13;0;14;0
WireConnection;13;1;26;0
WireConnection;13;2;15;2
WireConnection;16;0;13;0
WireConnection;16;1;15;2
WireConnection;25;0;15;1
WireConnection;25;1;16;0
WireConnection;28;1;27;1
WireConnection;28;0;27;4
WireConnection;1;1;25;0
WireConnection;21;0;1;4
WireConnection;21;1;19;4
WireConnection;21;2;20;4
WireConnection;21;3;11;4
WireConnection;21;4;28;0
WireConnection;22;0;1;0
WireConnection;22;1;19;0
WireConnection;22;2;20;0
WireConnection;0;2;22;0
WireConnection;0;9;21;0
ASEEND*/
//CHKSM=232C0B1A3B5F09796C49CB7A2BBAAC4039C29EBA