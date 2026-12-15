/*
    Author: Zsombi
    Description:
        Adds a TRE jammer to one eligible wheeled vehicle if the war level and chance checks pass.
        TRE deactivates the jammer on destruction and removes it on deletion.

    Arguments:
        0: Vehicles of the force <ARRAY<OBJECT>>
        1: Chance (0 to 1) <NUMBER> (default: 0.33)

    Return Value:
        The EW vehicle, or objNull <OBJECT>

    Scope: Server (forwarded to the server when called elsewhere)
    Environment: Any
    Public: No

    Example:
        [_vehicles] call A3A_fnc_addEWJammer;
*/
#include "..\..\script_component.hpp"
FIX_LINE_NUMBERS()

params [["_vehicles", [], [[]]], ["_chance", 0.33, [0]]];

if !(A3A_hasTRE && {EGVAR(ultimate,towerJamming)}) exitWith { objNull };
if (!isServer) exitWith {
    [_vehicles, _chance] remoteExecCall ["A3A_fnc_addEWJammer", 2];
    objNull
};

private _minTier = EGVAR(ultimate,ewVehicleTier);
if (_minTier == 0 || {tierWar < _minTier} || {random 1 >= _chance}) exitWith { objNull };

private _candidates = _vehicles select { alive _x && {_x isKindOf "Car"} && {isNil {_x getVariable "A3A_ewJammer"}} };
if (_candidates isEqualTo []) exitWith { objNull };

private _vehicle = selectRandom _candidates;
private _powerMultiplier = EGVAR(ultimate,jammingPower) / 100;
private _id = [_vehicle, 5000 * _powerMultiplier, [30, 512], -1, true, 3] call tre_api_fnc_addJammer;
if (_id isEqualTo "") exitWith {
    Error_1("TRE refused the EW jammer on %1",typeOf _vehicle);
    objNull
};

_vehicle setVariable ["A3A_ewJammer", _id, true];
Info_2("EW jammer %1 added to %2",_id,typeOf _vehicle);
_vehicle
