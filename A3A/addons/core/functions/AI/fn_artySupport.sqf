#include "..\..\script_component.hpp"
if (hcSelected player isEqualTo []) exitWith {[localize "STR_A3A_ai_artySupport_header", localize "STR_A3A_ai_artySupport_must_select"] call A3A_fnc_customHint;};

private ["_typeArty","_positionTel","_artyArrayDef1","_artyRoundsArr1","_isInRange","_positionTel2","_rounds","_roundsMax","_markerX","_size","_forcedX","_textX","_mrkFinal","_mrkFinal2","_timeX","_eta","_countX","_pos","_ang"];

private _groups = hcSelected player;
private _fdc = leader (_groups select 0);
private _unitsX = [];
private _vehicles = [];
_groups apply { _unitsX append units _x };
_unitsX apply {
	private _veh = objectParent _x;
	if (!isNull _veh && {"Artillery" in getArray (configOf _veh >> "availableForSupportTypes")}) then {
		_vehicles pushBackUnique _veh;
	};
};

if (_vehicles isEqualTo []) exitWith {[localize "STR_A3A_ai_artySupport_header", localize "STR_A3A_ai_artySupport_must_select_2"] call A3A_fnc_customHint;};
_vehicles = _vehicles select {canFire _x};
if (_vehicles isEqualTo []) exitWith {[localize "STR_A3A_ai_artySupport_header", localize "STR_A3A_ai_artySupport_no_capability"] call A3A_fnc_customHint;};

typeAmmunition = nil;
createDialog "mortarType";
waitUntil {!dialog or {!isNil "typeAmmunition"}};
if (isNil "typeAmmunition") exitWith {};
private _typeAmmunition = missionNamespace getVariable ["typeAmmunition", ""];
typeAmmunition = nil;
if (_typeAmmunition isEqualTo "") exitWith {[localize "STR_A3A_ai_artySupport_header", localize "STR_A3A_ai_artySupport_modset"] call A3A_fnc_customHint;};

