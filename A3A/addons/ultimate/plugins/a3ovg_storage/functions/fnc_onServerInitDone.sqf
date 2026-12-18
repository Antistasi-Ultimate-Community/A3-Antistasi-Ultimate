#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_storage_fnc_onServerInitDone

Description:
    CBA event handler function called when server initialization is complete.

    Called when the event CBA_EVENT_SERVER_INIT_DONE is fired.

Parameters:
    0: _serverID - Savegame server ID <STRING>
    1: _campaignID - Savegame campaign ID <STRING>
    2: _mapName - Savegame map name <STRING>

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onServerInitDone),_this);
Debug_2("%1: %2",QFUNC(onServerInitDone),_this);

if !assert(params[
    ["_serverID", nil, ["", false]],
    ["_campaignID", nil, [""]], 
    ["_mapName", nil, [""]]
]) exitWith {};

INFO_3("Server init done. serverID: %1, campaignID: %2, mapName: %3",_serverID,_campaignID,_mapName);

[_campaignID] call a3ovg_fnc_setStoragePrefix;

nil;
