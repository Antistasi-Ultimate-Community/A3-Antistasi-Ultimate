#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_cargo_loading_fnc_onDialogUpdateTOC

Description:
    Update cargo loading controls after TOP update

Parameters:
    0: _toc - Updated table of contents hashmap <HASHMAP>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onDialogUpdateTOC),_this);

if !assert(params[
    ["_toc", nil, [createHashMap]]
]) exitWith {};

if !assert(_thisArgs params[
    ["_dialog", nil, [displayNull]]
]) exitWith {};

private _controls = _dialog getVariable QUOTE(a3ovg_ui_controls);
private _cargoLoadingGroup = _controls get "cargoLoadingGroup";

private _uuids = keys _toc select {
    [_toc get _x get "class"] call FUNC(isCargoLoadable);
};

LOG_2("%1(): found %2 potentially cargo loadable vehicles",QFUNC(onDialogUpdateTOC),count _uuids);

_cargoLoadingGroup setVariable[QGVAR(statics), _uuids apply {
    private _entry = +(_toc get _x);
    _entry set["uuid", _x];
    _entry;
}];

nil;
