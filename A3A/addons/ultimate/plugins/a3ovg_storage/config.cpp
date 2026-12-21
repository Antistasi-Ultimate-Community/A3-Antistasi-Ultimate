#include "script_component.hpp"

class CfgPatches {
    class SUBADDON {
        addonRootClass = QUOTE(TRIPLES(PREFIX,ultimate,a3ovg));
        requiredAddons[] = {"A3A_core", "a3ovg_storage_ns"};
        skipWhenMissingDependencies = 1;

        units[] = {};
        weapons[] = {};
    };
};

#include "CfgAddon.hpp"
#include "CfgEventHandlers.hpp"
