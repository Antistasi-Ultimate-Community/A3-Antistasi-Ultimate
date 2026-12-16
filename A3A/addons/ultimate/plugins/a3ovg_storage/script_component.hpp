#define SUBCOMPONENT a3ovg_storage

#define DEBUG_MODE_NORMAL
// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE

#ifdef DEBUG_ENABLED_ULTIMATE_A3OVG_STORAGE
    #undef DEBUG_MODE_NORMAL
    #define DEBUG_MODE_FULL
#endif

#include "..\plugin.hpp"

#ifndef METHOD_ABSTRACT
    #include "\z\a3ovg\addons\main\script_macros_oo.hpp"
    #undef REGISTER_CLASSDEF
    #define REGISTER_CLASSDEF(generator) ([[] call(generator)] call a3ovg_util_fnc_registerClassDefinition)
    #undef SUPER
    #define SUPER(methodName) ([_self, #methodName] call a3ovg_util_fnc_getParentMethod)
#endif
