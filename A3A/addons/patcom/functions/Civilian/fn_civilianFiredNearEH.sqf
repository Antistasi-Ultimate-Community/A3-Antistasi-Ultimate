/*
    Author: [Hazey]
    Description:
        Civilian Event Handler Actions.

    Arguments:
        0: _unit - The unit this action is called on <OBJECT>
        1: _firer - The unit that fired near <OBJECT>
        2: _distance - The distance from the firer to the unit <SCALAR>
        3: _weapon - The weapon used by the firer <STRING>
        4: _muzzle - muzzle that was used <STRING>
        5: _mode - current mode of the fired weapon <STRING>
        6: _ammo - The type of ammo used <STRING>
        7: _gunner - The gunner of the weapon, if applicable <OBJECT>

    Return Value:
        N/A

    Scope: Any
    Environment: Any
    Public: No

    Example: 
        _unit addEventHandler["FiredNear", A3A_fnc_civilianFiredNearEH];

    License: MIT License
*/

#include "..\..\script_component.hpp"
params["_unit", "_firer", "_distance", "_weapon", "_muzzle", "_mode", "_ammo", "_gunner"];

// Don't flinch if the shot was further away and suppressed
_firer weaponAccessories _muzzle params["_silencer"];
if (_distance > 30 && _silencer isNotEqualTo "" &&
    { getNumber(configFile >> "CfgWeapons" >> _silencer >> "ItemInfo" >> "soundTypeIndex") != 0 }) exitWith {};

_unit removeEventHandler[_thisEvent, _thisEventHandler];
private _anim = "ApanPercMstpSnonWnonDnon_ApanPknlMstpSnonWnonDnon";
[_unit, _anim] remoteExec ["switchMove"];

// We let the waypoint stuff happen in scheduled space.
[_unit] spawn {
    params ["_unit"];
    private _positionX = [getPosATL _unit, 100, 200, 0, 0, -1, 0] call A3A_fnc_getSafePos;
    _unit doMove _positionX;
    _unit forceWalk false;
    _unit setSpeedMode "FULL";

    // moveTo didn't work correctly, so we can't use moveToCompleted and a waitUntil here.
    // We settle for a 60 second sleep timer.
    sleep 60;

    [_unit, ""] remoteExec ["switchMove"];
    _unit setSpeedMode "LIMITED";
    _unit forceWalk true;
    _unit addEventHandler["FiredNear", LINKFUNCMAIN(civilianFiredNearEH)];
};

// Set random chance to play scream/panic sound.
if (random 1 > 0.35) then {
    // Get a list of tracks from the Civilian Fear tracks hashmap
    private _tracks = A3A_Civilian_Amb_Tracks get "Fear";
    if (_tracks isNotEqualTo []) then {
        private _panicNoise = selectRandom _tracks;
        [_unit, _panicNoise # 0] remoteExec ["say3D"];
    } else {
        Error("No Tracks found to make the unit scream");
    };
};
