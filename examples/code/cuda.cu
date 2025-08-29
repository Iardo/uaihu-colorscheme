// comment
/* block comment */
#include <cuda_runtime.h>
#include <cstdio>

#define MAX_COUNT 1024
#define CHECK(call) do { cudaError_t err = (call); if (err != cudaSuccess) return; } while (0)

__constant__ float SCALE = 2.0f;
__device__ int global_counter = 0;

template <typename T>
__device__ __forceinline__ T square(T value) {
    return value * value;
}

__global__ void saxpy(int count, float alpha, const float *__restrict__ x, float *y) {
    extern __shared__ float cache[];
    int index = blockIdx.x * blockDim.x + threadIdx.x;
    int stride = blockDim.x * gridDim.x;

    for (int i = index; i < count; i += stride) {
        cache[threadIdx.x] = x[i];
        __syncthreads();
        y[i] = alpha * cache[threadIdx.x] + y[i] * SCALE;
        atomicAdd(&global_counter, 1);
    }
}

int main() {
    float *host_x = nullptr, *device_x = nullptr, *device_y = nullptr;
    size_t bytes = MAX_COUNT * sizeof(float);
    dim3 block(256, 1, 1);
    dim3 grid((MAX_COUNT + block.x - 1) / block.x);
    cudaStream_t stream;

    cudaStreamCreate(&stream);
    CHECK(cudaMalloc((void **)&device_x, bytes));
    CHECK(cudaMalloc(&device_y, bytes));
    CHECK(cudaMemcpyAsync(device_x, host_x, bytes, cudaMemcpyHostToDevice, stream));

    saxpy<<<grid, block, block.x * sizeof(float), stream>>>(MAX_COUNT, 3.14f, device_x, device_y);

    cudaDeviceSynchronize();
    printf("Done: %s\n", cudaGetErrorString(cudaGetLastError()));
    cudaFree(device_x);
    cudaFree(device_y);
    return 0;
}
