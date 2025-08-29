
Shader "SGame/Particles/Dissolve Alpha Blend"
{
    Properties
	{
        _color_T ("color_T", 2D) = "white" {}
        _color ("color", Color) = (1.0, 1.0, 1.0, 1.0)
        _qiangdu ("qiangdu", Float ) = 1
        _dissulve_tex ("dissulve_tex", 2D) = "white" {}
        _dissuvle_vule ("dissuvle_vule", Float ) = 1
        _dissolve_edge_hard("dissolve_edge_hard", Range(1, 100)) = 100
        _mask ("mask", 2D) = "white" {}
        _maskintensity ("maskintensity", Float ) = 1
        _Edge_color ("Edge_color", Color) = (1.0, 1.0, 1.0, 1.0)
        _Edge_with ("Edge_with", Range(0, 1)) = 0.2
        _Edgeintensity ("Edgeintensity", Range(0, 10)) = 1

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
            Blend SrcAlpha OneMinusSrcAlpha

            Cull Off
            ZWrite Off
			Lighting Off
            
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag

			#pragma multi_compile __ _Z_OFFSET

            #include "UnityCG.cginc"

            uniform sampler2D _color_T; uniform float4 _color_T_ST;
            uniform half4 _color;
            uniform sampler2D _dissulve_tex; uniform float4 _dissulve_tex_ST;
            uniform half _dissuvle_vule;
            uniform sampler2D _mask; uniform float4 _mask_ST;
            uniform half _Edge_with;
            uniform half4 _Edge_color;
            uniform half _Edgeintensity;
            uniform half _qiangdu;
            uniform half _maskintensity;
            uniform half _dissolve_edge_hard;

            struct VertexInput
			{
                float4 vertex : POSITION;
                float2 texcoord0 : TEXCOORD0;
                half4 vertexColor : COLOR;
            };

            struct VertexOutput
			{
                float4 pos : SV_POSITION;
                float2 uv0 : TEXCOORD0;
                float4 uv1 : TEXCOORD1;
                half4 vertexColor : COLOR;
            };

			float _ZOffset;

            VertexOutput vert (VertexInput v)
			{
                VertexOutput o = (VertexOutput)0;
                o.uv0 = TRANSFORM_TEX(v.texcoord0, _color_T);
                o.uv1.xy = TRANSFORM_TEX(v.texcoord0, _dissulve_tex);
                o.uv1.zw = TRANSFORM_TEX(v.texcoord0, _mask);
                o.vertexColor = v.vertexColor;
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
                half4 _color_T_var = tex2D(_color_T, i.uv0);
                half4 _dissulve_tex_var = tex2D(_dissulve_tex, i.uv1.xy);
				half a = 1.0 - (_dissuvle_vule * i.vertexColor.b);
				half b = dot(_dissulve_tex_var.rgb, half3(0.3, 0.59, 0.11));
                half dissolveAmount = b - a;
				half c = a + _Edge_with;
                half3 emissive = ((_color_T_var.rgb*_color.rgb*_qiangdu)+(((step(a,b)-step(c,b))*_Edge_color.rgb*_Edge_color.a)*_Edgeintensity));
                half4 _mask_var = tex2D(_mask, i.uv1.zw);

                return half4(emissive,saturate(dissolveAmount*_dissolve_edge_hard)*(dot(_mask_var.rgb,half3(0.3,0.59,0.11))*_maskintensity)*i.vertexColor.a*_color.a*_color_T_var.r);
            }

            ENDCG
        }
	}
}
