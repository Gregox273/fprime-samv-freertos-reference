####
# Platform file for SAMV71Q21B.
####

set(FPRIME_USE_POSIX OFF CACHE INTERNAL "Disable POSIX" FORCE)
set(FPRIME_HAS_SOCKETS OFF CACHE INTERNAL "Disable sockets" FORCE)

add_fprime_subdirectory("${CMAKE_CURRENT_LIST_DIR}/Platform")

register_fprime_config(
    PlatformSamv71q21b
    INTERFACE
    CHOOSES_IMPLEMENTATIONS
        Os_CountingSemaphore_Stub
        Os_File_Stub
        Os_Generic_PriorityQueue
        Os_Mutex_FreeRTOS
        Os_Cpu_Stub
        Os_Memory_Stub
        Os_Task_FreeRTOS
        Os_Console_Stub
        Os_RawTime_Stub
        Fw_StringFormat_snprintf
        Fw_StringScan_sscanf
    BASE_CONFIG
)

target_compile_definitions(PlatformSamv71q21b INTERFACE
    TGT_OS_TYPE_SAMV71Q21B
)
