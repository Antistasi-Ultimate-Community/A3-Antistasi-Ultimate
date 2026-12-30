#include "script_component.hpp"

// The following functions replaced by new event handlers (see below)
// Make sure they don't do anything inadvertently, in case we missed a call to them
OBSOLETE_SYS(ABZ_fnc_load,{});
OBSOLETE_SYS(ABZ_fnc_queueSave,{});
OBSOLETE_SYS(ABZ_fnc_syncCommit,{});
OBSOLETE_SYS(ABZ_fnc_save,{});

[CBA_EVENT_SERVER_GAME_LOAD, { call ABZ_fnc_onEventServerGameLoad }] call FUNCMAIN(addEventHandler);
[CBA_EVENT_SERVER_GAME_NEW, { call ABZ_fnc_onEventServerGameNew }] call FUNCMAIN(addEventHandler);
[CBA_EVENT_SERVER_GAME_SAVE, { call ABZ_fnc_onEventServerGameSave }] call FUNCMAIN(addEventHandler);

nil;
