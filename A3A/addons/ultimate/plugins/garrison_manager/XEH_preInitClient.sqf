#include "script_component.hpp"

[
    QGVAR(allowOwnershipFilter), "CHECKBOX",
    [LSTRING(Settings_allowOwnershipFilter_DisplayName), LSTRING(Settings_allowOwnershipFilter_Tooltip)],
    ["[Antistasi Ultimate]", LLSTRING(Component)],
    true, // default
    true, // global
    {}, // onchange
    false // Needs mission restart
] call CBA_fnc_addSetting;

[
    QGVAR(allowUnitDismissal), "CHECKBOX",
    [LSTRING(Settings_allowUnitDismissal_DisplayName), LSTRING(Settings_allowUnitDismissal_Tooltip)],
    ["[Antistasi Ultimate]", LLSTRING(Component)],
    true, // default
    true, // global
    {}, // onchange
    false // Needs mission restart
] call CBA_fnc_addSetting;

[
    QGVAR(enemiesCloseCheck), "CHECKBOX",
    [LSTRING(Settings_enemiesCloseCheck_DisplayName), LSTRING(Settings_enemiesCloseCheck_Tooltip)],
    ["[Antistasi Ultimate]", LLSTRING(Component)],
    true, // default
    true, // global
    {}, // onchange
    false // Needs mission restart
] call CBA_fnc_addSetting;

[
    QGVAR(confirmRecruitment), "LIST",
    [LSTRING(Settings_confirmRecruitment_DisplayName), LSTRING(Settings_confirmRecruitment_Tooltip)],
    ["[Antistasi Ultimate]", LLSTRING(Component)],
    [
        [0, 1, 2],
        [LLSTRING(Settings_confirmRecruitment_Option0), LLSTRING(Settings_confirmRecruitment_Option1), LLSTRING(Settings_confirmRecruitment_Option2)],
        2
    ], // values, strings, default
    true, // global
    {}, // onchange
    false // Needs mission restart
] call CBA_fnc_addSetting;

[
    QGVAR(hrThreshold), "SLIDER",
    [LSTRING(Settings_hrThreshold_DisplayName), LSTRING(Settings_hrThreshold_Tooltip)],
    ["[Antistasi Ultimate]", LLSTRING(Component)],
    [0, 100, 10, 0], // min,max,default,decimals
    true, // global
    {}, // onchange
    false // Needs mission restart
] call CBA_fnc_addSetting;

nil;
