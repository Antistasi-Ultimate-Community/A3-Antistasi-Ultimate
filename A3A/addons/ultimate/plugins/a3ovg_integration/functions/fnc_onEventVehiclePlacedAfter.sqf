#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_integration_fnc_onEventVehiclePlacedAfter

Description:
    A3OVG_EVENT_VEHICLE_PLACED_AFTER event handler

    Mimic old garage behavior where vehicles are resupplied automatically when
    being ungaraged (placed).

    Crew unmanned vehicles / statics with rebel AI.

    Add logistics load action to loadable objects (e.g. static weapons).

Parameters:
    0: _request - Placement request <HASHMAP>
    1: _object - Placed vehicle <OBJECT>
    2: _player - Player who placed the vehicle <OBJECT>

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onEventVehiclePlacedAfter),_this);

if !assert(params[
    ["_request", nil, [createHashMap]],
    ["_object", nil, [objNull]],
    ["_player", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _object) exitWith {};

INFO_1("Vehicle %1 placed; resupplying automatically",_request call["getVehicle"]);

private _garage = [] call a3ovg_fnc_getGarage;

[A3OVG_RESUPPLY_AMMO, [_object]] call a3ovg_garage_fnc_resupplyVehicles;
[A3OVG_RESUPPLY_FUEL, [_object]] call a3ovg_garage_fnc_resupplyVehicles;
[A3OVG_RESUPPLY_REPAIR, [_object]] call a3ovg_garage_fnc_resupplyVehicles;

if(unitIsUAV _object) then {
    [teamPlayer, _object] remoteExec [QFUNCMAIN(createVehicleCrew), _object];
    LOG_2("UAV-type vehicle (%1) placed by %2; vehicle auto-crewed with rebel AI",typeOf _object,name _player);
};

if ([typeOf _object] call EFUNC(logistics,isLoadable)) then {
    [_object] call EFUNC(logistics,addLoadAction);
};

nil;
