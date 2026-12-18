#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_selling_fnc_onMiniButtonClicked

Description:
    Handle mini button click events in the garage dialog

Parameters:
    0: _control - Mini button control <CONTROL>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onMiniButtonClicked),_this);

if !assert(params[
    ["_control", nil, [controlNull]]
]) exitWith {};
if !assert(!isNull _control) exitWith {};

[] spawn {
    private _dialog = uiNamespace getVariable QUOTE(a3ovg_ui_dialog);
    private _vehicle = _dialog getVariable QUOTE(a3ovg_ui_vehicle);

    if !assert(!isNil "_vehicle") exitWith {};

    private _price = [_vehicle call["getClassName", []]] call FUNCMAIN(getVehicleSellPrice);
    private _message = [CSTRING(GarageDialog_SellConfirmation_Text), [_price] call FUNCMAIN(formatCurrency)];

    if !([_message, localize "STR_A3OVG_Main_Title"] call FUNCMAIN(confirmYesNo)) exitWith {};

    // Now sell
};

nil;
