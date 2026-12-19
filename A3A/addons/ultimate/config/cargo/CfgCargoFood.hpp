class cargo_food : cargo_base
{
    weight = 1;
    type = "food";
    class cargoTypes
    {
        class food {
            weight = 0.4;
            cargo[] = {{"Land_FoodSacks_01_cargo_white_idap_F", 3}};
        };
        class water {
            weight = 0.3;
            cargo[] = {{"Land_WaterBottle_01_stack_F", 3}};
        };
        class medicine {
            weight = 0.3;
            cargo[] = {{"C_IDAP_supplyCrate_F", 3}, {"C_IDAP_CargoNet_01_supplies_F", 3}};
        };
    };
};
