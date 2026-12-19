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
    private _message = [CSTRING(SellConfirmation_Text), [_price] call FUNCMAIN(formatCurrency)];

    if !([_message, "$STR_A3OVG_Main_Title", _dialog] call FUNCMAIN(confirmYesNo)) exitWith {};

    private _result = ["canSellVehicle", [_vehicle, player]] call a3ovg_core_fnc_runCallback;
    if !(isNil "_result") exitWith {
        [A3OVG_EVENT_UI_PUSHSTATUS, [_result, true]] call FUNCMAIN(triggerLocalEvent);
    };

    // Unlock UI controls (false), tree too (true), don't queue (false)
    [A3OVG_EVENT_UI_DIALOG_FORCE_UI_UPDATE, [false, true, false]] call FUNCMAIN(triggerLocalEvent);

    private _responseUUID = [] call CBA_fnc_createUUID;
    [_vehicle, player, _responseUUID] remoteExecCall[QFUNC(sellVehicle), 2];

    [
        LLSTRING(SellingInProgressWait_Text),
        { !isNil { missionNamespace getVariable _responseUUID } },
        {
            private _success = missionNamespace getVariable _responseUUID;
            missionNamespace setVariable[_responseUUID, nil];

            // Unlock controls in case of failed sale. Unnecessary, or even
            // undesired for successful sales; those trigger change events that
            // handle other UI updates (such as updating the tree).
            if !(_success) then {
                // Unlock UI controls
                [A3OVG_EVENT_UI_DIALOG_FORCE_UI_UPDATE, [true]] call FUNCMAIN(triggerLocalEvent);
            };
        }
    ] call a3ovg_ui_fnc_dialogWaitUntilTrue;
};

nil;
