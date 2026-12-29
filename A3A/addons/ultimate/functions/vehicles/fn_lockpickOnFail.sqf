#include "..\..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3U_fnc_lockpickOnFail

Description:
    Handles the failure of a lockpick attempt on a vehicle.

Parameters:
    0: _target - the vehicle that failed to be lockpicked <OBJECT>
    1: _caller - the player who attempted the lockpick <OBJECT>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
if !assert(params[
    ["_target", nil, [objNull]],
    ["_caller", nil, [objNull]]
]) exitWith {};

if !assert(!isNull _target) exitWith {};
if !assert(!isNull _caller) exitWith {};

_caller setVariable[QGVAR(isLockpicking), nil];

if !([_caller, _target] call A3U_fnc_canLockpick) exitWith {};

private _zones = call A3U_fnc_lockpickZones;

private _closestZone = (sidesX getVariable [([_zones, _caller] call BIS_fnc_nearestPosition), sideUnknown]);

// TODO: check if there's anybody around to notice the alarm
if (_closestZone isNotEqualTo teamPlayer) then {
    [_target, "alarmCar"] remoteExecCall ["say3D", 0, true]; 

    _caller setCaptive false;

    [localize "STR_A3AU_action_lockpick_title", localize "STR_A3AU_action_lockpick_aborted"] call A3A_fnc_customHint;
};

nil;
