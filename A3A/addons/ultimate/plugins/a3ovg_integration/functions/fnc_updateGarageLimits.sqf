#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_integration_fnc_updateGarageLimits

Description:
    Update the garage limits text

Parameters:

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(updateGarageLimits),_this);

if !assert(_thisArgs params[
    ["_dialog", nil, [displayNull]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};

private _controls = _dialog getVariable QUOTE(a3ovg_ui_controls);
private _control = _controls get "limitsText";

([] call FUNC(getGarageLimits)) params["_count", "_limit"];

if (isNil { _control getVariable QGVAR(originalText) }) then {
    _control setVariable[QGVAR(originalText), ctrlText _control];
};

_control ctrlSetText format["%1 (%2/%3)", _control getVariable QGVAR(originalText), _count, _limit];

nil;
