#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_cargo_loading_fnc_onEventVehicleSelectionChanged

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

if !assert(_thisArgs params[
    ["_dialog", nil, [displayNull]]
]) exitWith {};

private _controls = _dialog getVariable QUOTE(a3ovg_ui_controls);
private _vehicle = param[0, nil];

private _cargoLoadingGroup = _controls get "cargoLoadingGroup";
private _cargoLoadingList = _controls get "cargoLoadingList";
private _tocEntries = _cargoLoadingGroup getVariable[QGVAR(statics), []];

// This list of UUIDs carries what we're cargo loading
_dialog setVariable[QGVAR(cargoLoading), []];

// Cargo loadable TOC entries cache
_dialog setVariable[QGVAR(cargoLoadables), nil];

// pre-hide
_cargoLoadingGroup ctrlShow false;

// No vehicle selection or nothing to cargo load
if (isNil "_vehicle" || _tocEntries isEqualTo []) exitWith {
    LOG("No vehicle selected or nothing cargo loadable in garage");
};

// Check if selected vehicle accepts cargo at all
if ([_vehicle call["getClassName", []]] call EFUNC(logistics,getVehCapacity) <= 0) exitWith {
    LOG_1("Vehicle ""%1"" has no cargo loading config",_vehicle call["getClassName"]);
};

private _config = [_vehicle call["getClassName", []]] call EFUNC(logistics,getNodeConfig);
TRACE_1(QFUNC(onEventVehicleSelectionChanged),_config);

LOG_2("We have %1 loadables and vehicle ""%2"" has cargo loading config",count _tocEntries,_vehicle call["getClassName"]);

// Populate cargo loading list
_cargoLoadingGroup ctrlShow true;
lnbClear _cargoLoadingList;

private _cache = createHashMap;

_tocEntries apply {
    private _entry = _x;
    private _index = _cargoLoadingList lnbAddRow[_entry get "displayName"];

    _cache set[_entry get "uuid", _entry];

    _cargoLoadingList lnbSetData[[_index, 0], _entry get "uuid"];
    _cargoLoadingList lnbSetValue[[_index, 0], 1]; // 0=disabled, 1=enabled
};

_dialog setVariable[QGVAR(cargoLoadables), _cache];
_cargoLoadingList lnbSort[0];

// Wait for preview vehicle, validate cargo loadables
[A3OVG_EVENT_UI_CARGO_LOADING_UPDATE_LIST_ENTRIES] call FUNCMAIN(triggerLocalEvent);

nil;
