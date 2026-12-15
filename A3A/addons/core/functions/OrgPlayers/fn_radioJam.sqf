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

// TRE handles interference locally. A save can still have tower jamming enabled after TRE is unloaded.
if (A3A_hasTRE && {EGVAR(ultimate,towerJamming)}) exitWith {
    private _towerJammers = createHashMap;      // tower netId -> [jammer IDs, [owner, settings]]
    while {true} do {
        // [[power (W), [lowest, highest] (MHz)], ...] for the current war level
        private _powerMultiplier = EGVAR(ultimate,jammingPower) / 100;
        private _settings = switch (true) do {
            // TRE rejects jammers above 100 kW.
            case (tierWar >= 8): { [[(40000 * _powerMultiplier) min 100000, [30, 512]], [500 * _powerMultiplier, [2400, 2483.5]]] };
            case (tierWar >= 4): { [[20000 * _powerMultiplier, [30, 512]]] };
            default { [[2000 * _powerMultiplier, [30, 88]]] };
        };

        // Collect live towers owned by other sides
        private _activeTowers = createHashMap;
        {
            private _owner = sidesX getVariable (_antennaBases get netId _x);
            if (_owner != _sideX) then { _activeTowers set [netId _x, [_x, _owner]] };
        } forEach antennas;

        // Remove jammers when a tower disappears, changes hands or needs new settings.
        // Defer deletion to avoid skipping entries during iteration.
        private _removedTowers = [];
        {
            private _towerId = _x;
            _y params ["_jammerIDs", "_key"];
            private _towerData = _activeTowers getOrDefault [_towerId, []];
            if (_towerData isEqualTo [] || {[_towerData select 1, _settings] isNotEqualTo _key}) then {
                { [_x] call tre_api_fnc_removeJammer } forEach (_jammerIDs - [""]);
                _removedTowers pushBack _towerId;
            };
        } forEach _towerJammers;
        { _towerJammers deleteAt _x } forEach _removedTowers;

        {
            private _towerId = _x;
            _y params ["_tower", "_owner"];
            // Keep one ID per band. Retry only empty slots and warn once per failed band.
            private _isNewTower = !(_towerId in _towerJammers);
            if (_isNewTower) then {
                _towerJammers set [_towerId, [[], [_owner, _settings]]];
            };
            private _jammerIDs = (_towerJammers get _towerId) select 0;
            {
                if ((_jammerIDs param [_forEachIndex, ""]) isEqualTo "") then {
                    _x params ["_power", "_band"];
                    private _id = [_tower, _power, _band, [_owner], false] call tre_api_fnc_addJammer;
                    if (_isNewTower && {_id isEqualTo ""}) then {
                        Warning_2("TRE refused jammer on tower %1 for band %2 MHz, retrying",_towerId,_band);
                    };
                    _jammerIDs set [_forEachIndex, _id];
                };
            } forEach _settings;
        } forEach _activeTowers;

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
