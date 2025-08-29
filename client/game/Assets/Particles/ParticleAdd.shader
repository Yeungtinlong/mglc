// Unity built-in shader source. Copyright (c) 2016 Unity Technologies. MIT license (see license.txt)

Shader "SGame/Particles/Additive" 
{
	Properties 
	{
		[Enum(LessEqual, 4, Always, 8)] _ZT("ZTest", Float) = 4
		[Enum(UnityEngine.Rendering.BlendMode)] _AlphaSrcBlendMode("Alpha Src Blend Mode", Float) = 0
		[Enum(UnityEngine.Rendering.BlendMode)] _AlphaDestBlendMode("Alpha Dest Blend Mode", Float) = 0		
		_TintColor ("Tint Color", Color) = (0.5,0.5,0.5,0.5)
		_MainTex ("Particle Texture", 2D) = "white" {}
		_Glow("Glow", Range(0,10)) = 1

		_ZOffset("Z Offset", Float) = 0

		[Toggle(_Z_OFFSET)] _EnableZOffset("Enable Z Offset", Float) = 0
	}

	Category 
	{
		Tags { "Queue"="Transparent+10" "IgnoreProjector"="True" "RenderType"="Transparent" "PreviewType"="Plane" }
		Blend SrcAlpha One, [_AlphaSrcBlendMode] [_AlphaDestBlendMode]
		Cull Off Lighting Off ZWrite Off
		ZTest [_ZT]

		SubShader 
		{
			Pass 
			{

				CGPROGRAM
				#pragma vertex vert
				#pragma fragment frag
				#pragma target 2.0

				#pragma multi_compile __ _Z_OFFSET

				#include "UnityCG.cginc"

				sampler2D _MainTex;
				half4 _TintColor;
				half _Glow;

				struct appdata_t 
				{
					float4 vertex : POSITION;
					half4 color : COLOR;
					float2 texcoord : TEXCOORD0;
				};

				struct v2f 
				{
					float4 vertex : SV_POSITION;
					half4 color : COLOR;
					float2 texcoord : TEXCOORD0;
				};

				float4 _MainTex_ST;
				float _ZOffset;

				v2f vert (appdata_t v)
				{
					v2f o;
					//o.vertex = UnityObjectToClipPos(v.vertex);
#if defined (_Z_OFFSET)					
					float4 worldPos = mul(unity_ObjectToWorld, v.vertex);
					float3 z_dir = normalize(worldPos.xyz - _WorldSpaceCameraPos);
					worldPos.xyz += z_dir * _ZOffset;
					o.vertex = mul(UNITY_MATRIX_VP, worldPos);
#else

					o.vertex = UnityObjectToClipPos(v.vertex);
#endif

					o.color = v.color;
					o.texcoord = TRANSFORM_TEX(v.texcoord,_MainTex);
					return o;
				}

				half4 frag (v2f i) : SV_Target
				{
					half4 col = i.color * _TintColor * tex2D(_MainTex, i.texcoord);
					fixed a = col.a;
					col *= _Glow;
					return half4(col.rgb, a);
				}

				ENDCG
			}
        }
    }
}
