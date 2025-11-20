// Made with Amplify Shader Editor
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Effects Shader/Alpha Dissolve_UV"
{
	Properties
	{
		[HDR]_Color("Color", Color) = (0,0,0,0)
		_MainTex("MainTex", 2D) = "white" {}
		[Toggle(_LOOPORONCE_ON)] _LooporOnce("Loop or Once", Float) = 0
		_Tex_U_Speed("Tex_U_Speed", Float) = 0
		_Tex_V_Speed("Tex_V_Speed", Float) = 0
		[Toggle(_MASKRA_ON)] _MaskRA("Mask R&A", Float) = 0
		_Mask("Mask", 2D) = "white" {}
		[Toggle(_MASKONCE_ON)] _MaskOnce("Mask Once", Float) = 0
		_Mask_U_Speed("Mask_U_Speed", Float) = 0
		_Mask_V_Speed("Mask_V_Speed", Float) = 0
		_DissolveTex("Dissolve Tex", 2D) = "white" {}
		[Toggle(_USEDISSLOVE_ON)] _UseDisslove("Use Disslove", Float) = 0
		_SoftDissolve("Soft Dissolve", Float) = 0
		_Dissolve_U_Speed("Dissolve_U_Speed", Float) = 0
		_Dissolve_V_Speed("Dissolve_V_Speed", Float) = 0
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] _tex4coord3( "", 2D ) = "white" {}
		[HideInInspector] _tex4coord2( "", 2D ) = "white" {}
		[HideInInspector] __dirty( "", Int ) = 1
	}

	SubShader
	{
		Tags{ "RenderType" = "Custom"  "Queue" = "Transparent+0" "IgnoreProjector" = "True" "IsEmissive" = "true"  }
		Cull Off
		ZWrite Off
		Blend SrcAlpha OneMinusSrcAlpha
		
		CGPROGRAM
		#include "UnityShaderVariables.cginc"
		#pragma target 3.0
		#pragma shader_feature_local _LOOPORONCE_ON
		#pragma shader_feature_local _MASKRA_ON
		#pragma shader_feature_local _MASKONCE_ON
		#pragma shader_feature_local _USEDISSLOVE_ON
		#pragma surface surf Unlit keepalpha noshadow noambient novertexlights nolightmap  nodynlightmap nodirlightmap nofog nometa noforwardadd 
		#undef TRANSFORM_TEX
		#define TRANSFORM_TEX(tex,name) float4(tex.xy * name##_ST.xy + name##_ST.zw, tex.z, tex.w)
		struct Input
		{
			float2 uv_texcoord;
			float4 uv2_tex4coord2;
			float4 vertexColor : COLOR;
			float4 uv3_tex4coord3;
		};

		uniform sampler2D _MainTex;
		uniform float4 _MainTex_ST;
		uniform float _Tex_U_Speed;
		uniform float _Tex_V_Speed;
		SamplerState sampler_MainTex;
		uniform float4 sampler_MainTex_ST;
		uniform float4 _Color;
		uniform sampler2D _Mask;
		SamplerState sampler_Mask;
		uniform float4 _Mask_ST;
		uniform float _Mask_U_Speed;
		uniform float _Mask_V_Speed;
		uniform float4 sampler_Mask_ST;
		uniform float _SoftDissolve;
		uniform sampler2D _DissolveTex;
		SamplerState sampler_DissolveTex;
		uniform float4 _DissolveTex_ST;
		uniform float _Dissolve_U_Speed;
		uniform float _Dissolve_V_Speed;
		uniform float4 sampler_DissolveTex_ST;

		inline half4 LightingUnlit( SurfaceOutput s, half3 lightDir, half atten )
		{
			return half4 ( 0, 0, 0, s.Alpha );
		}

		void surf( Input i , inout SurfaceOutput o )
		{
			float2 uv_MainTex = i.uv_texcoord * _MainTex_ST.xy + _MainTex_ST.zw;
			float4 appendResult14 = (float4(_Tex_U_Speed , _Tex_V_Speed , 0.0 , 0.0));
			float4 uv2s4sampler_MainTex = i.uv2_tex4coord2;
			uv2s4sampler_MainTex.xy = i.uv2_tex4coord2.xy * sampler_MainTex_ST.xy + sampler_MainTex_ST.zw;
			float4 appendResult20 = (float4(uv2s4sampler_MainTex.x , uv2s4sampler_MainTex.y , 0.0 , 0.0));
			#ifdef _LOOPORONCE_ON
				float4 staticSwitch17 = appendResult20;
			#else
				float4 staticSwitch17 = ( appendResult14 * _Time.y );
			#endif
			float4 tex2DNode1 = tex2D( _MainTex, ( float4( uv_MainTex, 0.0 , 0.0 ) + staticSwitch17 ).xy );
			o.Emission = ( tex2DNode1 * _Color * i.vertexColor ).rgb;
			float2 uv_Mask = i.uv_texcoord * _Mask_ST.xy + _Mask_ST.zw;
			float4 appendResult51 = (float4(_Mask_U_Speed , _Mask_V_Speed , 0.0 , 0.0));
			float4 uv3s4sampler_Mask = i.uv3_tex4coord3;
			uv3s4sampler_Mask.xy = i.uv3_tex4coord3.xy * sampler_Mask_ST.xy + sampler_Mask_ST.zw;
			float4 appendResult57 = (float4(uv3s4sampler_Mask.x , uv3s4sampler_Mask.y , 0.0 , 0.0));
			#ifdef _MASKONCE_ON
				float4 staticSwitch58 = appendResult57;
			#else
				float4 staticSwitch58 = ( appendResult51 * _Time.y );
			#endif
			float4 tex2DNode40 = tex2D( _Mask, ( float4( uv_Mask, 0.0 , 0.0 ) + staticSwitch58 ).xy );
			#ifdef _MASKRA_ON
				float staticSwitch45 = tex2DNode40.a;
			#else
				float staticSwitch45 = tex2DNode40.r;
			#endif
			float2 uv_DissolveTex = i.uv_texcoord * _DissolveTex_ST.xy + _DissolveTex_ST.zw;
			float4 appendResult63 = (float4(_Dissolve_U_Speed , _Dissolve_V_Speed , 0.0 , 0.0));
			#ifdef _LOOPORONCE_ON
				float4 staticSwitch66 = float4( 0,0,0,0 );
			#else
				float4 staticSwitch66 = ( appendResult63 * _Time.y );
			#endif
			float4 uv2s4sampler_DissolveTex = i.uv2_tex4coord2;
			uv2s4sampler_DissolveTex.xy = i.uv2_tex4coord2.xy * sampler_DissolveTex_ST.xy + sampler_DissolveTex_ST.zw;
			float smoothstepResult42 = smoothstep( ( 1.0 - _SoftDissolve ) , _SoftDissolve , saturate( ( ( tex2D( _DissolveTex, ( float4( uv_DissolveTex, 0.0 , 0.0 ) + staticSwitch66 ).xy ).r + 0.0 ) - ( uv2s4sampler_DissolveTex.z * 0.0 ) ) ));
			#ifdef _USEDISSLOVE_ON
				float staticSwitch44 = smoothstepResult42;
			#else
				float staticSwitch44 = 0.0;
			#endif
			o.Alpha = ( tex2DNode1.a * _Color.a * i.vertexColor.a * staticSwitch45 * staticSwitch44 );
		}

		ENDCG
	}
	CustomEditor "ASEMaterialInspector"
}
/*ASEBEGIN
Version=18500
-1913;3;1920;1039;2746.217;545.1013;1.725607;True;False
Node;AmplifyShaderEditor.RangedFloatNode;61;-3880.729,643.5012;Inherit;False;Property;_Dissolve_V_Speed;Dissolve_V_Speed;15;0;Create;True;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;62;-3882.729,551.5015;Inherit;False;Property;_Dissolve_U_Speed;Dissolve_U_Speed;14;0;Create;True;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleTimeNode;64;-3681.445,769.1111;Inherit;False;1;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;63;-3644.942,590.4116;Inherit;False;FLOAT4;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;65;-3397.791,676.463;Inherit;False;2;2;0;FLOAT4;0,0,0,0;False;1;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CommentaryNode;47;-2503.496,37.74026;Inherit;False;696.9379;379.6097;Mask UV;5;52;51;50;49;48;;1,1,1,1;0;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;59;-3092.257,772.0697;Inherit;False;0;31;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.StaticSwitch;66;-3151.331,1021.423;Inherit;False;Property;_LooporOnce;Loop or Once;3;0;Create;True;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Create;True;True;9;1;FLOAT4;0,0,0,0;False;0;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;3;FLOAT4;0,0,0,0;False;4;FLOAT4;0,0,0,0;False;5;FLOAT4;0,0,0,0;False;6;FLOAT4;0,0,0,0;False;7;FLOAT4;0,0,0,0;False;8;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleAddOpNode;67;-2839.519,934.9666;Inherit;True;2;2;0;FLOAT2;0,0;False;1;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CommentaryNode;55;-2314.976,466.855;Inherit;False;505.6625;257.2912;Mask Once UV;2;57;56;;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;29;-2572.496,760.351;Inherit;False;1487.109;804.8394;Dissolve;13;41;44;42;38;39;36;37;35;34;31;33;32;30;;1,1,1,1;0;0
Node;AmplifyShaderEditor.RangedFloatNode;49;-2451.496,180.74;Inherit;False;Property;_Mask_V_Speed;Mask_V_Speed;10;0;Create;True;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;21;-2305.327,-692.1245;Inherit;False;774.0012;407.8;Loop UV;5;27;9;14;11;10;;1,1,1,1;0;0
Node;AmplifyShaderEditor.RangedFloatNode;48;-2453.496,87.74026;Inherit;False;Property;_Mask_U_Speed;Mask_U_Speed;9;0;Create;True;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;56;-2264.978,516.8551;Inherit;False;2;40;4;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.CommentaryNode;22;-2037.922,-252.0915;Inherit;False;505.6625;257.2912;MainTex Once UV;2;19;20;;1,1,1,1;0;0
Node;AmplifyShaderEditor.RangedFloatNode;32;-2368.994,1356.127;Inherit;False;Constant;_Float2;Float 2;9;0;Create;True;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;11;-2227.213,-521.1345;Inherit;False;Property;_Tex_V_Speed;Tex_V_Speed;5;0;Create;True;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;31;-2514.496,869.5505;Inherit;True;Property;_DissolveTex;Dissolve Tex;11;0;Create;True;0;0;False;0;False;-1;None;None;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;10;-2229.213,-614.1343;Inherit;False;Property;_Tex_U_Speed;Tex_U_Speed;4;0;Create;True;0;0;False;0;False;0;0.1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleTimeNode;50;-2252.213,306.35;Inherit;False;1;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;51;-2215.71,127.6504;Inherit;False;FLOAT4;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;30;-2444.922,1173.58;Inherit;False;1;31;4;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;33;-2361.096,1080.148;Inherit;False;Constant;_Float1;Float 1;9;0;Create;True;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;57;-1969.014,546.3464;Inherit;False;FLOAT4;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;52;-1968.565,213.7019;Inherit;False;2;2;0;FLOAT4;0,0,0,0;False;1;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;35;-2150.997,1206.249;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;14;-1991.426,-574.2241;Inherit;False;FLOAT4;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleAddOpNode;34;-2139.798,981.35;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleTimeNode;9;-2027.929,-395.5246;Inherit;False;1;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;19;-1987.923,-202.0917;Inherit;False;1;1;4;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleSubtractOpNode;37;-1965.996,982.6503;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;58;-1682.882,360.8296;Inherit;False;Property;_MaskOnce;Mask Once;8;0;Create;True;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Create;True;True;9;1;FLOAT4;0,0,0,0;False;0;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;3;FLOAT4;0,0,0,0;False;4;FLOAT4;0,0,0,0;False;5;FLOAT4;0,0,0,0;False;6;FLOAT4;0,0,0,0;False;7;FLOAT4;0,0,0,0;False;8;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;27;-1744.275,-488.1727;Inherit;False;2;2;0;FLOAT4;0,0,0,0;False;1;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.DynamicAppendNode;20;-1691.96,-172.6005;Inherit;False;FLOAT4;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;36;-2241.881,1444.687;Inherit;False;Property;_SoftDissolve;Soft Dissolve;13;0;Create;True;0;0;False;0;False;0;0.51;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;54;-1688.001,138.0791;Inherit;False;0;40;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.OneMinusNode;39;-1903.528,1099.231;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;8;-1410.779,-442.0868;Inherit;False;0;1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SaturateNode;38;-1786.396,983.9503;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;53;-1355.627,241.1502;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.StaticSwitch;17;-1416.083,-284.4162;Inherit;False;Property;_LooporOnce;Loop or Once;4;0;Create;True;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Create;True;True;9;1;FLOAT4;0,0,0,0;False;0;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;3;FLOAT4;0,0,0,0;False;4;FLOAT4;0,0,0,0;False;5;FLOAT4;0,0,0,0;False;6;FLOAT4;0,0,0,0;False;7;FLOAT4;0,0,0,0;False;8;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SamplerNode;40;-1126.164,211.3152;Inherit;True;Property;_Mask;Mask;7;0;Create;True;0;0;False;0;False;-1;None;522270f8257ab344c8266b1ce20e2c80;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleAddOpNode;28;-1104.271,-370.8731;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SmoothstepOpNode;42;-1600.696,984.2501;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;41;-1576.187,871.1235;Inherit;False;Constant;_Fixed;Fixed;10;0;Create;True;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;1;-895.1998,-367.8986;Inherit;True;Property;_MainTex;MainTex;2;0;Create;True;0;0;False;0;False;-1;None;0fa5c05de1734894d87336251f9609a5;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.StaticSwitch;45;-774.1008,260.5991;Inherit;False;Property;_MaskRA;Mask R&A;6;0;Create;True;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Create;True;True;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;44;-1372.187,920.1239;Inherit;False;Property;_UseDisslove;Use Disslove;12;0;Create;True;0;0;False;0;False;0;0;1;True;;Toggle;2;Key0;Key1;Create;True;True;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;2;-813,-141.3984;Inherit;False;Property;_Color;Color;1;1;[HDR];Create;True;0;0;False;0;False;0,0,0,0;1,1,1,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.VertexColorNode;5;-770,62.60155;Inherit;False;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;46;-227.4888,149.7615;Inherit;True;5;5;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;6;-227.7651,18.27092;Inherit;False;3;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;132.019,-51.27118;Float;False;True;-1;2;ASEMaterialInspector;0;0;Unlit;Effects Shader/Alpha Dissolve_UV;False;False;False;False;True;True;True;True;True;True;True;True;False;False;True;False;False;False;False;False;False;Off;2;False;-1;0;False;-1;False;0;False;-1;0;False;-1;False;0;Custom;0.5;True;False;0;True;Custom;;Transparent;All;14;all;True;True;True;True;0;False;-1;False;0;False;-1;255;False;-1;255;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;False;2;15;10;25;False;0.5;False;2;5;False;-1;10;False;-1;0;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;Relative;0;;0;-1;-1;-1;0;False;0;0;False;-1;-1;0;False;-1;0;0;0;False;0.1;False;-1;0;False;-1;False;15;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;63;0;62;0
WireConnection;63;1;61;0
WireConnection;65;0;63;0
WireConnection;65;1;64;0
WireConnection;66;1;65;0
WireConnection;67;0;59;0
WireConnection;67;1;66;0
WireConnection;31;1;67;0
WireConnection;51;0;48;0
WireConnection;51;1;49;0
WireConnection;57;0;56;1
WireConnection;57;1;56;2
WireConnection;52;0;51;0
WireConnection;52;1;50;0
WireConnection;35;0;30;3
WireConnection;35;1;32;0
WireConnection;14;0;10;0
WireConnection;14;1;11;0
WireConnection;34;0;31;1
WireConnection;34;1;33;0
WireConnection;37;0;34;0
WireConnection;37;1;35;0
WireConnection;58;1;52;0
WireConnection;58;0;57;0
WireConnection;27;0;14;0
WireConnection;27;1;9;0
WireConnection;20;0;19;1
WireConnection;20;1;19;2
WireConnection;39;0;36;0
WireConnection;38;0;37;0
WireConnection;53;0;54;0
WireConnection;53;1;58;0
WireConnection;17;1;27;0
WireConnection;17;0;20;0
WireConnection;40;1;53;0
WireConnection;28;0;8;0
WireConnection;28;1;17;0
WireConnection;42;0;38;0
WireConnection;42;1;39;0
WireConnection;42;2;36;0
WireConnection;1;1;28;0
WireConnection;45;1;40;1
WireConnection;45;0;40;4
WireConnection;44;1;41;0
WireConnection;44;0;42;0
WireConnection;46;0;1;4
WireConnection;46;1;2;4
WireConnection;46;2;5;4
WireConnection;46;3;45;0
WireConnection;46;4;44;0
WireConnection;6;0;1;0
WireConnection;6;1;2;0
WireConnection;6;2;5;0
WireConnection;0;2;6;0
WireConnection;0;9;46;0
ASEEND*/
//CHKSM=897DD053CEFB32A6101866A135D7561728C65D79