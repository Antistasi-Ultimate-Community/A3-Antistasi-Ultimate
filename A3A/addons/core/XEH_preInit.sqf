#include "script_component.hpp"

#define DECLARE_PROXY(proxyName,functionName) \
    FUNC(proxyName) = { throw 'Proxy function "proxyName" called too early' }; \
    [] spawn { \
        waitUntil { !isNil QUOTE(functionName) }; \
        FUNC(proxyName) = functionName; \
    }

DECLARE_PROXY(garageAddOpenAction,HR_GRG_fnc_initGarage);

FUNC(garageAddVehicle) = {
    [_this select 0, clientOwner, call HR_GRG_dLock, player] remoteExecCall["HR_GRG_fnc_addVehicle", 2];
};

DECLARE_PROXY(garageAddVehicles,HR_GRG_fnc_addVehiclesByClass);

DECLARE_PROXY(garageConfirmPlacement,HR_GRG_fnc_confirmPlacement);

DECLARE_PROXY(garageHasAmmoSource,HR_GRG_hasAmmoSource);
DECLARE_PROXY(garageHasFuelSource,HR_GRG_hasFuelSource);
DECLARE_PROXY(garageHasRepairSource,HR_GRG_hasRepairSource);

FUNC(garageIsPlacing) = { !(isNil "HR_GRG_placing") && {HR_GRG_placing} };

FUNC(garageRefuelVehicle) = { _this remoteExecCall["HR_GRG_fnc_refuelVehicleFromSources", 2] };

DECLARE_PROXY(garageVehicleIsRepairSource,HR_GRG_fnc_isRepairSource);
DECLARE_PROXY(garageVehicleStateSerialize,HR_GRG_fnc_getState);
DECLARE_PROXY(garageVehicleStateUnserialize,HR_GRG_fnc_setState);

nil;
