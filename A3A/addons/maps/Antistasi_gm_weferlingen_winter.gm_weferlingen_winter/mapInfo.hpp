#include "..\BuildObjectsList.hpp"
class gm_weferlingen_winter {
	population[] = {
		{"gm_name_grasleben",350},{"gm_name_weferlingen",500},{"gm_name_doehren",122},{"gm_name_seggerde",80},{"gm_name_belsdorf",80},{"gm_name_behnsdorf",100},
		{"gm_name_eschenrode",100},{"gm_name_eschenrode",90},{"gm_name_walbeck",110},
		{"gm_name_beendorf",80},{"gm_name_mariental",60},{"gm_name_querenhorst",70},{"gm_name_bahrdorf",110},{"DefaultKeyPoint53",80},{"DefaultKeyPoint1",90},
		{"DefaultKeyPoint2",100},{"DefaultKeyPoint3",80},
		{"DefaultKeyPoint4",90},{"DefaultKeyPoint5",100},
		{"DefaultKeyPoint6",100},{"DefaultKeyPoint7",60},{"DefaultKeyPoint8",90},{"DefaultKeyPoint9",60},{"DefaultKeyPoint10",80},{"DefaultKeyPoint11",80},{"DefaultKeyPoint12",100},
		{"DefaultKeyPoint13",90},{"DefaultKeyPoint14",100},{"DefaultKeyPoint15",120},{"DefaultKeyPoint17",80},{"DefaultKeyPoint18",90},{"DefaultKeyPoint19",100},
		{"DefaultKeyPoint20",100},{"DefaultKeyPoint21",80},{"DefaultKeyPoint22",80},
		{"DefaultKeyPoint23",150},{"DefaultKeyPoint24",80},{"DefaultKeyPoint25",87},{"DefaultKeyPoint26",80},
		{"DefaultKeyPoint27",100},{"DefaultKeyPoint28",110},{"DefaultKeyPoint29",500},{"DefaultKeyPoint30",80},{"DefaultKeyPoint44",80},
		{"DefaultKeyPoint158",100},{"DefaultKeyPoint159",110},{"DefaultKeyPoint160",500},{"DefaultKeyPoint161",80},{"DefaultKeyPoint162",80},
		{"DefaultKeyPoint157",70}
	};
	disabledTowns[] = {"Tikanen","toipela","hirvela","kallio","Kuusela","nopala"};
	antennas[] = {
		{8337.11,233.722,0},{7798.23,19132.5,0},{8059.37,15662.7,0},{13432.6,4127.66,0},{10545.1,11093.3,0},{11652.1,17667,0},{15161.3,2313.79,0},{1262.66,13047,0.535751},{20095.4,6230.95,0}
	};
	antennasBlacklistIndex[] = {};
	banks[] = {
		{18483.4,367.726,0},{17150.2,17916.9,0},{3579.12,15120.9,0},{13593.9,16156.6,0},{13918.9,4854.84,0},{8164.3,4322.03,0}
	};
	garrison[] = {
		{},
		{"factory_7", "outpost_13", "resource_4", "resource_5", "outpost_8", "outpost_17", "outpost_16", "factory_6", "resource_3", "resource_6", "milbase_2", "factory_5", "factory_9", "milbase_3", "factory_8", "airport_3", "outpost_3", "outpost_6", "control_83", "control_76", "control_84", "control_82", "control_93", "control_89", "control_88", "control_85", "control_96", "control_5", "control_86", "control_87", "control_80", "control_81", "control_29", "control_79", "control_49", "control_50", "control_4", "control_70", "control_91", "control_90", "control_95", "control_98", "control_66", "control_65", "control_64", "control_22", "control_67", "control_92", "control_20", "control_75", "control_74", "control_73", "control_78", "control_77", "control_69", "control_19", "control_52", "control_51", "control_63"},
		{},
		{"control_83", "control_76", "control_84", "control_82", "control_93", "control_89", "control_88", "control_85", "control_96", "control_5", "control_86", "control_87", "control_80", "control_81", "control_29", "control_79", "control_49", "control_50", "control_4", "control_70", "control_91", "control_90", "control_95", "control_98", "control_66", "control_65", "control_64", "control_22", "control_67", "control_92", "control_20", "control_75", "control_74", "control_73", "control_78", "control_77", "control_69", "control_19", "control_52", "control_51", "control_63"}
	};
	fuelStationTypes[] = {
		"Land_FuelStation_Feed_F","Land_fs_feed_F","Land_FuelStation_01_pump_malevil_F","Land_FuelStation_01_pump_F",
		"Land_FuelStation_02_pump_F","Land_FuelStation_03_pump_F","Land_A_FuelStation_Feed","Land_Ind_FuelStation_Feed_EP1",
		"Land_FuelStation_Feed_PMC","Land_Fuelstation","Land_Fuelstation_army","Land_Benzina_schnell",
		"land_gm_euro_fuelpump_01_e", "land_gm_euro_fuelpump_02_e", "land_gm_euro_fuelpump_02_w", "land_gm_euro_fuelpump_01_w"
	}; 
	milAdministrations[] = {
		{10406.1,7737.36,0}, // Grasleben
		{12996.4,8564.98,0}, // Weferlingen
		{5799.19,14052.7,0}, // Papenrode
		{5597.17,3529.38,0}, // Barmke
		{17041.6,5117.57,0}, // Eschenrode
		{5320.19,18793.9,0}, // Velpke
		{3957,16312.9,0},    // Klein Twülpstedt
		{3844.47,15294.2,0}, // Groß Twülpstedt
		{9265.54,16250.7,0}, // Bahrdorf
		{13084.2,13423.2,0}, // Saalsdorf
		{13764,16182,0},     // Lockstedt
		{17127.3,17933.3,0}, // Rätzlingen
		{17542.5,12001.3,0}  // Klinze
	};
	climate = "arctic";
	buildObjects[] = {
		BUILDABLES_HISTORIC,
		BUILDABLES_UNIVERSAL,
		BUILDABLES_ARCTIC,
		BUILDABLES_GM
	};
};
