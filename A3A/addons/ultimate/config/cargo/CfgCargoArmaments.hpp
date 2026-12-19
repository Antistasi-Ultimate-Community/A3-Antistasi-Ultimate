class cargo_armaments : cargo_base
{
    weight = 1;
    type = "armaments";
    class cargoTypes
    {
        class weapons {
            weight = 0.4;
            cargo[] = {{"B_CargoNet_01_ammo_F", 2}};
        };
        class explosives {
            weight = 0.3;
            cargo[] = {{"Box_NATO_AmmoVeh_F", 2}};
        };
        class ammo_pallets {
            weight = 0.4;
            cargo[] = {{"A3U_Pallet_Ammo", 1}, {"A3U_Small_Pallet_Ammo", 2}};
        };
    };
};
