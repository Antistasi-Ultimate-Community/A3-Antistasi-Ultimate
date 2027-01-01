#include "..\BuildObjectsList.hpp"
class midland {
	population[] = {
		{"Belovsk", 406},
{"Vostravik", 135},
{"Malenkov", 495},
{"Krasnovik", 214},
{"Rudavka", 203},
{"Chernograd", 381},
{"Druskov", 101},
{"Zimov", 71},
{"Novodrin", 443},
{"Karsenbruck", 282},
{"Dravelle", 166},
{"Karsenfeld", 173},
{"Nordavsk", 109},
{"Varnheim", 41},
{"Sorenov", 75},
{"Ostervarn", 18},
{"Stahlhaven", 83},
{"Promorsk", 197},
{"Dravinsk", 48},
{"Oktavorsk", 149},
{"Zorinka", 58},
{"Bratensberg", 179},
{"Rudinka", 1},
{"Lednovsk", 107},
{"Moravelle", 121},
{"Marenhof", 168},
{"Berezovald", 23},
{"Volgabruck", 70},
{"Kirovstein", 28},
{"Haverelle", 27},
{"Alderwick", 156}
		
	};
	disabledTowns[] = {"Haverelle","Promorsk","Rudinka"}; //no towns that need to be disabled
	antennas[] = {
		{10243.08,3841.562,20.46},{2881.837,14994.123,20.24},{7460.295,9499.232,32.85},{12332.617,8860.256,197.203},{13039.15,2555.473,19.25},{15700.958,12432.273,9.26},{2879.85,10952.743,46.2}
		
	};
	antennasBlacklistIndex[] = {};
	banks[] = {
		{8248.5,11287.25,0}
		
	};
	garrison[] = {
		{},{"airport_3","outpost_31","outpost_30","outpost_14","outpost_13","seaport_5","resource_10","milbase_4"},{"control_8","control_9","control_10","control_11","control_12","control_13"},{"control_1","control_2","control_3","control_4","control_5","control_6","control_7"}
	};
	fuelStationTypes[] = {
		"Land_FuelStation_Feed_F","Land_fs_feed_F","Land_FuelStation_01_pump_malevil_F","Land_FuelStation_01_pump_F","Land_FuelStation_02_pump_F","Land_FuelStation_03_pump_F"
	};
	milAdministrations[] = {
		{6408.875,15145.375,0},{285.981,14310.038},{9964,11238.875,0},{2463,14331.625,0},{6862.625,14784,0},{11458,7590,0},{10534.25,948.25,0},{4071.875,10021.375,0}
	};
	climate = "temperate";
	buildObjects[] = {
		BUILDABLES_HISTORIC,
		BUILDABLES_MODERN_GREEN,
		BUILDABLES_TEMPERATE,
		BUILDABLES_UNIVERSAL
		
	};
};
