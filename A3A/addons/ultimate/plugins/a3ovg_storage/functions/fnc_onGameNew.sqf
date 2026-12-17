#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_storage_fnc_onGameNew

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

INFO("Handling new game creation event");

// New game, nothing to load but that one also initializes the garage TOC
[] call a3ovg_fnc_loadGarage;

nil;
