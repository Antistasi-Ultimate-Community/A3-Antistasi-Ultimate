#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_cargo_loading_fnc_onEventVehicleSelectedPlacement

Description:
    A3OVG_EVENT_UI_VEHICLE_SELECTED_PLACEMENT event handler

    Placed after "SELECT" button hit, before dialog closes down

Parameters:
    0: _vehicle - Vehicle selected for placement <HASHMAP>
    1: _request - Request data for vehicle placement provider <HASHMAP>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onEventVehicleSelectedPlacement),_this);

if !assert(params[
    ["_vehicle", nil, [createHashMap]],
    ["_request", nil, [createHashMap]]
]) exitWith {};

if !assert(_thisArgs params[
    ["_dialog", nil, [displayNull]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};

private _cargoLoaded = _dialog getVariable QGVAR(cargoLoading);

_request set[QGVAR(cargoLoaded), +_cargoLoaded];

// Mark cargo loaded vehicles as "in use" by player while placing
_cargoLoaded apply { [_x, player] remoteExecCall["a3ovg_core_fnc_setMutex", 2] };

nil;
