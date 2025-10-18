#include <iostream>
#include <cuda_runtime.h>

__global__ void compute(float a, float b, int op, float* result) {
    switch (op) {
        case 0: *result = a + b; break;
        case 2: *result = a - b; break;
        case 3: *result = a * b; break;
        case 4: *result = b != 0 ? a / b : 0.0f; break;
        default: *result = 0.0f; break;
    }
}

int main(int argc, char** argv) {
    if (argc != 4) {
        std::cerr << "Usage: " << argv[0] << " <float a> <float b> <int op>\n";
        std::cerr << "Operations: 0=add, 2=sub, 3=mul, 4=div\n";
        return 1;
    }

    float a = atof(argv[1]);
    float b = atof(argv[2]);
    int op = atoi(argv[3]);

    float *d_result, h_result = 0.0f;

    // Allocate GPU memory
    cudaMalloc(&d_result, sizeof(float));

    // Launch kernel with a single thread
    compute<<<1,1>>>(a, b, op, d_result);

    // Copy result back to host
    cudaMemcpy(&h_result, d_result, sizeof(float), cudaMemcpyDeviceToHost);

    // Print formatted output
    char op_char = '?';
    switch (op) {
        case 0: op_char = '+'; break;
        case 2: op_char = '-'; break;
        case 3: op_char = '*'; break;
        case 4: op_char = '/'; break;
    }

    std::cout << a << " " << op_char << " " << b << " = " << h_result << std::endl;

    // Cleanup
    cudaFree(d_result);

    return 0;
}
