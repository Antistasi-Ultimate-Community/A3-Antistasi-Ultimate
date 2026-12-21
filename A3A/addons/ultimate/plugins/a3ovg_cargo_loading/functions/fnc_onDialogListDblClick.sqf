#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_cargo_loading_fnc_onDialogListDblClick

Description:
    Handle double click events in cargo loadables list

Parameters:
    0: _control - Cargo loadables list <CONTROL>
    1: _selectedIndex - Index of the selected item <NUMBER>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onDialogListDblClick),_this);

if !assert(params[
    ["_control", nil, [controlNull]],
    ["_selectedIndex", nil, [0]]
]) exitWith {};
if !assert(!isNull _control) exitWith {};

if !assert(_thisArgs params[
    ["_dialog", nil, [displayNull]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};

if (_selectedIndex < 0) exitWith {};

private _enabled = _control lnbValue[_selectedIndex, 0] isNotEqualTo 0;
private _uuid = _control lnbData[_selectedIndex, 0];
private _cargoLoaded = _dialog getVariable QGVAR(cargoLoading);

if !(_enabled) exitWith {
    LOG_2("Control %1; element %2 is not enabled",_control,_selectedIndex);
    _control lnbSetCurSelRow -1;
};

_control ctrlEnable false;

if (_uuid in _cargoLoaded) then {
    LOG_3("Control %1; unloading UUID %2 (index %3)",_control,_uuid,_selectedIndex);
    [A3OVG_EVENT_UI_CARGO_LOADING_UUID_UNLOAD, [_dialog, _control, _uuid]] call FUNCMAIN(triggerLocalEvent);
} else {
    LOG_3("Control %1; loading UUID %2 (index %3)",_control,_uuid,_selectedIndex);
    [A3OVG_EVENT_UI_CARGO_LOADING_UUID_LOAD, [_dialog, _control, _uuid]] call FUNCMAIN(triggerLocalEvent);
};

nil;
