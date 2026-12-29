#include "script_component.hpp"

[A3OVG_EVENT_VEHICLE_GARAGE_BEFORE, LINKFUNC(onEventVehicleGarageBefore)] call CBA_fnc_addEventHandler;
[A3OVG_EVENT_VEHICLE_PLACED_AFTER, LINKFUNC(onEventVehiclePlacedAfter)] call CBA_fnc_addEventHandler;

nil;
