#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_fnc_onGarageLoadedAfter

Description:
    Migrates legacy HR Garage stored vehicle data to A3OVG.

Parameters:
    None

Optional:
    None

Returns:
    Nothing

Environment:
    Server, Scheduled (but probably doesn't need to be)

Author:
    jwoodruff40
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onGarageLoadedAfter),_this);

INFO("Starting HR Garage --> A3OVG migration check.");

if (!isServer) exitWith {};

// Check if we need to migrate HR Garage data to A3OVG
private _migrated = missionNamespace getVariable [QGVAR(migrated), false];
if (_migrated) exitWith {
    INFO("HR Garage data already migrated to A3OVG, skipping.");
};

private _hrData = ["HR_Garage"] call FUNCMAIN(returnSavedStat);

if (isNil "_hrData" || { !(_hrData isEqualType []) } || { _hrData isEqualTo [] }) exitWith {
    INFO("No HR Garage data found in campaign save; marking migration as complete.");
    GVAR(migrated) = true;
};

_hrData params [
    ["_categories", [], [[]]],
    ["_lastUID", 0, [0]], // ! not used, unneeded by A3OVG
    ["_sources", [[],[],[]], [[]]] // ! not used, handled automagically by A3OVG
];

INFO_1("Migrating HR Garage save data to A3OVG (%1 categories).",count _categories);

// Create vehicle object, apply saved state, then give to A3OVG to store vehicle object in garage
// Unlike HR_Garage, damage / fuel is not restored automatically when sources present in garage
private _fnc_applyState = {
    params ["_tempVehicle", "_state"];

    _state params [
        ["_fuelState", 1, [[], 0]],
        ["_damageState", 0, [[], 0]],
        ["_ammoData", [], [[], 0]],
        ["_ammoCargo", [], [[]]]
    ];

    // Fuel state: <ARRAY> [fuel, fuel cargo, ACE fuel cargo] or <SCALAR> fuel
    if (_fuelState isEqualType 0) then {
        _tempVehicle setFuel _fuelState;
    } else {
        _fuelState params [["_fuel", 1, [0]], ["_fuelCargo", -1, [0]], "_aceFuel"];
        _tempVehicle setFuel _fuel;
        _tempVehicle setFuelCargo _fuelCargo;
        if (!isNil "_aceFuel" && { !isNil "ace_refuel_fnc_setFuel" }) then {
            [_tempVehicle, _aceFuel] call ace_refuel_fnc_setFuel;
        };
    };

    // Damage state: <ARRAY> [overall damage, hitpoint damage, repair cargo] or <SCALAR> damage
    if (_damageState isEqualType 0) then {
        _tempVehicle setDamage _damageState;
    } else {
        _damageState params [["_damage", 0, [0]], ["_hitDamage", [], [[]]], ["_repairCargo", -1, [0]]];
        _tempVehicle setDamage _damage;
        if (_hitDamage isNotEqualTo [] && { _hitDamage select 0 isEqualTo [] }) then { _hitDamage = _hitDamage select 1 };
        { _tempVehicle setHitIndex [_forEachIndex, _x, false] } forEach _hitDamage;
        _tempVehicle setRepairCargo _repairCargo;
    };

    // Ammo data: <ARRAY> [[isPylon, weapon/pylon data], ...] or <SCALAR> total vehicle ammo
    if (_ammoData isEqualType 0) then {
        _tempVehicle setVehicleAmmo _ammoData;
    } else {
        if (_ammoData isNotEqualTo []) then {
            private _weaponData = _ammoData select { !(_x select 0) };
            private _pylonData = _ammoData - _weaponData;

            { _tempVehicle removeMagazinesTurret [_x select 0, _x select 1] } forEach (magazinesAllTurrets _tempVehicle select { !("pylon" in toLower (_x select 0)) });
            { _tempVehicle addMagazineTurret (_x select 1) } forEach _weaponData;
            {
                (_x select 1) params ["_index", "", "_turret", "_magazine", "_count"];
                _tempVehicle setPylonLoadout [_index, _magazine, false, _turret];
                _tempVehicle setAmmoOnPylon [_index, _count];
            } forEach _pylonData;
        };
    };

    // Ammo cargo: <ARRAY> [vanilla/Antistasi ammo cargo, ACE ammo cargo]
    if (_ammoCargo isNotEqualTo []) then {
        _tempVehicle setAmmoCargo (_ammoCargo select 0);
        if ((_ammoCargo param [1, -1]) > -1 && { !isNil "ace_rearm_fnc_setSupplyCount" }) then {
            [_tempVehicle, _ammoCargo select 1] call ace_rearm_fnc_setSupplyCount;
        };
    };
};

private _migrated = 0;
private _skipped = 0;
_categories apply {
    // should be hashmap of vehicle UID : vehicle data;
    // but may be array of [vehicle UID, vehicle data] depending on exactly when and where this code runs due to save conversion routines,
    // so check just in case we refactor when / where this code is called
    private _storedVehicles = if (_x isEqualType createHashMap) then {
        values _x
    } else {
        _x apply { _x param [1, []] }
    };

    _storedVehicles apply {
        _x params [
            ["_displayName", "", [""]],
            ["_className", "", [""]],
            ["_lockUID", "", [""]],
            ["_checkoutUID", "", [""]], // ! not used
            ["_state", [], [[]]],
            ["_lockName", "", [""]], // ! not used
            ["_customization", [], [[]]]
        ];

        if (_className isEqualTo "" || { !isClass(configFile >> "CfgVehicles" >> _className) }) then {
            ERROR_2("Cannot migrate vehicle %1 (%2): class does not exist, skipping.",_displayName,_className);
            _skipped = _skipped + 1;
            continue;
        };

        private _tempVehicle = _className createVehicle [0,0,1000];

        if (isNull _tempVehicle) then {
            ERROR_2("Cannot migrate vehicle %1 (%2): vehicle creation failed, skipping.",_displayName,_className);
            _skipped = _skipped + 1;
            continue;
        };

        [_tempVehicle, _state] call _fnc_applyState;
        if (_customization isNotEqualTo []) then {
            ([_tempVehicle] + _customization) call BIS_fnc_initVehicle;
        };

        private _vehicle = [_tempVehicle] call a3ovg_vehicle_fnc_new;

        _vehicle call["setFaction", [sideUnknown]];

        if (_lockUID isEqualTo "") then {
            _vehicle call["setOwner", [objNull]];
        } else {
            _vehicle call["setOwner", [_lockUID]];
            _vehicle call["setLocked", [_lockUID]];
        };

        if (_vehicle call["write", []]) then {
            LOG_2("Migrated vehicle %1 (%2) to A3OVG.",_displayName,_className);
            _migrated = _migrated + 1;
        } else {
            ERROR_2("Failed to write migrated vehicle %1 (%2) to A3OVG storage, skipping.",_displayName,_className);
            _skipped = _skipped + 1;
        };

        deleteVehicle _tempVehicle;
    };
};

if (_migrated > 0) then {
    private _garage = [] call a3ovg_fnc_getGarage;
    _garage call["load", []];
    _garage call["syncAndNotify", []];
};

// mark garage migration as complete
GVAR(migrated) = true;

INFO_2("HR Garage --> A3OVG migration complete: %1 vehicles migrated, %2 skipped.",_migrated,_skipped);

nil;
