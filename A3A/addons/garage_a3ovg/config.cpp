#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = COMPONENT_NAME;
        units[] = {};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        // kind of dirty to make the addon require its own subaddon, but we need to ensure the storage adapter is loaded
        requiredAddons[] = {"A3A_core", "a3ovg_api", QUOTE(DOUBLES(ADDON,storage_au))};
        skipWhenMissingDependencies = 1;
        author = AUTHOR;
        authors[] = { AUTHORS };
        authorUrl = "";
        VERSION_CONFIG;
    };
};

#include "CfgAddon.hpp"
#include "CfgEventHandlers.hpp"
