#include "Constants.inc"
#include "..\defines.inc"

Info("Skirmish occupants vs rivals event Init.");

private _difficult = random 10 < tierWar; ///maybe add a war level check, if high(7+) -> big battle(5 vs 5 squads)
private _difficult2 = random 10 < tierWar;

private _player = selectRandom (call SCRT_fnc_misc_getRebelPlayers);

if (isNil "_player") exitWith {
    Error("No players found, aborting.");
    isRivalEventInProgress = false;
    publicVariableServer "isRivalEventInProgress";
    rivalEventCooldown = 300;
    publicVariableServer "rivalEventCooldown";
};

if (gameMode in [2, 3]) exitWith {
	Info("Reb vs Occ/Reb vs Occ and Inv detected, aborting.");
	isRivalEventInProgress = false;
	publicVariableServer "isRivalEventInProgress";
	rivalEventCooldown = 300;
	publicVariableServer "rivalEventCooldown";
};

private _originPosition = position _player;
Info_2("%1 will be used as center of the event at %2 position.",name _player,str _originPosition);

private _potentialOutposts = (outposts + resourcesX + factories + citiesX) select { sidesX getVariable [_x, sideUnknown] == Occupants && {(getMarkerPos _x) distance2D _player < distanceSPWN*2.5}}; ///add a check for HQ
if (_potentialOutposts isEqualTo []) exitWith {
    Info("No outposts in proximity, aborting Skirmish fronline Event.");
    isRivalEventInProgress = false;
    publicVariableServer "isRivalEventInProgress";
    rivalEventCooldown = 300;
    publicVariableServer "rivalEventCooldown";
};
private _FrontlineOutpost = selectRandom _potentialOutposts;

private _side = Occupants; //?
private _side2 = Rivals;
private _faction = Faction(_side);
private _faction2 = Faction(_side2);
private _FrontlineOutpostPosition = getMarkerPos _FrontlineOutpost;

Info_2("Frontline outpost %1 at %2 will be used as center of the event.",_FrontlineOutpost,str _FrontlineOutpostPosition);

private _specOpsArray = if (_difficult) then {selectRandom (_faction get "groupSpecOpsRandom")} else {selectRandom ([_faction, "groupsTierSquads"] call SCRT_fnc_unit_flattenTier)}; ///maybe move this into fuction and roll every time?
private _specOpsArray2 = if (_difficult2) then {selectRandom (A3A_faction_riv get "groupsSquad")} else {selectRandom ((A3A_faction_riv get "groupsFireteam") + (A3A_faction_riv get "groupsSentry") + (A3A_faction_riv get "groupsAA") + (A3A_faction_riv get "groupsAT"))};

//(selectRandom ((A3A_faction_riv get "groupsSentry") + (A3A_faction_riv get "groupsAA") + (A3A_faction_riv get "groupsAT"))); //not very good
//selectRandom ((A3A_faction_riv get "groupsFireteam") + (A3A_faction_riv get "groupsAA") + (A3A_faction_riv get "groupsAT")); //mid
//(A3A_faction_riv get "groupsSquad") //good?

private _skirmishposition = [_originPosition, distanceSPWN*0.75, distanceSPWN, 1, 0, 10, 0, [], [[0,0,0],[0,0,0]]] call BIS_fnc_findSafePos;///pos player , distance distance spwn
private _skirmishposition2 = [_skirmishposition, 400, 550, 1, 0, 10, 0, [], [[0,0,0],[0,0,0]]] call BIS_fnc_findSafePos;

