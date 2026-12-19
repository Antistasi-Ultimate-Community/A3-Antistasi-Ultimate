/*
    Author:
        Silence, Maxx

    Description:
        Finds the CfgCargo >> cargoValues entry for a piece of cargo.
        Checks the classname first, then walks up its CfgVehicles parents,
        so a child class without its own entry uses its parent's.
        Falls back to cargoValue_base.

    Params:
        _cargo <OBJECT|STRING>

    Scope:
        Server, Client

    Environment:
        Unscheduled

    Usage:
        [_cargo] call A3U_fnc_LOG_delivery_getCargoValueConfig;

    Return:
        _config <CONFIG>
*/

params [["_cargo", "", ["", objNull]]];

if (_cargo isEqualType objNull) then {_cargo = typeOf _cargo};

private _cfgValues = configFile >> "A3U" >> "CfgCargo" >> "cargoValues";
private _cfgClass = configFile >> "CfgVehicles" >> _cargo;
private _result = _cfgValues >> "cargoValue_base";

while {isClass _cfgClass} do {
    private _entry = _cfgValues >> configName _cfgClass;
    if (isClass _entry) exitWith {_result = _entry};
    _cfgClass = inheritsFrom _cfgClass;
};

_result;
