Shader "PostEffect/ToneCorrection"
{
    Properties
    {
        _Saturation("彩度", Range(0, 1)) = 1
        _Contrast("コントラスト", Range(0, 2)) = 1
    }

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

                half _Saturation;
                half _Contrast;

                half4 Frag(Varyings input) : SV_Target
                {
                    // 1. テクスチャの読み込み
                    half4 output = SAMPLE_TEXTURE2D(_BlitTexture, sampler_LinearRepeat, input.texcoord);
                    
                    // 2. 彩度の計算 (輝度係数を使用)
                    half grayscale = 0.2126 * output.r + 0.7152 * output.g + 0.0722 * output.b;
                    half4 monochromeColor = half4(grayscale, grayscale, grayscale, 1.0);
                    
                    // 3. 彩度の適用 (lerp関数を使用)
                    half4 outputColor = lerp(monochromeColor, output, _Saturation);

                    // 4. コントラストの計算
                    // 一度0.5を引いて、倍率(_Contrast)をかけ、再び0.5を足して明暗差を明確にする
                    outputColor = (outputColor - 0.5) * _Contrast + 0.5;

                    return outputColor;
                }
            ENDHLSL
        }
    }
}