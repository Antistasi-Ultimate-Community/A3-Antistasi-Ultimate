#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_storage_au_fnc_onGameSave

Description:
    Saves A3OVG garage data to AU Campaign save data hashmap.

Parameters:
    0: _saveData - Plugins save data hashmap to write to <HASHMAP>

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    Creep'nCrunch / jwoodruff40
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onGameSave),_this);

if !assert(params[
    ["_saveData", nil, [createHashMap]]
]) exitWith {};

if (!isServer) exitWith {};

if !([] call FUNC(isActive)) exitWith {};

private _storage = [] call A3OVG_core_fnc_getStorage;

// Save a deep copy of the garage data so later changes don't affect the saved campaign data until the next save
private _garageData = +(_storage call ["getStorage", []]);

_saveData set [QSUBADDON, _garageData];

Info("Saved A3OVG garage data to campaign save.");

nil;
