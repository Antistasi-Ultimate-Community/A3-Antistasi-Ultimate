#include "script_component.hpp"

class CfgPatches {
    class SUBADDON {
        addonRootClass = QEGVAR(ultimate,a3ovg);
        requiredAddons[] = {QEGVAR(ultimate,a3ovg), "a3ovg_ui_customize"};
        skipWhenMissingDependencies = 1;

        units[] = {};
        weapons[] = {};
    };
};

#include "dialog.hpp"
#include "CfgEventHandlers.hpp"
