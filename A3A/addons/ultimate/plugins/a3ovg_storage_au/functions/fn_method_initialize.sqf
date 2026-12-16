#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_storage_au_fnc_method_initialize

Description:
    Initialize campaign save storage backend.

Parameters:

Optional:

Example:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    Creep'nCrunch / jwoodruff40
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(initialize);

call SUPER(initialize);

if (!isServer) exitWith {};

private _data = createHashMap;

private _pluginsData = ["saveDataPlugins"] call FUNCMAIN(returnSavedStat);
if (!isNil "_pluginsData" && { _pluginsData isEqualType createHashMap }) then {
    private _savedData = _pluginsData get QSUBADDON;
    if (isNil "_savedData") exitWith {};
    if !(_savedData isEqualType createHashMap) exitWith {
        Error("A3OVG save data is invalid; initializing empty garage.");
    };
    _data = +_savedData;
};

Info("A3OVG campaign storage initialized.");

_self set ["_data", _data];

nil;
