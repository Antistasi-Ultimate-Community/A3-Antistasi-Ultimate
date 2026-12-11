#include "..\..\script_component.hpp"

params ["_cargo"];

// Values live in CfgCargo >> cargoValues (config\cargo\CfgCargoValues.hpp)
private _config = [_cargo] call A3U_fnc_LOG_delivery_getCargoValueConfig;

getNumber (_config >> "isExplosive");
