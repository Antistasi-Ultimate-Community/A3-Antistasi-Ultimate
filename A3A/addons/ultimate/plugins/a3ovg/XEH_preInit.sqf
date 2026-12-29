#include "script_component.hpp"

SUBADDON = false;
#include "XEH_PREP.hpp"
SUBADDON = true;

INFO_1("A3 Open Vehicle Garage %1 detected.",getText(configFile >> "CfgPatches" >> "a3ovg_main" >> "versionStr"));

GVAR(migrated) = false;

[] spawn {
    INFO("Waiting for the core mod to declare garage proxies");
    waitUntil { !isNil QEGVAR(core,garageProxiesDeclared) };
    INFO("Core mod garage proxies declared; overwriting them now.");

    EFUNC(core,garageAddOpenAction) = a3ovg_fnc_userActionOpenGarageAdd;
    EFUNC(core,garageAddVehicle) = FUNC(garageVehicle);
    EFUNC(core,garageAddVehicles) = FUNC(garageVehicles);
    EFUNC(core,garageConfirmPlacement) = FUNC(confirmPlacement);

    EFUNC(core,garageHasAmmoSource) = { [A3OVG_RESUPPLY_AMMO] call FUNC(checkResupply) };
    EFUNC(core,garageHasFuelSource) = { [A3OVG_RESUPPLY_FUEL] call FUNC(checkResupply) };
    EFUNC(core,garageHasRepairSource) = { [A3OVG_RESUPPLY_REPAIR] call FUNC(checkResupply) };

    // TODO: needs API?
    EFUNC(core,garageIsPlacing) = { !isNil "a3ovg_pp_visual_placeVehicle" };

    EFUNC(core,garageRefuelVehicle) = FUNC(vehicleRefuel);

    EFUNC(core,garageVehicleIsRepairSource) = FUNC(vehicleIsRepairSource);
    EFUNC(core,garageVehicleStateSerialize) = FUNC(vehicleStateSerialize);
    EFUNC(core,garageVehicleStateUnserialize) = FUNC(vehicleStateUnserialize);
};

nil;
