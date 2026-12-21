#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_integration_fnc_getGarageLimits

Description:
    Retrieve limits and count of garage

Parameters:

Optional:

Returns:
    <ARRAY> - Array of garage limits [<count>, <limit>]

Environment:
    Client/Server/Both, Unscheduled/Scheduled, ...

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(getGarageLimits),_this);

private _limitBase = [configFile >> "A3OVG_Config" >> "vehicleLimitBase", "NUMBER", 20] call CBA_fnc_getConfigEntry;
private _limitIncrement = [configFile >> "A3OVG_Config" >> "vehicleLimitIncrement", "NUMBER", 4] call CBA_fnc_getConfigEntry;
private _limit = _limitBase + _limitIncrement * tierWar;
private _garage = [] call a3ovg_fnc_getGarage;

private _count = count(_garage call["getVehicleTOC", []]);

TRACE_2(QFUNC(getGarageLimits),_count,_limit);

[_count, _limit];
