#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_integration_fnc_onEventVehiclePlacedAfter

Description:
    Handler that runs after vehicle is placed from the garage.
    Currently only crews UAVs with rebel AI.

Parameters:
    0: _request - Position provider object <HASHMAP>
    1: _vehicle - Ungaraged / placed vehicle object <OBJECT>
    2: _player - Player that ungaraged / placed the vehicle <OBJECT>

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    Creep'nCrunch / jwoodruff40
---------------------------------------------------------------------------- */
if !assert(params[
    "",
    ["_vehicle", nil, [objNull]],
    ["_player", nil, [objNull]]
]) exitWith {};

if !assert(!isNull _vehicle) exitWith {};
if !assert(!isNull _player) exitWith {};

if(unitIsUAV _vehicle) then {
    [teamPlayer, _vehicle] call FUNCMAIN(createVehicleCrew);
    LOG_2("UAV-type vehicle (%1) placed by %2; vehicle auto-crewed with rebel AI",typeOf _vehicle,name _player);
};

nil;
