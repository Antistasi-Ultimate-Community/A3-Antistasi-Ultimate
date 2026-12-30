#include "script_component.hpp"

[A3OVG_EVENT_UI_DIALOG_LOAD, LINKFUNC(onDialogLoad)] call CBA_fnc_addEventHandler;
[A3OVG_EVENT_VEHICLE_PLACEMENT_ABORT, LINKFUNC(onEventVehiclePlacementAbort)] call CBA_fnc_addEventHandler;
[A3OVG_EVENT_VEHICLE_PLACEMENT_START, LINKFUNC(onEventVehiclePlacementStart)] call CBA_fnc_addEventHandler;

nil;
