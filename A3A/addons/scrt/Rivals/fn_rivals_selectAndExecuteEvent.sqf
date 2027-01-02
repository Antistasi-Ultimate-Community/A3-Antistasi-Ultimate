/*  Selects random Rivals event and then executes it on scheduler. 
    Execution on: Server

    Scope: Internal

    Params:
        <NUMBER> _excludeId - ability to exclude some event (for example - for rerolling event)

    Returns:
        Nothing
*/

#include "..\defines.inc"

#include "Constants.inc"

params [["_excludeId", 0]];

Info("Event condition has procced, selecting event...");

if (gameMode == 3) exitWith {nil};
 
isRivalEventInProgress = true;

private _events = [CARDEMO, UAVGRENADE, ROVINGMORTAR, HELIRAID, SKIRMISH_OCCVSRIV, SKIRMISH_POLICEVSRIV] - [_excludeId];

if ((A3A_faction_riv getOrDefault ["vehiclesRivalsUavs", []]) isEqualTo []) then {
	_events = _events - [UAVGRENADE];
};
if ((A3A_faction_riv getOrDefault ["vehiclesRivalsHelis", []]) isEqualTo []) then {
	_events = _events - [HELIRAID];
};
if (A3U_disableMortars || {(A3A_faction_riv getOrDefault ["staticMortars", []]) isEqualTo []}) then {
	_events = _events - [ROVINGMORTAR];
};
if (gameMode in [2, 3]) then {
	_events = _events - [SKIRMISH_OCCVSRIV, SKIRMISH_POLICEVSRIV];
};
if ((A3A_faction_occ getOrDefault ["vehiclesPolice", []]) isEqualTo []) then {
	_events = _events - [SKIRMISH_POLICEVSRIV];
};

if (_events isEqualTo []) exitWith {
	Info("No eligible Rivals events available for active faction templates, aborting.");
	isRivalEventInProgress = false;
	publicVariableServer "isRivalEventInProgress";
};

private _weight = 1 / (count _events); 
private _eventsWithWeights = flatten (_events apply { [_x, _weight] });
private _eventType = selectRandomWeighted _eventsWithWeights;

switch (_eventType) do {
	case (CARDEMO): {
		[[], "SCRT_fnc_rivals_encounter_carDemo"] call A3A_fnc_scheduler;
	};
	case (UAVGRENADE): {
		[[], "SCRT_fnc_rivals_encounter_uavFlyby"] call A3A_fnc_scheduler;
	};
	case (ROVINGMORTAR): {
		[[], "SCRT_fnc_rivals_encounter_rovingMortar"] call A3A_fnc_scheduler;
	};
	case (HELIRAID): {
		[[], "SCRT_fnc_rivals_encounter_heliRaid"] call A3A_fnc_scheduler;
	};
	case (SKIRMISH_OCCVSRIV): {
		[[], "SCRT_fnc_rivals_encounter_OccVsRivalsSkirmish"] call A3A_fnc_scheduler;
	};
	case (SKIRMISH_POLICEVSRIV): {
		[[], "SCRT_fnc_rivals_encounter_policeVsRivalsskirmish"] call A3A_fnc_scheduler;
	};
};
