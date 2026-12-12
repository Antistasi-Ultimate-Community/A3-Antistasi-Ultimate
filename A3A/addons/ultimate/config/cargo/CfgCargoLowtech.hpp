class cargo_supplies_lowTech : cargo_lowTech_base
{
    weight = 1;
    type = "supplies";
    class cargoTypes
    {
        class general {
            weight = 0.3;
            cargo[] = {{"Land_WoodenCrate_01_F", 4}, {"A3U_Small_Pallet_Crate", 2}};
        };
        class brick {
            weight = 0.3;
            cargo[] = {{"Land_Bricks_V1_F", 3}, {"Land_Bricks_V4_F", 3}};
        };
        class wood {
            weight = 0.2;
            cargo[] = {{"A3U_Small_Pallet_Planks", 2}};
        };
        class hedgehog {
            weight = 0.2;
            cargo[] = {{"Land_CzechHedgehog_01_old_F", 3}};
        };
        class iron {
            weight = 0.1;
            cargo[] = {{"Land_IronPipes_F", 1}};
        };
    };
};

class cargo_armaments_lowTech : cargo_lowTech_base
{
    weight = 1;
    type = "armaments";
    class cargoTypes
    {
        class ammo {
            weight = 0.6;
            cargo[] = {{"A3U_Small_Pallet_Ammo", 2}};
        };
        class crates {
            weight = 0.4;
            cargo[] = {{"Land_WoodenBox_F", 4}};
        };
    };
};

class cargo_food_lowTech : cargo_lowTech_base
{
    weight = 1;
    type = "food";
    class cargoTypes
    {
        class food {
            weight = 0.6;
            cargo[] = {{"Land_FoodSacks_01_large_brown_F", 3}, {"Land_Sacks_goods_F", 3}};
        };
        class medicine {
            weight = 0.4;
            cargo[] = {{"Land_WoodenCrate_01_stack_x3_F", 3}, {"Land_WoodenCrate_01_stack_x5_F", 3}};
        };
    };
};

class cargo_vehicleParts_lowTech : cargo_lowTech_base
{
    weight = 1;
    type = "vehicleParts";
    class cargoTypes
    {
        class fuel {
            weight = 0.6;
            cargo[] = {{"A3U_Small_Pallet_Barrels", 2}};
        };
        class tracks {
            weight = 0.4;
            cargo[] = {{"Land_TankTracks_01_long_F", 2}};
        };
    };
};
