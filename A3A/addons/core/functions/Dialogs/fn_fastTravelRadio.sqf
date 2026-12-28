#include "..\..\script_component.hpp"
FIX_LINE_NUMBERS()

Trace_1(QFUNCMAIN(fastTravelRadio),_this);
#define HIDEMAP() (if (visibleMap) then {openMap false})

params [
    ["_quickMarker", "", [""]]
];

private _markersX = markersX + [respawnTeamPlayer];

// private _titleStr = localize "STR_A3A_fn_dialogs_ftradio_title";
private _titleStr = "Fast Travel";
if (limitedFT == 3) exitWith {[_titleStr, "Fast travel is disabled for this server."] call A3A_fnc_customHint}; // [_titleStr, localize "STR_A3A_fn_dialogs_ftradio_no_param"]
// This needs a proper stringtable ^

if (!isNil "traderMarker") then {
	_markersX pushBack traderMarker;
};

if (!isNil "isRallyPointPlaced" && {isRallyPointPlaced}) then {
	_markersX pushBack rallyPointMarker;
};

private _esHC = false;
if (count hcSelected player > 1) exitWith {
	[localize "STR_A3A_Dialogs_fast_travel_header", localize "STR_A3A_Dialogs_fast_travel_error_only_one_hc"] call SCRT_fnc_misc_deniedHint
};

private _groupX = nil;
if (count hcSelected player == 1) then {
	_groupX = hcSelected player select 0; 
	_esHC = true;
} else {
	_groupX = group player;
};
private _checkForPlayer = false;
if (!_esHC and {(limitedFT == 1 or limitedFT == 2)}) then {_checkForPlayer = true};
private _boss = leader _groupX;

if (_boss != player and {!_esHC}) then {_groupX = player};

if (_esHC && {{isPlayer _x} count units _groupX > 1}) exitWith {
	[localize "STR_A3A_Dialogs_fast_travel_header", localize "STR_A3A_Dialogs_fast_travel_error_player"] call SCRT_fnc_misc_deniedHint;
};

if (player != player getVariable ["owner",player]) exitWith {
	[localize "STR_A3A_Dialogs_fast_travel_header", localize "STR_A3A_Dialogs_fast_travel_no_controlai"] call SCRT_fnc_misc_deniedHint;
};

if (!_esHC and !isNil {vehicle player getVariable "SA_Tow_Ropes"}) exitWith {
	[localize "STR_A3A_Dialogs_fast_travel_header", localize "STR_A3A_Dialogs_fast_travel_no_towing"] call SCRT_fnc_misc_deniedHint;
};

if (!isNil "A3A_FFPun_Jailed" && {(getPlayerUID player) in A3A_FFPun_Jailed}) exitWith {
	[localize "STR_A3A_Dialogs_fast_travel_header", localize "STR_A3A_Dialogs_fast_travel_no_ff"] call SCRT_fnc_misc_deniedHint;
};

private _units = units _groupX;

if (_units findIf {
	private _vehicle = objectParent _x;
	private _driver = driver _vehicle;

	(!isNull _vehicle) && {
		_vehicle isKindOf "Boat" || !canMove _vehicle || {
			if !(_vehicle isKindOf "StaticWeapon") then[{
				!isPlayer _driver && isNull _driver
			}, {
				isNull objectParent leader _groupX || { objectParent leader _groupX isNotEqualTo attachedTo _vehicle }
			}]
		}
	}
} != -1) exitWith {
	[localize "STR_A3A_Dialogs_fast_travel_header", localize "STR_A3A_Dialogs_fast_travel_no_multiple"] call SCRT_fnc_misc_deniedHint;
};

positionTel = [];

if (_quickMarker == "") then {[localize "STR_A3A_Dialogs_fast_travel_header", localize "STR_A3A_Dialogs_fast_travel_click"] call A3A_fnc_customHint;};
if (!visibleMap) then {openMap true};
showCommandingMenu "";
if (_quickMarker != "") then {
	private _quickMarkerPosition = getMarkerPos _quickMarker;

	_quickMarkerPosition set [0, (_quickMarkerPosition select 0) + 0.1];
	_quickMarkerPosition set [1, (_quickMarkerPosition select 1) + 0.1];
	// I have to add a slight offset because this shit will take a different marker if its set exactly on the marker i want to tp to....
	positionTel = _quickMarkerPosition;
} else {
	onMapSingleClick "positionTel = _pos; true";
};

waitUntil [{positionTel isNotEqualTo [] || {!visibleMap}}, -1, 1];
onMapSingleClick "";

private _positionTel = positionTel;
private _earlyEscape = false;

