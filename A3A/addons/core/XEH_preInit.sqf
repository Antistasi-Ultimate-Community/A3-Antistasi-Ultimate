#include "script_component.hpp"

FUNC(addGarageUserAction) = HR_GRG_fnc_initGarage;

FUNC(confirmPlacement) = HR_GRG_fnc_confirmPlacement;

FUNC(garageVehicle) = {
    [_this select 0, clientOwner, call HR_GRG_dLock, player] remoteExecCall["HR_GRG_fnc_addVehicle", 2];
};

FUNC(garageVehicles) = HR_GRG_fnc_addVehiclesByClass;

nil;