private _fnc_spawngroups = {
	params ["_amount","_amount2", "_vehiclesAmount" , "_vehiclesAmount2" , "_difficult" , "_difficult2"];
	for "_i" from 1 to _amount do {
		private _skirmishpositionActuall = [_skirmishposition, 100, 250, 1, 0, 5, 0, [], [[0,0,0],[0,0,0]]] call BIS_fnc_findSafePos;
		private _InfGroup = [_skirmishpositionActuall, _side, _specOpsArray] call A3A_fnc_spawnGroup;
		{[_x] call A3A_fnc_NATOinit} forEach units _InfGroup;
		_InfGroup setBehaviourStrong "AWARE";
		private _wp = _InfGroup addWaypoint [_skirmishposition, 50];
		_wp setWaypointSpeed "NORMAL";
		_wp setWaypointType "SAD";
		_InfGroups pushBack _InfGroup;

		private _vehicles = if (_difficult) then {selectRandom ((_faction get "vehiclesAirborne") + (_faction get "vehiclesLightTanks") + (_faction get "vehiclesTanks") + (_faction get "vehiclesAPCs") + (_faction get "vehiclesIFVs"))
					} else {selectRandom
					((_faction get "vehiclesLightUnarmed") + (_faction get "vehiclesLightArmed") + (_faction get "vehiclesAirborne") + (_faction get "vehiclesLightTanks") + (_faction get "vehiclesMilitiaAPCs") + 
					(_faction get "vehiclesMilitiaLightArmed") + (_faction get "vehiclesMilitiaCars"))
		};///add a check for a crew or vehicle type, if met order getout because weak vehicle or unarmed.
		private _vehicledata = [_skirmishpositionActuall, 0, _vehicles, _side] call A3A_fnc_spawnVehicle;
		private _vehicle = _vehicledata select 0;
		private _vehiclegroup = _vehicledata select 2;
		[_vehicle, Occupants] call A3A_fnc_AIVEHinit;
		_vehiclegroup setBehaviourStrong "AWARE";
		units _vehiclegroup join _InfGroup;
		private _uavPool = _faction getOrDefault ["uavsPortable", []];
		if (_difficult && {_uavPool isNotEqualTo []}) then {
			private _UAVtype = selectRandom _uavPool;
			private _uav = createVehicle [_UAVtype, _skirmishpositionActuall, [], 0, "FLY"];
			[_side, _uav] call A3A_fnc_createVehicleCrew;
			[_uav, _side] call A3A_fnc_AIVEHinit;
			_vehiclesArray pushBack _uav;
			private _groupUAV = group (crew _uav select 1);
			{[_x] joinSilent _InfGroup} forEach units _groupUAV;
		};
		[_InfGroup, "Patrol_Attack", 0, 300, 1000, true, _skirmishposition, true] call A3A_fnc_patrolLoop;
		[_vehiclegroup, "Patrol_Area", 0, 300, 1000, true, _skirmishposition, false] call A3A_fnc_patrolLoop;
		_vehiclesArray pushBack _vehicle;
	};
	for "_i" from 1 to _amount2 do {
		private _skirmishpositionActuall2 = [_skirmishposition2, 125, 150, 1, 0, 5, 0, [], [[0,0,0],[0,0,0]]] call BIS_fnc_findSafePos;
		private _Rivalsgroup = [_skirmishpositionActuall2, _side2, _specOpsArray2] call A3A_fnc_RivalsSpawnGroup;
		{[_x] call A3A_fnc_NATOinit} forEach units _Rivalsgroup;
		_Rivalsgroup setBehaviourStrong "AWARE";
		private _wp = _Rivalsgroup  addWaypoint [_skirmishposition, 50];
		_wp setWaypointSpeed "NORMAL";
		_wp setWaypointType "SAD";
		_Rivalsgroups pushBack _Rivalsgroup;

		private _vehicles2 = if (_difficult2) then {selectRandom ((A3A_faction_riv get "vehiclesRivalsAPCs") + (A3A_faction_riv get "vehiclesRivalsTanks"))} else {selectRandom ((A3A_faction_riv get "vehiclesRivalsCars") + 
		(A3A_faction_riv get "vehiclesRivalsLightArmed") + (A3A_faction_riv get "vehiclesRivalsTrucks"))};
		private _vehicledata2 = [_skirmishpositionActuall2, 0,_vehicles2, _side2] call A3A_fnc_RivalsSpawnVehicle;
		private _vehicle2 = _vehicledata2 select 0;
		private _vehiclegroup2 = _vehicledata2 select 2;
		[_vehicle2, Invaders] call A3A_fnc_AIVEHinit;
		_vehiclegroup2 setBehaviourStrong "AWARE";
		units _vehiclegroup2 join _Rivalsgroup;
		[_Rivalsgroup, "Patrol_Attack", 0, 300, 1000, true, _skirmishposition, true] call A3A_fnc_patrolLoop;
		[_vehiclegroup2, "Patrol_Area", 0, 300, 1000, true, _skirmishposition, true] call A3A_fnc_patrolLoop;
		_vehiclesArray2 pushBack _vehicle2;
	};
};
private _amount = round random 3;
if (_amount == 0) then {
	_amount = 1;
};
private _amount2 = _amount * 2;
if (_amount2 > 5) then {
	_amount2 = 5;
};
private _vehiclesAmount = round random 3;
private _vehiclesAmount2 = round random 3;
if (_vehiclesAmount2 == 0) then {
	_vehiclesAmount2 = 1;
};
private _InfGroups = [];
private _Rivalsgroups = [];
private _vehiclesArray = [];
private _vehiclesArray2 = [];

