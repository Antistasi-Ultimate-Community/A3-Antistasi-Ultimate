#include "script_component.hpp"

class CfgPatches  {
    class ADDON {
        name = COMPONENT_NAME;
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {};

        units[] = {};
        weapons[] = {};

        author = "UnseenKill/gor3Splatter";
        authors[] = { AUTHORS };
        authorUrl = "";
        VERSION_CONFIG;
    };
};
