#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_integration_fnc_onDialogLoad

Description:
    Set up event handlers for integration changes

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

[A3OVG_EVENT_UI_DIALOG_DATA_LOADING_DONE, LINKFUNC(updateGarageLimits), [_dialog]] call a3ovg_fnc_subscribeToUiEvent;
[A3OVG_EVENT_UI_DIALOG_UPDATE_UI, LINKFUNC(updateGarageLimits), [_dialog]] call a3ovg_fnc_subscribeToUiEvent;
[A3OVG_EVENT_UI_TOCUPDATE, LINKFUNC(updateGarageLimits), [_dialog]] call a3ovg_fnc_subscribeToUiEvent;
[A3OVG_EVENT_UI_VEHICLE_DATA_CHANGED, LINKFUNC(updateGarageLimits), [_dialog]] call a3ovg_fnc_subscribeToUiEvent;

private _controls = _dialog getVariable QUOTE(a3ovg_ui_controls);

_controls set["limitsText", _dialog displayCtrl IDC_RSCGARAGEDIALOG_TEXT_LEFT_PANEL_TITLE];

nil;
