#define COMPONENT garage_a3ovg
#define SUBCOMPONENT storage_au
#define FUNCTION_NAME_INSERT fnc
#include "\x\A3A\addons\core\Includes\script_mod.hpp"

#ifndef METHOD_ABSTRACT
    #include "\z\a3ovg\addons\main\script_macros_oo.hpp"
    #undef REGISTER_CLASSDEF
    #define REGISTER_CLASSDEF(generator) ([[] call(generator)] call A3OVG_util_fnc_registerClassDefinition)
    #undef SUPER
    #define SUPER(methodName) ([_self, #methodName] call A3OVG_util_fnc_getParentMethod)
#endif

#ifndef SUBADDON
    #define SUBADDON QUOTE(DOUBLES(COMPONENT,SUBCOMPONENT))
#endif // SUBADDON
#ifndef QSUBADDON
    #define QSUBADDON QUOTE(SUBADDON)
#endif // QSUBADDON
