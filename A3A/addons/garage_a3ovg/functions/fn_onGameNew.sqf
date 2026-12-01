#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_garage_a3ovg_fnc_onGameNew

Description:
    Handles the event when a new game is created on the server.

Parameters:

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onGameNew),_this);

// If we're using the storage_au storage adapter, A3OVG data is stored in the campaign save hashmap itself via the onGameSave handler
// No need to commit changes here after save is finalized
if ([] call EFUNC(garage_a3ovg_storage_au,isActive)) exitWith {};

INFO("Handling new game creation event");

[] call a3ovg_fnc_loadGarage;

nil;
