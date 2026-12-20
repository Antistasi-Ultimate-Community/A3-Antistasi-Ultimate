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

private _cargoLoaded = _dialog getVariable QGVAR(cargoLoading);
private _cargoLoadables = _dialog getVariable QGVAR(cargoLoadables);

if !assert(_uuid in _cargoLoadables) exitWith {};
if !assert(_uuid in _cargoLoaded) exitWith {};

private _unloaded = objNull;
private _target = uiNamespace getVariable[QUOTE(a3ovg_ui_customize_previewVehicle), objNull];

[_target, true, [{
    TRACE_1(QFUNC(onEventUuidUnload),_this);
    params[["_node", nil, [[]]], ["_uuid", nil, [""]]];

    _node params["_cargo"];

    if (_cargo getVariable[QGVAR(uuid), ""] isNotEqualTo _uuid) then {
        false;
    } else {
        _unloaded = _cargo;
        true;
    };
}, _uuid]] call EFUNC(logistics,unload);

if !assert(!isNull _unloaded) exitWith {};

deleteVehicle _unloaded;
_cargoLoaded deleteAt(_cargoLoaded find _uuid);
[A3OVG_EVENT_UI_CARGO_LOADING_UPDATE_LIST_ENTRIES] call FUNCMAIN(triggerLocalEvent);

nil;
