// comment
/* block comment */
#include "common.hlsli"
#define MAX_LIGHTS 4

cbuffer Camera : register(b0)
{
    float4x4 view_projection;
    float3 eye;
    float time;
};

Texture2D albedo_texture : register(t0);
SamplerState linear_sampler : register(s0);
RWStructuredBuffer<float4> output_buffer : register(u0);

static const float PI = 3.14159265;

struct VertexInput
{
    float3 position : POSITION;
    float2 uv       : TEXCOORD0;
    float3 normal   : NORMAL;
};

struct PixelInput
{
    float4 position : SV_POSITION;
    float2 uv       : TEXCOORD0;
};

float square(float value)
{
    return value * value;
}

PixelInput vs_main(VertexInput input)
{
    PixelInput output;
    output.position = mul(view_projection, float4(input.position, 1.0f));
    output.uv = input.uv;
    return output;
}

[numthreads(8, 8, 1)]
void cs_main(uint3 id : SV_DispatchThreadID)
{
    output_buffer[id.x] = float4(id.xyz, 1);
}

[earlydepthstencil]
float4 ps_main(PixelInput input) : SV_TARGET
{
    float4 base = albedo_texture.Sample(linear_sampler, input.uv);
    float3 total = 0;
    bool lit = true;

    [unroll]
    for (int i = 0; i < MAX_LIGHTS; i++)
    {
        if (lit && i != 2)
            total += base.rgb * saturate(dot(eye, input.position.xyz));
        else if (base.a < 0.01f)
            discard;
    }
    return float4(total * square(sin(time * PI)), 0xFF * 1e-2f);
}
