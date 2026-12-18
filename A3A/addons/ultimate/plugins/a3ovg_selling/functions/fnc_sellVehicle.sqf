#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_selling_fnc_sellVehicle

Description:
    Sell the specified vehicle and handle the response.

Parameters:
    0: _vehicle - Vehicle to sell <HASHMAP>
    1: _player - Player trying to sell <OBJECT>
    2: _responseUUID - UUID for response <STRING>

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(sellVehicle),_this);

if !assert(isServer) exitWith {};

if !assert(params[
    ["_vehicle", nil, [createHashMap]],
    ["_player", nil, [objNull]],
    ["_responseUUID", nil, [""]]
]) exitWith {};

if !assert(!isNull _player) exitWith {};

// It's been client-side validated, but we don't trust clients
private _result = ["canSellVehicle", [_vehicle, _player]] call a3ovg_core_fnc_runCallback;

if !(isNil "_result") then {
    INFO_3("%1(): attempt to sell vehicle UUID %2 aborted by callback: %3",QFUNC(sellVehicle),_vehicle call["getUUID"],_result);
    [A3OVG_EVENT_UI_PUSHSTATUS, [_result, true], _player] call FUNCMAIN(triggerTargetEvent);
} else {
    private _price = [_vehicle call["getClassName", []]] call FUNCMAIN(getVehicleSellPrice);
    [0, _price] spawn A3A_fnc_resourcesFIA;
    INFO_3("%1(): vehicle UUID %2 sold for %3",QFUNC(sellVehicle),_vehicle call["getUUID"],_price);
    _vehicle call["delete", []];
};

[{
    TRACE_1(QFUNC(sellVehicle),_this);
    params["_receiver", "_responseUUID", "_success"];
    missionNamespace setVariable[_responseUUID, _success, owner _receiver];
}, [_player, _responseUUID, isNil "_result"], 0.75] call CBA_fnc_waitAndExecute;

nil;
