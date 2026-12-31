#include "script_component.hpp"

TRACE_1(QFUNC(postInitClient),_this);

// For populating UI
[CBA_EVENT_DIALOG_BUILT, LINKFUNC(onDialogBuilt)] call CBA_fnc_addEventHandler;

// For event registering
[CBA_EVENT_DIALOG_LOADED, LINKFUNC(onDialogLoaded)] call CBA_fnc_addEventHandler;

// For event unregistering
[CBA_EVENT_DIALOG_UNLOADED, LINKFUNC(onDialogUnloaded)] call CBA_fnc_addEventHandler;

// Keep a cache of colors as to not `compile` them every time they are needed
GVAR(markerColorsCache) = createHashMapFromArray(["colorBLUFOR", "colorOPFOR", "ColorGUER", "ColorCIV", "ColorUNKNOWN"] apply {
    [_x, getArray(configFile >> "CfgMarkerColors" >> _x >> "color") apply { call compile _x }];
});

// Register event handler for client init done
[CBA_EVENT_CLIENT_INIT_DONE, LINKFUNC(onClientInitDone)] call FUNCMAIN(addEventHandler);

nil;
