#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_garage_a3ovg_fnc_vehicleStateSerialize

Description:
    Serializes the state of a vehicle

Parameters:
    0: _vehicle - the vehicle to serialize <OBJECT>

Optional:

Returns:
    <ARRAY> The serialized state of the vehicle

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(vehicleStateSerialize),_this);

if !assert(params[
    ["_vehicle", nil, [objNull]]
]) exitWith {[]};
if !assert(!isNull _vehicle) exitWith {[]};

private _serialized = [];



_serialized;
