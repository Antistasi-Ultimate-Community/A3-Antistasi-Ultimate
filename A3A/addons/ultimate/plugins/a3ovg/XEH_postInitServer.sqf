#include "script_component.hpp"

[CBA_EVENT_SERVER_GAME_DELETED, LINKFUNC(onGameDeleted)] call FUNCMAIN(addEventHandler);
[CBA_EVENT_SERVER_GAME_LOAD, LINKFUNC(onGameLoad)] call FUNCMAIN(addEventHandler);
[CBA_EVENT_SERVER_GAME_NEW, LINKFUNC(onGameNew)] call FUNCMAIN(addEventHandler);
[CBA_EVENT_SERVER_GAME_SAVE, LINKFUNC(onGameSave)] call FUNCMAIN(addEventHandler);
[CBA_EVENT_SERVER_INIT_DONE, LINKFUNC(onServerInitDone)] call FUNCMAIN(addEventHandler);

nil;
