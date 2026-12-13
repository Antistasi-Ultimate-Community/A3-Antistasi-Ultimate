#include "script_component.hpp"

ADDON = false;
#include "XEH_PREP.hpp"
ADDON = true;

INFO_1("A3 Open Vehicle Garage %1 detected.",getText(configFile >> "CfgPatches" >> "a3ovg_main" >> "versionStr"));

EFUNC(core,addGarageUserAction) = a3ovg_fnc_userActionOpenGarageAdd;
EFUNC(core,confirmPlacement) = FUNC(confirmPlacement);
EFUNC(core,garageVehicles) = FUNC(garageVehicles);

nil;
