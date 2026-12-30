#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_fnc_garageVehicles

Description:
    Adds vehicles to the garage based on their class.

Parameters:
    0: _vehicleClasses - array of vehicle class names <ARRAY>

Optional:
    1: _ownerID - getPlayerUID of the vehicle owner <STRING>

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(garageVehicles),_this);

if !assert(isServer) exitWith {};
if !assert(params[
    ["_vehicleClasses", nil, [[]]]
]) exitWith {};

private _ownerID = param[1, nil, [""]];
private _owner = if (isNil "_ownerID") then { objNull } else { [_ownerID] call BIS_fnc_getUnitByUID };

[_vehicleClasses, _owner] remoteExecCall[QUOTE(a3ovg_vehicle_fnc_garageServer), 2];

nil;
