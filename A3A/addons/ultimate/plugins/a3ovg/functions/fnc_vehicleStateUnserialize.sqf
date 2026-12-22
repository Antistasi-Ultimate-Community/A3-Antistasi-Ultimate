#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_fnc_vehicleStateUnserialize

Description:
    Unserializes the state of a vehicle

Parameters:
    0: _vehicle - the vehicle to unserialize <OBJECT>
    1: _serialized - the serialized state to apply <HASHMAP>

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
    ["_serialized", nil, [createHashMap]]
]) exitWith {[]};
if !assert(!isNull _vehicle) exitWith {[]};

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
