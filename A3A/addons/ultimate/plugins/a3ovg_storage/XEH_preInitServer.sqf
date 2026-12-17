#include "script_component.hpp"

[CBA_EVENT_SERVER_GAME_LOAD, LINKFUNC(onGameLoad)] call FUNCMAIN(addEventHandler);
[CBA_EVENT_SERVER_GAME_SAVE, LINKFUNC(onGameSave)] call FUNCMAIN(addEventHandler);

nil;
