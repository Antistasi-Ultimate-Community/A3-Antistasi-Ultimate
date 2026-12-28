#include "..\..\script_component.hpp"
FIX_LINE_NUMBERS()
params [
    ["_convoyID", -1 , [1]],
    ["_units", [], [[]]],
    ["_origin", [0,0,0], [[]]],
    ["_destination", [0,0,0], [[]]],
    ["_markerArray", ["", ""], [[]]],
    ["_convoyType", "PATROL", [""]],
    ["_convoySide", sideEnemy, [sideEnemy]]
];
/*  Creates a convoy for simulated movement
*   Params:
*     _convoyID: NUMBER; the unique convoy ID
*     _units: ARRAY; contains the info about the units, each element has to be [veh, [crew], [cargoUnits]]
*     _origin: POS; contains the position of the starting point
*     _destination: POS; contains the position of the end point
*     _convoyType: STRING; contains one of "ATTACK", "PATROL" or "REINFORCE" + further
*     _convoySide: SIDE; contains the side of the convoy
*   Returns:
*     Nothing
*/

if (isNil "_convoyID") exitWith {Error("CreateConvoy: No convoy ID given")};
if (isNil "_units" || {_units isEqualTo []}) exitWith {Error_1("CreateConvoy[%1]: No units given for convoy!",_convoyID)};
if (isNil "_origin") exitWith {Error_1("CreateConvoy[%1]: No origin given for the convoy!",_convoyID)};
if (isNil "_destination") exitWith {Error_1("CreateConvoy[%1]: No destination given for the convoy!",_convoyID)};

private _fileName = "createConvoy";
Debug_1("Input is %1",str _this);

private _hasAir = false;
private _hasLand = false;

private _velocity = 999999; //CAUTION this is km/h not m/s!!! So is every speed
{
    private _vehicle = _x select 0;
    if (!(_vehicle isKindOf "StaticWeapon")) then
    {
      if(!_hasLand && {_vehicle isKindOf "Land"}) then {_hasLand = true;};
      if(!_hasAir && {_vehicle isKindOf "Air"}) then {_hasAir = true;};
      private _vehVelocity = getNumber (configFile >> "cfgVehicles" >> _vehicle >> "maxSpeed");
      if (_vehVelocity < _velocity) then
      {
        _velocity = _vehVelocity;
      };
    };
} forEach _units;

if(_velocity == 999999) then
{
  //Standard velocity for man units (only static in convoy)
  _velocity = 24;
  _hasLand = true;
};

//Convert km/h into m/s
_velocity = (_velocity / 3.6);
private _route = [];
private _type = "";

if(_hasAir && {!_hasLand}) then
{
  //Convoy contains only air vehicles, can fly direct way
  _route = [[_origin, true], [_origin vectorAdd [0,0,200], false], [_destination vectorAdd [0,0,200], false], [_destination, true]];
  _type = "Air";
}
else
{
  //Convoy is either pure land or combined air and land find way
  _route = [_origin, _destination] call A3A_fnc_findPath;
  if(_hasAir) then {_type = "Mixed"} else {_type = "Land"};
};

if (_route isEqualTo []) exitWith {
    Info_3("CreateConvoy[%1]: Unable to create convoy, no valid path. HasAir: %2, HasLand: %3",_convoyID,_hasAir,_hasLand);
};

private _markerPrefix = ["n", "b"] select (colorTeamPlayer == "colorGUER");
if(_convoySide == Occupants) then {_markerPrefix = ["b", "n"] select (colorInvaders == "colorBLUFOR");};
if(_convoySide == Invaders) then {_markerPrefix = "o"};

private _markerType = "_mech_inf";
if(_type == "Air") then {_markerType = "_air"};
if(_type == "Mixed") then {_markerType = "_armor"};

private _convoyMarker = createMarker [format ["convoy%1", _convoyID], _origin];
_convoyMarker setMarkerShapeLocal "ICON";
_convoyMarker setMarkerTypeLocal format ["%1%2", _markerPrefix, _markerType];
_convoyMarker setMarkerAlphaLocal 0;

if(_convoySide == Occupants) then
{
    private _convoyArray = server getVariable ["convoyMarker_Occupants", []];
    _convoyArray pushBack _convoyMarker;
    server setVariable ["convoyMarker_Occupants", _convoyArray, true];
    _convoyMarker setMarkerText (format [localize "STR_markers_convoy_tracker", A3A_faction_occ get "name", _convoyType, _convoyID, "GPS"]);
}
else
{
    private _convoyArray = server getVariable ["convoyMarker_Invaders", []];
    _convoyArray pushBack _convoyMarker;
    server setVariable ["convoyMarker_Invaders", _convoyArray, true];
    _convoyMarker setMarkerText (format [localize "STR_markers_convoy_tracker", A3A_faction_inv get "name", _convoyType, _convoyID, "GLONASS"]);
};

Info_5("CreateConvoy[%1]: Created convoy with %2 m/s and a total of %3 waypoints, marker is %4%5",_convoyID,_velocity,count _route,_markerPrefix,_markerType);

[_convoyID, _route, _markerArray, _velocity, _units, _convoySide, _convoyType, (!_hasLand)] spawn A3A_fnc_convoyMovement;
