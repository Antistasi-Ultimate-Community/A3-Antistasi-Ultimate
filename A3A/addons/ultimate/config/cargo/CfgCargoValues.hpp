/*
    Value and explosive flag for every piece of cargo the delivery mission can spawn.
    Keyed by CfgVehicles classname. Lookup walks up the class's parents, so a child class
    with no entry of its own uses its parent's (e.g. a re-skinned pallet).
    Anything with no entry at all is worth cargoValue of cargoValue_base (500).

    cargoValue  = money paid for delivering one piece (roughly 500 per logistics size slot)
    isExplosive = 1: catches fire and blows up when destroyed, pays an extra 1000 on delivery
*/

class cargoValues
{
    class cargoValue_base
    {
        cargoValue = 500;
        isExplosive = 0;
    };

    // A3U pallets (large = size 5, small = size 3)
    class A3U_Pallet : cargoValue_base { cargoValue = 100; }; // Empty pallet
    class A3U_Pallet_Crate : cargoValue_base { cargoValue = 2500; };
    class A3U_Pallet_Boxes : cargoValue_base { cargoValue = 2500; };
    class A3U_Pallet_Pipes : cargoValue_base { cargoValue = 3000; };
    class A3U_Pallet_Planks : cargoValue_base { cargoValue = 2500; };
    class A3U_Pallet_Tank : cargoValue_base { cargoValue = 3500; };
    class A3U_Pallet_Ammo : cargoValue_base { cargoValue = 3000; isExplosive = 1; };

    class A3U_Small_Pallet : cargoValue_base { cargoValue = 50; }; // Empty pallet
    class A3U_Small_Pallet_Crate : cargoValue_base { cargoValue = 1500; };
    class A3U_Small_Pallet_Crates : cargoValue_base { cargoValue = 1500; };
    class A3U_Small_Pallet_Boxes : cargoValue_base { cargoValue = 1500; };
    class A3U_Small_Pallet_Planks : cargoValue_base { cargoValue = 1500; };
    class A3U_Small_Pallet_Barrels : cargoValue_base { cargoValue = 1500; isExplosive = 1; };
    class A3U_Small_Pallet_Ammo : cargoValue_base { cargoValue = 2000; isExplosive = 1; };

    // Vanilla (values moved here from logistics\Cargo\Cargo.hpp)
    class B_CargoNet_01_ammo_F : cargoValue_base { cargoValue = 1000; };
    class Box_NATO_AmmoVeh_F : cargoValue_base { cargoValue = 2000; isExplosive = 1; };
    class CargoNet_01_barrels_F : cargoValue_base { cargoValue = 1000; };
    class C_IDAP_supplyCrate_F : cargoValue_base { cargoValue = 1000; };
    class C_IDAP_CargoNet_01_supplies_F : cargoValue_base { cargoValue = 1000; };
    class Land_PaperBox_01_open_boxes_F : cargoValue_base { cargoValue = 1000; };
    class Land_PaperBox_01_open_water_F : cargoValue_base { cargoValue = 1000; };
    class Land_PaperBox_01_small_stacked_F : cargoValue_base { cargoValue = 1000; };
    class Land_WaterBottle_01_stack_F : cargoValue_base { cargoValue = 1000; };
    class Land_FoodSacks_01_cargo_white_idap_F : cargoValue_base { cargoValue = 1000; };
    class Land_FoodSacks_01_large_brown_F : cargoValue_base { cargoValue = 500; };
    class Land_Sacks_goods_F : cargoValue_base { cargoValue = 1000; };
    class Land_WoodenPlanks_01_pine_F : cargoValue_base { cargoValue = 3000; };
    class Land_IronPipes_F : cargoValue_base { cargoValue = 4000; };
    class Land_Pipes_large_F : cargoValue_base { cargoValue = 4000; };
    class Land_TankTracks_01_long_F : cargoValue_base { cargoValue = 1000; };
    class Land_TankEngine_01_F : cargoValue_base { cargoValue = 2000; };
    class Land_JetEngineStarter_01_F : cargoValue_base { cargoValue = 5000; isExplosive = 1; }; // Quite literally dies to a fly
    class Land_Bricks_V1_F : cargoValue_base { cargoValue = 1000; };
    class Land_Bricks_V4_F : cargoValue_base { cargoValue = 1000; };
    class Land_CzechHedgehog_01_old_F : cargoValue_base { cargoValue = 1000; };
    class Land_WoodenCrate_01_F : cargoValue_base { cargoValue = 500; };
    class Land_WoodenCrate_01_stack_x3_F : cargoValue_base { cargoValue = 1000; };
    class Land_WoodenCrate_01_stack_x5_F : cargoValue_base { cargoValue = 1000; };
    class Land_WoodenBox_F : cargoValue_base { cargoValue = 500; };
};
