#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_fnc_vehicleStateSerialize

Description:
    Serializes the state of a vehicle

Parameters:
    0: _vehicle - the vehicle to serialize <OBJECT>

Optional:

Returns:
    <HASHMAP> The serialized state of the vehicle

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(vehicleStateSerialize),_this);

if !assert(params[
    ["_vehicle", nil, [objNull]]
]) exitWith {[]};
if !assert(!isNull _vehicle) exitWith {[]};

private _serialized = createHashMap;

// Serialize ammo state of the vehicle; for resupply vehicles, only
_serialized set["ammo", [
    getAmmoCargo _vehicle,
    if !(isNil "ace_rearm_fnc_getSupplyCount") then[{ [_vehicle] call ace_rearm_fnc_getSupplyCount }, { -1 }]
]];

// Serialize damage total and hit points
_serialized set["damage", [
    damage _vehicle,
    getAllHitPointsDamage _vehicle select 0,
    getAllHitPointsDamage _vehicle select 2
]];

// Serialize fuel state of the vehicle, cargo for resupply, ACE specific value
_serialized set["fuel", [
    fuel _vehicle,
    getFuelCargo _vehicle,
    _vehicle getVariable["ace_refuel_currentFuelCargo", getNumber(configOf _vehicle >> "ace_refuel_fuelCargo")]
]];

// If garage feature enabled, also serialize inventory
if (getNumber(configFile >> "A3OVG_Config" >> "Features" >> "storeInventory") isNotEqualTo 0) then {
    _serialized set["inventory", createHashMapFromArray[
        ["backpack", getBackpackCargo _vehicle],
        ["weapons", weaponsItemsCargo _vehicle],
        ["magazines", getMagazineCargo _vehicle],
        ["items", getItemCargo _vehicle]
    ]];
};

// Serialize turret and pylon magazines
_serialized set["magazines", [
    // [magClass,turretPath,ammoCount]
    magazinesAllTurrets _vehicle apply { _x select[0, 3] },
    // [id,name,turretPath,magClass,ammoCount]
    getAllPylonsInfo _vehicle apply { _x select[0, 5] }
]];

// Serialize repair capability of the vehicle
_serialized set["repair", [getRepairCargo _vehicle]];

_serialized;
