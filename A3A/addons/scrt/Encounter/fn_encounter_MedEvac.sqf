#include "Constants.inc"
#include "..\defines.inc"

Info("medical Event Init.");

private _vehicles = [];
private _groups = [];
private _others = [];

private _player = selectRandom (call SCRT_fnc_misc_getRebelPlayers);

if (isNil "_player") exitWith {
    Error("No players found, aborting.");
    isEventInProgress = false;
    publicVariableServer "isEventInProgress";
};

private _originPosition = position _player;

Info_2("%1 will be used as center of the event at %2 position.",name _player,str _originPosition);

private _spawnPosition = [_originPosition, 900, distanceSPWN, 0, 0] call BIS_fnc_findSafePos;
private _road = objNull;
private _radiusX = 5;

private _cityPositions = citiesX apply {getMarkerPos _x};
private _militaryPositions = (outposts + milbases + airportsX) apply {getMarkerPos _x};

while {true} do {
    _road = _spawnPosition nearRoads _radiusX;
    
    if (_road isNotEqualTo [] && {_road findIf {
        private _roadPos = position _x;
        // Main condition with added check for military bases
        (_roadPos distance2D _originPosition > 500) &&
        (_cityPositions findIf {_roadPos distance2D _x < 700} == -1) &&
        (_militaryPositions findIf {_roadPos distance2D _x < 700} == -1)
    } != -1}) exitWith {};
    
    _radiusX = _radiusX + 5;
    if (_radiusX > 250) exitWith {_road = [];};
};

if (count _road == 0) exitWith {
    Error("No suitable road found for medevac, rerolling.");
    [VEH_MEDEVAC] remoteExecCall ["SCRT_fnc_encounter_selectAndExecuteEvent", 2];
};

private _selectedRoad = _road select 0;
private _roadcon = roadsConnectedTo _selectedRoad;

private _dirveh = if (_roadcon isNotEqualTo []) then {
    [_selectedRoad, _roadcon select 0] call BIS_fnc_dirTo
} else {
    random 360
};

private _roadPosition = getPos _selectedRoad;

private _marker = [((outposts + milbases + airportsX) select {sidesX getVariable [_x, sideUnknown] != teamPlayer}), _originPosition] call BIS_fnc_nearestPosition;
private _side = sidesX getVariable [_marker, Occupants];
private _faction = Faction(_side);

private _isFia = random 10 > tierWar;
private _vehicleClass = if (_isFia) then {
    selectRandom ((_faction get "vehiclesMilitiaLightArmed") +  (_faction get "vehiclesMilitiaAPCs"));
} else {
    selectRandom ((_faction get "vehiclesAPCs") +  (_faction get "vehiclesIFVs") + (_faction get "vehiclesLightTanks") + (_faction get "vehiclesLightArmed"));
};

if (isNil "_vehicleClass" || {_vehicleClass == ""}) exitWith {
    Error("No vehicle class, aborting.");
    isEventInProgress = false;
    publicVariableServer "isEventInProgress";
};

private _MedicalVehicleClass = selectRandom ((_faction get "vehiclesMedical") + (_faction get "vehiclesHelisTransport")); // Get a random medical vehicle class

if (isNil "_MedicalVehicleClass" || {_MedicalVehicleClass == ""}) exitWith {
    Error("No medical vehicle class, aborting.");
    isEventInProgress = false;
    publicVariableServer "isEventInProgress";
};

sleep 0.2;

private _crashedVehicle = createVehicle [_vehicleClass, [_roadPosition select 0, _roadPosition select 1, 1], [], 0, "CAN_COLLIDE"];
_crashedVehicle setDir _dirveh;
_crashedVehicle setDamage 0.7;
// For wheeled vehicles
private _wheels = [
    "wheel_1_1_steering", "wheel_2_1_steering",
    "wheel_1_2_steering", "wheel_2_2_steering",
    "wheel_1_3_steering", "wheel_2_3_steering"
];
// Select 1-4 random wheels
for "_i" from 1 to (1 + floor random 3) do {
    private _wheel = selectRandom _wheels;
    _crashedVehicle setHit [_wheel, 1];
    _wheels = _wheels - [_wheel];
};
// For tracked vehicles
// Damage a random track
_crashedVehicle setHit ["HitLTrack", 1];
_crashedVehicle setHit ["HitRTrack", 1];
// Additional damage
_crashedVehicle setHit ["HitEngine", 0.5 + random 0.5];
// Universal damage
_crashedVehicle setHit ["HitFuel", 0.3 + random 0.7];
_crashedVehicle setFuel 0;
[_crashedVehicle, _side] call A3A_fnc_AIVEHinit;
_crashedVehicle setPos (_crashedVehicle modelToWorld [random [1,2,4.5], 0, 0]); // Physical displacement
_vehicles pushBack _crashedVehicle;

private _groupCrew = createGroup _side;

private _crewClass = if (_vehicleClass in (
    (_faction get "vehiclesAPCs") +  
    (_faction get "vehiclesIFVs") + 
    (_faction get "vehiclesLightTanks") + 
    (_faction get "vehiclesMilitiaAPCs")
)) then {
    _faction get "unitCrew"
} else {
    [(_faction get "unitRifle")] call SCRT_fnc_unit_getTiered
};

// Get the number of seats in the vehicle
private _seatCount = [_vehicleClass, false] call BIS_fnc_crewCount;

