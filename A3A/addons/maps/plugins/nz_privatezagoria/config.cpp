#include "script_component.hpp"

class CfgPatches {
    class SUBADDON {
        name = QUOTE(PREFIX - SUBADDON);
        addonRootClass = "A3A_maps";
        requiredAddons[] = {"A3A_maps", "NF2_maps", "NZ_PrivateZagoria"};
        requiredVersion = REQUIRED_VERSION;
        skipWhenMissingDependencies = 1;
        author = AUTHOR;
        authors[] = { AUTHORS };
        authorUrl = "";
        VERSION_CONFIG;
        units[] = {};
        weapons[] = {};
    };
};

class A3A {
    class mapInfo {
        #include "Antistasi_nz_privatezagoria.nz_privatezagoria\mapInfo.hpp"
    };
    class NavGrid {
        nz_privatezagoria = QPATHTOFOLDER(Antistasi_nz_privatezagoria.nz_privatezagoria\navGrid.sqf);
    };
};

class CfgMissions {
    class MPMissions {
        class Antistasi_nz_privatezagoria {
            briefingName = CSTRING(MapName_Text);
            
            // QPATHTOFOLDER and its friends don't work here, as this property requires no leading backslash
            // we would need to create a QPATHTOFOLDER2 or some such variant around PATHTOF2_SYS
            directory = "x\A3A\addons\maps\plugins\nz_privatezagoria\Antistasi_nz_privatezagoria.nz_privatezagoria";
        };
    };
};
