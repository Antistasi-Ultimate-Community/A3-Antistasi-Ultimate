/*
    Description:
        Starts the delivery request cooldown. Server only (uses the server's mission time).

    Params:
        _time <NUMBER> - cooldown in seconds

    Usage:
        [5400] call A3U_fnc_LOG_delivery_requestCooldown;
*/

params ["_time"];

missionNamespace setVariable ["A3A_cargo_requestCooldownEnd", time + _time];
