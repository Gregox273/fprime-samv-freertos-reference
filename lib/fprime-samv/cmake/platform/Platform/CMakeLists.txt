####
# Platform type configuration for SAM V targets.
####

register_fprime_config(
    SamVPlatformTypes
    AUTOCODER_INPUTS
        "${CMAKE_CURRENT_LIST_DIR}/PlatformTypes.fpp"
    HEADERS
        "${CMAKE_CURRENT_LIST_DIR}/PlatformTypes.h"
    INTERFACE
    BASE_CONFIG
)
