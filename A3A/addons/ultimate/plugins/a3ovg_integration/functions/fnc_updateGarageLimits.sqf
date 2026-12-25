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

// Update garage limits on left panel's caption control
([] call FUNC(getGarageLimits)) params["_count", "_limit"];

if (isNil { _control getVariable QGVAR(originalText) }) then {
    _control setVariable[QGVAR(originalText), ctrlText _control];
};

_control ctrlSetText format["%1 (%2/%3)", _control getVariable QGVAR(originalText), _count, _limit];

// Update tree categories count
private _tocEntries = values(_dialog getVariable QUOTE(a3ovg_ui_garage) call["getVehicleTOC", []]);
_control = _controls get "treeView";

private _categories = _control getVariable[QGVAR(categories), createHashMap];
_control setVariable[QGVAR(categories), _categories];

for "_leaf" from 0 to (_control tvCount []) - 1 do {
    private _category = _control tvData[_leaf];
    private _count = { _x get "category" isEqualTo _category } count _tocEntries;

    TRACE_2(QFUNC(updateGarageLimits),_category,_count);

    if (_count isEqualTo 0) then {
        if (_category in _categories) then {
            _control tvSetText[[_leaf], _categories get _category];
        };
    } else {
        if !(_category in _categories) then {
            _categories set[_category, _control tvText[_leaf]];
        };

        _control tvSetText[[_leaf], format["%1 (%2)", _categories get _category, _count]];
    };
};

TRACE_2(QFUNC(updateGarageLimits),_control,_control tvCount []);

nil;
