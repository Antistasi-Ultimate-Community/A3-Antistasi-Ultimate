#include "..\..\script_component.hpp"
FIX_LINE_NUMBERS()
#define JAM_RADIUS 1000
#define JAM_STRENGTH 49

// Pre-generate antenna -> base mappings to save scanning
private _sideX = side group player;
private _bases = outposts + airportsx + seaports + milbases;
private _antennaBases = createHashMap;
{
    private _base = [_bases, _x] call BIS_fnc_nearestPosition;
    _antennaBases set [netId _x, _base];
} forEach (antennas + antennasDead);

// TRE: enemy radio towers are real radio jammers, added on this machine only. TRE works out their effect from distance,
// terrain and the radio's band, so there is no fixed jam radius. Real ACRE2, TFAR and TRE versions without jammers use
// the interference code further down.
if (A3A_hasTRE && {!isNil "tre_api_fnc_addJammer"}) exitWith {
    private _towerJammers = createHashMap;      // netId of the tower -> [jammer IDs, [owner side, settings] used to add them]
    while {true} do {
        // [[power (W), [lowest, highest] (MHz)], ...] for the current war level
        private _settings = [];
        if (EGVAR(ultimate,towerJamming)) then {
            private _powerMul = EGVAR(ultimate,jammingPower) / 100;
            _settings = switch (true) do {
                case (tierWar >= 8): { [[40000 * _powerMul, [30, 512]], [500 * _powerMul, [2400, 2483.5]]] };
                case (tierWar >= 4): { [[20000 * _powerMul, [30, 512]]] };
                default { [[2000 * _powerMul, [30, 88]]] };
            };
        };

        // Live towers held by another side than ours
        private _wanted = createHashMap;
        if (_settings isNotEqualTo []) then {
            {
                private _owner = sidesX getVariable (_antennaBases get netId _x);
                if (_owner != _sideX) then { _wanted set [netId _x, [_x, _owner]] };
            } forEach antennas;
        };

        // Remove the jammers of towers that were destroyed or captured by us, or whose owner or war level changed.
        // Entries are deleted after the loop: deleting from a hashmap inside its own forEach skips entries.
        private _stale = [];
        {
            private _towerId = _x;
            _y params ["_ids", "_key"];
            private _want = _wanted getOrDefault [_towerId, []];
            if (_want isEqualTo [] || {[_want select 1, _settings] isNotEqualTo _key}) then {
                { [_x] call tre_api_fnc_removeJammer } forEach _ids;
                _stale pushBack _towerId;
            };
        } forEach _towerJammers;
        { _towerJammers deleteAt _x } forEach _stale;

        {
            private _towerId = _x;
            _y params ["_tower", "_owner"];
            if !(_towerId in _towerJammers) then {
                private _ids = _settings apply {
                    _x params ["_power", "_band"];
                    [_tower, _power, _band, [_owner], false] call tre_api_fnc_addJammer
                };
                _towerJammers set [_towerId, [_ids - [""], [_owner, _settings]]];
            };
        } forEach _wanted;

        sleep 10;
    };
};

private _fnc_setInterference = {
    params ["_recInterference", "_sendInterference"];
    player setVariable ["tf_receivingDistanceMultiplicator", _recInterference];
    player setVariable ["tf_sendingDistanceMultiplicator", _sendInterference];

    if(A3A_hasACRE) then
    {
        if(_recInterference == 1 && _sendInterference == 1) exitWith
        {
            [{}] call acre_api_fnc_setCustomSignalFunc;
        };

        [{
            private _coreSignal = _this call acre_sys_signal_fnc_getSignalCore;
            _coreSignal params ["_Px", "_maxSignal"];
            private _sendInterference = player getVariable ["tf_sendingDistanceMultiplicator", 1];

            [_Px * _sendInterference, _maxSignal]

        }] call acre_api_fnc_setCustomSignalFunc;
    }
};

while {true} do
{
    sleep 10;

    private _jammers = antennas inAreaArray [getPosATL player, JAM_RADIUS, JAM_RADIUS];
    _jammers = _jammers select { sidesX getVariable (_antennaBases get netId _x) != _sideX };

    // No live enemy antennas within range
    if (_jammers isEqualTo []) then {
        [1, 1] call _fnc_setInterference;
        continue;
    };

    private _jammer = [_jammers, player] call BIS_fnc_nearestPosition;
    private _dist = player distance _jammer;

    // Receiving interference >1 has effect, sending interference <1 has effect
    private _interference = 1 + JAM_STRENGTH * (1 - _dist/JAM_RADIUS);
    [_interference, 1/_interference] call _fnc_setInterference;
};