// Create crew according to seat count (max 3)
for "_i" from 1 to _seatCount do {
    private _crew = [_groupCrew, _crewClass, _roadPosition, [], 0, "NONE"] call A3A_fnc_createUnit;
    [_crew] call A3A_fnc_NATOinit;
	_crew removeItems "FirstAidKit";
	_crew setDamage 0.9;
};
_groups pushBack _groupCrew;

{
	_x doMove _roadPosition;
	removeAllWeapons _x;
    _x leaveVehicle _crashedVehicle;
    doGetOut _x;
    unassignVehicle _x;
} forEach (units _groupCrew);

{
    _x setPos (_crashedVehicle getPos [3 + random 5, random 360]);
} forEach (units _groupCrew);

private _groupCrewInjured = createGroup civilian;

{
	[_x] join _groupCrewInjured;
} forEach (units _groupCrew);
_groups pushBack _groupCrewInjured;

private _roadMedical = objNull;
private _radiusX = 5;
while {true} do {
    _roadMedical = _roadPosition nearRoads _radiusX;
    if (_roadMedical isNotEqualTo [] && {_roadMedical findIf {(position _x) distance2D _originPosition > 500 && (position _x) distance2D _roadPosition > 500} != -1}) exitWith {}; //should find position 500 away from player and 300 meters away from damaged vehicle
    _radiusX = _radiusX + 5;
};
private _roadconMedical = roadsConnectedTo ((_roadMedical select {(position _x) distance2D _originPosition > 500 && (position _x) distance2D _roadPosition > 500}) select 0); //guaranteed due to top condition on road search
private _dirvehMedical = if (_roadconMedical isNotEqualTo []) then {[_roadMedical select 0, _roadconMedical select 0] call BIS_fnc_dirTo} else {random 360};
private _roadPositionMedical = getPos (_roadMedical select 0);

private _MedicalVehicleData = [_roadPositionMedical, _dirvehMedical, _MedicalVehicleClass, _side] call A3A_fnc_spawnVehicle;
private _MedicalVehicle = _MedicalVehicleData select 0;
_vehicles pushBack _MedicalVehicle;
private _groupMedical = _MedicalVehicleData select 2;
private _groupMedevac = createGroup civilian;
{
	removeAllWeapons _x;
	[_x] join _groupMedevac;
} forEach (units _groupMedical);
_groups pushBack _groupMedevac;

[_MedicalVehicle, _side] call A3A_fnc_AIVEHinit;
_MedicalVehicle setDir _dirvehMedical; // Random direction for the medical vehicle

private _wp = _groupMedevac addWaypoint [_roadPosition, 20];
_wp setWaypointCombatMode "WHITE";
if (_MedicalVehicle isKindOf "Air") then {
	_wp setWaypointType "GETOUT";
};

private _timeOut = time + 1200;

private _signalsCreated = false;
waitUntil { 
    sleep 2; 
    
    if (!_signalsCreated && (_MedicalVehicle distance2D _crashedVehicle) < 200) then {
        private _positionCrashedVehicle = getPos _crashedVehicle;
        private _flare = "F_40mm_Red" createVehicle _positionCrashedVehicle;
        _others pushBack _flare;
        private _smokeGrenade = "SmokeShellRed" createVehicle _positionCrashedVehicle;
        _others pushBack _smokeGrenade;
        _flare setPos [(_positionCrashedVehicle select 0) - 4, (_positionCrashedVehicle select 1) + 4, 0];
        _smokeGrenade setPos [(_positionCrashedVehicle select 0) - 5, (_positionCrashedVehicle select 1) + 5, 0];
        _signalsCreated = true;
    };
    
    time > _timeOut || {!alive _crashedVehicle} || 
    {(call SCRT_fnc_misc_getRebelPlayers) findIf {_x distance2D (position _crashedVehicle) < 1400} == -1} || 
    {
        if (_MedicalVehicle isKindOf "Air") then {
            (isTouchingGround _MedicalVehicle) //hopefully this will fix idling
        } else {
            _MedicalVehicle distance2D _crashedVehicle < 100
        }
    }
};

_vehicles append _others;

sleep 20;

{
	_x assignAsCargo _MedicalVehicle;
	[_x] join _groupMedevac;
} forEach (units _groupCrewInjured);

_groupMedevac addVehicle _MedicalVehicle;

{
	[_x] orderGetIn true;
} forEach (units _groupMedevac);

private _wp = _groupMedevac addWaypoint [position _MedicalVehicle, -1];
_wp setWaypointType "GETIN";

sleep 20;
private _wp = _groupMedevac addWaypoint [(getMarkerPos _marker), 40];
_wp setWaypointCombatMode "WHITE";
_wp setWaypointType "GETOUT";

waitUntil { 
    sleep 5; 
    time > _timeOut || 
    {!alive _crashedVehicle || 
    {
		(call SCRT_fnc_misc_getRebelPlayers) findIf {_x distance2D (position _crashedVehicle) < 1400} == -1
	}|| 
    {
        (_MedicalVehicle distance2D (getMarkerPos _marker)) > 100
    }}
};

{[_x] spawn A3A_fnc_vehDespawner} forEach _vehicles;
{[_x] spawn A3A_fnc_groupDespawner} forEach _groups;

isEventInProgress = false;
publicVariableServer "isEventInProgress";

Info("Medevac Event clean up complete.");
