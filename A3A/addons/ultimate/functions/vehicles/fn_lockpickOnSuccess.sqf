#include "..\..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3U_fnc_lockpickOnSuccess

Description:
    Handles the successful completion of a lockpick attempt on a vehicle.

Parameters:
    0: _target - the vehicle that was successfully lockpicked <OBJECT>
    1: _unit - the player who performed the lockpick <OBJECT>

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
    ["_unit", nil, [objNull]]
]) exitWith {};

if !assert(!isNull _target) exitWith {};
if !assert(!isNull _unit) exitWith {};

_unit setVariable[QGVAR(isLockpicking), nil];

[_target, true] call A3U_fnc_lockpickCleanup;

[localize "STR_A3AU_action_lockpick_title", format [localize "STR_A3AU_action_lockpick_success", getText(configOf _target >> "displayName")]] call A3A_fnc_customHint;

nil;
