// Made with Amplify Shader Editor v1.9.0.2
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "TestWsr/New/UV_Move_Alph"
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
		[HideInInspector] _texcoord2( "", 2D ) = "white" {}
		[HideInInspector] __dirty( "", Int ) = 1
	}

	SubShader
	{
		Tags{ "RenderType" = "Custom"  "Queue" = "Transparent+0" "IsEmissive" = "true"  }
		Cull Off
		ZWrite Off
		Offset  0 , 0
		Blend SrcAlpha OneMinusSrcAlpha
		
		CGPROGRAM
		#include "UnityShaderVariables.cginc"
		#pragma target 3.0
		#pragma surface surf Unlit keepalpha noshadow exclude_path:deferred nofog 
		#undef TRANSFORM_TEX
		#define TRANSFORM_TEX(tex,name) float4(tex.xy * name##_ST.xy + name##_ST.zw, tex.z, tex.w)
		struct Input
		{
			float2 uv_texcoord;
			float4 uv2_texcoord2;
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
			float2 uv_Mian_Texture = i.uv_texcoord * _Mian_Texture_ST.xy + _Mian_Texture_ST.zw;
			float4 appendResult19 = (float4(i.uv2_texcoord2.z , i.uv2_texcoord2.w , 0.0 , 0.0));
			float4 lerpResult15 = lerp( float4( ( appendResult13 + uv_Mian_Texture ), 0.0 , 0.0 ) , ( appendResult19 + float4( uv_Mian_Texture, 0.0 , 0.0 ) ) , _If_OneTime);
			float4 tex2DNode2 = tex2D( _Mian_Texture, lerpResult15.xy );
			float2 uv_MianTex_Mask = i.uv_texcoord * _MianTex_Mask_ST.xy + _MianTex_Mask_ST.zw;
			float4 tex2DNode3 = tex2D( _MianTex_Mask, uv_MianTex_Mask );
			o.Emission = ( _Tex_Color * tex2DNode2 * i.vertexColor * tex2DNode3 ).rgb;
			o.Alpha = ( _Tex_Color.a * tex2DNode2.a * i.vertexColor.a * tex2DNode3.a );
		}

		ENDCG
	}
	CustomEditor "ASEMaterialInspector"
}
/*ASEBEGIN
Version=19002
22;346;1127;756;2187.377;434.5588;2.610532;True;True
Node;AmplifyShaderEditor.RangedFloatNode;8;-1256.794,29.50182;Inherit;False;Property;_V_Move;V_Move;6;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleTimeNode;9;-1031.567,-48.79145;Inherit;False;1;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;7;-1258.566,-139.9099;Inherit;False;Property;_U_Move;U_Move;5;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10;-787.0349,-148.535;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;18;-964.4744,511.123;Inherit;False;1;-1;4;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;11;-794.5425,31.64692;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;14;-686.9064,241.7603;Inherit;False;0;2;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.DynamicAppendNode;13;-626.0679,-68.09663;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.DynamicAppendNode;19;-619.1257,483.2377;Inherit;False;FLOAT4;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;16;-432.5364,566.1862;Inherit;False;Property;_If_OneTime;If_OneTime;4;1;[Enum];Create;True;0;2;UV_Move;0;Onetime_UV;1;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;17;-402.4601,274.6413;Inherit;False;2;2;0;FLOAT4;0,0,0,0;False;1;FLOAT2;0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleAddOpNode;12;-361.6754,15.96211;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.LerpOp;15;-212.0602,225.0456;Inherit;True;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.VertexColorNode;5;203.6448,155.9851;Inherit;False;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SamplerNode;3;212.6448,400.9851;Inherit;True;Property;_MianTex_Mask;MianTex_Mask;2;0;Create;True;0;0;0;False;0;False;-1;None;None;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SamplerNode;2;9.644836,-56.01486;Inherit;True;Property;_Mian_Texture;Mian_Texture;1;0;Create;True;0;0;0;False;0;False;-1;None;097fe29de19275248bab87ef015ad77c;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.ColorNode;6;187.6448,-241.0149;Inherit;False;Property;_Tex_Color;Tex_Color;3;1;[HDR];Create;True;0;0;0;False;0;False;1,1,1,1;1,1,1,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1;554.1748,-18.43046;Inherit;False;4;4;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;3;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;20;570.3325,240.1141;Inherit;False;4;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;869.9766,0;Float;False;True;-1;2;ASEMaterialInspector;0;0;Unlit;TestWsr/New/UV_Move_Alph;False;False;False;False;False;False;False;False;False;True;False;False;False;False;False;False;False;False;False;False;False;Off;2;False;;0;False;;True;0;False;;0;False;;False;0;Custom;0.5;True;False;0;True;Custom;;Transparent;ForwardOnly;18;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;False;2;5;False;;10;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;0;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;15;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;10;0;7;0
WireConnection;10;1;9;0
WireConnection;11;0;8;0
WireConnection;11;1;9;0
WireConnection;13;0;10;0
WireConnection;13;1;11;0
WireConnection;19;0;18;3
WireConnection;19;1;18;4
WireConnection;17;0;19;0
WireConnection;17;1;14;0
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
WireConnection;20;0;6;4
WireConnection;20;1;2;4
WireConnection;20;2;5;4
WireConnection;20;3;3;4
WireConnection;0;2;1;0
WireConnection;0;9;20;0
ASEEND*/
//CHKSM=42F931D6758E2D21CD22E9CDE5B3C95D9B9A5601