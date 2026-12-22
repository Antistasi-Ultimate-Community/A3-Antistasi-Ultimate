#include "script_component.hpp"

class CfgPatches {
    class SUBADDON {
        addonRootClass = QUOTE(TRIPLES(PREFIX,ultimate,a3ovg));
        requiredAddons[] = {QEGVAR(ultimate,a3ovg)};
        skipWhenMissingDependencies = 1;

        units[] = {};
        weapons[] = {};
    };
};

#include "CfgAddon.hpp"
#include "CfgEventHandlers.hpp"
