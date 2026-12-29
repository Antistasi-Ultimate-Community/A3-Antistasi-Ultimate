#include "..\..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_fnc_empty

Description:
    Clear contents of a container/vehicle, optionally deleting it afterwards.

    If called without an object, the nearest suitable container/vehicle will be
    selected automatically. NOTE: for some reason, if `_object` is a static
    weapon, the function will do nothing; including deleting the vehicle.

Parameters:

Optional:
    0: _object - container/vehicle object to be emptied <OBJECT> (default: `objNull`)
    1: _deleteAfter - whether to delete the object after emptying <BOOL> (default: `false`)

Returns:
    Nothing

Environment:
    Client, Unscheduled
---------------------------------------------------------------------------- */
TRACE_1(QFUNCMAIN(empty),_this);

private _object = param[0, nil, [objNull]];
private _deleteAfter = param[1, false, [true]];
private _autoDiscovered = false;

if !(isNil "_object") then {
    if (_object isKindOf "StaticWeapon") then {
        _object = objNull;
    };
} else {
    private _objects = nearestObjects[boxX, ["Helicopter", "Plane", "LandVehicle", "ReammoBox_F"], 20];

    _objects = _objects select {
        !(isObjectHidden _x) &&
        (isNull attachedTo _x) &&
        !(_x isKindOf "StaticWeapon") &&
        // Prevent trolling by hiding UAVs near the arsenal
        { getNumber(configOf _x >> "isUAV") == 0 } &&
        // Prevent objects explicitly not allowed to be emptied
        { getNumber(configOf _x >> QGVAR(denyEmptyIntoArsenal)) == 0 }
    };

    _objects = _objects - [boxX, vehicleBox];
    _object = _objects param[0, objNull, [objNull]];
    _autoDiscovered = true;
};

if (isNull _object) exitWith {};

private _weapons = weaponCargo _object;
private _ammunition = magazineCargo _object;
private _items = itemCargo _object;
private _backpacks = backpackCargo _object;

private _moneyEarned = 0;

//money parse
_ammunition select { _x in arrayMoney } apply {
    private _moneyIndex = arrayMoney find _x;

    if (_moneyIndex != -1) then {
        _moneyEarned = _moneyEarned + (arrayMoneyAmount select _moneyIndex);
    };
};

if (_moneyEarned > 0) then {
    private _allPlayers = call BIS_fnc_listPlayers;
    private _playersCount = count _allPlayers;

    // How would this be zero...?
    if (_playersCount > 0) then {
        private _incomePerPlayer = round(_moneyEarned / _playersCount);

        _allPlayers apply {
            if (side _x == teamPlayer) then {
                [_incomePerPlayer, _x] call A3A_fnc_addMoneyPlayer;
            };
        };
    };

    [localize "STR_antistasi_actions_common_notifications_money_found_title", localize "STR_antistasi_actions_common_notifications_money_found_text"] remoteExecCall["A3A_fnc_customHint", teamPlayer];
};

private _todo = _weapons + _ammunition + _items + _backpacks;
private _displayName = getText(configOf _object >> "displayName");

if (_todo isEqualTo []) exitWith {
    if (_autoDiscovered) then {
        [localize "STR_A3A_ammunition_transfer_header", format[localize "STR_A3A_ammunition_transfer_veh_empty", _displayName]] call A3A_fnc_customHint;
    };

    if (_deleteAfter) then {
        deleteVehicle _object;
    };
};

if (_autoDiscovered) then {
    [localize "STR_A3A_ammunition_transfer_header", format[localize "STR_A3A_ammunition_transfer_success", _displayName]] call A3A_fnc_customHint;
};

[_object, boxX, _deleteAfter, RETNIL(_object getVariable "A3A_itemPrice")] remoteExecCall["A3A_fnc_ammunitionTransfer", 2];

nil;
