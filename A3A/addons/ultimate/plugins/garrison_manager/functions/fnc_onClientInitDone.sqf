#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_garrison_manager_fnc_onClientInitDone

Description:
    CBA_EVENT_CLIENT_INIT_DONE event handler.

    Add garrison manager to map object

Parameters:

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onClientInitDone),_this);

if (EGVAR(ultimate,useAdvancedGarrisonManager)) then {
    [] spawn {
        waitUntil { !isNil { missionNamespace getVariable "mapX" } };

        missionNamespace getVariable "mapX" addAction[
            LLSTRING(OpenManagerActionTitle),
            { [] call FUNC(openManager) },
            nil,
            0,
            false,
            true,
            "",
            "true",
            3
        ];
    };
};

nil;
