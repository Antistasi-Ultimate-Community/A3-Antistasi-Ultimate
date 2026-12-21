#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = COMPONENT_NAME;
        units[] = {};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {"A3A_core"};
        author = AUTHOR;
        authors[] = { AUTHORS };
        authorUrl = "";
        VERSION_CONFIG;
    };
};

#include "CfgFunctions.hpp"

// Whether order should be maintained is unknown.
#include "dialogues\defines.hpp"
#include "dialogues\textures.inc"
#include "dialogues\controls.hpp"
#include "dialogues\dialogs.hpp"
#include "dialogues\statusBar.hpp"
// #include "dialogues\rsc.hpp"