[_amount, _amount2, _vehiclesAmount , _vehiclesAmount2 ,_difficult ,_difficult2] call _fnc_spawngroups;
///dissable AI and wait until players are nearby? or just wait until players are nearby and then spawn units

private _friends = units _side inAreaArray [_skirmishposition, 1000, 1000];
private _friends2 = units _side2 inAreaArray [_skirmishposition, 1000, 1000];
private _friendGroups = allGroups select {(leader _x in _friends) and {isNull objectParent leader _x} };
private _friendGroups2 = allGroups select {(leader _x in _friends2) and {isNull objectParent leader _x} };

// Choose four random enemies to spot
private _allEnemiesSide1 = (units _side2) inAreaArray [_skirmishposition, 500, 500];
private _allEnemiesSide2 = (units _side) inAreaArray [_skirmishposition, 500, 500];
private _spottedEnemies = [];
private _spottedEnemies2 = [];
for "_i" from 0 to 3 do {
    if (_allEnemiesSide1 isEqualTo []) exitWith {};
    private _index = floor random (count _allEnemiesSide1);
    _spottedEnemies pushBack (_allEnemiesSide1 # _index);
    _allEnemiesSide1 deleteAt _index;
	if (_allEnemiesSide2 isEqualTo []) exitWith {};
    private _index2 = floor random (count _allEnemiesSide2);
    _spottedEnemies2 pushBack (_allEnemiesSide2 # _index2);
    _allEnemiesSide2 deleteAt _index2;
	_InfGroups apply {
        private _group = _x;
		if (isNull leader _group) then { continue };
        _spottedEnemies apply {
			[_group, [_x, 2]] remoteExec ["reveal", leader _group]
		};
    };
	_Rivalsgroups apply {
        private _group = _x;
		if (isNull leader _group) then { continue };
        _spottedEnemies2 apply {
			[_group, [_x, 2]] remoteExec ["reveal", leader _group]
		};
    };
	sleep 60;
};

private _timeOut = time + 1800;
waitUntil {time > _timeOut && (call SCRT_fnc_misc_getRebelPlayers) inAreaArray [_skirmishposition, distanceSPWN1, distanceSPWN1] isEqualTo []};
///If someone survived -> move to base from the check above?
///some sort of check needed to delete groups and vehicles smart way
{[_x] spawn A3A_fnc_vehDespawner} forEach (_vehiclesArray + _vehiclesArray2);
{[_x] spawn A3A_fnc_groupDespawner} forEach _InfGroups;
{[_x] spawn A3A_fnc_groupDespawner} forEach _Rivalsgroups;

isRivalEventInProgress = false;
publicVariableServer "isRivalEventInProgress";

rivalEventCooldown = [] call SCRT_fnc_rivals_getEventCooldown;
publicVariableServer "rivalEventCooldown";

Info("Frontline skirmish clean up event complete.");
