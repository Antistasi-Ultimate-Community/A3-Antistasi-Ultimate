#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_cargo_loading_fnc_onEventUuidLoad

Description:
    A3OVG_EVENT_UI_CARGO_LOADING_UUID_LOAD event handler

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
TRACE_1(QFUNC(onEventUuidLoad),_this);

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
if !assert(!(_uuid in _cargoLoaded)) exitWith {};

private _entry = _cargoLoadables get _uuid;

[[_uuid], {
    TRACE_2(QFUNC(onEventUuidLoad),_thisArgs,_this);

    params[["_vehicles", nil, [createHashMap]]];

    if !assert(_thisArgs params[
        ["_uuid", nil, [""]],
        ["_entry", nil, [createHashMap]],
        ["_cargoLoaded", nil, [[]]]
    ]) exitWith {};

    if !assert(_uuid in _vehicles) exitWith {};

    private _target = uiNamespace getVariable[QUOTE(a3ovg_ui_customize_previewVehicle), objNull];

    if !assert(!isNull _target) exitWith {};

    private _vehicle = _vehicles get _uuid;
    private _object = (_vehicle call["getClassName", []]) createVehicleLocal[0,0,0];

    _vehicle call["restore", [_object]];

    private _load = [_target, _object] call EFUNC(logistics,canLoad);

    if (_load isEqualType 0) exitWith {
        ERROR_3("Failed to cargo load %1 into %2: %3",_object,_target,_load);
    };

    (_load + [true]) call EFUNC(logistics,load);

    _cargoLoaded pushBack _uuid;
    [A3OVG_EVENT_UI_CARGO_LOADING_UPDATE_LIST_ENTRIES] call FUNCMAIN(triggerLocalEvent);
}, [_uuid, _entry, _cargoLoaded]] spawn a3ovg_fnc_loadVehicles;

nil;