if (_positionTel isNotEqualTo []) then {
	private _base = [_markersX, _positionTel] call BIS_fnc_nearestPosition;
	if (!isNil "rallyPointMarker" && {_base == rallyPointMarker}) then {
		[] spawn SCRT_fnc_rally_travelToRallyPoint;
		HIDEMAP();
		_earlyEscape = true;
	};
};

if (_earlyEscape) exitWith {};

private _areEnemiesNearby = false;

if (_esHC && {_units findIf {[getPosATL _x] call A3A_fnc_enemyNearCheck} != -1}) exitWith {
	[localize "STR_A3A_Dialogs_fast_travel_header", localize "STR_A3A_Dialogs_fast_travel_enemiesnear_group"] call SCRT_fnc_misc_deniedHint;
};

if (!_esHC && {!fastTravelEnemyCheck && {[getPosATL player] call A3A_fnc_enemyNearCheck}}) exitWith {
	[localize "STR_A3A_Dialogs_fast_travel_header", localize "STR_A3A_Dialogs_fast_travel_enemiesnear_individual"] call SCRT_fnc_misc_deniedHint;
};

if (!_esHC && {fastTravelEnemyCheck && {_units findIf {[getPosATL _x] call A3A_fnc_enemyNearCheck} != -1}}) exitWith {
	[localize "STR_A3A_Dialogs_fast_travel_header", localize "STR_A3A_Dialogs_fast_travel_enemiesnear_group"] call SCRT_fnc_misc_deniedHint;
};

if (!_esHC && {!isNull objectParent player && {driver objectParent player != player}}) exitWith {
	[localize "STR_A3A_Dialogs_fast_travel_header", localize "STR_A3A_Dialogs_fast_travel_only_drivers"] call SCRT_fnc_misc_deniedHint;
};

if (_positionTel isEqualTo []) exitWith {
	[localize "STR_A3A_Dialogs_fast_travel_header", localize "STR_A3A_Dialogs_fast_travel_missclick"] call SCRT_fnc_misc_deniedHint;
};

private _base = [_markersX, _positionTel] call BIS_Fnc_nearestPosition;

private _traderExists = !(isNil "traderMarker");
if (_traderExists && {_base == traderMarker && {isTraderQuestAssigned || !isTraderQuestCompleted}}) exitWith {
	[localize "STR_A3A_Dialogs_fast_travel_header", localize "STR_A3A_Dialogs_fast_travel_trader_locked"] call SCRT_fnc_misc_deniedHint;
};

private _rebelMarkers = if (!isNil "traderMarker") then {["Synd_HQ", traderMarker]} else {["Synd_HQ"]};
private _isValidTargetLocation = (_base in (_rebelMarkers + airportsX + milbases));

if (_checkForPlayer && limitedFT == 1 && !_isValidTargetLocation) exitWith {
	[localize "STR_A3A_Dialogs_fast_travel_header", localize "STR_A3A_Dialogs_fast_travel_limited"] call SCRT_fnc_misc_deniedHint;
};

private _withinBoundaries = true;
if (limitedFT == 2) then {
	private _rebelLocations = (_rebelMarkers + airportsX + milbases) select { sidesX getVariable _x == teamPlayer };
	private _nearestPosition = [_rebelLocations, player] call BIS_Fnc_nearestPosition;
	private _distanceToNearest = player distance getMarkerPos _nearestPosition;
	_withinBoundaries = _distanceToNearest < 50;	
};
if (_checkForPlayer && limitedFT == 2 && (!_isValidTargetLocation or !_withinBoundaries)) exitWith {
	[localize "STR_A3A_Dialogs_fast_travel_header", localize "STR_A3A_Dialogs_fast_travel_limited_to_between_destinations"] call SCRT_fnc_misc_deniedHint;
};

if ((sidesX getVariable [_base,sideUnknown]) in [Occupants, Invaders]) exitWith {
	[localize "STR_A3A_Dialogs_fast_travel_header", localize "STR_A3A_Dialogs_fast_travel_no_enemy_zone"] call SCRT_fnc_misc_deniedHint; 
	HIDEMAP();
};
if (_base in forcedSpawn) exitWith {
	[localize "STR_A3A_Dialogs_fast_travel_header", localize "STR_A3A_Dialogs_fast_travel_no_enemy_attack"] call SCRT_fnc_misc_deniedHint; 
	HIDEMAP();
};

if ([getMarkerPos _base] call A3A_fnc_enemyNearCheck) exitWith {
	[localize "STR_A3A_Dialogs_fast_travel_header", localize "STR_A3A_Dialogs_fast_travel_no_enemy_surrounding"] call A3A_fnc_customHint; 
	HIDEMAP();
};

