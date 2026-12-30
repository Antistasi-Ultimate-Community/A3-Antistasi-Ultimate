#define SUBCOMPONENT a3ovg

#define DEBUG_MODE_NORMAL
// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE

#ifdef DEBUG_ENABLED_ULTIMATE_A3OVG
    #undef DEBUG_MODE_NORMAL
    #define DEBUG_MODE_FULL
#endif

#include "..\plugin.hpp"
#include "\z\a3ovg\addons\api\macros.hpp"
