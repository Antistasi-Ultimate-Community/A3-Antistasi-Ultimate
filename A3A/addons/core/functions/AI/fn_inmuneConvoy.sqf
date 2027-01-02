if (!isServer and hasInterface) exitWith{};

private ["_pos","_side","_newPos","_road"];

params [["_veh", objNull, [objNull]], ["_text", "", [""]], ["_stuckHacks", true, [true]]];

if (isNull _veh) exitWith {};

private _convoy = (_text == (localize "STR_marker_convoy_objective")) or (_text == (localize "STR_marker_convoy_objective_space")) or (_text == (localize "STR_marker_mission_vehicle")) or (_text == (localize "STR_marker_supply_box"));

waitUntil {sleep 1; isNull _veh || {!alive _veh} || {!isNull driver _veh} || {_convoy}};
if (!alive _veh) exitWith {};

if (debug) then {revealX = true};

_veh setVariable ["revealed",false];
while {alive _veh} do
	{
	if (!(_veh getVariable ["revealed",false])) then
		{
		if ((teamPlayer knowsAbout _veh > 1.4) or revealX or _convoy) then
			{
			_veh setVariable ["revealed",true,true];
			[_veh,_text] remoteExec  ["A3A_fnc_vehicleMarkers",[teamPlayer,civilian]];
			};
		}
	else
		{
		if ((teamPlayer knowsAbout _veh <= 1.4) and !(revealX) and !(_convoy)) then
			{
			_veh setVariable ["revealed",false,true];
			};
		};
	_pos = getPosATL _veh;
	sleep 60;
	_newPos = getPosATL _veh;

	private _driverX = driver _veh;
	if (_stuckHacks and {(_newPos distance _pos < 5) and (_text != (localize "STR_marker_supply_box")) and !(isNull _driverX)}) then
		{
		if (_veh isKindOf "Air") then
			{
			if (isTouchingGround _veh) then
				{
				{
				unassignVehicle _x;
	   			moveOut _x;
	   			sleep 1.5;
				} forEach assignedCargo _veh;
				};
			}
		else
			{
			if (not(_veh isKindOf "Ship")) then
				{
				if (currentWaypoint (group _driverX) >= count waypoints (group _driverX)) exitWith {
					// Stop running this shit once we reached the destination
					_stuckHacks = false;
				};
				if ((allPlayers - (entities "HeadlessClient_F")) findIf {_x distance _newPos < 500} == -1) then
					{
					private _bridges = nearestObjects [_newPos, ["Land_Bridge_01_PathLod_F","Land_Bridge_Asphalt_PathLod_F","Land_Bridge_Concrete_PathLod_F","Land_Bridge_HighWay_PathLod_F","Land_BridgeSea_01_pillar_F","Land_BridgeWooden_01_pillar_F"], 50];
					if (_bridges isNotEqualTo []) then
						{
						private _nextWaypoint = currentWaypoint (group _driverX);
						private _wpPos = waypointPosition ((waypoints (group _driverX)) select _nextWaypoint);
						private _ang = [_newPos, _wpPos] call BIS_fnc_DirTo;
						_newPos = _newPos getPos [100,_ang];
						};
					_road = [_newPos,100] call BIS_fnc_nearestRoad;
					if (!isNull _road) then {
						_veh setPos getPos _road;
						{
							[_x,true] remoteExec ["hideObjectGlobal",2]
						} forEach (nearestTerrainObjects [position _road,["tree","bush"],15]);
					};
				};
			};
		};
	};
};
