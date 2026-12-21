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

private "_denial";
if (_vehicleObjectOrClass isEqualType objNull && {!isNull _owner}) then {
    _denial = ["canVehicleGarage", [_vehicle, _owner]] call a3ovg_core_fnc_runCallback;
};
if (!isNil "_denial") exitWith {
    LOG_3("Vehicle garaging of %1 denied for %2: %3",_vehicle,_owner,_denial);
    private _message = ["$STR_A3OVG_UI_VehicleGarageDenied", _denial] select (_denial isEqualType "");
    [_message] remoteExecCall ["a3ovg_ui_fnc_showHint", _owner];
};

[[_vehicle], _owner] call a3ovg_vehicle_fnc_garageServer;

nil;
