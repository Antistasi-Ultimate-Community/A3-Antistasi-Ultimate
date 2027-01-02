#include "..\..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_fnc_attackDrillAI

Description:
    Starts the attack drill FSM for an AI group. The FSM splits the group into roles, starts static weapon drills and then cycles the group
    between Patrol, Assault, AssaultClose and Hide every 30 seconds.

Parameters:
    0: _groupX - Group to run the attack drill on <GROUP>

Optional:

Returns:
    <NUMBER> FSM handle, or nothing if the group already runs an AI script

    The handle is stored in group var "A3A_AIScriptHandle". The FSM is started with termination
    allowed, so it can be stopped with: terminate _handle;

Environment:
    Server, Unscheduled (FSM itself runs in Scheduled environment) 

Author:
    Creep'nCrunch / jwoodruff40
---------------------------------------------------------------------------- */

private _groupX = _this;
if !(isNil {_groupX getVariable "A3A_AIScriptHandle"}) exitWith {};			// hmm
private _fsm = _groupX execFSM [QPATHTOFOLDER(FSMs\AttackDrillAI.fsm), true];
_groupX setVariable ["A3A_AIScriptHandle", _fsm];
_fsm
