class CfgFunctions {
    class JN {
        class Common {
            SPATHTO_FNC(Common,common_addActionSelect);
            SPATHTO_FNC(Common,common_addActionCancel);
            SPATHTO_FNC(Common,common_getActionCanceled);
            SPATHTO_FNC(Common,common_updateActionCancel);
            SPATHTO_FNC(Common,common_removeActionCancel);
        };

        class Common_Array {
            SPATHTO_FNC(Common\array,common_array_add);
            SPATHTO_FNC(Common\array,common_array_remove);
        };

        class Common_Vehicle {
            SPATHTO_FNC(Common\vehicle,common_vehicle_getSeatNames);
            SPATHTO_FNC(Common\vehicle,common_vehicle_getVehicleType);
        };

        class JNA {
            SPATHTO_FNC(JNA,arsenal);
            SPATHTO_FNC(JNA,arsenal_addItem);
            SPATHTO_FNC(JNA,arsenal_addToArray);
            SPATHTO_FNC(JNA,arsenal_cargoToArray);
            SPATHTO_FNC(JNA,arsenal_cargoToArsenal);
            SPATHTO_FNC(JNA,arsenal_handleAction);
            SPATHTO_FNC(JNA,arsenal_init);
            SPATHTO_FNC(JNA,arsenal_inList);
            SPATHTO_FNC(JNA,arsenal_itemCount);
            SPATHTO_FNC(JNA,arsenal_itemType);
            SPATHTO_FNC(JNA,arsenal_loadInventory);
            SPATHTO_FNC(JNA,arsenal_removeFromArray);
            SPATHTO_FNC(JNA,arsenal_removeItem);
            SPATHTO_FNC(JNA,arsenal_requestOpen);
            SPATHTO_FNC(JNA,arsenal_requestClose);
            SPATHTO_FNC(JNA,vehicleArsenal);
        };
    };
};
