#include "..\..\script_component.hpp"

params [["_silent", false]];

private _totalPoints = (8 * count airportsX) + (6 * count milbases) + (4 * count seaports) + (2 * count outposts)
    + (count citiesX) + (2 * count resourcesX) + (2 * count factories);

private _rebelSites = markersX select {sidesX getVariable [_x,sideUnknown] == teamPlayer};
private _rebelPoints = 0;
{
    _rebelPoints = _rebelPoints + call {
        if (_x in citiesX) exitWith {1};
        if (_x in outposts or {_x in resourcesX or _x in factories}) exitWith {2};
        if (_x in seaports) exitWith {4};
        if (_x in milbases) exitWith {6};
        [0, 8] select (_x in airportsX);
    };
} forEach _rebelSites;

// war tier 10 = 70% of total points, WT8 = 42%, WT6 = 22%, WT4 = 8%, WT2 = 1%
private _tierWar = 1 + floor (9 * sqrt (_rebelPoints / (0.7 * _totalPoints)));
if (_tierWar > 10) then {_tierWar = 10};

if (_tierWar != tierWar) then {
    // Tier check during server boot-up is silent and needs no event triggered
    if !(_silent) then {
        [CBA_EVENT_SERVER_TIERWAR_CHANGED, [_tierWar, tierWar]] call FUNCMAIN(triggerLocalEvent);
		// Delay until next frame to allow propagation of public variable below
		[{ [petros, "tier", ""] remoteExec["A3A_fnc_commsMP", [teamPlayer, civilian]] }] call CBA_fnc_execNextFrame;
    };

    tierWar = _tierWar;
    publicVariable "tierWar";

    //Updates the vehicles and groups for the sites
    [] call A3A_fnc_updatePreference;
};
