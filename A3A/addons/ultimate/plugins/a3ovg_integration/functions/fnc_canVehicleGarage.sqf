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

// We can only de-crew and garage crewed vehicles if the crew are rebel AI
private _crew = crew _vehicle;
if (_crew isNotEqualTo []) then {
    if (side _vehicle isNotEqualTo teamPlayer) then { // ! This will also deny de-crewing & garaging vehicles where all crew are undercover, since undercover side is CIV
        throw LLSTRING(GarageDenied_HostileVehicle);
    };
    if (_crew findIf {isPlayer _x} isNotEqualTo -1) then {
        throw LLSTRING(GarageDenied_PlayerInVehicle);
    };
};

// Utility items can only be garaged (refunded) if the player is the commander
private _vehicleType = typeOf _vehicle;
if (_vehicleType in A3A_utilityItemHM) then {
    if (
        _player isNotEqualTo theBoss &&
        {"cmmdr" in ((A3A_utilityItemHM get _vehicleType) select 4)}
    ) then {
        throw LLSTRING(GarageDenied_CommanderOnly);
    };
} else {
    if (["LandVehicle", "Ship", "Air"] findIf {_vehicle isKindOf _x} isEqualTo -1) then {
        throw localize "STR_A3OVG_UI_VehicleGarageDeniedNotAVehicle";
    };
};

nil;
