#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_fnc_checkResupply

Description:
    Check if garage can resupply vehicles

Parameters:
    0: _resupplyType - type of resupply to check <STRING>

Optional:

Example:
    (begin example)
    [A3OVG_RESUPPLY_AMMO] call A3A_ultimate_a3ovg_fnc_checkResupply;
    (end example)

Returns:
    <BOOL> - whether garage can resupply with the specified type

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(checkResupply),_this);

if !assert(params[
    ["_resupplyType", nil, [""]]
]) exitWith { false };

private _garage = [] call a3ovg_fnc_getGarage;
_garage call["canResupply", [_resupplyType]];
