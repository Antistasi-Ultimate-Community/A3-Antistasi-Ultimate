#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_cargo_loading_fnc_onEventUuidUnload

Description:
    A3OVG_EVENT_UI_CARGO_LOADING_UUID_UNLOAD event handler

Parameters:
    0: _dialog - Dialog display <DISPLAY>
    1: _control - Control that triggered the event <CONTROL>
    2: _uuid - UUID of the cargo item <STRING>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onEventUuidUnload),_this);

if !assert(params[
    ["_dialog", nil, [displayNull]],
    ["_control", nil, [controlNull]],
    ["_uuid", nil, [""]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};
if !assert(!isNull _control) exitWith {};


nil;
