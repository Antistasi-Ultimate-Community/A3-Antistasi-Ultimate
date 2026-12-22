#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_fnc_canVehicleGarage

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

if (!isNil {_vehicle getVariable "A3A_locked"}) then {
    throw (localize "STR_HR_GRG_Feedback_addVehicle_Locked");
};

private _friendlyMarkers = (["Synd_HQ"] + outposts + seaports + airportsX + factories + resourcesX + milbases) select {sidesX getVariable [_x, sideUnknown] == teamPlayer};
if (!isNil "traderMarker") then {
    _friendlyMarkers pushBack traderMarker;
};
private _objects = [_player, _vehicle];
private _inFriendlyArea = _friendlyMarkers findIf {
    count (_objects inAreaArray _x) == 2 || {count (_objects inAreaArray [getMarkerPos _x, 50, 50]) == 2}
} != -1;
if (!_inFriendlyArea && {!(_vehicle isKindOf "Helicopter" && {nearestObjects [_vehicle, ["A3AU_RebHelipad_base_F"], 30, true] isNotEqualTo []})}) then {
    throw (format [localize "STR_HR_GRG_Feedback_addVehicle_badLocation", FactionGet(reb,"name")]);
};

if ([getPosATL _player] call FUNCMAIN(enemyNearCheck)) then {
    throw (localize "STR_HR_GRG_Feedback_addVehicle_enemiesEngaging");
};

if (_vehicle getVariable ["SA_Tow_Ropes", []] isNotEqualTo []) then {
    throw (localize "STR_HR_GRG_Feedback_addVehicle_SATow");
};

// ! these checks don't get hit due to A3OVG's own callback that denies garaging crewed vehicles
if (unitIsUAV _vehicle) then {
    if (crew _vehicle isNotEqualTo [] && {side _vehicle isNotEqualTo side _player}) then {
        throw (localize "STR_HR_GRG_Feedback_addVehicle_HostileUAV");
    };
} else {
    if ((attachedObjects _vehicle) findIf {(crew _x) findIf {alive _x} != -1} != -1) then {
        throw (localize "STR_HR_GRG_Feedback_addVehicle_Crewed");
    };
};

// ! this one also doesn't get hit due to A3OVG's 'not a vehicle' check
if (_vehicle isEqualTo vehicleBox) then {
    throw (localize "STR_HR_GRG_Feedback_addVehicle_GenericFail");
};

nil;
