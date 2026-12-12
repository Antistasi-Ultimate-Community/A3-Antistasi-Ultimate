params ["_markerX"];

#include "..\..\script_component.hpp"
FIX_LINE_NUMBERS()
//Mission: Destroy the vehicle
if (!isServer and hasInterface) exitWith{};

private _difficultX = random 10 < tierWar;
private _bonus = [1, 2] select _difficultX;
private _positionX = getMarkerPos _markerX;
private _sideX = [Invaders, Occupants] select (sidesX getVariable [_markerX,sideUnknown] == Occupants);
private _faction = Faction(_sideX);
private _limit = ([120, 30] select _difficultX) call SCRT_fnc_misc_getTimeLimit;
_limit params ["_dateLimitNum", "_displayTime"];
private _nameDest = [_markerX] call A3A_fnc_localizar;
private _typeVehX = selectRandom (_faction get "vehiclesAA");

private _taskId = "DES" + str A3A_taskCount;
[
	[teamPlayer,civilian],
	_taskId,
	[
		format [localize "STR_A3A_Missions_DES_Vehicle_task_desc",_nameDest,_displayTime,getText (configFile >> "CfgVehicles" >> (_typeVehX) >> "displayName")],
		localize "STR_A3A_Missions_DES_Vehicle_task_header",
		_markerX
	],
	_positionX,false,0,true,"Destroy",true
] call BIS_fnc_taskCreate;
[_taskId, "DES", "CREATED"] remoteExecCall ["A3A_fnc_taskUpdate", 2];

private _groupX = grpNull;
private _veh = objNull;

private _vehicleDestroyedOrStolen = {
	!alive _veh || {(crew _veh) findIf {(_x getVariable ["spawner",false]) and (side group _x == teamPlayer)} != -1}
};
private _timeElapsedOrCompleted = {
	dateToNumber date > _dateLimitNum || {call _vehicleDestroyedOrStolen}
};
private _rebelsSpotted = {
	([distanceSPWN,0,leader _groupX,teamPlayer] call A3A_fnc_distanceUnits) findIf {leader _groupX knowsAbout _x > 1.4} != -1
};

// Wait for the zone to spawn in, or for time to run out
waitUntil {sleep 1; dateToNumber date > _dateLimitNum || {spawner getVariable _markerX == 0}};
private _spawned = spawner getVariable _markerX == 0;

if (_spawned) then {
	private _size = [_markerX] call A3A_fnc_sizeMarker;
	private _pos = if (_size > 40) then {
		[_positionX, 10, _size, 10, 0, 0.3, 0] call BIS_fnc_findSafePos
	} else {
		_positionX findEmptyPosition [10,60,_typeVehX]
	};
	_veh = createVehicle [_typeVehX, _pos, [], 0, "NONE"];
	_veh allowDamage false;
	_veh setDir random 360;
	[_veh, _sideX] call A3A_fnc_AIVEHinit;

	_groupX = createGroup _sideX;

	sleep 5;
	_veh allowDamage true;
	private _typeX = _faction get "unitCrew";
	for "_i" from 1 to 3 do {
		private _unit = [_groupX, _typeX, _pos, [], 0, "NONE"] call A3A_fnc_createUnit;
		[_unit,""] call A3A_fnc_NATOinit;
		sleep 2;
	};

	if (!_difficultX) then {
		waitUntil {sleep 1; call _rebelsSpotted || {call _timeElapsedOrCompleted}};
	};
	if (_difficultX || {call _rebelsSpotted}) then { _groupX addVehicle _veh };

	waitUntil {sleep 1; call _timeElapsedOrCompleted};
};

if (_spawned && {call _vehicleDestroyedOrStolen}) then {
	[_taskId, "DES", "SUCCEEDED"] call A3A_fnc_taskSetState;
	[0,300*_bonus] remoteExec ["A3A_fnc_resourcesFIA",2];
	[_sideX, 10, 60] remoteExec ["A3A_fnc_addAggression", 2];
	private _support = [5, 10] select (_sideX == Invaders);
	[0,_support*_bonus,_positionX] remoteExec ["A3A_fnc_citySupportChange",2];
	[1200*_bonus, _sideX] remoteExec ["A3A_fnc_timingCA",2];
	{
		[15*_bonus, _x] call A3A_fnc_addScorePlayer;
		[300*_bonus,_x] call A3A_fnc_addMoneyPlayer;
	} forEach (call SCRT_fnc_misc_getRebelPlayers);
	[5*_bonus,theBoss] call A3A_fnc_addScorePlayer;
	[200*_bonus,theBoss, true] call A3A_fnc_addMoneyPlayer;
} else {
	[_taskId, "DES", "FAILED"] call A3A_fnc_taskSetState;
	[-5*_bonus,-100*_bonus] remoteExec ["A3A_fnc_resourcesFIA",2];
	[5*_bonus,0,_positionX] remoteExec ["A3A_fnc_citySupportChange",2];
	[-600*_bonus, _sideX] remoteExec ["A3A_fnc_timingCA",2];
	[-10*_bonus,theBoss] call A3A_fnc_addScorePlayer;
};

[_taskId, "DES", 1200] spawn A3A_fnc_taskDelete;

waitUntil {sleep 1; (spawner getVariable _markerX == 2)};

if (_spawned) then {
	[_groupX] spawn A3A_fnc_groupDespawner;
	[_veh] spawn A3A_fnc_vehDespawner;
};
