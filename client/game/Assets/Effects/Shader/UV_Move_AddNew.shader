// Made with Amplify Shader Editor
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "TestWsr/New/UV_Move_Add_01"
{
	Properties
	{
		_Mian_Texture("Mian_Texture", 2D) = "white" {}
		_Mian_Texture1("Mian_Texture", 2D) = "white" {}
		_MianTex_Mask("MianTex_Mask", 2D) = "white" {}
		[HDR]_Tex_Color("Tex_Color", Color) = (1,1,1,1)
		[Enum(UV_Move,0,Onetime_UV,1)]_If_OneTime("If_OneTime", Float) = 1
		[HDR][Enum(UV_Move,0,Onetime_UV,1)]_If_OneTime1("If_OneTime", Float) = 1
		_U_Move("U_Move", Float) = 0
		_U_Move1("U_Move", Float) = 0
		_V_Move("V_Move", Float) = 0
		_V_Move1("V_Move", Float) = 0
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] _tex4coord2( "", 2D ) = "white" {}
		[HideInInspector] _tex3coord2( "", 2D ) = "white" {}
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
			float3 uv2_tex3coord2;
		};

		uniform float4 _Tex_Color;
		uniform sampler2D _Mian_Texture;
		uniform float _U_Move;
		uniform float _V_Move;
		uniform float4 _Mian_Texture_ST;
		SamplerState sampler_Mian_Texture;
		uniform float4 sampler_Mian_Texture_ST;
		uniform float _If_OneTime;
		uniform sampler2D _MianTex_Mask;
		uniform float4 _MianTex_Mask_ST;
		uniform sampler2D _Mian_Texture1;
		uniform float _U_Move1;
		uniform float _V_Move1;
		uniform float _If_OneTime1;

		inline half4 LightingUnlit( SurfaceOutput s, half3 lightDir, half atten )
		{
			return half4 ( 0, 0, 0, s.Alpha );
		}

		void surf( Input i , inout SurfaceOutput o )
		{
			float2 appendResult13 = (float2(( _U_Move * _Time.y ) , ( _V_Move * _Time.y )));
			float2 uv_Mian_Texture = i.uv_texcoord * _Mian_Texture_ST.xy + _Mian_Texture_ST.zw;
			float4 uv2s4sampler_Mian_Texture = i.uv2_tex4coord2;
			uv2s4sampler_Mian_Texture.xy = i.uv2_tex4coord2.xy * sampler_Mian_Texture_ST.xy + sampler_Mian_Texture_ST.zw;
			float2 appendResult19 = (float2(uv2s4sampler_Mian_Texture.z , uv2s4sampler_Mian_Texture.w));
			float2 lerpResult15 = lerp( ( appendResult13 + uv_Mian_Texture ) , ( uv_Mian_Texture + appendResult19 ) , _If_OneTime);
			float2 uv_MianTex_Mask = i.uv_texcoord * _MianTex_Mask_ST.xy + _MianTex_Mask_ST.zw;
			float2 appendResult27 = (float2(( _U_Move1 * _Time.y ) , ( _V_Move1 * _Time.y )));
			float3 uv2s3_MianTex_Mask = i.uv2_tex3coord2;
			uv2s3_MianTex_Mask.xy = i.uv2_tex3coord2.xy * _MianTex_Mask_ST.xy + _MianTex_Mask_ST.zw;
			float2 appendResult29 = (float2(uv2s4sampler_Mian_Texture.z , uv2s4sampler_Mian_Texture.w));
			float3 lerpResult33 = lerp( ( float3( appendResult27 ,  0.0 ) + uv2s3_MianTex_Mask ) , ( uv2s3_MianTex_Mask + float3( appendResult29 ,  0.0 ) ) , _If_OneTime1);
			o.Emission = ( _Tex_Color * tex2D( _Mian_Texture, lerpResult15 ) * i.vertexColor * tex2D( _MianTex_Mask, uv_MianTex_Mask ) * tex2D( _Mian_Texture1, lerpResult33.xy ) ).rgb;
			o.Alpha = 1;
		}

		ENDCG
	}
	CustomEditor "ASEMaterialInspector"
}
/*ASEBEGIN
Version=18500
-1920;0;1920;1059;1465.815;1184.294;1.011164;True;False
Node;AmplifyShaderEditor.RangedFloatNode;8;-1188.52,117.229;Inherit;False;Property;_V_Move;V_Move;9;0;Create;True;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;21;-956.4196,-866.1687;Inherit;False;Property;_V_Move1;V_Move;10;0;Create;True;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;22;-958.1915,-1035.58;Inherit;False;Property;_U_Move1;U_Move;8;0;Create;True;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;7;-1190.292,-52.18261;Inherit;False;Property;_U_Move;U_Move;7;0;Create;True;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleTimeNode;9;-963.2925,38.93576;Inherit;False;1;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleTimeNode;23;-750.4042,-944.4619;Inherit;False;1;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10;-718.7599,-60.80779;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;18;-1229.025,502.2605;Inherit;False;1;2;4;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TextureCoordinatesNode;25;-996.9246,-482.1483;Inherit;False;1;2;4;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;24;-494.1669,-864.0236;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;26;-486.6593,-1044.205;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;11;-726.2675,119.3741;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;28;-805.8463,-713.8643;Inherit;False;1;3;3;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.DynamicAppendNode;29;-673.8986,-477.0224;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.DynamicAppendNode;19;-905.999,506.3752;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.DynamicAppendNode;27;-325.6927,-963.7671;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.DynamicAppendNode;13;-557.7933,19.63058;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;14;-1038.958,270.5445;Inherit;False;0;2;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleAddOpNode;32;-165.9787,-963.7671;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;17;-693.144,396.4738;Inherit;True;2;2;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;31;-207.3134,-455.6489;Inherit;True;Property;_If_OneTime1;If_OneTime;6;2;[HDR];[Enum];Create;True;2;UV_Move;0;Onetime_UV;1;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;30;-461.0434,-586.9238;Inherit;True;2;2;0;FLOAT3;0,0,0;False;1;FLOAT2;0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;12;-398.0793,19.63057;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;16;-439.414,527.7487;Inherit;True;Property;_If_OneTime;If_OneTime;5;1;[Enum];Create;True;2;UV_Move;0;Onetime_UV;1;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;33;-177.1849,-769.1942;Inherit;True;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.LerpOp;15;-409.2855,214.2035;Inherit;True;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.ColorNode;6;187.6448,-241.0149;Inherit;False;Property;_Tex_Color;Tex_Color;4;1;[HDR];Create;True;0;0;False;0;False;1,1,1,1;1,1,1,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SamplerNode;34;40.1006,-1127.398;Inherit;True;Property;_Mian_Texture1;Mian_Texture;2;0;Create;True;0;0;False;0;False;-1;None;9a459a7a7cc9d214285b4791a9cd6665;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SamplerNode;3;102.4535,485.9243;Inherit;True;Property;_MianTex_Mask;MianTex_Mask;3;0;Create;True;0;0;False;0;False;-1;None;bc369885b7265ad49b203565a1fd89fd;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.VertexColorNode;5;203.6448,155.9851;Inherit;False;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SamplerNode;2;-192,-144;Inherit;True;Property;_Mian_Texture;Mian_Texture;1;0;Create;True;0;0;False;0;False;-1;None;9a459a7a7cc9d214285b4791a9cd6665;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1;660.685,-120.0828;Inherit;False;5;5;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;3;COLOR;0,0,0,0;False;4;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;869.9766,0;Float;False;True;-1;2;ASEMaterialInspector;0;0;Unlit;TestWsr/New/UV_Move_Add_01;False;False;False;False;False;False;False;False;False;True;False;False;False;False;False;False;False;False;False;False;False;Off;2;False;-1;0;False;-1;True;0;False;-1;0;False;-1;False;0;Custom;0.5;True;False;0;True;Custom;;Transparent;ForwardOnly;14;all;True;True;True;True;0;False;-1;False;0;False;-1;255;False;-1;255;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;False;2;15;10;25;False;0.5;False;4;1;False;-1;1;False;-1;0;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;Relative;0;;0;-1;-1;-1;0;False;0;0;False;-1;-1;0;False;-1;0;0;0;False;0.1;False;-1;0;False;-1;False;15;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;10;0;7;0
WireConnection;10;1;9;0
WireConnection;24;0;21;0
WireConnection;24;1;23;0
WireConnection;26;0;22;0
WireConnection;26;1;23;0
WireConnection;11;0;8;0
WireConnection;11;1;9;0
WireConnection;29;0;25;3
WireConnection;29;1;25;4
WireConnection;19;0;18;3
WireConnection;19;1;18;4
WireConnection;27;0;26;0
WireConnection;27;1;24;0
WireConnection;13;0;10;0
WireConnection;13;1;11;0
WireConnection;32;0;27;0
WireConnection;32;1;28;0
WireConnection;17;0;14;0
WireConnection;17;1;19;0
WireConnection;30;0;28;0
WireConnection;30;1;29;0
WireConnection;12;0;13;0
WireConnection;12;1;14;0
WireConnection;33;0;32;0
WireConnection;33;1;30;0
WireConnection;33;2;31;0
WireConnection;15;0;12;0
WireConnection;15;1;17;0
WireConnection;15;2;16;0
WireConnection;34;1;33;0
WireConnection;2;1;15;0
WireConnection;1;0;6;0
WireConnection;1;1;2;0
WireConnection;1;2;5;0
WireConnection;1;3;3;0
WireConnection;1;4;34;0
WireConnection;0;2;1;0
ASEEND*/
//CHKSM=8B3B0F680A990DDDE0C38A53D69528667FBA5C76