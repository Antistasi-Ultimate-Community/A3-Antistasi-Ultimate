#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_cargo_loading_fnc_onEventVehiclePlacementAbort

Description:
    A3OVG_EVENT_VEHICLE_PLACEMENT_ABORT event handler

    Reset mutexes from cargo loaded vehicles

Parameters:
    0: _request - Placement request data <HASHMAP>
    1: _uuid - UUID of vehicle being placed <STRING>
    2: _player - Player who initiated the placement <OBJECT>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onEventVehiclePlacementAbort),_this);

if !assert(params[
    ["_request", nil, [createHashMap]],
    ["_uuid", nil, [""]],
    ["_player", nil, [objNull]]
]) exitWith {};

private _cargoLoaded = _request get QGVAR(cargoLoaded);

TRACE_1(QFUNC(onEventVehiclePlacementAbort),_cargoLoaded);

// Remove "in use" flag for cargo loaded vehicles
_cargoLoaded apply { [_x, objNull] remoteExecCall["a3ovg_core_fnc_setMutex", 2] };

nil;
