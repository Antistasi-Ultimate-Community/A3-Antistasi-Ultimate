#include "script_component.hpp"

class CfgPatches {
    class SUBADDON {
        addonRootClass = "A3A_ultimate";
        requiredAddons[] = {"A3A_ultimate"};
        requiredVersion = REQUIRED_VERSION;
        units[] = {};
        weapons[] = {};
    };
};

// ! Plugin disabled until new save system thoroughly tested
// #include "CfgEventHandlers.hpp"
