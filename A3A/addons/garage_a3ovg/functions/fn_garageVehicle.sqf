#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_garage_a3ovg_fnc_garageVehicle

Description:
    Adds vehicle to the garage.

Parameters:
    0: _vehicleClass - vehicle class name <STRING>

Optional:
    1: _ownerID - getPlayerUID of the vehicle owner <STRING>

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(garageVehicle),_this);

if !(isServer) exitWith { _this remoteExecCall[QFUNC(garageVehicle), 2] };

if !assert(params[
    ["_vehicleClass", nil, [""]]
]) exitWith {};

private _ownerID = param[1, nil, [""]];
private _vehicle = _vehicleClass createVehicle[0, 0, 1000];

if !assert(!isNull _vehicle) exitWith { ERROR_1("Failed to create vehicle of class ""%1""",_vehicleClass) };

private _vehicles = [[_vehicle], objNull] call a3ovg_vehicle_fnc_garageServer;

if !(isNil "_ownerID") then {
    _vehicles apply {
        _x call["setOwner", [_ownerID]];
    };
};

nil;
