#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_selling_fnc_sellVehicle

Description:
    Sell the specified vehicle and handle the response.

Parameters:
    0: _vehicle - Vehicle to sell <HASHMAP>
    1: _responseUUID - UUID for response <STRING>

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(sellVehicle),_this);

if !assert(params[
    ["_vehicle", nil, [createHashMap]],
    ["_responseUUID", nil, [""]]
]) exitWith {};

[{
    TRACE_1(QFUNC(sellVehicle),_this);
    params["_receiver", "_responseUUID"];
    missionNamespace setVariable[_responseUUID, true, _receiver];
}, [remoteExecutedOwner, _responseUUID], 3] call CBA_fnc_waitAndExecute;

nil;
