#include "\z\a3ovg\addons\api\forward.hpp"

class A3OVG_Config: A3OVG_Config_Base {
    scope = 1;

    class Callbacks: Callbacks {
        // (Void [String hintTextStructured]) Show UI hint texts to the player
        uiShowHint = QUOTE([ARR_2(QQUOTE($STR_A3OVG_Main_Title),_this select 0)] call FUNCMAIN(customHint));
    };

    class Storage: Storage {
        defaultAdapter = QUOTE(Adapter_AU);

        class Adapter_NS: Adapter_NS {
            autoCommit = 0;
        };
    };
};