private _artyArray = [];
private _artyRoundsArr = [];
private _hasAmmunition = false;
_vehicles apply {
	private _veh = _x;
	private _ammo = magazinesAmmo _veh select {(_x # 0) isEqualTo _typeAmmunition && {(_x # 1) > 0}};
	if (_ammo isNotEqualTo [] && {canFire _veh}) then {
		_hasAmmunition = true;
		if (unitReady _veh) then {
			_artyArray pushBack _veh;
			private _roundsLeft = 0;
			_ammo apply { _roundsLeft = _roundsLeft + (_x # 1) };
			_artyRoundsArr pushBack _roundsLeft;
		};
	};
};

if (!_hasAmmunition) exitWith {[localize "STR_A3A_ai_artySupport_header", localize "STR_A3A_ai_artySupport_no_ammo"] call A3A_fnc_customHint;};
if (_artyArray isEqualTo []) exitWith {[localize "STR_A3A_ai_artySupport_header", localize "STR_A3A_ai_artySupport_busy"] call A3A_fnc_customHint;};

hcShowBar false;
hcShowBar true;

if (_typeAmmunition != "2Rnd_155mm_Mo_LG") then {
	closeDialog 0;
	createDialog "strikeType";
} else {
	typeArty = "NORMAL";
};

waitUntil {!dialog or (!isNil "typeArty")};

if (isNil "typeArty") exitWith {};

_typeArty = typeArty;
typeArty = nil;


positionTel = [];

[localize "STR_A3A_ai_artySupport_header", localize "STR_A3A_ai_artySupport_select_pos"] call A3A_fnc_customHint;

if (!visibleMap) then {openMap true};
onMapSingleClick "positionTel = _pos;";

waitUntil {sleep 1; (positionTel isNotEqualTo []) or (!visibleMap)};
onMapSingleClick "";

if (!visibleMap) exitWith {};

_positionTel = positionTel;

_artyArrayDef1 = [];
_artyRoundsArr1 = [];

{
	_isInRange = _positionTel inRangeOfArtillery [[_x], _typeAmmunition];
	if (!_isInRange) then { continue };
	_artyArrayDef1 pushBack _x;
	_artyRoundsArr1 pushBack (_artyRoundsArr select _forEachIndex);
} forEach _artyArray;

if (_artyArrayDef1 isEqualTo []) exitWith {[localize "STR_A3A_ai_artySupport_header", localize "STR_A3A_ai_artySupport_out_of_bounds"] call A3A_fnc_customHint;};

_mrkFinal = createMarkerLocal [format ["Arty%1", random 100], _positionTel];
_mrkFinal setMarkerShapeLocal "ICON";
_mrkFinal setMarkerTypeLocal "hd_destroy";
_mrkFinal setMarkerColorLocal "ColorRed";

if (_typeArty == "BARRAGE") then {
	_mrkFinal setMarkerTextLocal (localize "STR_markers_arty_barrage_starting_pos");
	positionTel = [];

	[localize "STR_A3A_ai_artySupport_header", localize "STR_A3A_ai_artySupport_second_pos"] call A3A_fnc_customHint;

	if (!visibleMap) then {openMap true};
	onMapSingleClick "positionTel = _pos;";

	waitUntil {sleep 1; (positionTel isNotEqualTo []) or (!visibleMap)};
	onMapSingleClick "";

	_positionTel2 = positionTel;
};

if ((_typeArty == "BARRAGE") and (isNil "_positionTel2")) exitWith {deleteMarkerLocal _mrkFinal};

if (_typeArty != "BARRAGE") then {
	if (_typeAmmunition != "2Rnd_155mm_Mo_LG") then {
		closeDialog 0;
		createDialog "roundsNumber";
	} else {
		roundsX = 1;
	};
	waitUntil {!dialog or (!isNil "roundsX")};
};

if ((isNil "roundsX") and (_typeArty != "BARRAGE")) exitWith {deleteMarkerLocal _mrkFinal};

if (_typeArty != "BARRAGE") then {
	_mrkFinal setMarkerTextLocal (localize "STR_markers_arty_strike");
	_rounds = roundsX;
	_roundsMax = _rounds;
	roundsX = nil;
} else {
	_rounds = round (_positionTel distance _positionTel2) / 10;
	_roundsMax = _rounds;
};

_markerX = [markersX,_positionTel] call BIS_fnc_nearestPosition;
_size = [_markerX] call A3A_fnc_sizeMarker;
_forcedX = false;

if ((not(_markerX in forcedSpawn)) and (_positionTel distance (getMarkerPos _markerX) < _size) and ((spawner getVariable _markerX != 0))) then {
	_forcedX = true;
	forcedSpawn pushBack _markerX;
	publicVariable "forcedSpawn";
};

_textX = format [localize "STR_chats_mortar_barrage", mapGridPosition _positionTel, round _rounds];
[theBoss,"sideChat",_textX] remoteExec ["A3A_fnc_commsMP",[teamPlayer,civilian]];

if (_typeArty == "BARRAGE") then {
	_mrkFinal2 = createMarkerLocal [format ["Arty%1", random 100], _positionTel2];
	_mrkFinal2 setMarkerShapeLocal "ICON";
	_mrkFinal2 setMarkerTypeLocal "hd_destroy";
	_mrkFinal2 setMarkerColorLocal "ColorRed";
	_mrkFinal2 setMarkerTextLocal (localize "STR_markers_arty_barrage_ending_pos");
	_ang = [_positionTel,_positionTel2] call BIS_fnc_dirTo;
	sleep 5;
	_eta = (_artyArrayDef1 select 0) getArtilleryETA [_positionTel, _typeAmmunition];
	_timeX = time + _eta;
	_textX = format [localize "STR_chats_mortar_barrage_confirm",round _eta];
	[_fdc,"sideChat",_textX]remoteExec ["A3A_fnc_commsMP",[teamPlayer,civilian]];
	[_timeX, _fdc] spawn
		{
		params ["_timeX", "_fdc"];
		[_fdc,"sideChat",localize "STR_chats_rounds_complete"] remoteExec ["A3A_fnc_commsMP",[teamPlayer,civilian]];
		waitUntil {sleep 1; time > (_timeX - 5)}; // splash over (warning) 5s before ETA
		[_fdc,"sideChat",localize "STR_chats_splash_over"] remoteExec ["A3A_fnc_commsMP",[teamPlayer,civilian]];
		waitUntil {sleep 1; time > (_timeX + 5)}; // getArtilleryETA usually seems to underestimate impact time
		[player,"sideChat",localize "STR_chats_splash_out"] remoteExec ["A3A_fnc_commsMP",[teamPlayer,civilian]];
		};
} else {
	sleep 5;
	_eta = (_artyArrayDef1 select 0) getArtilleryETA [_positionTel, _typeAmmunition];
	_timeX = time + _eta - 5;
	if (isNil "_timeX") exitWith {
        Error_4("Params: %1,%2,%3,%4",_artyArrayDef1 select 0,_positionTel,_typeAmmunition,_eta);
    };
	_textX = format [localize "STR_chats_mortar_barrage_confirm",round _eta,_roundsMax - _rounds];
	[_fdc,"sideChat",_textX] remoteExec ["A3A_fnc_commsMP",[teamPlayer,civilian]];
};

_pos = _positionTel getPos [random 10, random 360];

{
	if (_rounds isEqualTo 0) exitWith {};
	_countX = (_artyRoundsArr1 select _forEachIndex) min _rounds;

	[_fdc,"sideChat",localize "STR_chats_shot_over"] remoteExec ["A3A_fnc_commsMP",[teamPlayer,civilian]];
	[] spawn { sleep 1; [player,"sideChat",localize "STR_chats_shot_out"] remoteExec ["A3A_fnc_commsMP",[teamPlayer,civilian]] };

	if (_typeArty != "BARRAGE") then {
		_pos = _pos getPos [random 10, random 360];
		[_x, [_pos, _typeAmmunition, _countX]] remoteExec ["doArtilleryFire", _x];
	} else {
		for "_r" from 1 to _countX do {
			[_x, [_pos, _typeAmmunition, 1]] remoteExec ["doArtilleryFire", _x];
			_pos = _pos getPos [10, _ang + 5 - (random 10)];
		};
	};
	_rounds = _rounds - _countX;
} forEach _artyArrayDef1;

if (_typeArty != "BARRAGE") then {
	[_fdc,"sideChat",localize "STR_chats_rounds_complete"] remoteExec ["A3A_fnc_commsMP",[teamPlayer,civilian]];
	waitUntil {sleep 1; time > (_timeX - 5)}; // splash over (warning) 5s before ETA
	[_fdc,"sideChat",localize "STR_chats_splash_over"] remoteExec ["A3A_fnc_commsMP",[teamPlayer,civilian]];
	waitUntil {sleep 1; time > (_timeX + 5)}; // getArtilleryETA usually seems to underestimate impact time
	[player,"sideChat",localize "STR_chats_splash_out"] remoteExec ["A3A_fnc_commsMP",[teamPlayer,civilian]];
};
sleep 10;
deleteMarkerLocal _mrkFinal;
if (_typeArty == "BARRAGE") then {deleteMarkerLocal _mrkFinal2};

if (_forcedX) then {
	sleep 20;
	if (_markerX in forcedSpawn) then {
		forcedSpawn = forcedSpawn - [_markerX];
		publicVariable "forcedSpawn";
	};
};
