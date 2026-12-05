#include "script_component.hpp"

ADDON = false;
#include "XEH_PREP.hpp"
ADDON = true;

EFUNC(core,addGarageUserAction) = a3ovg_fnc_userActionOpenGarageAdd;
EFUNC(core,garageVehicle) = {
    params [["_vehicle", objNull, [objNull, [""]]]];
    if (_vehicle isEqualType objNull) exitWith { [_vehicle] call a3ovg_fnc_garageVehicle };
    _vehicle apply { (_x createVehicle [0,0,1000]) call EFUNC(core,garageVehicle) };
};

nil;
