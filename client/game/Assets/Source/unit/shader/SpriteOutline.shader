Shader "Custom/SpriteOutline"
{
    Properties
    {
        _MainTex ("Sprite Texture", 2D) = "white" {}
        _Color ("Tint", Color) = (1,1,1,1)
        _OutlineColor ("Outline Color", Color) = (1,0,0,1)
        _OutlineThickness ("Outline Pixels", Float) = 1
        _FlipX ("Manual FlipX", Float) = 0
    }
    SubShader
    {
        Tags { "Queue"="Transparent" "RenderType"="Transparent" "CanUseSpriteAtlas"="True" }
        Cull Off ZWrite Off Blend One OneMinusSrcAlpha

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
            float _FlipX;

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
                if (_FlipX > 0.5) uv.x = 1 - uv.x;   // 可选：手动控制 flip
                o.uv = uv;
                o.color = v.color * _Color;
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {
                fixed4 col = tex2D(_MainTex, i.uv) * i.color;
                float2 texel = _OutlineThickness * _MainTex_TexelSize.xy;

                // 采样8方向
                fixed alpha = col.a;
                fixed neighborAlpha =
                    tex2D(_MainTex, i.uv + float2(texel.x, 0)).a +
                    tex2D(_MainTex, i.uv - float2(texel.x, 0)).a +
                    tex2D(_MainTex, i.uv + float2(0, texel.y)).a +
                    tex2D(_MainTex, i.uv - float2(0, texel.y)).a +
                    tex2D(_MainTex, i.uv + texel).a +
                    tex2D(_MainTex, i.uv - texel).a +
                    tex2D(_MainTex, i.uv + float2(texel.x, -texel.y)).a +
                    tex2D(_MainTex, i.uv + float2(-texel.x, texel.y)).a;

                if (alpha > 0.001)
                    return col; // 原像素
                if (neighborAlpha > 0.001)
                    return fixed4(_OutlineColor.rgb, _OutlineColor.a * saturate(neighborAlpha));
                return fixed4(0,0,0,0);
            }
            ENDCG
        }
    }
}