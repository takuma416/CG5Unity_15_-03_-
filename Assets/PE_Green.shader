Shader "PostEffect/Green"
{
    SubShader
    {
        Tags{ "RenderPipeline" = "UniversalPipeline" }
        Pass
        {
            ZWrite Off
            ZTest Always
            Blend Off
            Cull Off

            HLSLPROGRAM
                #pragma vertex Vert
                #pragma fragment Frag
                #pragma editor_sync_compilation

                #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
                #include "Packages/com.unity.render-pipelines.core/Runtime/Utilities/Blit.hlsl"

                // ピクセルシェーダー
                half4 Frag(Varyings input) : SV_Target
                {
                    // 画面のテクスチャを読み込む
                    half4 output = SAMPLE_TEXTURE2D(
                        _BlitTexture, sampler_LinearRepeat, input.texcoord);

                    // 赤成分(r)と青成分(b)を0にすることで、画面が緑色になる
                    output.r = 0;
                    output.b = 0;

                    return output;
                }
            ENDHLSL
        }
    }
}