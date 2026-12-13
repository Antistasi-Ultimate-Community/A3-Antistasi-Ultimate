#include "script_component.hpp"

ADDON = false;
#include "XEH_PREP.hpp"
ADDON = true;

EFUNC(core,addGarageUserAction) = a3ovg_fnc_userActionOpenGarageAdd;
EFUNC(core,garageVehicles) = FUNC(garageVehicles);

nil;
