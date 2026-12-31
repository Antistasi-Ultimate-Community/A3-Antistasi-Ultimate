#include "..\..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_fnc_ammunitionTransfer

Description:
    Transfer ammunition, items, and weapons from one container/vehicle to another.

Parameters:
    0: _source - origin container/vehicle <OBJECT>
    1: _destination - destination container/vehicle <OBJECT>

Optional:
    2: _deleteSource - whether to delete the source after transfer <BOOL> (default: false)
    3: _refundPrice - funds to add after deleting the source <NUMBER> (default: 0)

Returns:
    Nothing

Environment:
    Server, Unscheduled
---------------------------------------------------------------------------- */
TRACE_1(QFUNCMAIN(ammunitionTransfer),_this);

if !assert(isServer) exitWith {};

if !assert(params[
    ["_source", nil, [objNull]],
    ["_destination", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _source) exitWith {};
if !assert(!isNull _destination) exitWith {};

private _deleteSource = param[2, false, [true]];
private _refundPrice = param[3, nil, [0]];

if (_source getVariable[QGVAR(ammunitionTransferBusy), false]) exitWith {};
_source setVariable[QGVAR(ammunitionTransferBusy), true];

private _ammunition = magazineCargo _source;
private _items = itemCargo _source;
private _weapons = [];
private _weaponsItemsCargo = weaponsItemsCargo _source;

private _backpacks = backpackCargo _source apply {
    _x call A3A_fnc_basicBackpack;
};

everyContainer _source apply {
    _x params["", "_container"];

    _ammunition append magazineCargo _container;
    _items append itemCargo _container;
    _weaponsItemsCargo append weaponsItemsCargo _container;
};

_weaponsItemsCargo apply {
    _weapons pushBack ([(_x select 0)] call BIS_fnc_baseWeapon);
    for "_i" from 1 to (count _x) - 1 do {
        private _thingX = _x select _i;
        if (_thingX isEqualType "") then {
            if (_thingX != "") then {_items pushBack _thingX};
        }
        else {
            if (_thingX isEqualType []) then {
                if (_thingX isNotEqualTo []) then {
                    _ammunition pushBack (_thingX select 0);
                };
            };
        };
    };
};

// Condense non-unlocked weapons into [class, count] map and put into dest
private _weaponsFinal = createHashMap;
_weapons apply {
    private _weapon = _x;
    if (!(_weapon in _weaponsFinal) && !(_weapon in unlockedWeapons)) then {
        _weaponsFinal set[_weapon, {_x == _weapon} count _weapons];
    };
};

_weaponsFinal apply {
    _destination addWeaponCargoGlobal[_x, _y];
};

// Condense non-unlocked ammunition into [class, count] map and put into dest
private _ammunitionFinal = createHashMap;
_ammunition apply {
    private _ammo = _x;
    if (!(_ammo in _ammunitionFinal) && !(_ammo in unlockedMagazines)) then {
        _ammunitionFinal set[_ammo, {_x == _ammo} count _ammunition];
    };
};

_ammunitionFinal apply {
    _destination addMagazineCargoGlobal[_x, _y];
};

// Condense non-unlocked items into [class, count] map and put into dest
private _itemsFinal = createHashMap;
_items apply {
    private _item = _x;
    if (!(_item in _itemsFinal) && !(_item in unlockedItems)) then {
        _itemsFinal set[_item, {_x == _item} count _items];
    };
};

_itemsFinal apply {
    _destination addItemCargoGlobal[_x, _y];
};

// Condense non-unlocked backpacks into [class, count] map and put into dest
private _backpacksFinal = createHashMap;
_backpacks apply {
    private _backpack = _x;
    if (!(_backpack in _backpacksFinal) && !(_backpack in unlockedBackpacks)) then {
        _backpacksFinal set[_backpack, {_x == _backpack} count _backpacks];
    };
};

_backpacksFinal apply {
    _destination addBackpackCargoGlobal[_x, _y];
};

// Refund box price
if !(isNil "_refundPrice" || { _refundPrice == 0 }) then {
    [0, _refundPrice] spawn A3A_fnc_resourcesFIA;
};

// Wrap up
if (_deleteSource) then {
    deleteVehicle _source;
} else {
    clearBackpackCargoGlobal _source;
    clearItemCargoGlobal _source;
    clearMagazineCargoGlobal _source;
    clearWeaponCargoGlobal _source;
};

if (_destination isNotEqualTo boxX) then {
    if !(isNull driver _destination) then {
        [petros, "hint", localize "STR_hints_arsenal_transfer_success", localize "STR_hints_arsenal_transfer_header"] remoteExec["A3A_fnc_commsMP", driver _destination];
    };
} else {
    if (_source != vehicleBox && (_source isKindOf "ReammoBox_F")) then {
        deleteVehicle _source;
    };

    private _updated = [] call A3A_fnc_arsenalManage;

    if (_updated != "") then {
        // If we're also refunded, messages will conflict, so delay this one
        [{
            [petros, "income", _this] remoteExec["A3A_fnc_commsMP", [teamPlayer, civilian]];
        }, format[localize "STR_hints_arsenal_transfer_updated", _updated], 2] call CBA_fnc_waitAndExecute;
    };
};

_source setVariable[QGVAR(ammunitionTransferBusy), false];

nil;
