#include "..\..\script_component.hpp"
FIX_LINE_NUMBERS()
if (!isServer) exitWith {Error("Server-only function miscalled")};

waitUntil {!cityIsSupportChanging};
cityIsSupportChanging = true;

params [["_changeGov", ""], ["_changeReb", ""], ["_pos","",["",[]]], ["_scaled", true], ["_isRadio", false]];

if !(_changeGov isEqualType 0) exitWith {Error("Function was called incorrectly. First param must be a number.")};
if !(_changeReb isEqualType 0) exitWith {Error("Function was called incorrectly. Second param must be a number.")};
if (_pos isEqualTo "" || {_pos isEqualTo []}) exitWith {
	Error("Function was called incorrectly. Third param must be a city varname (STR) or coordinates (ARR).")
};

private _city = if (_pos isEqualType "") then {_pos} else {[citiesX, _pos] call BIS_fnc_nearestPosition};
private _cityData = A3A_townData get _city;
if (isNil "_cityData" || {!(_cityData isEqualType [])}) exitWith
{
	cityIsSupportChanging = false;
    Error_1("No data found for city %1",_city);
};
_cityData params ["_numCiv", "_numVeh", "_supportGov", "_supportReb"];

// Radio propaganda can't increase support above 25% or decrease below 65%
if (_isRadio) then {
	if (_changeGov > 0) then { _changeGov = (25 - _supportGov) max 0 min _changeGov };
	if (_changeGov < 0) then { _changeGov = (65 - _supportGov) min 0 max _changeGov };

	if (_changeReb > 0) then { _changeReb = (25 - _supportReb) max 0 min _changeReb };
	if (_changeReb < 0) then { _changeReb = (65 - _supportReb) min 0 max _changeReb };
};

if (_scaled) then {
	private _townThreshold = 50;
	private _cityThreshold = 500;
	private _maxGain = 1.5; // Perhaps we can manipulate these based on existing parameters
	private _minGain = 0.5;

	private _popScale = linearConversion [_townThreshold, _cityThreshold, _numCiv, _maxGain, _minGain, true];

	_changeGov = _changeGov * _popScale;
	_changeReb = _changeReb * _popScale;
};

if !(_isRadio) then {
	if (_changeReb != 0 && {_changeGov == 0}) then { _changeGov = _changeGov - _changeReb; }; // e.g: reb gains 10; gov loses 10
	if (_changeGov != 0 && {_changeReb == 0}) then { _changeReb = _changeReb - _changeGov; }; // e.g: gov gains 10; reb loses 10
}; // This is a normalization mechanic of sorts; it will not replace how existing calls work (that don't use 0 in one arg)

// Cap total to 100 and minimums to 0
private _supportGov = 0 max (_supportGov + _changeGov);
private _supportReb = 0 max (_supportReb + _changeReb);

private _supportTotal = _supportGov + _supportReb;
if (_supportTotal > 100) then {
	_supportGov = _supportGov * (100 / _supportTotal);
	_supportReb = _supportReb * (100 / _supportTotal);
};

private _cityData = [_numCiv, _numVeh, _supportGov, _supportReb];

A3A_townData set [_city, _cityData]; publicVariable "A3A_townData";
cityIsSupportChanging = false;
[_city] call A3A_fnc_mrkUpdate;
true;
