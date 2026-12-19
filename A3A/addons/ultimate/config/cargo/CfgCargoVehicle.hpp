// Vehicle parts: engines, tracks, aircraft parts and fuel (future: lets players spawn vehicles at the POI)
class cargo_vehicleParts : cargo_base
{
    weight = 1;
    type = "vehicleParts";
    class cargoTypes
    {
        class tank_tracks {
            weight = 0.5;
            cargo[] = {{"Land_TankTracks_01_long_F", 2}};
        };
        class engines {
            weight = 0.4;
            cargo[] = {{"Land_TankEngine_01_F", 1}};
        };
        class parts_pallet {
            weight = 0.4;
            cargo[] = {{"A3U_Pallet_Tank", 1}};
        };
        class aircraft_parts {
            weight = 0.15;
            cargo[] = {{"Land_JetEngineStarter_01_F", 1}};
        };
        class fuel {
            weight = 0.4;
            cargo[] = {{"CargoNet_01_barrels_F", 3}, {"A3U_Small_Pallet_Barrels", 2}};
        };
    };
};
