#include "..\..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_fnc_staticMGDrill

Description:
    Starts the static weapon (MG or mortar) crew drill FSM for an AI group.
    The FSM manages the deployment, operation, and redeployment of the static weapon crew based on target visibility and crew status.

Parameters:
    0: _units - Array of units comprising the static weapon crew <ARRAY<OBJECT>>

Optional:

Returns:
    <NUMBER> FSM handle

Environment:
    Server, Unscheduled (FSM itself runs in Scheduled environment) 

Author:
    Creep'nCrunch / jwoodruff40
---------------------------------------------------------------------------- */

params [["_units", [], [[]]]];

private ["_gunner","_helperX"];
private _isMortar = false;
{if (_x getVariable ["typeOfSoldier",""] == "StaticGunner") then {_gunner = _x} else {_helperX = _x}} forEach _units;
{if (_x getVariable ["typeOfSoldier",""] == "StaticMortar") then {_gunner = _x;_isMortar = true} else {_helperX = _x}} forEach _units;
private _faction = Faction(side group _gunner);
private _typeVehX = selectRandom (if !(_isMortar) then { _faction get "staticMGs" } else { _faction get "staticMortars" });

[_gunner, _helperX, _isMortar, _typeVehX] execFSM [QPATHTOFOLDER(FSMs\StaticMGDrill.fsm), true];
