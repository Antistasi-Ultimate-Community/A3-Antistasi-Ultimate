#define A3OVG_RESUPPLY_AMMO QUOTE(DOUBLES(a3ovg,ammo))
#define A3OVG_RESUPPLY_FUEL QUOTE(DOUBLES(a3ovg,fuel))
#define A3OVG_RESUPPLY_REPAIR QUOTE(DOUBLES(a3ovg,repair))
#define A3OVG_RESUPPLY_TYPES [A3OVG_RESUPPLY_AMMO, A3OVG_RESUPPLY_FUEL, A3OVG_RESUPPLY_REPAIR]

#define REGISTER_CLASSDEF(generator) ([[] call(generator)] call a3ovg_fnc_registerClassDefinition)
#define SUPER(methodName) ([_self, #methodName] call a3ovg_fnc_ooGetParentMethod)
