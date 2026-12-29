#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_fnc_vehicleStateUnserialize

Description:
    Unserializes the state of a vehicle

Parameters:
    0: _vehicle - the vehicle to unserialize <OBJECT>
    1: _serialized - the serialized state to apply <HASHMAP,ARRAY>

Optional:

Returns:
    Nothing

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(vehicleStateUnserialize),_this);

if !assert(params[
    ["_vehicle", nil, [objNull]],
    ["_serialized", nil, [createHashMap, []]]
]) exitWith {[]};
if !assert(!isNull _vehicle) exitWith {[]};

// unserialize saved HR_GRG vehicle state when A3OVG is loaded, if HR_GRG functions are still available
// done this way because unserialization is done during server load (fn_loadStat), before garage data migration to a3ovg runs
if (_serialized isEqualType []) exitWith {
    if !assert(_serialized params [
        ["_fuelState", [], [[],0]],
        ["_damageState", [], [[],0]],
        ["_ammoData", [], [[],0]],
        ["_ammoCargo", [], [[]]]
    ]) exitWith {
        ERROR_2("Failed to unserialize saved vehicle state for %1; invalid state data: %2",_vehicle,_serialized);
        nil;
    };
    if (isNil "HR_GRG_fnc_setState") exitWith {
        ERROR_1("Failed to unserialize saved vehicle state for %1; HR_GRG format, but HR_GRG is not available.",_vehicle);
        nil;
    };
    [_vehicle, _serialized] call HR_GRG_fnc_setState;
};

// Restore ammo cargo
_serialized get "ammo" params["_ammoCargo", "_aceRearmSupplyCount"];
_vehicle setAmmoCargo _ammoCargo;
if (!(isNil "ace_rearm_fnc_setSupplyCount") && (_aceRearmSupplyCount >= 0)) then {
    [_vehicle, _aceRearmSupplyCount] call ace_rearm_fnc_setSupplyCount
};

// Restore damage state
_serialized get "damage" params["_damageTotal", "_hitPointNames", "_hitPointDamage"];
_vehicle setDamage _damageTotal;
(_hitPointNames createHashMapFromArray _hitPointDamage) apply {
    _vehicle setHitPointDamage[_x, _y];
};

// Restore fuel state
_serialized get "fuel" params["_fuel", "_fuelCargo", "_aceRefuelCurrentFuelCargo"];
_vehicle setFuel _fuel;
_vehicle setFuelCargo _fuelCargo;
if !(isNil "ace_refuel_fnc_setFuel") then {
    [_vehicle, _aceRefuelCurrentFuelCargo] call ace_refuel_fnc_setFuel;
};

// Restore vehicle inventory if saved
if ("inventory" in _serialized) then {
    [_vehicle, _serialized get "inventory"] call a3ovg_vehicle_fnc_restoreInventory;
};

// Restore turret mags, pylons
_serialized get "magazines" params["_turretMags","_pylonsInfo"];

// Weed out turret mags that appear in pylons, too
_pylonsInfo = _pylonsInfo select {
    private _index = _turretMags find[_x select 3, _x select 2, _x select 4];
    if (_index >= 0) then {
        _turretMags deleteAt _index;
    };
};

_turretMags apply {
    _x params["", "_turretPath", ""];

    _vehicle removeAllMagazinesTurret _turretPath;
};

_turretMags apply { _vehicle addMagazineTurret _x };

_pylonsInfo apply {
    _x params["_id", "_name", "_turretPath", "_magClass", "_ammoCount"];

    _vehicle setPylonLoadout[_id, _magClass, false, _turretPath];
    _vehicle setAmmoOnPylon[_id, _ammoCount];
};

// Restore repair capability
if ("repair" in _serialized) then {
    _serialized get "repair" params["_repairCargo"];
    _vehicle setRepairCargo _repairCargo;
};

nil;
