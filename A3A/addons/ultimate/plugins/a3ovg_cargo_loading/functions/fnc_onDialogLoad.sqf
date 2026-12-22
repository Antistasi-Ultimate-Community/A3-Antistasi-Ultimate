#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_cargo_loading_fnc_onDialogLoad

Description:
    Set up cargo loading controls

Parameters:
    0: _dialog - Garage dialog <DISPLAY>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onDialogLoad),_this);

if !assert(params[
    ["_dialog", nil, [displayNull]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};

[A3OVG_EVENT_UI_CARGO_LOADING_LIST_DBLCLICK, LINKFUNC(onDialogListDblClick), [_dialog]] call a3ovg_fnc_subscribeToUiEvent;
[A3OVG_EVENT_UI_CARGO_LOADING_UUID_LOAD, LINKFUNC(onEventUuidLoad), [_dialog]] call a3ovg_fnc_subscribeToUiEvent;
[A3OVG_EVENT_UI_CARGO_LOADING_UUID_UNLOAD, LINKFUNC(onEventUuidUnload), [_dialog]] call a3ovg_fnc_subscribeToUiEvent;
[A3OVG_EVENT_UI_CARGO_LOADING_UPDATE_LIST_ENTRIES, LINKFUNC(onDialogUpdateCargoLoadingList), [_dialog]] call a3ovg_fnc_subscribeToUiEvent;
[A3OVG_EVENT_UI_DIALOG_DATA_LOADING_DONE, LINKFUNC(onDialogDataLoaded)] call a3ovg_fnc_subscribeToUiEvent;
[A3OVG_EVENT_UI_TOCUPDATE, LINKFUNC(onDialogUpdateTOC), [_dialog]] call a3ovg_fnc_subscribeToUiEvent;
[A3OVG_EVENT_UI_VEHICLE_SELECTED_PLACEMENT, LINKFUNC(onEventVehicleSelectedPlacement), [_dialog]] call a3ovg_fnc_subscribeToUiEvent;
[A3OVG_EVENT_UI_VEHICLE_SELECTION_CHANGED, LINKFUNC(onEventVehicleSelectionChanged), [_dialog]] call a3ovg_fnc_subscribeToUiEvent;

private _controls = _dialog getVariable QUOTE(a3ovg_ui_controls);

_controls set["cargoLoadingGroup", _dialog displayCtrl IDC_RSCGARAGEDIALOG_GROUP_CARGO_LOADING];
_controls set["cargoLoadingList", _dialog displayCtrl IDC_RSCGARAGEDIALOG_LIST_CARGO_LOADING];

[IDC_RSCGARAGEDIALOG_LIST_CARGO_LOADING, "LBDblClick", A3OVG_EVENT_UI_CARGO_LOADING_LIST_DBLCLICK] call a3ovg_fnc_tieUiEventToEvent;

nil;