if (_positionTel distance getMarkerPos _base > 500) exitWith {
	[localize "STR_A3A_Dialogs_fast_travel_header", localize "STR_A3A_Dialogs_fast_travel_missclick"] call SCRT_fnc_misc_deniedHint;
};

private _positionX = [getMarkerPos _base, 10, random 360] call BIS_Fnc_relPos;
private _distanceX = round (((position _boss) distance _positionX)/200);

if (!_esHC) then {
	disableUserInput true; 
	cutText [format [localize "STR_hints_FT_timer", _distanceX],"BLACK",1]; 
} else {
	[localize "STR_A3A_Dialogs_fast_travel_header", format [localize "STR_A3A_Dialogs_fast_travel_moving_hc_group",groupId _groupX]] call A3A_fnc_customHint; 
	sleep _distanceX;
};

if (!_esHC) then {
	private _timePassed = 0;
	while {_timePassed < _distanceX} do {
		cutText [format [localize "STR_hints_FT_timer", (_distanceX - _timePassed)],"BLACK",0.0001];
		sleep 1;
		_timePassed = _timePassed + 1;
	};
};

if (_checkForPlayer and !_isValidTargetLocation) exitWith {
	[localize "STR_A3A_Dialogs_fast_travel_header", format [localize "STR_A3A_Dialogs_fast_travel_cancel",groupId _groupX]] call A3A_fnc_customHint;
};

private _movedUnits = units _groupX;
private _ftUnits = [];

private _destination = +_positionX; // _positionX gets moved by the units on foot
private _roads = [_destination nearRoads 200, [_destination], {_x distance2D _input0}, "ASCEND"] call BIS_fnc_sortBy;
private _positions = _roads apply {getPosATL _x};

// fallback positions if no roads; I'm aware it's gross
for "_distance" from 10 to 150 step 10 do {
	for "_bearing" from 0 to 330 step 30 do {
		_positions pushBack (_destination getPos [_distance, _bearing]);
	};
};

{
	private _unit = _x;
	if (isPlayer _unit && {_unit isNotEqualTo player}) then { continue };

	_unit allowDamage false;
	_ftUnits pushBack _unit;

	private _vehicle = objectParent _unit;
	if (!isNull _vehicle) then {
		if (driver _vehicle isEqualTo _unit) then {
			private _pos = [];
			private _posIndex = _positions findIf {!surfaceIsWater _x && { _pos = _x findEmptyPosition [0, 10, typeOf _vehicle]; _pos isNotEqualTo [] }};
			if (_posIndex isEqualTo -1) exitWith {
				[localize "STR_A3A_Dialogs_fast_travel_header", localize "STR_A3A_Dialogs_fast_travel_no_empty_position"] call SCRT_fnc_misc_deniedHint
			};
			_positions deleteAt _posIndex;
			_vehicle allowDamage false;
			[_vehicle, [0,0,0]] remoteExecCall ["setVelocity", _vehicle];
			_vehicle setPos _pos;
		};
		if ((_vehicle isKindOf "StaticWeapon") and (!isPlayer (leader _unit))) then {
			private _pos = _positionX findEmptyPosition [10,100,typeOf _vehicle];
			_vehicle setPosATL _pos;
		};
	} else {
		if (!(_unit getVariable ["incapacitated",false])) then {
			_positionX = _positionX findEmptyPosition [1,50,typeOf _unit];
			_unit setPosATL _positionX;
			if (isPlayer leader _unit) then {_unit setVariable ["rearming",false]};
			_unit doWatch objNull;
			_unit doFollow leader _unit;
		} else {
			_positionX = _positionX findEmptyPosition [1,50,typeOf _unit];
			_unit setPosATL _positionX;
		};
	};
} forEach _movedUnits;
if (!_esHC) then {
	disableUserInput false;
	cutText["","BLACK IN",0.1];
	[localize "STR_A3A_Dialogs_fast_travel_header", localize "STR_hints_FT_dest"] call A3A_fnc_customHint;
} else {
	[localize "STR_A3A_Dialogs_fast_travel_header", format [localize "STR_A3A_Dialogs_fast_travel_arrived_hc",groupId _groupX]] call A3A_fnc_customHint;
};

if (!_esHC) then { HIDEMAP() };

[{
	_this apply {
		_x allowDamage true;
		private _vehicle = objectParent _x;
		if (!isNull _vehicle) then {_vehicle allowDamage true};
	};
	['off'] call SCRT_fnc_ui_toggleMenuBlur;
}, _ftUnits, 5] call CBA_fnc_waitAndExecute;

nil;
