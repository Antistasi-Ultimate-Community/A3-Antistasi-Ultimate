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

([] call FUNC(getGarageLimits)) params["_count", "_limit"];

_count < _limit;
