#include "\z\a3ovg\addons\api\forward.hpp"

class A3OVG_Config: A3OVG_Config_Base {
    // Minimum number of vehicles allowed in the garage
    vehicleLimitBase = 20;
    // Number of vehicles added per increment (war level)
    vehicleLimitIncrement = 4;

    class Callbacks: Callbacks {
        canVehicleGarage[] += {
            QUOTE(call FUNC(canVehicleGarage))
        };
        canVehicleUngarage[] += {
            QUOTE(call FUNC(canVehicleUngarage))
        };
    };

    class Features : Features {
        // Enabled so we can decrew AI-crewed vehicles prior to garaging without requiring players to do it manually
        allowGaragingCrewedVehicles = 1;
        // Enabled so we can refund utility objects
        allowGaragingNonVehicleObjects = 1;
    };
};
