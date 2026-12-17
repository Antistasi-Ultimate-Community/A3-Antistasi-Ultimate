#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_fnc_vehicleIsRepairSource

Description:
    Checks if a vehicle is a repair source

Parameters:
    0: _vehicle - vehicle to check <OBJECT>

Optional:

Returns:
    <BOOL> - whether the vehicle is a repair source

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(vehicleIsRepairSource),_this);

if !assert(params[
    ["_vehicle", nil, [objNull]]
]) exitWith { false };
if !assert(!isNull _vehicle) exitWith { false };
if !(alive _vehicle) exitWith { false };

if !(isNil "ace_repair_fnc_isRepairVehicle") exitWith {
    [_vehicle] call ace_repair_fnc_isRepairVehicle;
};

getRepairCargo _vehicle > 0;
