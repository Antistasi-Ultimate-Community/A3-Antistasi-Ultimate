#include "..\..\script_component.hpp"
FIX_LINE_NUMBERS()
if (isDedicated) exitWith {};
params ["_newUnit","_oldUnit"];

if (isNull _oldUnit) exitWith {};

waitUntil {alive _newUnit};

//When LAN hosting, Bohemia's Zeus module code will cause the player lose Zeus access if the body is deleted after respawning.
//This is a workaround that re-assigns curator to the player if their body is deleted.
//It will only run on LAN hosted MP, where the hoster is *always* admin, so we shouldn't run into any issues.
if (isServer) then {
	_oldUnit addEventHandler ["Deleted", {
		[] spawn {
			sleep 1;		// should ensure that the bug unassigns first
			{ player assignCurator _x } forEach allCurators;
		};
	}];
};

removeAllActions _oldUnit;
[_oldUnit] remoteExecCall[QFUNCMAIN(postmortem), 2];

_oldUnit setVariable ["incapacitated",false,true];
_newUnit setVariable ["incapacitated",false,true];

[true] call A3A_fnc_selfReviveReset;

if (side group _newUnit == teamPlayer) then
{
	private _owner = _oldUnit getVariable ["owner",_oldUnit];

	if (_owner != _oldUnit) exitWith {
		[localize "STR_A3A_proxy_remoteai_header", localize "STR_A3A_proxy_remoteai_desc"] call A3A_fnc_customHint; 
		selectPlayer _owner; 
		disableUserInput false; 
		deleteVehicle _newUnit
	};

	private _score = _oldUnit getVariable ["score",0];
	private _punish = _oldUnit getVariable ["punish",0];
	private _moneyX = _oldUnit getVariable ["moneyX",0];
	_moneyX = round (_moneyX - (_moneyX * (deathPenalty / 100)));
	private _eligible = _oldUnit getVariable ["eligible",true];
	private _rankX = _oldUnit getVariable ["rankX","PRIVATE"];

	if (_moneyX < 0) then {_moneyX = 0};

	_newUnit setVariable ["score",_score - 10,true];
	_newUnit setVariable ["owner",_newUnit,true];
	_newUnit setVariable ["punish",_punish,true];
	_newUnit setVariable ["respawning",false];
	_newUnit setVariable ["moneyX",_moneyX,true];
	_newUnit setVariable ["compromised",0];
	_newUnit setVariable ["eligible",_eligible,true];
	_oldUnit setVariable ["eligible",false,true];
	_newUnit setVariable ["spawner",true,true];
	_oldUnit setVariable ["spawner",nil,true];
	[_newUnit,false] remoteExec ["setCaptive",0,_newUnit];
	_newUnit setCaptive false;
	_newUnit setRank (_rankX);
	_newUnit setVariable ["rankX",_rankX,true];
	{
    	_newUnit addOwnedMine _x;
    } count (getAllOwnedMines (_oldUnit));
	{
		if (_x getVariable ["owner", objNull] == _oldUnit) then {
			_x setVariable ["owner", _newUnit, true];
		};
	} forEach (units group _newUnit);
	
	private _deathPenaltyNum = nil;
	private _warningText = nil;

	switch (loseHROnDeath) do
	{
		//no HR loss on death
		case 0:
		{
			call A3A_fnc_checkLossCondition;
		};
		
		//no chat msg on player death
		case 1:
        {
			call A3A_fnc_checkLossCondition;

			if(tierWar >= 2) exitWith
			{
				[-1,0] remoteExec ["A3A_fnc_resourcesFIA",2];
			};
        };

		//chat msg on player death
		case 2:
        {
			call A3A_fnc_checkLossCondition;

			if(tierWar >= 2) exitWith
			{
				[-1,0] remoteExec ["A3A_fnc_resourcesFIA",2];

				_deathPenaltyNum = "-1";

				if(((server getVariable ["hr",0]) <= 10) && (tierWar >= 2)) then
				{
					_warningText = "<t font ='PuristaBold' align = 'center' size='0.8' color='#bd0000'>" + localize "STR_A3AU_respawn_warning" +"</t>"+"<br />"+"<t font ='PuristaSemibold' align = 'center' size='0.55' color='#ebebeb'>" + format [localize "STR_A3AU_respawn_warning_info", (A3A_faction_reb get "name"), ((server getVariable ["hr",0])-1)]+"</t>"+"<br />"+"<t font ='PuristaSemibold' align = 'center' size='0.4' color='#ebebeb'>" + format [localize "STR_chats_player_kia", _deathPenaltyNum]+"</t>";
					[_warningText,0,safeZoneY+0.05] spawn BIS_fnc_dynamicText;
				};

				if(((server getVariable ["hr",0]) > 10) && (tierWar >= 2)) then
				{
					_warningText = "<t font ='PuristaSemibold' align = 'center' size='0.5' color='#ebebeb'>" + format [localize "STR_chats_player_kia", _deathPenaltyNum]+"</t>";
					[_warningText,0,safeZoneY+0.05] remoteExec ["BIS_fnc_dynamicText"];
				};
			};
        };

		default {Error_1("Lose HR on death num was not recognized. Condition given: %1",loseHROnDeath)};
    };

	disableUserInput false;
	if (_oldUnit == theBoss) then
	{
		[_newUnit, true] remoteExec ["A3A_fnc_theBossTransfer", 2];
	};
	//Give them a map, in case they're commander and need to replace petros.
	_newUnit setUnitLoadout [[],[],[],[selectRandom ((A3A_faction_civ get "uniforms") + (A3A_faction_reb get "uniforms")), []],[],[],[],"",[],
	[(selectRandom unlockedmaps),"","",(selectRandom unlockedCompasses),(selectRandom unlockedwatches),""]];

	if (!isPlayer (leader group _newUnit)) then {(group _newUnit) selectLeader _newUnit};
	_newUnit addEventHandler ["Fired", 
	{
		params["_player"];
		if (captive _player) then {
			if (allUnits findIf { side _x in[Invader, Occupants] && {_x distance player < 300} } != -1) then
			{
				[_player,false] remoteExec ["setCaptive",0,_player];
				_player setCaptive false;
			}
			else
			{
				private _city = [citiesX,_player] call BIS_fnc_nearestPosition;
				private _size = [_city] call A3A_fnc_sizeMarker;
				private _dataX = A3A_townData get _city;
				if (random 100 < _dataX select 2) then
				{
					if (_player distance getMarkerPos _city < _size * 1.5) then
					{
						[_player,false] remoteExec ["setCaptive",0,_player];
						_player setCaptive false;
						if (!isNull objectParent _player) then
						{
							{if (isPlayer _x) then {[_x,false] remoteExec ["setCaptive",0,_x]; _x setCaptive false}} forEach ((assignedCargo (vehicle _player)) + (crew (vehicle _player)) - [_player]);
						};
					};
				};
			};
		};
	}];

	_newUnit addEventHandler ["InventoryOpened",
	{
		private ["_playerX","_containerX","_typeX"];
		private _control = false;
		_playerX = _this select 0;
		if (captive _playerX) then
		{
			_containerX = _this select 1;
			_typeX = typeOf _containerX;
			if (((_containerX isKindOf "CAManBase") and (!alive _containerX)) or (_typeX in [A3A_faction_occ get "ammobox", A3A_faction_inv get "ammobox"])) then
			{
				if (allUnits findIf { (side _x in [Invaders, Occupants]) && (_x knowsAbout _playerX > 1.4) } != -1) then
				{
					[_playerX,false] remoteExec ["setCaptive",0,_playerX];
					_playerX setCaptive false;
				}
				else
				{
					private _city = [citiesX,_playerX] call BIS_fnc_nearestPosition;
					private _size = [_city] call A3A_fnc_sizeMarker;
					private _dataX = A3A_townData get _city;
					if (random 100 < _dataX select 2) then
					{
						if (_playerX distance getMarkerPos _city < _size * 1.5) then
						{
							[_playerX,false] remoteExec ["setCaptive",0,_playerX];
							_playerX setCaptive false;
						};
					};
				};
			};
		};
		_control
	}];

	if (hasInterface) then {
		[_newUnit] call A3A_fnc_punishment_FF_addEH;
		[] spawn A3A_fnc_outOfBounds;
	};
	_newUnit addEventHandler ["HandleHeal",
	{
		params["_player"];
		if (captive _player) then
		{
			if (allUnits findIf {side _x in [Invaders, Occupants] && {_x knowsAbout _player > 1.4}} != -1) then
			{
				[_player,false] remoteExec ["setCaptive",0,_player];
				_player setCaptive false;
			}
			else
			{
				private _city = [citiesX,_player] call BIS_fnc_nearestPosition;
				private _size = [_city] call A3A_fnc_sizeMarker;
				private _dataX = A3A_townData get _city;
				if (random 100 < _dataX select 2) then
				{
					if (_player distance getMarkerPos _city < _size * 1.5) then
					{
						[_player,false] remoteExec ["setCaptive",0,_player];
						_player setCaptive false;
					};
				};
			};
		}
	}];
	_newUnit addEventHandler ["WeaponAssembled",
	{
		params["","_veh"];
		[_veh, teamPlayer] call A3A_fnc_AIVEHinit;		// will flip/capture if already initialized
		if (_veh isKindOf "StaticWeapon") then {
	        [_veh] call A3A_fnc_addToStaticsToSave;
			private _markersX = markersX select {sidesX getVariable [_x,sideUnknown] == teamPlayer};
			private _pos = position _veh;
			if (_markersX findIf {_pos inArea _x} != -1) then {
				[(localize "STR_antistasi_actions_move_assets_static_deployed_header"), (localize "STR_antistasi_actions_move_assets_static_deployed_hint")] call A3A_fnc_customHint;
			};
		};
	}];

	_newUnit addEventHandler ["WeaponDisassembled", {
		[_this select 1, true] remoteExecCall[QFUNCMAIN(despawnQueueEntity), 2];
		[_this select 2, true] remoteExecCall[QFUNCMAIN(despawnQueueEntity), 2];
	}];

	if (areRivalsDiscovered) then {
		_newUnit addEventHandler ["Killed", {
			params ["_unit", "_killer", "_instigator", "_useEffects"];
			if (_killer getVariable ["isRival", false]) then {
				[-5, 60] remoteExec ["SCRT_fnc_rivals_reduceActivity",2];
			};
		}];
	};

	[] call A3A_fnc_unitTraits;
	[] spawn A3A_fnc_statistics;
} else {
	_oldUnit setVariable ["spawner",nil,true];
	_newUnit setVariable ["spawner",true,true];
	[_newUnit] call A3A_fnc_dress;
	if (A3A_hasACE) then {[] call A3A_fnc_ACEpvpReDress};
};

if (fatigueEnabled isEqualTo false) then { 
	_newUnit enableFatigue false; 
}; 
 
if (staminaEnabled isEqualTo false) then { 
	_newUnit enableStamina false; 
}; 
 
private _newWeaponSway = swayEnabled / 100;
_newUnit setCustomAimCoef _newWeaponSway;

[CBA_EVENT_CLIENT_PLAYER_RESPAWNED, [_newUnit], _newUnit] call FUNCMAIN(triggerTargetEvent);
