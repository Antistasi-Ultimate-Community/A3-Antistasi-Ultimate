#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_integration_fnc_onEventVehicleGarageBefore

Description:
    A3OVG_EVENT_VEHICLE_GARAGE_BEFORE event handler

    De-crews rebel AI-crewed vehicles before garaging,
    Refunds utility items instead of garaging.

    This handler is called *after* we've validated that an object can be garaged,
        but before it's actually committed to the garage storage.
    Meaning, we can perform actions on objects when a player attempts to garage them (e.g. a loot crate),
        without actually storing that object in the garage subsequent to these actions.

Parameters:
    0: _object - Vehicle object to be garaged <OBJECT>
    1: _player - Player object attempting to garage the vehicle <OBJECT>

Optional:

Returns:
    <BOOL> whether the object should be stored in the garage (for an object type we explicutly handle in this function)
    <NIL> if we are not explicitly handling that object here, in order to allow any other potential handlers to process it.

Environment:
    Server, Unscheduled

Author:
    Creep'nCrunch / jwoodruff40
---------------------------------------------------------------------------- */
if !assert(params[
    ["_object", nil, [objNull]],
    ["_player", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _object) exitWith {};
if !assert(!isNull _player) exitWith {};

if (crew _object isNotEqualTo []) exitWith {
    [_player, _object] call FUNCMAIN(moveOutCrew);
    true;
};

if (typeOf _object in A3A_utilityItemHM) exitWith {
    private _flags = (A3A_utilityItemHM get typeOf _object) select 4;
    private _refund = _object getVariable ['A3A_itemPrice', 0];

    private _hintMessage = LLSTRING(GarageUtility_Other);
    if ("loot" in _flags) then {
        [_object, boxX, true, _refund] call FUNCMAIN(ammunitionTransfer);
        _hintMessage = LLSTRING(GarageUtility_Loot);
    };
    if ("fuel" in _flags) then {
        _refund = floor (([_object] call FUNCMAIN(remainingFuel)) * _refund);
        _hintMessage = LLSTRING(GarageUtility_Fuel);
    };
    if ("ammo" in _flags) then {
        _refund = floor (([_object] call FUNCMAIN(remainingAmmo)) * _refund);
        _hintMessage = LLSTRING(GarageUtility_Ammo);
    };
    deleteVehicle _object;
    if (_refund > 0) then { [0, _refund] spawn FUNCMAIN(resourcesFIA); };
    [localize "$STR_A3OVG_Main_Title", _hintMessage] call FUNCMAIN(customHint);
    false;
};

nil;
