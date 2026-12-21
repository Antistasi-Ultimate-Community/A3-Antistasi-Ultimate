#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_fnc_garageVehicle

Description:
    Adds vehicle to the garage.

Parameters:
    0: _vehicleObjectOrClass - vehicle object or class name <STRING,OBJECT>

Optional:
    1: _owner - owner of the vehicle <OBJECT>

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(garageVehicle),_this);

if !assert(params[
    ["_vehicleObjectOrClass", nil, ["", objNull]]
]) exitWith {};
if !assert(_vehicleObjectOrClass isEqualType "" || { !isNull _vehicleObjectOrClass }) exitWith {};

private _owner = param[1, objNull, [objNull]];

if !(isServer) exitWith { [_vehicleObjectOrClass, _owner] remoteExecCall[QFUNC(garageVehicle), 2] };

private _vehicle = _vehicleObjectOrClass;

if (_vehicle isEqualType "") then {
    _vehicle = _vehicle createVehicle[0, 0, 1000];
};

if !assert(!isNull _vehicle) exitWith { ERROR_1("Failed to create vehicle of class ""%1""",_vehicleObjectOrClass) };

[[_vehicle], _owner] call a3ovg_vehicle_fnc_garageServer;

nil;
