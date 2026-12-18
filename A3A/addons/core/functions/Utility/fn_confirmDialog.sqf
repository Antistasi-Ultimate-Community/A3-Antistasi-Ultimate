#include "..\..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_fnc_confirmDialog

Description:
    Show a confirmation dialog box with customizable buttons

Parameters:
    0: _prompt - Confirmation message <ARRAY,STRING,STRUCTURED_TEXT>
        If array, the message is formatted (`format`); if the `<STRING>` or the
        array's first element starts with "$STR_", the string or element is
        localized.
    1: _title - Dialog title <ARRAY,STRING> (see `_prompt`)
    2: _display - Use parent display <DISPLAY>
    3: _okButton - Text for the Ok button <STRING>
    4: _cancelButton - Text for the Cancel button (`false` if none) <STRING,BOOL>

Optional:

Example:
    (begin example)
    ["This is just information", "Information", displayNull, "Ok", false] call A3A_fnc_confirmDialog;
    ["Are you sure?", "Confirmation", displayNull, "Ok", "Cancel"] call A3A_fnc_confirmDialog;
    (end example)

Returns:
    <BOOL> - true if first button, false if second button

Environment:
    Client, Scheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNCMAIN(confirmDialog),_this);

if !assert(canSuspend) exitWith {
    ERROR_1("%1() should be called in a suspendable context",QFUNCMAIN(confirmDialog));
    false;
};

if !assert(params[
    ["_prompt", nil, ["", [], parseText ""]],
    ["_title", nil, ["", []]],
    ["_display", nil, [displayNull]],
    ["_okButton", nil, [""]],
    ["_cancelButton", nil, ["", true]]
]) exitWith { false };

#define OPTIONAL_LOCALIZE(var1,var2,allowStructuredText) private var2 = switch true do { \
    case((var1) isEqualType ""): { \
        if ((var1) find "$STR_" isEqualTo 0) then { \
            var1; \
        } else { \
            localize(var1); \
        }; \
    }; \
    case((allowStructuredText) && !((var1) isEqualType [])): { \
        var1; \
    }; \
    default { \
        private _format = +(var1); \
        if (_format select 0 find "$STR_" isNotEqualTo 0) then { \
            _format set[0, localize(_format select 0)]; \
        }; \
        format _format; \
    } \
}

OPTIONAL_LOCALIZE(_prompt,_message,true);
OPTIONAL_LOCALIZE(_title,_header,false);

[_message, _header, _okButton, _cancelButton, _display, !isNull _display] call BIS_fnc_guiMessage;
