#define SUBCOMPONENT garage_a3ovg

#define DEBUG_MODE_NORMAL
// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE

#ifdef DEBUG_ENABLED_GARAGE_A3OVG
    #undef DEBUG_MODE_NORMAL
    #define DEBUG_MODE_FULL
#endif

#include "..\plugin.hpp"
#include "\z\a3ovg\addons\api\macros.hpp"
