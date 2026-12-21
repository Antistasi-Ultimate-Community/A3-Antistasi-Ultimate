#include "\z\a3ovg\addons\api\forward.hpp"

class A3OVG_Config: A3OVG_Config_Base {
    // Minimum number of vehicles allowed in the garage
    vehicleLimitBase = 20;
    // Number of vehicles added per increment (war level)
    vehicleLimitIncrement = 4;

    class Callbacks: Callbacks {
        canVehicleGarage[] += {
            QUOTE(!([] call FUNC(validateGarageLimit)) || {throw localize QUOTE(LSTRING(OverLimit))};nil)
        };
    };
};
