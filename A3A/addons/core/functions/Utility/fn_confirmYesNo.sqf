#include "..\..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_fnc_confirmYesNo

Description:
    Show Yes/No confirmation dialog box

Parameters:
    0: _prompt - Confirmation message <ARRAY,STRING,STRUCTUREDTEXT> (see A3A_fnc_confirmDialog)
    1: _title - Dialog title <ARRAY,STRING> (see A3A_fnc_confirmDialog)

Optional:
    2: _display - Use parent display <DISPLAY>

Example:
    (begin example)
    ["Are you sure?", "Confirmation"] call A3A_fnc_confirmYesNo;
    (end example)

Returns:
    <BOOL> - true if Yes was selected, false if No was selected

Environment:
    Client, Scheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNCMAIN(confirmYesNo),_this);

if !assert(params[
    ["_prompt", nil, ["", parseText "", []]],
    ["_title", nil, ["", []]]
]) exitWith { false };

private _display = param[2, displayNull, [displayNull]];

[_prompt, _title, _display, localize "str_lib_info_yes", localize "str_lib_info_no"] call FUNCMAIN(confirmDialog);
