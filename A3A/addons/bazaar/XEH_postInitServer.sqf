#include "script_component.hpp"

// The following functions replaced by new server game save  / server init done event handlers (see below)
// Make sure they don't do anything inadvertently, in case we missed a call to them
OBSOLETE_SYS(ABZ_fnc_load,{});
OBSOLETE_SYS(ABZ_fnc_queueSave,{});
OBSOLETE_SYS(ABZ_fnc_syncCommit,{});
OBSOLETE_SYS(ABZ_fnc_save,{});

// Boot function replaced with a simple(r) event handler for AU server init done event,
// since we're not concerned about non-AU functionality
INFO("[ABZ] Hooking into CBA server init done event");
[CBA_EVENT_SERVER_INIT_DONE, { spawn ABZ_fnc_onEventServerInitDone }] call FUNCMAIN(addEventHandler);

// Periodic autosave loop (queueSave --> syncCommit --> save) disabled as we now rely on AU Server Game Save event
// No need to queue save data and sync it after an AU campaign save, if the bazaar save data is now part of the campaign save, right?
INFO("[ABZ] Hooking into CBA server game save event");
[CBA_EVENT_SERVER_GAME_SAVE, { call ABZ_fnc_onEventServerGameSave }] call FUNCMAIN(addEventHandler);

// ! Leaving the rest of this commented (for now) in case of implementation issues.
/*
missionNamespace setVariable ["ABZ_bootFunc", {
    [] spawn {
        sleep 5;	// let Antistasi finish stamping its factions/arsenal
        call ABZ_fnc_buildPool;
        call ABZ_fnc_buildVehPool;
        call ABZ_fnc_dealerReach;	// build the Arms Dealer lookup here, scheduled, not mid-restock
        call ABZ_fnc_load;
        call ABZ_fnc_queueSave;	// starts the save loop (on Antistasi: commits with each Antistasi save)
        call ABZ_fnc_publishStalls;
        [] spawn ABZ_fnc_vendorLoop;
        [] spawn ABZ_fnc_seizureLoop;
    };
}];

// Use Antistasi Ultimate's official "server init done" hook when present
// (guarantees factions, towns and the campaign ID are set); otherwise a
// plain delay.
if (!isNil "A3A_fnc_onServerInitDone") then {
    [{ [] call (missionNamespace getVariable "ABZ_bootFunc") }] call A3A_fnc_onServerInitDone;
} else {
    [] spawn {
        sleep 10;
        [] call (missionNamespace getVariable "ABZ_bootFunc");
    };
};

// periodic autosave so restock timers and crate positions stay fresh
[] spawn {
    while { true } do {
        sleep 300;
        call ABZ_fnc_queueSave;
    };
};
*/

nil;
