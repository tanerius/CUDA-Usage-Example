# Name of the CUDA source file (without extension)
TARGET = gpu_math
SRC = $(TARGET).cu

# CUDA compiler and flags
NVCC = nvcc
NVCC_FLAGS = -O2 --use_fast_math

# Default target
all: $(TARGET)

# Compile the CUDA file
$(TARGET): $(SRC)
	$(NVCC) $(NVCC_FLAGS) -o $(TARGET) $(SRC)

# Run with arguments: make run ARGS="2.5 3 3"
run: $(TARGET)
	@echo "Running with args: $(ARGS)"
	@./$(TARGET) $(ARGS)

# Clean build artifacts
clean:
	rm -f $(TARGET)

# Rebuild from scratch
rebuild: clean all
