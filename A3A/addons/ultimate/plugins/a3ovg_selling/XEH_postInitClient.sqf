#include "script_component.hpp"

[A3OVG_EVENT_UI_DIALOG_LOAD, LINKFUNC(onDialogLoad)] call CBA_fnc_addEventHandler;
[A3OVG_EVENT_UI_SETUP_REGISTER_MINI_BUTTONS, LINKFUNC(registerMiniButtons)] call CBA_fnc_addEventHandler;

nil;
