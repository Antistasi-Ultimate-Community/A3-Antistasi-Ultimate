#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_selling_fnc_onEventVehicleSelectionChanged

Description:
    A3OVG_EVENT_UI_VEHICLE_SELECTION_CHANGED event handler

Parameters:

Optional:
    0: _vehicle - New UI selected vehicle (can be `nil`) <HASHMAP>

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onEventVehicleSelectionChanged),_this);

private _dialog = uiNamespace getVariable QUOTE(a3ovg_ui_dialog);
private _controls = _dialog getVariable QUOTE(a3ovg_ui_controls);
private _vehicle = param[0, nil];

// Restore tooltip to "Sell", abort if no vehicle is selected
if (isNil "_vehicle") exitWith {
    _controls get "sellingButton" ctrlSetTooltip LLSTRING(GarageDialog_BtnMiniSell_Label);
};

// Future hack; this event isn't documented, but who knows when its needed...
// (event name would be "A3A_ultimate_a3ovg_selling_Event_onBeforeSellVehicle")
if !(isNil { [QUOTE(TRIPLES(SUBADDON,Event,onBeforeSellVehicle)), [_vehicle]] call FUNCMAIN(triggerResultEvent) }) exitWith {
    LOG_2("%1(): onBeforeSellVehicle event answered; vehicle %2 not sold",QFUNC(onEventVehicleSelectionChanged),_vehicle call["getUUID"]);
};

// Change tooltip to "Sell for <price>"
private _price = [_vehicle call["getClassName", []]] call FUNCMAIN(getVehicleSellPrice);

TRACE_2(QFUNC(onEventVehicleSelectionChanged),_vehicle,_price);

_controls get "sellingButton" ctrlSetTooltip format[LLSTRING(GarageDialog_BtnMiniSell_Tooltip), [_price] call FUNCMAIN(formatCurrency)];

nil;
