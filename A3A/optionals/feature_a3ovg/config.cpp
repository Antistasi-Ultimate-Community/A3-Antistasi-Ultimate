#define COMPONENT a3ovg_optional_feature
#include "\x\A3A\addons\core\Includes\script_mod.hpp"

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
