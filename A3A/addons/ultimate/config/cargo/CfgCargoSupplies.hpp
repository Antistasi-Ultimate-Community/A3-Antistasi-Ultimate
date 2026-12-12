class cargo_supplies : cargo_base
{
    weight = 1;
    type = "supplies";
    class cargoTypes
    {
        class wood {
            weight = 0.4;
            cargo[] = {{"Land_WoodenPlanks_01_pine_F", 1}, {"A3U_Pallet_Planks", 1}, {"A3U_Small_Pallet_Planks", 2}};
        };
        class iron {
            weight = 0.3;
            cargo[] = {{"Land_Pipes_large_F", 1}, {"A3U_Pallet_Pipes", 1}};
        };
        class general {
            weight = 0.3;
            cargo[] = {{"Land_PaperBox_01_small_stacked_F", 3}, {"A3U_Pallet_Boxes", 1}, {"A3U_Pallet_Crate", 1}, {"A3U_Small_Pallet_Boxes", 2}, {"A3U_Small_Pallet_Crate", 2}, {"A3U_Small_Pallet_Crates", 2}};
        };
    };
};
