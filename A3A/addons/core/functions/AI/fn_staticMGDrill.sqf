#include "..\..\script_component.hpp"
/*
    Starts the static weapon crew drill FSM (FSMs\StaticMGDrill.fsm).
    The crew carries the static in backpacks, assembles it when a target is seen beyond 150m,
    packs it up again when targets are gone or the gunner is ordered to move, and rejoins the
    group's flankers when the crew or static is lost.
    A deployed mortar fires 3-round HE salvos at enemies the group leader has spotted, waiting for
    each salvo to land before re-checking the target, and skips any target with a non-enemy unit within 50m.

    Parameters:
    0. <ARRAY<OBJECT>> Static gunner ("StaticGunner" or "StaticMortar") and assistant ("StaticBase")

    Returns: <NUMBER> FSM handle (can be stopped with: terminate _handle;)

    Environment: Any
*/

private ["_gunner","_helperX"];
private _isMortar = false;
{if (_x getVariable ["typeOfSoldier",""] == "StaticGunner") then {_gunner = _x} else {_helperX = _x}} forEach _this;
{if (_x getVariable ["typeOfSoldier",""] == "StaticMortar") then {_gunner = _x;_isMortar = true} else {_helperX = _x}} forEach _this;
private _faction = Faction(side group _gunner);
private _typeVehX = selectRandom (if !(_isMortar) then { _faction get "staticMGs" } else { _faction get "staticMortars" });

[_gunner, _helperX, _isMortar, _typeVehX] execFSM [QPATHTOFOLDER(FSMs\StaticMGDrill.fsm), true];
