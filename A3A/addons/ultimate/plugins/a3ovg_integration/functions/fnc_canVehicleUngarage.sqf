#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_integration_fnc_canVehicleUngarage

Description:
    AU-specific checks if vehicle can be removed from the garage.

Parameters:
    0: _vehicle - vehicle data hashmap <HASHMAP>
    1: _player - player object <OBJECT>

Returns:
    nil if allowed; throws a localized <STRING> if denied.

Environment:
    Client, Unscheduled

Author:
    Creep'nCrunch / jwoodruff40
---------------------------------------------------------------------------- */
if !assert(params[
    ["_vehicle", nil, [createHashMap]],
    ["_player", nil, [objNull]]
]) exitWith {};

private _nearestFriendlyMarker = [_player] call FUNCMAIN(nearestFriendlyMarker);
private _isWithinMarker = [_player, _nearestFriendlyMarker] call FUNCMAIN(isWithinMarkerArea);
private _isAirbase = _nearestFriendlyMarker in airportsX;

private _className = _vehicle call["getClassName",[]];
private _isPlane = _className isKindOf "Plane";
private _isHelicopter = _className isKindOf "Helicopter";
private _isUav = getNumber(configFile >> "CfgVehicles" >> _className >> "isUav") isEqualTo 1;

// Deny un-garaging vehicle if it's a plane and not on an airbase,
// or if it's a helicopter and not on an airbase or near a built helipad
// Helicopters that are *also* UAVs (e.g. Darter drone) are not limited.
if (_isPlane || _isHelicopter) then {
    if !(
        _isAirbase ||
        {_isHelicopter && {_isUav || {A3A_buildingsToSave findIf {_x isKindOf "A3AU_RebHelipad_base_F" && {_x distance2D _player <=100}} isNotEqualTo -1}}}
    ) then {
        throw LLSTRING(UngarageDenied_AirVehicle);
    };
};

nil;
