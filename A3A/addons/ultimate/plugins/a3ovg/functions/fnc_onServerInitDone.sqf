#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_fnc_onServerInitDone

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
Debug_2("%1: %2",QFUNC(onServerInitDone),_this);

if !assert(params[
    ["_serverID", nil, ["", false]],
    ["_campaignID", nil, [""]], 
    ["_mapName", nil, [""]]
]) exitWith {};
if !assert(_serverID isEqualType false) exitWith { ERROR_1("%1: old-style save system unsupported by A3OVG.",QFUNC(onServerInitDone)) };

INFO_3("Server init done. serverID: %1, campaignID: %2, mapName: %3",_serverID,_campaignID,_mapName);

// The storage_au storage adapter stores a3ovg data in the campaign save data hashmap itself,
// so no need to maintain a per-campaign prefix
if !([] call ESFUNC(ultimate,a3ovg_storage,isActive)) then {
    [_campaignID] call a3ovg_fnc_setStoragePrefix;
};

nil;
