Shader "Custom/BlendTwoTextures"
{
    Properties
    {
        _TexA      ("Texture A", 2D) = "white" {}
        _TexB      ("Texture B", 2D) = "white" {}
        _Blend     ("Blend Factor", Range(0,1)) = 0.5
    }
    SubShader
    {
        Tags { "RenderType"="Opaque" }
        LOD 100

        Pass
        {
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"

            sampler2D _TexA;
            sampler2D _TexB;
            float4 _TexA_ST;
            float4 _TexB_ST;
            float  _Blend;

            struct appdata
            {
                float4 vertex : POSITION;
                float2 uv     : TEXCOORD0;
            };

            struct v2f
            {
                float2 uvA : TEXCOORD0;
                float2 uvB : TEXCOORD1;
                float4 vertex : SV_POSITION;
            };

            v2f vert (appdata v)
            {
                v2f o;
                o.vertex = UnityObjectToClipPos(v.vertex);
                o.uvA = TRANSFORM_TEX(v.uv, _TexA);
                o.uvB = TRANSFORM_TEX(v.uv, _TexB);
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {
                fixed4 colA = tex2D(_TexA, i.uvA);
                fixed4 colB = tex2D(_TexB, i.uvB);
                return lerp(colA, colB, _Blend);
            }
            ENDHLSL
        }
    }
    FallBack "Diffuse"
}
