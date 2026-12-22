#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_cargo_loading_fnc_onEventVehiclePlacementStart

Description:
    A3OVG_EVENT_VEHICLE_PLACEMENT_START event handler

    Apply cargo loading for placed vehicle preview

Parameters:
    0: _request - Placement request <HASHMAP>
    1: _vehicle - Vehicle being placed <OBJECT>
    2: _player - Player who is placing the vehicle <OBJECT>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onEventVehiclePlacementStart),_this);

if !assert(params[
    ["_request", nil, [createHashMap]],
    ["_vehicle", nil, [objNull]],
    ["_player", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _vehicle) exitWith {};
if !assert(!isNull _player) exitWith {};

private _cargoLoaded = _request get QGVAR(cargoLoaded);

TRACE_1(QFUNC(onEventVehiclePlacementStart),_cargoLoaded);

if (_cargoLoaded isEqualTo []) exitWith {};

[_cargoLoaded, {
    params[["_vehicles", nil, [createHashMap]]];
    _thisArgs params["", "_target"];

    _vehicles apply {
        TRACE_2(QFUNC(onEventVehiclePlacementStart),_x,_y);

        private _cargo = (_y call["getClassName", []]) createVehicleLocal[0,0,0];
        private _canLoad = [_target, _cargo] call EFUNC(logistics,canLoad);

        TRACE_3(QFUNC(onEventVehiclePlacementStart),_target,_cargo,_canLoad);

        if !assert(_canLoad isEqualType []) then {
            deleteVehicle _cargo;
        } else {
            _y call["restore", [_cargo]];
            [EFUNC(logistics,load), _canLoad + [true]] call CBA_fnc_execNextFrame;
        };
    };
}, _this] spawn a3ovg_fnc_loadVehicles;

nil;
