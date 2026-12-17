#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_fnc_onGameLoad

Description:
    CBA_EVENT_SERVER_GAME_LOAD event handler

Parameters:
    0: _saveData - save data for plugins <HASHMAP>

Optional:

Returns:
    Nothing

Environment:
    Server, Scheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onGameLoad),_this);

if !assert(params[
    ["_saveData", nil, [createHashMap]]
]) exitWith {};

// Migrate legacy HR Garage save data (if any) before loading the garage, so
// migrated vehicles are included in the initial vehicle TOC.
call FUNC(migrateHRGarage);

// Load storage
[] call a3ovg_fnc_loadGarage;

nil;
