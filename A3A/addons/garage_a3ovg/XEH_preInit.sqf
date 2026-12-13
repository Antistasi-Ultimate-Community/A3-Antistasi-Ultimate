#include "script_component.hpp"

ADDON = false;
#include "XEH_PREP.hpp"
ADDON = true;

INFO_1("A3 Open Vehicle Garage %1 detected.",getText(configFile >> "CfgPatches" >> "a3ovg_main" >> "versionStr"));

EFUNC(core,garageAddOpenAction) = a3ovg_fnc_userActionOpenGarageAdd;
EFUNC(core,garageAddVehicles) = FUNC(garageVehicles);
EFUNC(core,garageConfirmPlacement) = FUNC(confirmPlacement);

EFUNC(core,garageHasAmmoSource) = { [A3OVG_RESUPPLY_AMMO] call FUNC(checkResupply) };
EFUNC(core,garageHasFuelSource) = { [A3OVG_RESUPPLY_FUEL] call FUNC(checkResupply) };
EFUNC(core,garageHasRepairSource) = { [A3OVG_RESUPPLY_REPAIR] call FUNC(checkResupply) };

// TODO: needs API?
FUNC(garageIsPlacing) = { !isNil "a3ovg_pp_visual_placeVehicle" };

FUNC(garageRefuelVehicle) = FUNC(vehicleRefuel);

FUNC(garageVehicleIsRepairSource) = FUNC(vehicleIsRepairSource);
FUNC(garageVehicleStateSerialize) = FUNC(vehicleStateSerialize);
FUNC(garageVehicleStateUnserialize) = FUNC(vehicleStateUnserialize);

nil;
