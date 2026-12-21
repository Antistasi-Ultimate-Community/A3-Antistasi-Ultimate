#include "\z\a3ovg\addons\api\forward.hpp"

class A3OVG_Config: A3OVG_Config_Base {
    scope = 1;

    class Callbacks: Callbacks {
        // (Void [String hintTextStructured]) Show UI hint texts to the player
        uiShowHint = QUOTE([localize ARR_2(QQUOTE($STR_A3OVG_Main_Title),_this select 0)] call FUNCMAIN(customHint));
    };

    class Features: Features {
        // Whether each faction has its own separate storage for vehicles
        perFactionStorage = 0;
        // Don't add "garage vehicle" user actions to any vehicle
        vehicleUserActionGlobal = 0;
    };

    class Storage: Storage {
        defaultAdapter = QUOTE(Adapter_AU);
    };
};
