#include "script_component.hpp"

FUNC(garageAddOpenAction) = HR_GRG_fnc_initGarage;

FUNC(garageAddVehicle) = {
    [_this select 0, clientOwner, call HR_GRG_dLock, player] remoteExecCall["HR_GRG_fnc_addVehicle", 2];
};

FUNC(garageAddVehicles) = HR_GRG_fnc_addVehiclesByClass;

FUNC(garageConfirmPlacement) = HR_GRG_fnc_confirmPlacement;

FUNC(garageHasAmmoSource) = { HR_GRG_hasAmmoSource };
FUNC(garageHasFuelSource) = { HR_GRG_hasFuelSource };
FUNC(garageHasRepairSource) = { HR_GRG_hasRepairSource };

FUNC(garageIsPlacing) = { !(isNil "HR_GRG_placing") && {HR_GRG_placing} };

FUNC(garageRefuelVehicle) = { _this remoteExecCall["HR_GRG_fnc_refuelVehicleFromSources", 2] };

FUNC(garageVehicleIsRepairSource) = HR_GRG_fnc_isRepairSource;
FUNC(garageVehicleStateSerialize) = HR_GRG_fnc_getState;
FUNC(garageVehicleStateUnserialize) = HR_GRG_fnc_setState;

nil;
