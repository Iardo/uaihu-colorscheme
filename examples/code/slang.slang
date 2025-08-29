// comment
/* block comment */
import common;
#define MAX_LIGHTS 4

interface ILight
{
    float3 illuminate(float3 position);
}

struct PointLight : ILight
{
    float3 color;
    float radius = 1.0;

    float3 illuminate(float3 position)
    {
        return color / max(dot(position, position), radius);
    }
};

struct Material<T : ILight>
{
    T light;
    property float roughness { get { return 0.5; } }
}

extension float3
{
    float length_squared() { return dot(this, this); }
}

[Differentiable]
float square(float value)
{
    return value * value;
}

generic<let N : int>
float sum_array(float values[N])
{
    float total = 0;
    for (int i = 0; i < N; i++) total += values[i];
    return total;
}

cbuffer Camera { float4x4 view_projection; }
ParameterBlock<PointLight> light_block;
StructuredBuffer<float4> input_buffer;
RWStructuredBuffer<float4> output_buffer;

[shader("compute")]
[numthreads(64, 1, 1)]
void compute_main(uint3 id : SV_DispatchThreadID)
{
    let light = light_block;
    var total = 0.0f;
    bool lit = true;

    for (int i = 0; i < MAX_LIGHTS; i++)
    {
        if (lit && i != 2) total += square(light.illuminate(input_buffer[i].xyz).x);
    }
    output_buffer[id.x] = float4(total, 1e-2, 0xFF, bwd_diff(square)(3.14).x);
}
