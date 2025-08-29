
Shader "SGame/Particles/Mask Alpha R"
{
    Properties
	{
        _Texture ("Texture", 2D) = "white" {}
        _Color ("Color", Color) = (1,1,1,1)
        _Value ("Value", Float ) = 2
        _U ("U", Float ) = 0
        _V ("V", Float ) = 0
        _NiuQu ("NiuQu", 2D) = "white" {}
        _NiuQuMax ("NiuQu Max", Range(0, 10)) = 1
        _N_U ("N_U", Float ) = 0
        _N_V ("N_V", Float ) = 0
        _MaskIntensity ("Mask Intensity", Float ) = 1
        _Mask ("Mask", 2D) = "white" {}

		[ToggleOff] _NoAlphaChannel("No Alpha Channel", Float) = 0

		_ZOffset("Z Offset", Float) = 0
		[Toggle(_Z_OFFSET)] _EnableZOffset("Enable Z Offset", Float) = 0
    }

    SubShader
	{
        Tags
		{
            "IgnoreProjector"="True"
            "Queue"="Transparent+10"
            "RenderType"="Transparent"
        }

        Pass
		{
            Blend SrcAlpha OneMinusSrcAlpha, Zero Zero

            Cull Off
            ZWrite Off
			Lighting Off
            
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag

			#pragma multi_compile __ _Z_OFFSET

            #pragma multi_compile _ _NOALPHACHANNEL_OFF

            #include "UnityCG.cginc"
            
            uniform half4 _Color;
            uniform sampler2D _Texture; uniform float4 _Texture_ST;
            uniform sampler2D _NiuQu; uniform float4 _NiuQu_ST;
            uniform half _Value;
            uniform float _NiuQuMax;
            uniform float _U;
            uniform float _V;
            uniform half _MaskIntensity;
            uniform sampler2D _Mask; uniform float4 _Mask_ST;
            uniform float _N_U;
            uniform float _N_V;

            struct VertexInput 
			{
                float4 vertex : POSITION;
                float2 texcoord0 : TEXCOORD0;
                half4 vertexColor : COLOR;
            };

            struct VertexOutput 
			{
                float4 pos : SV_POSITION;
                float4 uv0 : TEXCOORD0;
                half4 color : COLOR;
            };

			float _ZOffset;

            VertexOutput vert (VertexInput v)
			{
                VertexOutput o = (VertexOutput)0;
                o.uv0.xy = v.texcoord0;
                o.uv0.zw = TRANSFORM_TEX(v.texcoord0, _Mask);
                o.color = v.vertexColor;
                o.color.rgb *= _Color.rgb;
#if defined (_Z_OFFSET)					
				float4 worldPos = mul(unity_ObjectToWorld, v.vertex);
				float3 z_dir = normalize(worldPos.xyz - _WorldSpaceCameraPos);
				worldPos.xyz += z_dir * _ZOffset;
				o.pos = mul(UNITY_MATRIX_VP, worldPos);
#else

				o.pos = UnityObjectToClipPos(v.vertex);
#endif
                return o;
            }

			half4 frag(VertexOutput i) : SV_Target
			{                
                half4 maskTex = tex2D(_Mask, i.uv0.zw);
                float2 uvNiuqu = i.uv0.xy + _Time.g * float2(_N_U, _N_V);
                float4 niuquTex = tex2D(_NiuQu, TRANSFORM_TEX(uvNiuqu, _NiuQu));
                float2 uvMainTex = i.uv0.xy + _Time.g * float2(_U, _V) + niuquTex.r * _NiuQuMax;
                half4 mainTex = tex2D(_Texture, TRANSFORM_TEX(uvMainTex, _Texture));
                half3 emissive = maskTex.rgb * mainTex.rgb * _Value * i.color.rgb * i.color.a;

                half alpha = saturate(i.color.a * _Value * maskTex.a * maskTex.r * _MaskIntensity);
#if defined(_NOALPHACHANNEL_OFF)
                alpha *= mainTex.a;
#else
                alpha *= mainTex.r;
#endif
                return half4(emissive, alpha);
            }
            ENDCG
        }   
    }

    FallBack Off
}
