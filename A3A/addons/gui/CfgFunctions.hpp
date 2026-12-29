// note use of preInit & postInit will run for EVERY mission, use sparingly or with non a3a mission aborts in place, example check if the class (missionConfigFile >> "A3A") exists
class CfgFunctions {
    class A3A {
        class GUI {
            SPATHTO_FNC(GUI,arsenalLimitsDialog);
            SPATHTO_FNC(GUI,buyVehicleDialog);
            SPATHTO_FNC(GUI,buyVehicleTabs);
            SPATHTO_FNC(GUI,blackMarketDialog);
            SPATHTO_FNC(GUI,blackMarketTabs);
            SPATHTO_FNC(GUI,getVehicleCrewCount);
            SPATHTO_FNC(GUI,setUpPlacerHints);
            SPATHTO_FNC(GUI,teamLeaderRTSPlacerDialog);
        };
        class SetupGUI {
            SPATHTO_FNC(SetupGUI,onExtendersWarningDialogLoad);
            SPATHTO_FNC(SetupGUI,onExtendersWarningDialogUnload);
            SPATHTO_FNC(SetupGUI,setupCheckExtenders);
            SPATHTO_FNC(SetupGUI,setupDialog);
            SPATHTO_FNC(SetupGUI,setupFactionsTab);
            SPATHTO_FNC(SetupGUI,setupLoadgameTab);
            SPATHTO_FNC(SetupGUI,setupParamsTab);
            SPATHTO_FNC(SetupGUI,setupConfirmDialog);
            SPATHTO_FNC(SetupGUI,setupEditZonesDialog);
            SPATHTO_FNC(SetupGUI,setupHQPosDialog);
            SPATHTO_FNC(SetupGUI,setupImportExportDialog);
        };
    };
    class ADDON {
        class controlsHelpers {
            SPATHTO_FNC(controlsHelpers,directChildCtrls);
            SPATHTO_FNC(controlsHelpers,emplaceControl);
            SPATHTO_FNC(controlsHelpers,sortCGList);
        };

        class ObjectHelpers {
            SPATHTO_FNC(ObjectHelpers,sizeOf);
        };
    };
};
