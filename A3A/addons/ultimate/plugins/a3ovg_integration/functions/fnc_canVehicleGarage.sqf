#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_integration_fnc_canVehicleGarage

Description:
    AU-specific checks if vehicle can be added to the garage.

Parameters:
    0: _vehicle - vehicle object <OBJECT>
    1: _player - player object <OBJECT>

Returns:
    nil if allowed; throws a localized <STRING> if denied.

Environment:
    Client or server, Unscheduled

Author:
    Creep'nCrunch / jwoodruff40
---------------------------------------------------------------------------- */
if !assert(params[
    ["_vehicle", nil, [objNull]],
    ["_player", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _vehicle) exitWith {};
if !assert(!isNull _player) exitWith {};

if (!([] call FUNC(validateGarageLimit))) then {
    throw LLSTRING(GarageDenied_OverLimit);
};

if (!isNil {_vehicle getVariable "A3A_locked"}) then {
    throw LLSTRING(GarageDenied_Locked);
};

if (_vehicle getVariable ["SA_Tow_Ropes", []] isNotEqualTo []) then {
    throw LLSTRING(GarageDenied_Towing);
};

private _inFriendlyArea = [_vehicle] call FUNCMAIN(isWithinNearestFriendlyMarker) || { _vehicle inArea [markerPos "traderMarker", 50, 50] };
if (!_inFriendlyArea) then {
    throw LLSTRING(GarageDenied_BadLocation);
};

if ([getPosATL _player] call FUNCMAIN(enemyNearCheck)) then {
    throw LLSTRING(GarageDenied_EnemiesEngaging);
    
};

// Remove vehicle crew if present and only AI; otherwise throw an error if a player is inside
private _crew = crew _vehicle;
if (_crew isNotEqualTo []) then {
    if (side _vehicle isNotEqualTo teamPlayer) then { // ! This will also deny de-crewing & garaging vehicles where all crew are undercover, since undercover side is CIV
        throw LLSTRING(GarageDenied_HostileVehicle);
    };
    if (_crew findIf {isPlayer _x} isNotEqualTo -1) then {
        throw LLSTRING(GarageDenied_PlayerInVehicle);
    };
    [_player, _vehicle] call FUNCMAIN(moveOutCrew);
};

// Refund utility items without garaging them
private _vehicleType = typeOf _vehicle;
if (_vehicleType in A3A_utilityItemHM) then {
    private _flags = (A3A_utilityItemHM get _vehicleType) select 4;
    private _refund = _vehicle getVariable ['A3A_itemPrice', 0];

    if ("cmmdr" in _flags && _player isNotEqualTo theBoss) then {
        throw LLSTRING(GarageDenied_CommanderOnly);
    };

    private _exceptionString = LLSTRING(GarageUtility_Other);
    if ("loot" in _flags) then {
        [_vehicle, boxX, true, _refund] call A3A_fnc_ammunitionTransfer;
        _exceptionString = LLSTRING(GarageUtility_Loot);
    };
    if ("fuel" in _flags) then {
        _refund = floor (([_vehicle] call A3A_fnc_remainingFuel) * _refund);
        _exceptionString = LLSTRING(GarageUtility_Fuel);
    };
    if ("ammo" in _flags) then {
        _refund = floor (([_vehicle] call A3A_fnc_remainingAmmo) * _refund);
        _exceptionString = LLSTRING(GarageUtility_Ammo);
    };
    deleteVehicle _vehicle;
    if (_refund > 0) then { [0, _refund] spawn FUNCMAIN(resourcesFIA); };
    throw _exceptionString;
} else {
    if (["LandVehicle", "Ship", "Air"] findIf {_vehicle isKindOf _x} isEqualTo -1) then {
        throw localize "STR_A3OVG_UI_VehicleGarageDeniedNotAVehicle";
    };
};

nil;
