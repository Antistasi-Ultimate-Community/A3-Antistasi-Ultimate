#include "..\..\script_component.hpp"

FIX_LINE_NUMBERS()
Info("initPetros started");
scriptName "fn_initPetros";

petros setSkill 1;
petros setVariable ["respawning",false];
petros allowDamage false;

// Apparel
// Vest
private _vest = A3A_faction_reb getOrDefault ["petrosVest", ""];
if (_vest isEqualTo "") then {
    _vest = selectRandomWeighted (A3A_rebelGear get "ArmoredVests");
    
    if (_vest isEqualTo "") then {
        _vest = selectRandomWeighted (A3A_rebelGear get "CivilianVests");
    };
};
if (_vest isNotEqualTo "") then { petros addVest _vest };

// Headgear
removeHeadgear petros;
private _headgear = A3A_faction_reb getOrDefault ["petrosHeadgear", ""];
if (_headgear isNotEqualTo "") then {
    petros addHeadgear _headgear;
};

// Goggles
removeGoggles petros;
private _goggles = A3A_faction_reb getOrDefault ["petrosGoggles", ""];
if (_goggles isNotEqualTo "") then {
    petros addGoggles _goggles;
};

// Uniform
private _uniform = A3A_faction_reb getOrDefault ["petrosUniform", ""];
if (_uniform isNotEqualTo "") then {
    private _uniformItems = uniformItems petros;
    petros forceAddUniform _uniform;

    {
        petros addItemToUniform _x;
    } forEach _uniformItems;
};

// Weapons
// Primary
private _primary = A3A_faction_reb getOrDefault ["petrosPrimary", []];
if (_primary isEqualTo []) then {
    [petros, "Rifles"] call A3A_fnc_randomWeapon;
} else {
    _primary params ["_primaryClassName", "_magCount"];
    [petros, _primaryClassName, _magCount] call BIS_fnc_addWeapon;
};

// Hand Gun
private _handgun = A3A_faction_reb getOrDefault ["petrosHandgun", []];
if (_handgun isEqualTo []) then {
    [petros, "Handguns", 10] call A3A_fnc_randomWeapon;
} else {
    _handgun params ["_handgunClassName", "_magCount"];
    [petros, _handgunClassName, _magCount] call BIS_fnc_addWeapon;
};

petros selectWeapon (primaryWeapon petros);
//

if (petros == leader group petros) then {
	group petros setGroupIdGlobal ["Petros","GroupColor4"];
	petros disableAI "MOVE";
	petros disableAI "AUTOTARGET";
	petros setBehaviour "SAFE";
};

// Install both moving and static actions
[petros,"petros"] remoteExec ["A3A_fnc_flagaction", 0, petros];

[petros,true] call A3A_fnc_punishment_FF_addEH;

petros addEventHandler
[
    "HandleDamage",
    {
    private _part = _this select 1;
    private _damage = _this select 2;
    private _injurer = _this select 3;

    private _victim = _this select 0;
    private _instigator = _this select 6;
    if (isPlayer _injurer) then
    {
        _damage = (_this select 0) getHitPointDamage (_this select 7);
    };
    if ((isNull _injurer) or (_injurer == petros)) then {_damage = 0};
        if (_part == "") then
        {
            if (_damage > 1) then
            {
                if (!(petros getVariable ["incapacitated",false])) then
                {
                    petros setVariable ["incapacitated",true,true];
                    _damage = 0.9;
                    if (!isNull _injurer) then {[petros,side _injurer] spawn A3A_fnc_unconscious} else {[petros,sideUnknown] spawn A3A_fnc_unconscious};
                }
                else
                {
                    private _overall = (petros getVariable ["overallDamage",0]) + (_damage - 1);
                    if (_overall > 1) then
                    {
                        petros removeAllEventHandlers "HandleDamage";
                    }
                    else
                    {
                        petros setVariable ["overallDamage",_overall];
                        _damage = 0.9;
                    };
                };
            };
        };
    _damage;
    }
];

petros addMPEventHandler ["MPKilled",
{
    removeAllActions petros;
    if (!isServer) exitWith {};

    params["","_killer"];

    if ((side _killer == Invaders) or (side _killer == Occupants) and !(isPlayer _killer) and !(isNull _killer)) then
    {
        garrison setVariable ["Synd_HQ", [], true];
        private _hr = server getVariable "hr";
        private _res = server getVariable "resourcesFIA";
        [-1*(round(_hr*0.9)), -1*(round(_res*0.9))] spawn A3A_fnc_resourcesFIA;
        [] spawn A3A_fnc_petrosDeathMonitor;
    }
    else
    {
        [] call A3A_fnc_createPetros;
    };
}];

[] spawn {sleep 120; petros allowDamage true;};
[petros] call A3A_fnc_unitAmbient; // adds ambient sounds and animations to petros

private _marker = "respawn_guerrila";
_marker setMarkerType "A3AU_RebelHQ_mrk";

Info("initPetros completed");

[CBA_EVENT_SERVER_INIT_PETROS, [petros]] call FUNCMAIN(triggerServerEvent);
