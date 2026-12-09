####
# Toolchain file for arm-none-eabi-gcc
#
####

set(CMAKE_SYSTEM_NAME Generic)
set(FPRIME_PLATFORM samv71q21b CACHE INTERNAL "F Prime platform" FORCE)

set(CMAKE_SYSTEM_PROCESSOR arm)
set(CMAKE_CROSSCOMPILING 1)
set(CMAKE_TRY_COMPILE_TARGET_TYPE "STATIC_LIBRARY")

# Dynamically locate the compiler on the host system
find_program(ARM_GCC_EXECUTABLE arm-none-eabi-gcc)

if(NOT ARM_GCC_EXECUTABLE)
    message(FATAL_ERROR "arm-none-eabi-gcc not found in your PATH system environment variable.")
endif()

# Get the directory of the binary
get_filename_component(TOOLCHAIN_BIN_DIR "${ARM_GCC_EXECUTABLE}" DIRECTORY)

# Go up one level to get the root
get_filename_component(CMAKE_FIND_ROOT_PATH "${TOOLCHAIN_BIN_DIR}" DIRECTORY)

set(CMAKE_C_COMPILER "${TOOLCHAIN_BIN_DIR}/arm-none-eabi-gcc")
set(CMAKE_CXX_COMPILER "${TOOLCHAIN_BIN_DIR}/arm-none-eabi-g++")

# DO NOT EDIT: F prime searches the host for programs, not the cross
# compile toolchain
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
# DO NOT EDIT: F prime searches for libs, includes, and packages in the
# toolchain when cross-compiling.
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)

set(SAMV71Q21B_CPU_FLAGS 
    "-mcpu=cortex-m7 \
    -mthumb \
    -mfloat-abi=hard \
    -mfpu=fpv5-d16 \
    -march=armv7e-m+fp.dp"
)

set(CMAKE_C_FLAGS
    "${CMAKE_C_FLAGS} \
    ${SAMV71Q21B_CPU_FLAGS} \
    -fdata-sections \
    -ffunction-sections \
    -mlong-calls"
)

set(CMAKE_CXX_FLAGS
    "${CMAKE_CXX_FLAGS} \
    ${SAMV71Q21B_CPU_FLAGS} \
    -fdata-sections \
    -ffunction-sections \
    -fno-exceptions \
    -fno-rtti \
    -fno-threadsafe-statics \
    -mlong-calls"
)

set(CMAKE_ASM_FLAGS
    "${SAMV71Q21B_CPU_FLAGS}"
)
