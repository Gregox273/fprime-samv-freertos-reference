/**
 * Platform types for SAM V Cortex-M7 targets.
 */
#ifndef SAMV_PLATFORM_TYPES_H_
#define SAMV_PLATFORM_TYPES_H_

#include <stdint.h>
#ifndef __STDC_FORMAT_MACROS
#define __STDC_FORMAT_MACROS
#endif
#include <inttypes.h>

typedef uint32_t PlatformPointerCastType;
#define PRI_PlatformPointerCastType PRIx32

#endif
