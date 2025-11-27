Shader "Custom/SpriteOutline"
{
    Properties
    {
        _MainTex ("Sprite Texture", 2D) = "white" {}
        _Color ("Tint", Color) = (1,1,1,1)
        _OutlineColor ("Outline Color", Color) = (1,0,0,1)
        _OutlineThickness ("Outline Pixels", Float) = 1
        _AlphaThreshold ("Opaque Threshold", Range(0,1)) = 0.5
        _OutlineAlpha ("Outline Alpha", Range(0,1)) = 1
        _ManualFlipX ("Manual FlipX", Float) = 0
        _ManualFlipY ("Manual FlipY", Float) = 0
    }
    SubShader
    {
        Tags
        {
            "Queue"="Transparent"
            "RenderType"="Transparent"
            "IgnoreProjector"="True"
            "CanUseSpriteAtlas"="True"
        }
        Cull Off
        Lighting Off
        ZWrite Off
        Blend One OneMinusSrcAlpha

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"

            sampler2D _MainTex;
            float4 _MainTex_ST;
            float4 _MainTex_TexelSize;

            fixed4 _Color;
            fixed4 _OutlineColor;
            float _OutlineThickness;
            float _AlphaThreshold;
            float _OutlineAlpha;
            float _ManualFlipX;
            float _ManualFlipY;

            struct appdata
            {
                float4 vertex : POSITION;
                float2 uv : TEXCOORD0;
                fixed4 color : COLOR;
            };

            struct v2f
            {
                float4 pos : SV_POSITION;
                float2 uv : TEXCOORD0;
                fixed4 color : COLOR;
            };

            v2f vert (appdata v)
            {
                v2f o;
                o.pos = UnityObjectToClipPos(v.vertex);

                float2 uv = TRANSFORM_TEX(v.uv, _MainTex);
                if (_ManualFlipX > 0.5) uv.x = 1 - uv.x;
                if (_ManualFlipY > 0.5) uv.y = 1 - uv.y;

                o.uv = uv;
                o.color = v.color * _Color;
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {
                fixed4 baseCol = tex2D(_MainTex, i.uv) * i.color;
                bool inside = baseCol.a >= _AlphaThreshold;
                if (inside)
                    return baseCol;

                float texelX = _OutlineThickness * _MainTex_TexelSize.x;
                float texelY = _OutlineThickness * _MainTex_TexelSize.y;

                const int sampleCount = 8;
                float2 offsets[sampleCount] = {
                    float2(texelX, 0), float2(-texelX, 0),
                    float2(0, texelY), float2(0, -texelY),
                    float2(texelX, texelY), float2(-texelX, -texelY),
                    float2(texelX, -texelY), float2(-texelX, texelY)
                };

                float hit = 0;
                [unroll] for (int idx = 0; idx < sampleCount; idx++)
                {
                    float alpha = tex2D(_MainTex, i.uv + offsets[idx]).a;
                    hit += step(_AlphaThreshold, alpha);
                }

                float edgeMask = saturate(hit / sampleCount);
                if (edgeMask <= 0)
                    discard;

                fixed4 outline = fixed4(
                    _OutlineColor.rgb,
                    _OutlineColor.a * _OutlineAlpha * edgeMask
                );
                return outline;
            }
            ENDCG
        }
    }
}