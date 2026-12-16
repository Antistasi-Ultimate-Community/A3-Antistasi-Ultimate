#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_storage_au_fnc_isActive

Description:
    Returns whether A3OVG is configured to use the AU campaign save storage.

Parameters:

Optional:

Returns:
    <BOOL> True if the AU campaign storage adapter is the active adapter

Environment:
    Server, Unscheduled

Author:
    Creep'nCrunch / jwoodruff40
---------------------------------------------------------------------------- */
private _adapterConfig = localNamespace getVariable ["A3OVG_core_configVerifiedStorage", configNull];
if (isNull _adapterConfig) exitWith { false };

getText (_adapterConfig >> "className") isEqualTo QSUBADDON;
