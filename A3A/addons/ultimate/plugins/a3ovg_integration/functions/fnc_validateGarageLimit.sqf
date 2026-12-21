#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_integration_fnc_validateGarageLimit

Description:
    Used as callback, validates if number of garaged vehicles exceeds the limit

Parameters:

Optional:

Returns:
    <BOOL> - whether count of vehicles is within limits

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(validateGarageLimit),_this);

private _limitBase = [configFile >> "A3OVG_Config" >> "vehicleLimitBase", "NUMBER", 20] call CBA_fnc_getConfigEntry;
private _limitIncrement = [configFile >> "A3OVG_Config" >> "vehicleLimitIncrement", "NUMBER", 4] call CBA_fnc_getConfigEntry;
private _limit = _limitBase + _limitIncrement * tierWar;
private _garage = [] call a3ovg_fnc_getGarage;

private _count = _garage call["count", { true }];

TRACE_2(QFUNC(validateGarageLimit),_count,_limit);

_count < _limit;
