#define SUBCOMPONENT a3ovg_cargo_loading

#define DEBUG_MODE_NORMAL
// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE

#ifdef DEBUG_ENABLED_ULTIMATE_A3OVG_CARGO_LOADING
    #undef DEBUG_MODE_NORMAL
    #define DEBUG_MODE_FULL
#endif

#include "..\plugin.hpp"
#include "RscDefine.hpp"
#include "\z\a3ovg\addons\main\cba_events.hpp"
#include "\z\a3ovg\addons\ui\cba_events.hpp"
