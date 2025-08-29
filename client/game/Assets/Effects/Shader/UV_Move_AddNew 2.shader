// Made with Amplify Shader Editor
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "TestWsr/New/UV_Move_Add_01"
{
	Properties
	{
		_Mian_Texture("Mian_Texture", 2D) = "white" {}
		_MianTex_Mask("MianTex_Mask", 2D) = "white" {}
		[HDR]_Tex_Color("Tex_Color", Color) = (1,1,1,1)
		[Enum(UV_Move,0,Onetime_UV,1)]_If_OneTime("If_OneTime", Float) = 1
		_U_Move("U_Move", Float) = 0
		_V_Move("V_Move", Float) = 0
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] _tex4coord2( "", 2D ) = "white" {}
		[HideInInspector] __dirty( "", Int ) = 1
	}

	SubShader
	{
		Tags{ "RenderType" = "Custom"  "Queue" = "Transparent+0" "IsEmissive" = "true"  }
		Cull Off
		ZWrite Off
		Offset  0 , 0
		Blend One One
		
		CGPROGRAM
		#include "UnityShaderVariables.cginc"
		#pragma target 3.0
		#pragma surface surf Unlit keepalpha noshadow exclude_path:deferred nofog 
		#undef TRANSFORM_TEX
		#define TRANSFORM_TEX(tex,name) float4(tex.xy * name##_ST.xy + name##_ST.zw, tex.z, tex.w)
		struct Input
		{
			float2 uv_texcoord;
			float4 uv2_tex4coord2;
			float4 vertexColor : COLOR;
		};

		uniform float4 _Tex_Color;
		uniform sampler2D _Mian_Texture;
		uniform float _U_Move;
		uniform float _V_Move;
		uniform float4 _Mian_Texture_ST;
		uniform float _If_OneTime;
		uniform sampler2D _MianTex_Mask;
		uniform float4 _MianTex_Mask_ST;

		inline half4 LightingUnlit( SurfaceOutput s, half3 lightDir, half atten )
		{
			return half4 ( 0, 0, 0, s.Alpha );
		}

		void surf( Input i , inout SurfaceOutput o )
		{
			float2 appendResult13 = (float2(( _U_Move * _Time.y ) , ( _V_Move * _Time.y )));
			float2 uv0_Mian_Texture = i.uv_texcoord * _Mian_Texture_ST.xy + _Mian_Texture_ST.zw;
			float4 uv1_Mian_Texture = i.uv2_tex4coord2;
			uv1_Mian_Texture.xy = i.uv2_tex4coord2.xy * _Mian_Texture_ST.xy + _Mian_Texture_ST.zw;
			float2 appendResult19 = (float2(uv1_Mian_Texture.z , uv1_Mian_Texture.w));
			float2 lerpResult15 = lerp( ( appendResult13 + uv0_Mian_Texture ) , ( uv0_Mian_Texture + appendResult19 ) , _If_OneTime);
			float2 uv_MianTex_Mask = i.uv_texcoord * _MianTex_Mask_ST.xy + _MianTex_Mask_ST.zw;
			o.Emission = ( _Tex_Color * tex2D( _Mian_Texture, lerpResult15 ) * i.vertexColor * tex2D( _MianTex_Mask, uv_MianTex_Mask ) ).rgb;
			o.Alpha = 1;
		}

		ENDCG
	}
	CustomEditor "ASEMaterialInspector"
}
/*ASEBEGIN
Version=18000
-1920;65;1920;1019;1336.602;260.443;1.147826;True;False
Node;AmplifyShaderEditor.RangedFloatNode;8;-1188.52,117.229;Inherit;False;Property;_V_Move;V_Move;6;0;Create;True;0;0;False;0;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;7;-1190.292,-52.18261;Inherit;False;Property;_U_Move;U_Move;5;0;Create;True;0;0;False;0;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleTimeNode;9;-963.2925,38.93576;Inherit;False;1;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;11;-726.2675,119.3741;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;18;-1229.025,502.2605;Inherit;False;1;2;4;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10;-718.7599,-60.80779;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;13;-557.7933,19.63058;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;14;-1038.958,270.5445;Inherit;False;0;2;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.DynamicAppendNode;19;-905.999,506.3752;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleAddOpNode;17;-693.144,396.4738;Inherit;True;2;2;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;16;-439.414,527.7487;Inherit;True;Property;_If_OneTime;If_OneTime;4;1;[Enum];Create;True;2;UV_Move;0;Onetime_UV;1;0;False;0;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;12;-398.0793,19.63057;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.LerpOp;15;-223.1166,223.4198;Inherit;True;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SamplerNode;2;9.644836,-56.01486;Inherit;True;Property;_Mian_Texture;Mian_Texture;1;0;Create;True;0;0;False;0;-1;e15e6f7dd03e3b642b0a0a90c7481c60;e15e6f7dd03e3b642b0a0a90c7481c60;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;6;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.ColorNode;6;187.6448,-241.0149;Inherit;False;Property;_Tex_Color;Tex_Color;3;1;[HDR];Create;True;0;0;False;0;1,1,1,1;1,1,1,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SamplerNode;3;212.6448,400.9851;Inherit;True;Property;_MianTex_Mask;MianTex_Mask;2;0;Create;True;0;0;False;0;-1;None;e0a33c9ed4ef06b4a8445975f8464651;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;6;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.VertexColorNode;5;203.6448,155.9851;Inherit;False;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1;517.6448,86.98514;Inherit;False;4;4;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;3;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;869.9766,0;Float;False;True;-1;2;ASEMaterialInspector;0;0;Unlit;TestWsr/New/UV_Move_Add_01;False;False;False;False;False;False;False;False;False;True;False;False;False;False;False;False;False;False;False;False;False;Off;2;False;-1;0;False;-1;True;0;False;-1;0;False;-1;False;0;Custom;0.5;True;False;0;True;Custom;;Transparent;ForwardOnly;14;all;True;True;True;True;0;False;-1;False;0;False;-1;255;False;-1;255;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;False;2;15;10;25;False;0.5;False;4;1;False;-1;1;False;-1;0;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;Relative;0;;0;-1;-1;-1;0;False;0;0;False;-1;-1;0;False;-1;0;0;0;False;0.1;False;-1;0;False;-1;15;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;11;0;8;0
WireConnection;11;1;9;0
WireConnection;10;0;7;0
WireConnection;10;1;9;0
WireConnection;13;0;10;0
WireConnection;13;1;11;0
WireConnection;19;0;18;3
WireConnection;19;1;18;4
WireConnection;17;0;14;0
WireConnection;17;1;19;0
WireConnection;12;0;13;0
WireConnection;12;1;14;0
WireConnection;15;0;12;0
WireConnection;15;1;17;0
WireConnection;15;2;16;0
WireConnection;2;1;15;0
WireConnection;1;0;6;0
WireConnection;1;1;2;0
WireConnection;1;2;5;0
WireConnection;1;3;3;0
WireConnection;0;2;1;0
ASEEND*/
//CHKSM=B482649D0AEA7BFFB879D16A8C5973F843308F7B