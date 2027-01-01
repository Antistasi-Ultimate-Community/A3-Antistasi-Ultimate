#include "\x\A3A\addons\maps\BuildObjectsList.hpp"
class nz_privatezagoria {
	population[] = {
		{"city_Chernogorsk", 1393},
		{"city_Elektrozavodsk", 908},
		{"vill_Tulga", 29},
		{"city_Solnychniy", 245},
		{"city_Berezino", 473},
		{"city_StarySobor", 209},
		{"vill_Msta", 109},
		{"vill_Staroye", 245},
		{"vill_Shakhovka", 127},
		{"vill_Dolina", 183},
		{"vill_Orlovets", 163},
		{"vill_Bor", 63},
		{"city_Gorka", 434},
		{"vill_NovySobor", 199},
		{"vill_Kabanino", 104},
		{"vill_Mogilevka", 141},
		{"vill_Nadezhdino", 90},
		{"vill_Guglovo", 75},
		{"vill_Kamyshovo", 167},
		{"vill_Pusta", 117},
		{"city_Zelenogorsk", 478},
		{"city_Vybor", 343},
		{"vill_Dubrovka", 91},
		{"vill_Khelm", 150},
		{"vill_Olsha", 105},
		{"vill_Gvozdno", 112},
		{"city_Krasnostav", 274},
		{"vill_Grishino", 205},
		{"vill_Rogovo", 48},
		{"vill_Pogorevka", 67},
		{"vill_Pustoshka", 296},
		{"vill_Kozlovka", 112},
		{"vill_Polana", 248},
		{"vill_Balota", 191},
		{"vill_Komarovo", 176},
		{"vill_Kamenka", 130},
		{"vill_Myshkino", 94},
		{"vill_Pavlovo", 122},
		{"vill_Lopatino", 193},
		{"vill_Vyshnoye", 39},
		{"vill_Prigorodki", 120},
		{"vill_Drozhino", 107},
		{"vill_Sosnovka", 50},
		{"vill_Nizhnoye", 116},
		{"vill_Pulkovo", 160},
		{"vill_Zvir", 102},
		{"vil_Bogtyrka", 140},
		{"vil_vavilovo", 133},
		{"vil_Zabolotye", 55},
		{"Vil_Sinystok", 107},
		{"Vil_Topolniki", 235},
		{"City_NovayaPetrovka", 553},
		{"Vil_Tisy", 88},
		{"Settlement_Zaprudnoe", 237},
		{"Settlement_Ratnoe", 222},
		{"Settlement_Polesovo", 117},
		{"Settlement_Skalka", 51},
		{"Settlement_Krasnoe", 29},
		{"Settlement_StaryYar", 348},
		{"Settlement_Kamensk", 147},
		{"Settlement_Kalinovka", 133},
		{"Settlement_Arsenovo", 20},
		{"City_Severograd", 477},
		{"Settlement_Svergino", 165},
		{"Settlement_Nagornoe", 177},
		{"city_Novodmitrovsk", 610},
		{"vil_Karmanovka", 162},
		{"vil_Dobroye", 118},
		{"vil_BelayaPolyana", 143},
		{"vil_Turovo", 145},
		{"vil_Berezhki", 27},
		{"city_Svetloyarsk", 508},
		{"city_cernayapolana", 263},
		{"NF2_ChernoWest", 186},
		{"NF2_ChernoNorth", 184}
	};
	disabledTowns[] = {"Settlement_Arsenovo", "Settlement_Krasnoe", "vill_Tulga", "Settlement_Skalka"};
	antennas[] = {
		{11557.411,11315.283,326.229},{301.424,2706.513,163.967}
	};
	antennasBlacklistIndex[] = {};
	banks[] = {};
	garrison[] = {
		{},
		{"airport_2", "outpost_26", "outpost_25", "outpost_40", "outpost_17", "outpost_41", "outpost_5", "outpost_6", "seaport_2", "outpost_7", "resource_4", "resource_15", "factory_2", "factory_3", "outpost_8", "outpost_48", "milbase_4", "resource_16", "outpost_10"},
		{},
		{"control_35", "control_36", "control_37", "control_38", "control_39", "control_46", "control_50", "control", "control_3", "control_53", "control_54", "control_55"}
	};
	fuelStationTypes[] = {
		"Land_FuelStation_Feed_F","Land_fs_feed_F","Land_FuelStation_01_pump_malevil_F","Land_FuelStation_01_pump_F","Land_FuelStation_02_pump_F","Land_FuelStation_03_pump_F","Land_A_FuelStation_Feed","Land_Ind_FuelStation_Feed_EP1","Land_FuelStation_Feed_PMC","Land_Fuelstation","Land_Fuelstation_army","Land_Benzina_schnell"
	};
	milAdministrations[] = {
		{3648.51,13196.9,0},{9282.15,12145.9,0},{11327,14143.8,0},{16698.1,12790.1,0},{18387.5,15241.4,0},{25671,21343.1,0},{21000.4,16983.9,-0.396477}
	};
	climate = "temperate";
	buildObjects[] = {
		BUILDABLES_HISTORIC,
		BUILDABLES_UNIVERSAL,
		BUILDABLES_MODERN_GREEN,
		BUILDABLES_TEMPERATE,
		BUILDABLES_CUP
	};
};
