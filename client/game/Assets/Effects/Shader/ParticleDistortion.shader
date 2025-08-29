
Shader "SGame/Particles/Distortion"
{
    Properties 
	{
        _Diffuse ("Diffuse", 2D) = "white" {}
        _V ("V", Float ) = 0
        _U ("U", Float ) = 0
        _Niuqu ("Niuqu", 2D) = "white" {}
        _Value ("Value", Float ) = 1
        _V_1 ("V_1", Float ) = 0
        _U_1 ("U_1", Float ) = 0
        [HideInInspector]_Cutoff ("Alpha cutoff", Range(0,1)) = 0.5

		_ZOffset("Z Offset", Float) = 0

		[Toggle(_Z_OFFSET)] _EnableZOffset("Enable Z Offset", Float) = 0
    }

    SubShader
	{
        Tags 
		{
            "IgnoreProjector"="True"
            "Queue"="Overlay+10"
            "RenderType"="Transparent"
        }

		GrabPass{ }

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

			uniform sampler2D _GrabTexture;
            uniform sampler2D _Diffuse; uniform float4 _Diffuse_ST;
            uniform sampler2D _Niuqu; uniform float4 _Niuqu_ST;
            uniform float _V;
            uniform float _U;
            uniform float _Value;
            uniform float _V_1;
            uniform float _U_1;

            struct VertexInput
			{
                float4 vertex : POSITION;
                float2 texcoord0 : TEXCOORD0;
                float4 vertexColor : COLOR;
            };

            struct VertexOutput
			{
                float4 pos : SV_POSITION;
                float2 uv0 : TEXCOORD0;
                float4 vertexColor : COLOR;
                float4 projPos : TEXCOORD1;
            };

			float _ZOffset;

            VertexOutput vert (VertexInput v) 
			{
                VertexOutput o = (VertexOutput)0;
                o.uv0 = v.texcoord0;
                o.vertexColor = v.vertexColor;
                //o.pos = UnityObjectToClipPos( v.vertex );
#if defined (_Z_OFFSET)					
				float4 worldPos = mul(unity_ObjectToWorld, v.vertex);
				float3 z_dir = normalize(worldPos.xyz - _WorldSpaceCameraPos);
				worldPos.xyz += z_dir * _ZOffset;
				o.pos = mul(UNITY_MATRIX_VP, worldPos);
#else

				o.pos = UnityObjectToClipPos(v.vertex);
#endif

                o.projPos = ComputeGrabScreenPos (o.pos);
                COMPUTE_EYEDEPTH(o.projPos.z);
                return o;
            }

			half4 frag(VertexOutput i) : SV_Target
			{
                float2 uvNiuqu = i.uv0 + float2(_U_1, _V_1) * _Time.g;
                float4 niuquTex = tex2D(_Niuqu, TRANSFORM_TEX(uvNiuqu, _Niuqu));
                float2 uvDiffuse = i.uv0 + float2(_U, _V) * _Time.g + niuquTex.r;
                float4 diffuseTex = tex2D(_Diffuse, TRANSFORM_TEX(uvDiffuse, _Diffuse));
                float2 sceneUVs = (i.projPos.xy / i.projPos.w) + (_Value*diffuseTex.a * float2(diffuseTex.r, diffuseTex.g) * i.vertexColor.a);
                half4 sceneColor = tex2D(_GrabTexture, sceneUVs);

				return half4(sceneColor.rgb, 1);
            }

            ENDCG
        }
	}
}
