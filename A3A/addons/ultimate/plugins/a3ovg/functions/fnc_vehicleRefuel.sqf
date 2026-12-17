#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_fnc_vehicleRefuel

Description:
    Refuels a vehicle from available fuel sources.

Parameters:
    0: _vehicle - vehicle to refuel <OBJECT>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(vehicleRefuel),_this);

if !(isServer) exitWith { _this remoteExecCall[QFUNC(vehicleRefuel), 2] };

if !assert(params[
    ["_vehicle", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _vehicle) exitWith {};

private _garage = [] call a3ovg_fnc_getGarage;
_garage call["resupplyVehicles", [A3OVG_RESUPPLY_FUEL, [_vehicle]]];

nil;
