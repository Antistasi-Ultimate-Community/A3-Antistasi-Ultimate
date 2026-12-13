#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_garage_a3ovg_fnc_vehicleStateUnserialize

Description:
    Unserializes the state of a vehicle

Parameters:
    0: _vehicle - the vehicle to unserialize <OBJECT>
    1: _serialized - the serialized state to apply <ARRAY>

Optional:

Returns:
    Nothing

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(vehicleStateUnserialize),_this);

if !assert(params[
    ["_vehicle", nil, [objNull]],
    ["_serialized", nil, [[]]]
]) exitWith {[]};
if !assert(!isNull _vehicle) exitWith {[]};

nil;
