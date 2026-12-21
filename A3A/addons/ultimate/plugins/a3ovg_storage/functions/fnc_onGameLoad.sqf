#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_storage_fnc_onGameLoad

Description:
    Load A3OVG garage data from AU Campaign save data hashmap.

Parameters:
    0: _saveData - Plugins save data hashmap <HASHMAP>

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onGameLoad),_this);

if !assert(params[
    ["_saveData", nil, [createHashMap]]
]) exitWith {};

private _storage = [] call a3ovg_core_fnc_getStorage;
private _ns = _storage call["getNamespace", []];
private _key = _storage get "_nsKey";
private _data = _saveData get QSUBADDON;

if (isNil "_data") then {
    TRACE_2(QFUNC(onGameLoad),_key,_ns);
    _ns setVariable[_key, createHashMap];
    INFO("Initialized A3OVG garage data due to missing campaign save data.");
} else {
    TRACE_3(QFUNC(onGameLoad),_key,_ns,_data);
    _ns setVariable[_key, +_data];
    INFO("Loaded A3OVG garage data from campaign save.");
};

[] call a3ovg_fnc_loadGarage;

nil;
