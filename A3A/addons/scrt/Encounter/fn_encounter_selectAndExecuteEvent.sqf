/*  Selects random event and then executes it on scheduler. 
    Execution on: Server

    Scope: Internal

    Params:
        <NUMBER> _excludeId - ability to exclude some event (for example - for rerolling event)

    Returns:
        Nothing
*/
#include "Constants.inc"
#include "..\defines.inc"

params [["_excludeId", -1]];


Info("Event condition has been procced, selecting event...");

// Removed CIV_CONVOY 20/07/26, wasted groups
private _events = [
	CIV_HELI, CIV_PLANE, POLICE, POLICE_SKIRMISH, POLICE_HOSTAGE,
	VEH_MOVE, VEH_PATROL, VEH_POSTAMBUSH, VEH_POSTAMBUSHCONVOY, VEH_POSTBATTLE,
	VEH_REPAIR, VEH_MEDEVAC, VEH_SLINGLOADTRANSPORT, SKIRMISH_FRONTLINE, SPECOPS_AIRDROP
];

_events = _events - [_excludeId];

// Remove events without supporting vehicles
if ((A3A_faction_civ getOrDefault ["vehiclesCivHeli", []]) isEqualTo []) then {
	_events = _events - [CIV_HELI];
};
if ((A3A_faction_civ getOrDefault ["vehiclesCivPlanes", []]) isEqualTo []) then {
	_events = _events - [CIV_PLANE];
};
if ((A3A_faction_occ getOrDefault ["vehiclesPolice", []]) isEqualTo []) then {
	_events = _events - [POLICE, POLICE_SKIRMISH, POLICE_HOSTAGE];
};
if (((A3A_faction_occ getOrDefault ["vehiclesHelisTransport", []]) + (A3A_faction_inv getOrDefault ["vehiclesHelisTransport", []])) isEqualTo []) then {
	_events = _events - [VEH_SLINGLOADTRANSPORT];
};
if (((A3A_faction_occ getOrDefault ["vehiclesPlanesTransport", []]) + (A3A_faction_inv getOrDefault ["vehiclesPlanesTransport", []])) isEqualTo []) then {
	_events = _events - [SPECOPS_AIRDROP];
};

if (_events isEqualTo []) exitWith {
	Warning("No random events available for active faction templates, aborting.");
	isEventInProgress = false;
	publicVariableServer "isEventInProgress";
};

private _weight = 1 / (count _events); 
private _eventsWithWeights = flatten (_events apply { [_x, _weight] });
private _eventType = selectRandomWeighted _eventsWithWeights;

switch (_eventType) do {
	case (CIV_HELI): {
		[[], "SCRT_fnc_encounter_civHeli"] call A3A_fnc_scheduler;
	};
	case (CIV_PLANE): {
		[[], "SCRT_fnc_encounter_civPlane"] call A3A_fnc_scheduler;
	};
	// case (CIV_CONVOY): {
	// 	[[], "SCRT_fnc_encounter_fleeingCivConvoy"] call A3A_fnc_scheduler;
	// };
	case (POLICE): {
		[[], "SCRT_fnc_encounter_police"] call A3A_fnc_scheduler;
	};
	case (POLICE_SKIRMISH): {
		[[], "SCRT_fnc_encounter_policeSkirmish"] call A3A_fnc_scheduler;
	};
	case (POLICE_HOSTAGE): {
		[[], "SCRT_fnc_encounter_policeHostages"] call A3A_fnc_scheduler;
	};
	case (VEH_MOVE): {
		[[], "SCRT_fnc_encounter_vehicleMove"] call A3A_fnc_scheduler;
	};
	case (VEH_PATROL): {
		[[], "SCRT_fnc_encounter_vehiclePatrol"] call A3A_fnc_scheduler;
	};
	case (VEH_POSTAMBUSH): {
		[[], "SCRT_fnc_encounter_postAmbush"] call A3A_fnc_scheduler;
	};
	case (VEH_POSTAMBUSHCONVOY): {
		[[], "SCRT_fnc_encounter_postAmbushConvoy"] call A3A_fnc_scheduler;
	};
	case (VEH_POSTBATTLE): {
		[[], "SCRT_fnc_encounter_postBattle"] call A3A_fnc_scheduler;
	};
	case (VEH_REPAIR): {
		[[], "SCRT_fnc_encounter_repair"] call A3A_fnc_scheduler;
	};
	case (VEH_MEDEVAC): {
		[[], "SCRT_fnc_encounter_MedEvac"] call A3A_fnc_scheduler;
	};
	case (VEH_SLINGLOADTRANSPORT): {
		[[], "SCRT_fnc_encounter_HeliSlingloadCargo"] call A3A_fnc_scheduler;
	};
	case (SKIRMISH_FRONTLINE): {
		[[], "SCRT_fnc_encounter_frontlineSkirmish"] call A3A_fnc_scheduler;
	};
	case (SPECOPS_AIRDROP): {
		[[], "SCRT_fnc_encounter_SpecOpsAirdrop"] call A3A_fnc_scheduler;
	};
};
