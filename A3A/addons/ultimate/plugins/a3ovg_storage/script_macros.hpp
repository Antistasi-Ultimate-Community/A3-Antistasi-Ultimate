#include "..\plugin.hpp"
#include "\z\a3ovg\addons\main\script_macros_oo.hpp"

#undef REGISTER_CLASSDEF
#define REGISTER_CLASSDEF(generator) ([[] call(generator)] call a3ovg_util_fnc_registerClassDefinition)
#undef SUPER
#define SUPER(methodName) ([_self, #methodName] call a3ovg_util_fnc_getParentMethod)
