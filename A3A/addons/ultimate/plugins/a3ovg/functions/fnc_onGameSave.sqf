#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_fnc_onGameSave

Description:
    CBA event handler function called when a game is saved.

    Called when the event CBA_EVENT_SERVER_GAME_SAVE is fired.

Parameters:
    0: _saveData - save data for plugins <HASHMAP>

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onGameSave),_this);

if !assert(params[
    ["_saveData", nil, [createHashMap]]
]) exitWith {};

INFO("Saving A3OVG garage data.");

[] call a3ovg_fnc_commitChanges;

nil;
