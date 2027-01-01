// ! The plugin ships its own master.hpp so the component / subcomponent aren't overridden by the main one
// ! Otherwise, it would break the CSTRING() macros in the map's description.ext
#include "..\script_component.hpp"

author = "$STR_antistasi_credits_generic_author_text";
Keys[] = {"A3-Antistasi-is-not-available-in-single-player"};
KeysLimit = 2;
missionGroup = "AntistasiUltimate";

#ifndef CUSTOM_A3A_CLASS
	class A3A {
		version[] = {VERSION_AR};
	};
#endif

#ifndef LOAD_SCREEN_IMAGE
	#define LOAD_SCREEN_IMAGE "\x\A3A\addons\maps\images_alt_co.jpg"
	#define OVERVIEW_IMAGE "\x\A3A\addons\maps\images_co.jpg"
#endif

#include "\x\A3A\addons\maps\MissionDescription\debug.hpp"
#include "\x\A3A\addons\maps\MissionDescription\gameSettings.hpp"
#include "\x\A3A\addons\maps\MissionDescription\params.hpp"
#include "\x\A3A\addons\maps\MissionDescription\CfgRemoteExec.hpp"
