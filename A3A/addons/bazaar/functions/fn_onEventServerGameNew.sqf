#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_bazaar_fnc_onEventServerGameNew

Description:
    Handles the event when a new game is created on the server.

Parameters:

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    Creep'nCrunch / jwoodruff40
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onEventServerGameNew),_this);

if (GVAR(disableBazaar)) exitWith {};

call ABZ_fnc_buildPool;
call ABZ_fnc_buildVehPool;
call ABZ_fnc_dealerReach;
call ABZ_fnc_publishStalls;
call ABZ_fnc_vendorLoop;
call ABZ_fnc_seizureLoop;

nil;
