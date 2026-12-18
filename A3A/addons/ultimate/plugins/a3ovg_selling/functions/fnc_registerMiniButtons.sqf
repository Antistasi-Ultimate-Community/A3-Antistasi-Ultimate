#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_selling_fnc_registerMiniButtons

Description:
    Add mini button to sell selected vehicle

Parameters:
    0: _miniButtons - Array of mini button info <ARRAY>
        0: Button IDC <NUMBER>
        1: Button priority <NUMBER>
        2: Button icon <STRING>
        3: Button label <STRING>
        4: Button click handler <CODE>
        5: (optional) Button create handler <CODE>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(registerMiniButtons),_this);

if !assert(params[
    ["_miniButtons", nil, [[]]]
]) exitWith {};

_miniButtons pushBack[
    IDC_RSCGARAGEDIALOG_BTN_MINI_SELL, 50,
    QPATHTOF(icons\icon-sell.paa),
    LLSTRING(GarageDialog_BtnMiniSell_Label),
    LINKFUNC(onMiniButtonClicked)
];

nil;
