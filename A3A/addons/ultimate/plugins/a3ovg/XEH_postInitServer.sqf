#include "script_component.hpp"

[CBA_EVENT_SERVER_GAME_DELETED, FUNC(onGameDeleted)] call FUNCMAIN(addEventHandler);
[CBA_EVENT_SERVER_GAME_LOAD, FUNC(onGameLoad)] call FUNCMAIN(addEventHandler);
[CBA_EVENT_SERVER_GAME_NEW, FUNC(onGameNew)] call FUNCMAIN(addEventHandler);
[CBA_EVENT_SERVER_GAME_SAVE, FUNC(onGameSave)] call FUNCMAIN(addEventHandler);
[CBA_EVENT_SERVER_INIT_DONE, FUNC(onServerInitDone)] call FUNCMAIN(addEventHandler);

nil;
