#include "script_component.hpp"
#include "\z\a3ovg\addons\main\cba_events.hpp"

[A3OVG_EVENT_GARAGE_LOADED_AFTER, LINKFUNC(onGarageLoadedAfter)] call FUNCMAIN(addEventHandler);

[CBA_EVENT_SERVER_GAME_DELETED, LINKFUNC(onGameDeleted)] call FUNCMAIN(addEventHandler);
[CBA_EVENT_SERVER_GAME_LOAD, LINKFUNC(onGameLoad)] call FUNCMAIN(addEventHandler);
[CBA_EVENT_SERVER_GAME_NEW, LINKFUNC(onGameNew)] call FUNCMAIN(addEventHandler);
[CBA_EVENT_SERVER_GAME_SAVE, LINKFUNC(onGameSave)] call FUNCMAIN(addEventHandler);
[CBA_EVENT_SERVER_INIT_DONE, LINKFUNC(onServerInitDone)] call FUNCMAIN(addEventHandler);

nil;
