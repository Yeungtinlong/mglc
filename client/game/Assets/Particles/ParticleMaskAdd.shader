
Shader "SGame/Particles/Mask Add"
{
    Properties
	{
        _Texture ("Texture", 2D) = "white" {}
        _Color ("Color", Color) = (1,1,1,1)
        _Value ("Value", Float ) = 2
        _NiuQu ("NiuQu", 2D) = "white" {}
        _DUspeed ("DUspeed", Float ) = 0
        _DVsped ("DVsped", Float ) = 0
        _qiangdu ("qiangdu", Float ) = 0
        _Mask ("Mask", 2D) = "white" {}
        _U ("U", Float ) = 0
        _V ("V", Float ) = 0
		_Glow("Glow", Range(0,10)) = 1

		_ZOffset("Z Offset", Float) = 0
		[Toggle(_Z_OFFSET)] _EnableZOffset("Enable Z Offset", Float) = 0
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
            "IgnoreProjector"="True"
            "Queue"="Transparent+10"
            "RenderType"="Transparent"
        }

        Pass
		{            
            Blend One One, Zero Zero

            Cull Off
            ZWrite Off
			Lighting Off
            
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag

			#pragma multi_compile __ _Z_OFFSET

            #include "UnityCG.cginc"

            uniform half4 _Color;
            uniform sampler2D _Texture; 
			uniform float4 _Texture_ST;
            uniform sampler2D _NiuQu; 
			uniform float4 _NiuQu_ST;
            uniform half _Value;
            uniform float _U;
            uniform float _V;
            uniform sampler2D _Mask; 
			uniform float4 _Mask_ST;
            uniform float _DUspeed;
            uniform float _DVsped;
            uniform float _qiangdu;
			uniform half _Glow;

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
                float2 uvNiuqu = i.uv0.xy + float2(_DUspeed, _DVsped) * _Time.g;
                float4 niuquTex = tex2D(_NiuQu, TRANSFORM_TEX(uvNiuqu, _NiuQu));
                float2 uvMainTex = i.uv0.xy + _Time.g * float2(_U, _V) + niuquTex.r * _qiangdu;
                half4 mainTex = tex2D(_Texture, TRANSFORM_TEX(uvMainTex, _Texture));
                half4 maskTex = tex2D(_Mask, i.uv0.zw);
                half3 emissive = mainTex.rgb * _Value * i.color.rgb * i.color.a * maskTex.rgb * _Glow;

                return half4(emissive, 1);
            }
            ENDCG
        }  
    }

    FallBack Off
}
