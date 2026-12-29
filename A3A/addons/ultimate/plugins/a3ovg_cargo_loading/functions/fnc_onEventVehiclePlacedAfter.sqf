#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_cargo_loading_fnc_onEventVehiclePlacedAfter

Description:
    A3OVG_EVENT_VEHICLE_PLACED_AFTER event handler

    Take care of properly cargo loading statics onto selected vehicle and
    removing them from the garage.

Parameters:
    0: _request - Placement request <HASHMAP>
    1: _object - Placed vehicle <OBJECT>
    2: _player - Player who placed the vehicle <OBJECT>

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onEventVehiclePlacedAfter),_this);

if !assert(params[
    ["_request", nil, [createHashMap]],
    ["_object", nil, [objNull]],
    ["_player", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _object) exitWith {};

private _cargoLoaded = _request get QGVAR(cargoLoaded);

TRACE_1(QFUNC(onEventVehiclePlacedAfter),_cargoLoaded);

_cargoLoaded apply {
    private _uuid = _x;
    private _vehicle = [_uuid] call a3ovg_vehicle_fnc_load;
    private _cargo = (_vehicle call["getClassName", []]) createVehicle[0,0,0];
    
    private _canLoad = [_object, _cargo] call EFUNC(logistics,canLoad);

    if assert(_canLoad isEqualType []) then {
        _vehicle call["restore", [_cargo]];
        _vehicle call["delete", []];

        (_canLoad + [true]) call EFUNC(logistics,load);
        [_cargo] call EFUNC(logistics,addLoadAction);
    };
};

nil;
