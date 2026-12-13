/*
    Author: Zsombi
    Description:
        With TRE (Tactical Radio Environment) loaded, may turn one wheeled vehicle of an enemy force into an
        electronic warfare (EW) vehicle: a TRE radio jammer on the vehicle (5 kW over 30-512 MHz, mast 3 m above the
        roof) that spares the side of its crew. TRE switches the jammer off when the vehicle is destroyed and forgets it
        when the vehicle is deleted.
        Does nothing without TRE, below the war level set by the A3A_ewVehicleTier parameter (0: never), or when the
        chance roll fails.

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

if !(A3A_hasTRE && {!isNil "tre_api_fnc_addJammer"}) exitWith { objNull };
if (!isServer) exitWith { [_vehicles, _chance] remoteExecCall ["A3A_fnc_addEWJammer", 2]; objNull };

private _minTier = missionNamespace getVariable ["A3A_ewVehicleTier", 6];
if (_minTier == 0 || {tierWar < _minTier} || {random 1 >= _chance}) exitWith { objNull };

private _candidates = _vehicles select { alive _x && {_x isKindOf "Car"} && {isNil {_x getVariable "A3A_ewJammer"}} };
if (_candidates isEqualTo []) exitWith { objNull };

private _vehicle = selectRandom _candidates;
private _powerMul = (missionNamespace getVariable ["A3A_jammingPower", 100]) / 100;
private _id = [_vehicle, 5000 * _powerMul, [30, 512], -1, true, 3] call tre_api_fnc_addJammer;
if (_id isEqualTo "") exitWith { Error_1("TRE refused the EW jammer on %1",typeOf _vehicle); objNull };

_vehicle setVariable ["A3A_ewJammer", _id, true];
Info_2("EW jammer %1 added to %2",_id,typeOf _vehicle);
_vehicle
