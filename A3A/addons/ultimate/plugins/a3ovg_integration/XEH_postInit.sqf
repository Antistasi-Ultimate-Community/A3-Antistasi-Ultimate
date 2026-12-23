#include "script_component.hpp"

GVAR(vehicleLimitBase) = [configFile >> "A3OVG_Config" >> "vehicleLimitBase", "NUMBER", 20] call CBA_fnc_getConfigEntry;
GVAR(vehicleLimitIncrement) = [configFile >> "A3OVG_Config" >> "vehicleLimitIncrement", "NUMBER", 4] call CBA_fnc_getConfigEntry;
[A3OVG_EVENT_VEHICLE_PLACED_AFTER, LINKFUNC(onEventVehiclePlacedAfter)] call CBA_fnc_addEventHandler;

nil;
