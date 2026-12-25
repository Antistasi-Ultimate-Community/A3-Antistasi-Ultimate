#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_fnc_garageVehicle

Description:
    Adds vehicle to the garage.

Parameters:
    0: _vehicle - vehicle object <OBJECT>

Optional:
    1: _owner - owner of the vehicle <OBJECT>

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(garageVehicle),_this);
if !assert(hasInterface) exitWith { ERROR_1("%1(): is a client-side function",QFUNC(garageVehicle)) };

if !assert(params[
    ["_vehicle", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _vehicle) exitWith {};

private _owner = param[1, objNull, [objNull]];

[_vehicle, _owner] call a3ovg_vehicle_fnc_garageClient;

nil;
