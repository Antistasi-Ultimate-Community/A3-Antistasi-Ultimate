#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_selling_fnc_onDialogLoad

Description:
    Set up UI handlers for logistics mini buttons

Parameters:
    0: _dialog - Garage dialog <DISPLAY>

Optional:

Example:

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

[A3OVG_EVENT_UI_DIALOG_UPDATE_UI, LINKFUNC(onUpdateUI)] call a3ovg_fnc_subscribeToUiEvent;
[A3OVG_EVENT_UI_VEHICLE_SELECTION_CHANGED, LINKFUNC(onEventVehicleSelectionChanged)] call a3ovg_fnc_subscribeToUiEvent;

private _controls = _dialog getVariable QUOTE(a3ovg_ui_controls);

_controls set["sellingButton", _dialog displayCtrl IDC_RSCGARAGEDIALOG_BTN_MINI_SELL];

nil;
