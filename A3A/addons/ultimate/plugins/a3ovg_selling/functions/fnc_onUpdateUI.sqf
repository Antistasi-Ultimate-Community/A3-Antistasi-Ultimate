#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_selling_fnc_onUpdateUI

Description:
    Handle updates to the UI elements in the garage dialog

Parameters:
    0: _dialog - The UI dialog display object <DISPLAY>
    1: _isLocked - Whether the dialog UI is locked <BOOL>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onUpdateUI),_this);

if !assert(params[
    ["_dialog", nil, [displayNull]],
    ["_isLocked", nil, [false]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};

private _controls = _dialog getVariable QUOTE(a3ovg_ui_controls);

_controls get "sellingButton" ctrlEnable !_isLocked;

nil;
