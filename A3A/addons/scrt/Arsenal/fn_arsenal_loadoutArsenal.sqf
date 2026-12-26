/*
    By Socrates, based on Jeroen Notenbomer arsenal code, modified by jwoodruff40 to add loaded mag editing

	overwrites default arsenal script, original arsenal needs to be running first in order to initilize the display.

    fuctions:
    ["Preload"] call SCRT_fnc_arsenal_loadoutArsenal;
    	preloads the arsenal like the default arsenal but it doesnt have "BIS_fnc_endLoadingScreen" so you dont have errors
    ["customInit", "arsenalDisplay"] call SCRT_fnc_arsenal_loadoutArsenal;
    	overwrites all functions in the arsenal with JNA ones.
*/
#include "..\defines.inc"
FIX_LINE_NUMBERS()

#include "\a3\ui_f\hpp\definedikcodes.inc"
#include "\a3\ui_f\hpp\defineresincldesign.inc"

#define FADE_DELAY	0.15

#define MODLIST ["","curator","kart","heli","mark","expansion","expansionpremium"]

#define GETDLC\
	{\
		private _dlc = "";\
		private _addons = configSourceAddonList _this;\
		if (_addons isNotEqualTo []) then {\
			private _mods = configSourceModList (configFile >> "CfgPatches" >> _addons select 0);\
			if (_mods isNotEqualTo []) then {\
				_dlc = _mods select 0;\
			};\
		};\
		_dlc\
	};

#define ADDMODICON\
	{\
		private _dlcName = _this call GETDLC;\
		if (_dlcName != "") then {\
			_ctrlList lbSetPictureRight [_lbAdd,(modParams [_dlcName,["logo"]]) param [0,""]];\
			private _modID = MODLIST find _dlcName;\
			if (_modID < 0) then {_modID = MODLIST pushBack _dlcName;};\
			_ctrlList lbSetValue [_lbAdd,_modID];\
		};\
	};

#define IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG 201
#define IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG2 202

#define IDCS_LEFT\
	IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON,\
	IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON,\
	IDC_RSCDISPLAYARSENAL_TAB_HANDGUN,\
	IDC_RSCDISPLAYARSENAL_TAB_UNIFORM,\
	IDC_RSCDISPLAYARSENAL_TAB_VEST,\
	IDC_RSCDISPLAYARSENAL_TAB_BACKPACK,\
	IDC_RSCDISPLAYARSENAL_TAB_HEADGEAR,\
	IDC_RSCDISPLAYARSENAL_TAB_GOGGLES,\
	IDC_RSCDISPLAYARSENAL_TAB_NVGS,\
	IDC_RSCDISPLAYARSENAL_TAB_BINOCULARS,\
	IDC_RSCDISPLAYARSENAL_TAB_MAP,\
	IDC_RSCDISPLAYARSENAL_TAB_GPS,\
	IDC_RSCDISPLAYARSENAL_TAB_RADIO,\
	IDC_RSCDISPLAYARSENAL_TAB_COMPASS,\
	IDC_RSCDISPLAYARSENAL_TAB_WATCH

#define IDCS_RIGHT\
	IDC_RSCDISPLAYARSENAL_TAB_ITEMOPTIC,\
	IDC_RSCDISPLAYARSENAL_TAB_ITEMACC,\
	IDC_RSCDISPLAYARSENAL_TAB_ITEMMUZZLE,\
	IDC_RSCDISPLAYARSENAL_TAB_ITEMBIPOD,\
	IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG,\
	IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG2,\
	IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG,\
	IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL,\
	IDC_RSCDISPLAYARSENAL_TAB_CARGOTHROW,\
	IDC_RSCDISPLAYARSENAL_TAB_CARGOPUT,\
	IDC_RSCDISPLAYARSENAL_TAB_CARGOMISC\

#define IDCS	[IDCS_LEFT,IDCS_RIGHT]

#define IDCS_ASSIGNED_ITEMS [\
	IDC_RSCDISPLAYARSENAL_TAB_MAP,\
	IDC_RSCDISPLAYARSENAL_TAB_GPS,\
	IDC_RSCDISPLAYARSENAL_TAB_RADIO,\
	IDC_RSCDISPLAYARSENAL_TAB_COMPASS,\
	IDC_RSCDISPLAYARSENAL_TAB_WATCH,\
	IDC_RSCDISPLAYARSENAL_TAB_NVGS\
]

#define IDCS_WEAPON_ACCESSORIES [\
	IDC_RSCDISPLAYARSENAL_TAB_ITEMMUZZLE,\
	IDC_RSCDISPLAYARSENAL_TAB_ITEMACC,\
	IDC_RSCDISPLAYARSENAL_TAB_ITEMOPTIC,\
	IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG,\
	IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG2,\
	IDC_RSCDISPLAYARSENAL_TAB_ITEMBIPOD\
]

#define IDCS_CARGO [\
	IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG,\
	IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL,\
	IDC_RSCDISPLAYARSENAL_TAB_CARGOTHROW,\
	IDC_RSCDISPLAYARSENAL_TAB_CARGOPUT,\
	IDC_RSCDISPLAYARSENAL_TAB_CARGOMISC\
]

#define IDCS_LOADOUT [\
	IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON,\
	IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON,\
	IDC_RSCDISPLAYARSENAL_TAB_HANDGUN,\
	IDC_RSCDISPLAYARSENAL_TAB_UNIFORM,\
	IDC_RSCDISPLAYARSENAL_TAB_VEST,\
	IDC_RSCDISPLAYARSENAL_TAB_BACKPACK,\
	IDC_RSCDISPLAYARSENAL_TAB_HEADGEAR,\
	IDC_RSCDISPLAYARSENAL_TAB_GOGGLES,\
	IDC_RSCDISPLAYARSENAL_TAB_BINOCULARS\
]

#define INITTYPES\
		private _types = [];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_UNIFORM,["Uniform"]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_VEST,["Vest"]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_BACKPACK,["Backpack"]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_HEADGEAR,["Headgear"]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_GOGGLES,["Glasses"]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_NVGS,["NVGoggles"]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_BINOCULARS,["Binocular","LaserDesignator"]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON,["AssaultRifle","MachineGun","SniperRifle","Shotgun","Rifle","SubmachineGun"]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON,["Launcher","MissileLauncher","RocketLauncher"]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_HANDGUN,["Handgun"]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_MAP,["Map"]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_GPS,["GPS","UAVTerminal"]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_RADIO,["Radio"]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_COMPASS,["Compass"]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_WATCH,["Watch"]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_FACE,[]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_VOICE,[]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_INSIGNIA,[]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_ITEMOPTIC,["AccessorySights"]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_ITEMACC,["AccessoryPointer"]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_ITEMMUZZLE,["AccessoryMuzzle"]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_ITEMBIPOD,["AccessoryBipod"]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG,[]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL,[]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_CARGOTHROW,[/*"Grenade","SmokeShell"*/]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_CARGOPUT,[/*"Mine","MineBounding","MineDirectional"*/]];\
		_types set [IDC_RSCDISPLAYARSENAL_TAB_CARGOMISC,["FirstAidKit","Medikit","MineDetector","ToolKit"]];

#define STATS_WEAPONS\
	["reloadtime","dispersion","maxzeroing","hit","mass","initSpeed"],\
	[true,true,false,true,false,false]

#define STATS_EQUIPMENT\
	["passthrough","armor","maximumLoad","mass"],\
	[false,false,false,false]

#undef ERROR
#define ERROR if !(_item in _disabledItems) then {_disabledItems set [count _disabledItems,_item];};

#define SORT_DEFAULT 0
#define SORT_AMOUNT 1
#define SORT_ALPHABETICAL 2
#define SORT_COLOR 3
#define SORT_MOD 4

#define FORBIDDEN_ITEM_COLOR [0.6901, 0, 0.1254, 0.8]
#define LIMITED_ITEM_COLOR [1, 1, 0, 0.8]
#define INITIAL_EQUIPMENT_COLOR [0.784,0.784,0.784,0.8]
#define INCOMPATIBLE_ITEM_COLOR [1,1,1,0.25]
#define DEFAULT_COLOR [1,1,1,1]

#define A3A_IDC_SEARCH_LEFT_EDIT 97001
#define A3A_IDC_SEARCH_LEFT_BUTTON 97002
#define A3A_IDC_SEARCH_RIGHT_EDIT 97003
#define A3A_IDC_SEARCH_RIGHT_BUTTON 97004
#define A3A_SEARCH_ICON_START "\A3\ui_f\data\GUI\RscCommon\RscButtonSearch\search_start_ca.paa"
#define A3A_SEARCH_ICON_END "\A3\ui_f\data\GUI\RscCommon\RscButtonSearch\search_end_ca.paa"

disableSerialization;

private _arrayContains = {
	private _item = toLower(param [1]);
	(param[0]) findIf { toLower(_x) == _item } != -1
};

// Calculate the minimum number of an item needed before non-members can take it
private _minItemsMember = {
	params ["_index", "_item"];					// Arsenal tab index, item classname
	if (_index in [IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG, IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG2]) then { _index = IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG };
	private _min = jna_minItemMember select _index;
	if (_index in [IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG, IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL]) then {
		_min = _min * getNumber (configFile >> "CfgMagazines" >> _item >> "count");
	};
	_min;
};

// loop all magazines and find usable
private _getUsableMagazines = {
	params ["_usableMagazines"];
	private _magazines = [];
	{
		private _itemAvailable = _x select 0;
		private _amountAvailable = _x select 1;

		if([_usableMagazines, _itemAvailable] call _arrayContains) then {
			_magazines pushBack [_itemAvailable, _amountAvailable];
		};
	} forEach (jna_dataList select IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL);
	//return
	_magazines;
};

params [["_mode", "Open", [displayNull, ""]], ["_params", [], [[],""]]];

switch _mode do {

	/////////////////////////////////////////////////////////////////////////////////////////// Externaly called
	case "Preload": {
		private ["_data"];

		INITTYPES

		_data = [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]];

		private _configArray = (
			("isClass _x" configClasses (configFile >> "cfgweapons")) +
			("isClass _x" configClasses (configFile >> "cfgvehicles")) +
			("isClass _x" configClasses (configFile >> "cfgglasses"))
		);

		{
			private _class = _x;
			private _className = configName _x;
			private _scope = if (isNumber (_class >> "scopeArsenal")) then {getNumber (_class >> "scopeArsenal")} else {getNumber (_class >> "scope")};
			private _isBase = if (isArray (_x >> "muzzles")) then {(_className call bis_fnc_baseWeapon == _className)} else {true}; //-- Check if base weapon (true for all entity types)
			if (_scope == 2 && {getText (_class >> "model") != ""} && _isBase) then {
				private ["_weaponType","_weaponTypeCategory"];
				_weaponType = (_className call bis_fnc_itemType);
				_weaponTypeCategory = _weaponType select 0;
				if (_weaponTypeCategory != "VehicleWeapon") then {
					private ["_weaponTypeSpecific","_weaponTypeID"];
					_weaponTypeSpecific = _weaponType select 1;
					_weaponTypeID = -1;
					{
						if (_weaponTypeSpecific in _x) exitWith {_weaponTypeID = _foreachindex;};
					} forEach _types;
					if (_weaponTypeID >= 0) then {
						private ["_items"];
						_items = _data select _weaponTypeID;
						_items pushBack (configName _class);
					};
				};
			};
		} forEach _configArray;

		if false then{
			//--- Faces
			{
				private ["_index"];
				_index = _foreachindex;
				{
					if (getNumber (_x >> "disabled") == 0 && getText (_x >> "head") != "" && configName _x != "Default") then {
						private ["_items"];
						_items = _data select IDC_RSCDISPLAYARSENAL_TAB_FACE;
						_items pushBack [_x,_index];
					};
				} forEach ("isClass _x" configClasses _x);
			} forEach ("isClass _x" configClasses (configFile >> "cfgfaces"));

			//--- Voices
			{
				private _scope = if (isNumber (_x >> "scopeArsenal")) then {getNumber (_x >> "scopeArsenal")} else {getNumber (_x >> "scope")};
				if (_scope == 2 && getText (_x >> "protocol") != "RadioProtocolBase") then {
					private ["_items"];
					_items = _data select IDC_RSCDISPLAYARSENAL_TAB_VOICE;
					_items pushBack (configName _x);
				};
			} forEach ("isClass _x" configClasses (configFile >> "cfgvoice"));

			//--- Insignia
			{
				private ["_items"];
				private _scope = if (isNumber (_x >> "scope")) then {getNumber (_x >> "scope")} else {2};
				if (_scope == 2) then {
					_items = _data select IDC_RSCDISPLAYARSENAL_TAB_INSIGNIA;
					_items pushBack (configName _x);
				};
			} forEach ("isClass _x" configClasses (configFile >> "cfgunitinsignia"));
		};

		//--- Magazines - Put and Throw
		private _magazinesThrowPut = [];
		{
			private _weapon = _x select 0;
			private _tab = _x select 1;
			private _magazines = [];
			{
				{
					private _mag = _x;
					if ({_x == _mag} count _magazines == 0) then {
						private ["_cfgMag"];
						_magazines pushBack _mag;
						_cfgMag = configFile >> "cfgmagazines" >> _mag;
						if (getNumber (_cfgMag >> "scope") == 2 || getNumber (_cfgMag >> "scopeArsenal") == 2) then {
							private ["_items"];
							_items = _data select _tab;
							_items pushBack configName _cfgMag;
							_magazinesThrowPut pushBack toLower _mag;
						};
					};
				} forEach getArray (_x >> "magazines");
			} forEach ("isClass _x" configClasses (configFile >> "cfgweapons" >> _weapon));
		} forEach [
			["throw",IDC_RSCDISPLAYARSENAL_TAB_CARGOTHROW],
			["put",IDC_RSCDISPLAYARSENAL_TAB_CARGOPUT]
		];

		//--- Magazines
		{
			if (getNumber (_x >> "type") > 0 && {(getNumber (_x >> "scope") == 2 || getNumber (_x >> "scopeArsenal") == 2) && {!(toLower configName _x in _magazinesThrowPut)}}) then {
				private _items = _data select IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL;
				_items pushBack configName _x;
			};
		} forEach ("isClass _x" configClasses (configFile >> "cfgmagazines"));

		missionNamespace setVariable ["bis_fnc_arsenal_data",_data];
	};

	case "ShowUpdateMessage": {
		private _display = uiNamespace getVariable "arsenalDisplay";
		private _ackUpdate = [
			format [localize "STR_A3U_arsenal_update_message", localize "STR_A3U_arsenal_update_ack"],
			localize "STR_A3U_arsenal_update_header",
			localize "STR_A3U_arsenal_update_ack",
			localize "STR_A3U_arsenal_update_ok",
			_display,
			false,
			false
		] call BIS_fnc_guiMessage;
		if (!_ackUpdate) exitWith {};
		profileNamespace setVariable ["A3U_11_8_5_arsenal_update_ack", true];
		saveProfileNamespace;
	};

	/////////////////////////////////////////////////////////////////////////////////////////// Externaly called
	case "Open": {
		Info("JNA open arsenal");
		jna_dataList = _params select 0;
		["SaveTFAR"] call SCRT_fnc_arsenal_loadoutArsenal;
		private _object = missionNamespace getVariable ["jna_object",objNull];
		["Open",[nil,_object,player,false]] call bis_fnc_arsenal;
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "CustomControls":{
		// Add controls for active weapon magazine(s) button(s)
		_params params ["_display"];

		// Base tabs
		private _ctrlItemOptic = _display displayCtrl (IDC_RSCDISPLAYARSENAL_TAB + IDC_RSCDISPLAYARSENAL_TAB_ITEMOPTIC);
		private _ctrlItemOpticPos = ctrlPosition _ctrlItemOptic;
		private _ctrlItemAcc = _display displayCtrl (IDC_RSCDISPLAYARSENAL_TAB + IDC_RSCDISPLAYARSENAL_TAB_ITEMACC);
		private _ctrlItemAccPos = ctrlPosition _ctrlItemAcc;
		private _ctrlItemMuzzle = _display displayCtrl (IDC_RSCDISPLAYARSENAL_TAB + IDC_RSCDISPLAYARSENAL_TAB_ITEMMUZZLE);
		private _ctrlItemBipod = _display displayCtrl (IDC_RSCDISPLAYARSENAL_TAB + IDC_RSCDISPLAYARSENAL_TAB_ITEMBIPOD);
		private _posDiff = (_ctrlItemAccPos vectorAdd (_ctrlItemOpticPos vectorMultiply -1)) vectorMultiply 2;

		// Custom tabs
		private _ctrlTabLoadedMag = _display ctrlCreate ["RscButtonArsenal", IDC_RSCDISPLAYARSENAL_TAB + IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG];
		_ctrlTabLoadedMag ctrlSetText "a3\ui_f\data\gui\rsc\rscdisplayarsenal\cargoMag_ca.paa";
		_ctrlTabLoadedMag ctrlSetTooltip "Loaded Magazine (Primary Muzzle)";
		_ctrlTabLoadedMag ctrlSetPosition _ctrlItemOpticPos;
		private _ctrlTabLoadedMag2 = _display ctrlCreate ["RscButtonArsenal", IDC_RSCDISPLAYARSENAL_TAB + IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG2];
		_ctrlTabLoadedMag2 ctrlSetText "a3\ui_f\data\gui\rsc\rscdisplayarsenal\cargoMisc_ca.paa";
		_ctrlTabLoadedMag2 ctrlSetTooltip "Loaded Magazine (Secondary Muzzle)";
		_ctrlTabLoadedMag2 ctrlSetPosition _ctrlItemAccPos;
		{
			_x ctrlEnable false;
			_x ctrlSetFade 1;
			_x ctrlCommit 0;
		} forEach [_ctrlTabLoadedMag, _ctrlTabLoadedMag2];

		// Move base tabs below the new magazine tabs
		{
			_x ctrlSetPosition ((ctrlPosition _x) vectorAdd _posDiff);
		} forEach [_ctrlItemOptic, _ctrlItemAcc, _ctrlItemMuzzle, _ctrlItemBipod];

		// Custom lists
		private _ctrlListItemOptic = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_ITEMOPTIC);
		private _ctrlListItemOpticPos = ctrlPosition _ctrlListItemOptic;
		private _ctrlListLoadedMag = _display ctrlCreate ["RscListBox", IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG];
		private _ctrlListLoadedMag2 = _display ctrlCreate ["RscListBox", IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG2];
		{
			_x ctrlSetPosition _ctrlListItemOpticPos;
			_x ctrlEnable false;
			_x ctrlSetFade 1;
			_x ctrlCommit 0;
		} forEach [_ctrlListLoadedMag, _ctrlListLoadedMag2];

		// Custom sorts
		private _ctrlSortItemOptic = _display displayCtrl (IDC_RSCDISPLAYARSENAL_SORT + IDC_RSCDISPLAYARSENAL_TAB_ITEMOPTIC);
		private _ctrlSortItemOpticPos = ctrlPosition _ctrlSortItemOptic;
		private _ctrlSortLoadedMag = _display ctrlCreate ["RscCombo", IDC_RSCDISPLAYARSENAL_SORT + IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG];
		private _ctrlSortLoadedMag2 = _display ctrlCreate ["RscCombo", IDC_RSCDISPLAYARSENAL_SORT + IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG2];
		{
			_x ctrlSetPosition _ctrlSortItemOpticPos;
			_x ctrlEnable false;
			_x ctrlSetFade 1;
			_x ctrlCommit 0;
		} forEach [_ctrlSortLoadedMag, _ctrlSortLoadedMag2];

		///////////////////////////////
		//    Search Bar Controls    //
		///////////////////////////////

		// add search bars above left and right side item lists / sorts
		// add event handlers for search text changed to actually do the searching
		{
			_x params ["_editIdc", "_buttonIdc", "_sortTabIdc"];
			private _sortPos = ctrlPosition (_display displayCtrl (IDC_RSCDISPLAYARSENAL_SORT + _sortTabIdc));
			_sortPos params ["_sortX", "_sortY", "_sortW", "_sortH"];

			// move item lists and sort selections further down to make space for the search bars
			{
				private _ctrlSort = _display displayCtrl (IDC_RSCDISPLAYARSENAL_SORT + _x);
				if (!isNull _ctrlSort) then { _ctrlSort ctrlSetPosition ((ctrlPosition _ctrlSort) vectorAdd [0, _sortH, 0, 0]) };
				private _ctrlList = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _x);
				if (!isNull _ctrlList) then { _ctrlList ctrlSetPosition ((ctrlPosition _ctrlList) vectorAdd [0, _sortH, 0, -_sortH]) };
			} forEach IDCS;

			private _ctrlSearchEdit = _display ctrlCreate ["RscEdit", _editIdc];
			_ctrlSearchEdit ctrlSetPosition [_sortX, _sortY, _sortW - _sortH, _sortH];
			_ctrlSearchEdit ctrlSetBackgroundColor [0, 0, 0, 0.8];
			_ctrlSearchEdit ctrlAddEventHandler ["EditChanged", {
				["SearchApply", _this] call SCRT_fnc_arsenal_loadoutArsenal;
			}];

			private _ctrlSearchButton = _display ctrlCreate ["RscButtonArsenal", _buttonIdc];
			_ctrlSearchButton ctrlSetPosition [_sortX + _sortW - _sortH, _sortY, _sortH, _sortH];
			_ctrlSearchButton ctrlSetText A3A_SEARCH_ICON_START;
			_ctrlSearchButton ctrlAddEventHandler ["ButtonClick", {
				params ["_control"];
				["SearchReset", [_control]] call SCRT_fnc_arsenal_loadoutArsenal;
				["SearchApply", [(ctrlParent _control) displayCtrl (ctrlIDC _control - 1)]] call SCRT_fnc_arsenal_loadoutArsenal;
			}];

			{
				_x ctrlCommit 0;
				_x ctrlShow false;
				_x ctrlEnable false;
			} forEach [_ctrlSearchEdit, _ctrlSearchButton];
		} forEach [
			[A3A_IDC_SEARCH_LEFT_EDIT, A3A_IDC_SEARCH_LEFT_BUTTON, IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON],
			[A3A_IDC_SEARCH_RIGHT_EDIT, A3A_IDC_SEARCH_RIGHT_BUTTON, IDC_RSCDISPLAYARSENAL_TAB_ITEMOPTIC]
		];
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "CustomInit":{
		_params params ["_display"];
		["ReplaceBaseItems",[_display]] call SCRT_fnc_arsenal_loadoutArsenal;
		["CustomControls", [_display]] call SCRT_fnc_arsenal_loadoutArsenal;
		["customEvents",[_display]] call SCRT_fnc_arsenal_loadoutArsenal;
		["CreateListAll", [_display]] call SCRT_fnc_arsenal_loadoutArsenal;
		["HighlightMissingIcons",[_display]] call SCRT_fnc_arsenal_loadoutArsenal;
		["applyInitialLoadout",[_display]] call SCRT_fnc_arsenal_loadoutArsenal;

		["jn_fnc_arsenal"] call BIS_fnc_endLoadingScreen;
	};
	///////////////////////////////////////////////////////////////////////////////////////////

	case "SaveTFAR": {
		jna_backpackRadioSettings = nil;
		jna_swRadioSettings = nil;
		if (A3A_hasTFAR) then {
			private _backpackRadio = player call TFAR_fnc_backpackLr;
			if (!isNil "_backpackRadio" && {count _backpackRadio >= 2}) then {
				jna_backpackRadioSettings = _backpackRadio call TFAR_fnc_getLrSettings;
			};
			private _swRadio = if (call TFAR_fnc_haveSWRadio) then { call TFAR_fnc_activeSwRadio } else { nil };
			if (!isNil "_swRadio") then {
				jna_swRadioSettings = _swRadio call TFAR_fnc_getSwSettings;
			};
		};
	};

	//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	//Restore TFAR radio settings

	case "RestoreTFAR": {
		if (A3A_hasTFAR) then {
			private _backpackRadio = player call TFAR_fnc_backpackLr;
			if (!isNil "_backpackRadio" && {count _backpackRadio >= 2}) then {
				if (isNil "jna_backpackRadioSettings" || {!(jna_backpackRadioSettings isEqualType [])}) exitWith {
					Error("Arsenal failed to restore TFAR longrange radio settings due to invalid saved setting");
				};
				[_backpackRadio select 0, _backpackRadio select 1, jna_backpackRadioSettings] call TFAR_fnc_setLrSettings;
				Verbose("TFAR longrange radio settings restored on arsenal exit.");
			} else {
				Verbose("No longrange radio found on arsenal exit.");
			};
			//Arsenal gives players base TFAR radio items. TFAR will, at some point, replace this with an 'instanced' version.
			//This can cause freq to reset. To fix, check if we have a radio first, and wait around if we do, but TFAR isn't showing it.
			//Spawn so we can sleep without bothering the arsenal.
			private _hasRadio = player call A3A_fnc_hasARadio;
			if (_hasRadio) then {
				[] spawn {
					//Wait around until TFAR has done its work. Frequent checks - we shouldn't have to wait more than a handful of seconds for TFAR;
					waitUntil {sleep 1; player call A3A_fnc_hasARadio && call TFAR_fnc_haveSWRadio};
					private _swRadio = if (call TFAR_fnc_haveSWRadio) then { call TFAR_fnc_activeSwRadio } else { nil };
					//Doesn't hurt to be careful!
					if (!isNil "_swRadio") then {
						if (isNil "jna_swRadioSettings" || {!(jna_swRadioSettings isEqualType [])}) exitWith {
							Error("Arsenal failed to restore TFAR shortwave radio settings due to invalid saved setting");
						};
						[_swRadio, jna_swRadioSettings] call TFAR_fnc_setSwSettings;
						Verbose("TFAR shortwave radio settings restored on arsenal exit.");
					} else {
						Verbose("No shortwave radio found on arsenal exit.");
					};
				};
			};
		};
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "customEvents": {
		_params params ["_display"];

		//Keys
		_display displayRemoveAllEventHandlers "KeyDown";
		_display displayRemoveAllEventHandlers "KeyUp";
		_display displayAddEventHandler ["KeyDown",{['KeyDown',_this] call SCRT_fnc_arsenal_loadoutArsenal;}];
		_display displayAddEventHandler ["KeyUp",{['KeyUp',_this] call SCRT_fnc_arsenal_loadoutArsenal;}];
		//--- UI event handlers
		private _ctrlButtonClose = _display displayCtrl (getNumber (configFile >> "RscDisplayArsenal" >> "Controls" >> "ControlBar" >> "controls" >> "ButtonClose" >> "idc"));
		_ctrlButtonClose ctrlRemoveAllEventHandlers "ButtonClick";
		_ctrlButtonClose ctrlAddEventHandler ["ButtonClick",{["buttonClose",[ctrlParent (_this select 0)]] call SCRT_fnc_arsenal_loadoutArsenal;}];

		private _ctrlButtonLoad = _display displayCtrl IDC_RSCDISPLAYARSENAL_CONTROLSBAR_BUTTONLOAD;
		_ctrlButtonLoad ctrlRemoveAllEventHandlers "ButtonClick";
		_ctrlButtonLoad ctrlSetText "";
		_ctrlButtonLoad ctrlSetTooltip "";

		private _ctrlTemplateButtonOK = _display displayCtrl IDC_RSCDISPLAYARSENAL_TEMPLATE_BUTTONOK;
		_ctrlTemplateButtonOK ctrlRemoveAllEventHandlers "ButtonClick";

		private _ctrlTemplateButtonDelete = _display displayCtrl IDC_RSCDISPLAYARSENAL_TEMPLATE_BUTTONDELETE;
		_ctrlTemplateButtonDelete ctrlRemoveAllEventHandlers "ButtonClick";

		private _ctrlButtonSetLoadout = _display displayCtrl IDC_RSCDISPLAYARSENAL_CONTROLSBAR_BUTTONIMPORT;
		_ctrlButtonSetLoadout ctrlRemoveAllEventHandlers "ButtonClick";
		_ctrlButtonSetLoadout ctrlSetText localize "STR_antistasi_dialogs_hq_button_rebel_set_loadout_button";
		_ctrlButtonSetLoadout ctrlEnable true;
		_ctrlButtonSetLoadout ctrlSetTooltip localize "STR_antistasi_dialogs_hq_button_rebel_set_loadout_tooltip";
		_ctrlButtonSetLoadout ctrlAddEventHandler ["ButtonClick",{["buttonSetLoadoutMenu",[ctrlParent (_this select 0)]] call SCRT_fnc_arsenal_loadoutArsenal;}];

		private _ctrlButtonImport = _display displayCtrl IDC_RSCDISPLAYARSENAL_CONTROLSBAR_BUTTONEXPORT;
		_ctrlButtonImport ctrlRemoveAllEventHandlers "ButtonClick";
		_ctrlButtonImport ctrlSetText "";
		_ctrlButtonImport ctrlSetTooltip "";

		private _ctrlButtonSave = _display displayCtrl IDC_RSCDISPLAYARSENAL_CONTROLSBAR_BUTTONSAVE;
		_ctrlButtonSave ctrlRemoveAllEventHandlers "ButtonClick";
		_ctrlButtonSave ctrlSetText "";
		_ctrlButtonSave ctrlSetTooltip "";

		private _ctrlButtonRandom = _display displayCtrl IDC_RSCDISPLAYARSENAL_CONTROLSBAR_BUTTONRANDOM;
		_ctrlButtonRandom ctrlRemoveAllEventHandlers "ButtonClick";
		_ctrlButtonRandom ctrlSetText "";
		_ctrlButtonRandom ctrlSetTooltip "";

		private _ctrlArrowLeft = _display displayCtrl IDC_RSCDISPLAYARSENAL_ARROWLEFT;
		_ctrlArrowLeft ctrlRemoveAllEventHandlers "ButtonClick";
		_ctrlArrowLeft ctrlAddEventHandler ["ButtonClick",{["buttonCargo",[ctrlParent (_this select 0),-1]] call SCRT_fnc_arsenal_loadoutArsenal;}];

		private _ctrlArrowRight = _display displayCtrl IDC_RSCDISPLAYARSENAL_ARROWRIGHT;
		_ctrlArrowRight ctrlRemoveAllEventHandlers "ButtonClick";
		_ctrlArrowRight ctrlAddEventHandler ["ButtonClick",{["buttonCargo",[ctrlParent (_this select 0),+1]] call SCRT_fnc_arsenal_loadoutArsenal;}];

		private _ctrlTemplateValue = _display displayCtrl IDC_RSCDISPLAYARSENAL_TEMPLATE_VALUENAME;
		_ctrlTemplateValue ctrlRemoveAllEventHandlers "LBDblClick";

		//disable annoying deselecting of tabs when you misclick
		private _ctrlMouseArea = _display displayCtrl IDC_RSCDISPLAYARSENAL_MOUSEAREA;
		_ctrlMouseArea ctrlRemoveEventHandler ["MouseButtonClick",0];

		private _ctrlButtonInterface = _display displayCtrl IDC_RSCDISPLAYARSENAL_CONTROLSBAR_BUTTONINTERFACE;
		_ctrlButtonInterface ctrlRemoveAllEventHandlers "ButtonClick";

		//--- Menus
		private _sortValues = uiNamespace getVariable ["jn_fnc_arsenal_sort",[]];
		{
			private _idc = _x;

			private _ctrlList = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _idc);
			_ctrlList ctrlRemoveAllEventHandlers "LBSelChanged";
			_ctrlList ctrlAddEventHandler ["MouseButtonUp",	{uiNamespace setVariable ['jna_userInput',true];}];
			_ctrlList ctrlAddEventHandler ["LBSelChanged",	format ["
				if(uiNamespace getvariable ['jna_userInput',false])then{
					['SelectItem',[ctrlparent (_this select 0),(_this select 0),%1]] call SCRT_fnc_arsenal_loadoutArsenal;
					uiNamespace setvariable ['jna_userInput',false];
				};
			",_idc]];


			private _ctrlIcon = _display displayCtrl (IDC_RSCDISPLAYARSENAL_ICON + _idc);
			private _ctrlTab = _display displayCtrl (IDC_RSCDISPLAYARSENAL_TAB + _idc);
			_ctrlList = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _idc);
			
			if !(_idc in IDCS_CARGO) then {
				_ctrlList ctrlAddEventHandler ["LBDblClick","['OverrideTab', _this select 0] call SCRT_fnc_arsenal_loadoutArsenal"];
				_ctrlTab ctrlSetTooltip ([localize "STR_JNA_OVERRIDE", localize "STR_JNA_OVERRIDE_CARGO"] select (_idc in [IDC_RSCDISPLAYARSENAL_TAB_UNIFORM, IDC_RSCDISPLAYARSENAL_TAB_VEST, IDC_RSCDISPLAYARSENAL_TAB_BACKPACK]));
			};

			{
				_x ctrlRemoveAllEventHandlers "ButtonClick";
				if (_idc in [IDCS_LEFT]) then {
					_x ctrlAddEventHandler ["ButtonClick",format ["['TabSelectLeft',[ctrlparent (_this select 0),%1],true] call SCRT_fnc_arsenal_loadoutArsenal;",_idc]];
				} else {
					_x ctrlAddEventHandler ["ButtonClick",format ["['TabSelectRight',[ctrlparent (_this select 0),%1],true] call SCRT_fnc_arsenal_loadoutArsenal;",_idc]];
				};
			} forEach [_ctrlIcon,_ctrlTab];

			//sort
			private _sort = _sortValues param [_idc, SORT_DEFAULT];
			private _ctrlSort = _display displayCtrl (IDC_RSCDISPLAYARSENAL_SORT + _idc);
			_ctrlSort ctrlRemoveAllEventHandlers "LBSelChanged";
			_ctrlSort ctrlAddEventHandler ["LBSelChanged",format ["['SortBy',[_this,%1]] call SCRT_fnc_arsenal_loadoutArsenal;",_idc]];

			//Delete "Sort by mod" as it doesn't work currently.
			if (lbSize _ctrlSort > 1) then {
			_ctrlSort lbDelete 1;
			};


			private _sortByAmountIndex = _ctrlSort lbAdd (localize "STR_JNA_SORT_BY_AMOUNT");
			private _sortDefaultIndex = _ctrlSort lbAdd (localize "STR_JNA_SORT_DEFAULT");
			private _sortColorIndex = _ctrlSort lbAdd (localize "STR_JNA_SORT_COLOR");
			private _sortModIndex = _ctrlSort lbAdd (localize "STR_JNA_SORT_MOD");

			_ctrlSort lbSetValue [0, SORT_ALPHABETICAL];
			_ctrlSort lbSetValue [_sortByAmountIndex, SORT_AMOUNT];
			_ctrlSort lbSetValue [_sortDefaultIndex, SORT_DEFAULT];
			_ctrlSort lbSetValue [_sortColorIndex, SORT_COLOR];
			_ctrlSort lbSetValue [_sortModIndex, SORT_MOD];

			lbSortByValue _ctrlSort;

			_ctrlSort lbSetCurSel _sort;
			_sortValues set [_idc,_sort];

		} forEach IDCS;
		uiNamespace setVariable ["jn_fnc_arsenal_sort",_sortValues];
	};

	case "OverrideTab": {
		_params params ["_control", "_force"];

		private _display = ctrlParent _control;
		private _IDC = ctrlIDC _control;
		private _tabBtnCtrl = _display displayCtrl (_IDC - 30);
		private _iconBgndCtrl = _display displayCtrl (_IDC - 130);
		private _override = if (!isNil "_force") then { _force } else { !(_tabBtnCtrl getVariable ["OverrideTab", false]) };
		private _colorTab = [[0,0,0,1], [0,1,0,1]] select (_override);
		_tabBtnCtrl setVariable ["OverrideTab", _override];
		_tabBtnCtrl ctrlSetBackgroundColor _colorTab;
		_tabBtnCtrl ctrlCommit 0;
		_iconBgndCtrl ctrlSetTextColor _colorTab;
		_iconBgndCtrl ctrlCommit 0;

		if !((_IDC - IDC_RSCDISPLAYARSENAL_LIST) in [IDCS_RIGHT]) exitWith {};
		private _idcs_override = _tabBtnCtrl getVariable ["OverrideIDCs", []];
		{
			if (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _x)) || {_force && {_x in [0,1,2]}}) then {
				if (_override) then { _idcs_override pushBackUnique _x } else { _idcs_override = _idcs_override - [_x] };
				_tabBtnCtrl setVariable ["OverrideIDCs", _idcs_override];
			};
		} forEach [IDCS_LEFT];
	};

  case "SortBy":{
    _params params ["_eventParams", "_currentTabIdc"];
    _eventParams params ["_ctrlSort", "_selectedIndex"];

    private _display = ctrlParent _ctrlSort;
    private _ctrlList = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _currentTabIdc);
    private _type = (ctrlType _ctrlList == 102);

    private _itemCount = lbSize _ctrlList;


    private _sortType = _ctrlSort lbValue _selectedIndex;

    switch (_sortType) do {
      case SORT_ALPHABETICAL: {
        private _displayNameArray = [];
        private _dataArray = [];

        //Iterate in reverse order to avoid a lot of array resizes in _dataArray;
        for "_i" from (_itemCount - 1) to 0 step -1 do {
          private _dataStr = if _type then{_ctrlList lnbData [_i,0]}else{_ctrlList lbData _i};

          if (_dataStr != "") then {
            private _data = call compile _dataStr;
            private _item = _data select 0;
            private _amount = _data select 1;
            private _displayName = _data select 2;

            _displayNameArray pushBack _displayName;
            _dataArray set [_i, _data];
          };
        };

        _displayNameArray sort true;

        for "_i" from 0 to (_itemCount - 1) do {
          private _data = _dataArray select _i;
          if (!isNil "_data") then {
            private _displayName = _data select 2;
            _ctrlList lbSetValue [_i, _displayNameArray find _displayName];
          };
        };

        lbSortByValue _ctrlList;
      };
	  case SORT_MOD: {
	    private _displayNameArray = [];
		private _modArray = [];
	    private _dataArray = [];
	  
	    for "_i" from (_itemCount - 1) to 0 step -1 do {
	        private _dataStr = if _type then {_ctrlList lnbData [_i,0]} else {_ctrlList lbData _i};
	  
	        if (_dataStr != "") then {
	            private _data = call compile _dataStr;
	            private _item = _data select 0;
	            private _amount = _data select 1;
	            private _displayName = _data select 2;
	            private _dlcName = _data select 3;
	  
	            _displayNameArray pushBack _displayName;
				_modArray pushBack _dlcName;
	            _dataArray set [_i, _data];
	        };
	    };
	  
	    _modArray sort true;

	    for "_i" from 0 to (_itemCount - 1) do {
	        private _data = _dataArray select _i;
	  
	        if (!isNil "_data") then {
	            private _dlcName = _data select 3;
	            _ctrlList lbSetValue [_i, _modArray find _dlcName];
	        };
	    };
	  
	    lbSortByValue _ctrlList;
	  };
	  case SORT_COLOR: {
			private _displayNameArray = [];
			private _dataArray = [];
			
			private _tempArr = [];

			//Iterate in reverse order to avoid a lot of array resizes in _dataArray;
			for "_i" from (_itemCount - 1) to 0 step -1 do {
				private _dataStr = if _type then{_ctrlList lnbData [_i,0]}else{_ctrlList lbData _i};

				if (_dataStr != "") then {
					private _data = call compile _dataStr;
					private _item = _data select 0;
					private _displayName = _data select 2;

					private _color = (if _type then {_ctrlList lnbColor [_i, 1]} else {_ctrlList lbColor _i}) apply {_x toFixed 1};
					private _sortValue = switch (true) do {
						case (_color isEqualTo (INCOMPATIBLE_ITEM_COLOR apply {_x toFixed 1})): {
							0
						};
						case (_color isEqualTo (FORBIDDEN_ITEM_COLOR apply {_x toFixed 1})): {
							2
						};
						case (_color isEqualTo (LIMITED_ITEM_COLOR apply {_x toFixed 1})): {
							4
						};
						case (_color isEqualTo (INITIAL_EQUIPMENT_COLOR apply {_x toFixed 1})): {
							8
						};
						default {
							16
						};
					};

					_displayNameArray pushBack [_displayName, _sortValue];
					_dataArray set [_i, _data];
				};
			};

			_displayNameArray = ([_displayNameArray, [], {_x select 1}, "DESCEND"] call BIS_fnc_sortBy) apply {_x select 0};

			for "_i" from 0 to (_itemCount - 1) do {
				private _data = _dataArray select _i;
				if (!isNil "_data") then {
					private _displayName = _data select 2;
					_ctrlList lbSetValue [_i, _displayNameArray find _displayName];
				};
			};

			lbSortByValue _ctrlList;
    	};
      case SORT_AMOUNT: {
        for "_i" from 0 to (_itemCount - 1) do {
           private _dataStr = if _type then {_ctrlList lnbData [_i,0]} else {_ctrlList lbData _i};

          if (_dataStr != "") then {
            private _data = call compile _dataStr;
            private _item = _data select 0;
            private _amount = _data select 1;
            private _displayName = _data select 2;

            //If it's the description string, then make sure it's first.
            if (_item == "") then {
              _amount = -100;
            };

            _ctrlList lbSetValue [_i, _amount];
          };

          lbSortByValue _ctrlList;
        };
      };
      case SORT_DEFAULT: {
        lbSort _ctrlList;
      };
  };

  };

	///////////////////////////////////////////////////////////////////////////////////////////
	case "SearchApply": {
		_params params ["_ctrlSearchEdit", "_newText"];

		private _display = ctrlParent _ctrlSearchEdit;
		private _ctrlSearchButton = _display displayCtrl (ctrlIDC _ctrlSearchEdit + 1);
		_ctrlSearchButton ctrlSetText ([A3A_SEARCH_ICON_START, A3A_SEARCH_ICON_END] select ((trim _newText) isNotEqualTo ""));

		private _tabs = [[IDCS_LEFT], [IDCS_RIGHT]] select ((ctrlIDC _ctrlSearchEdit) isEqualTo A3A_IDC_SEARCH_RIGHT_EDIT);
		private _index = _tabs findIf { ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _x)) };
		if (_index isEqualTo -1) exitWith {};
		_index = _tabs select _index;

		if ((ctrlIDC _ctrlSearchEdit) isEqualTo A3A_IDC_SEARCH_LEFT_EDIT) then {
			["RebuildLeftList", [_display, _index]] call SCRT_fnc_arsenal_loadoutArsenal;
		} else {
			["TabSelectRight", [_display, _index, false]] call SCRT_fnc_arsenal_loadoutArsenal;

			private _ctrlSort = _display displayCtrl (IDC_RSCDISPLAYARSENAL_SORT + _index);
			["SortBy", [[_ctrlSort, lbCurSel _ctrlSort], _index]] call SCRT_fnc_arsenal_loadoutArsenal;
		};
	};

	case "SearchReset": {
		_params params ["_ctrlSearchButton"];

		private _display = ctrlParent _ctrlSearchButton;
		private _ctrlSearchEdit = _display displayCtrl (ctrlIDC _ctrlSearchButton - 1);

		if (ctrlText _ctrlSearchEdit isNotEqualTo "") then { _ctrlSearchEdit ctrlSetText "" };
		_ctrlSearchButton ctrlSetText A3A_SEARCH_ICON_START;

		if ((ctrlIDC _ctrlSearchEdit) isEqualTo A3A_IDC_SEARCH_RIGHT_EDIT) exitWith {};

		{
			if ((_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _x)) getVariable ["A3U_filtered", false]) then {
				["RebuildLeftList", [_display, _x]] call SCRT_fnc_arsenal_loadoutArsenal;
			};
		} forEach [IDCS_LEFT];
	};

	// Toggles visibility of the search controls based on active tab selection
	case "SearchUpdateVisibility": {
		_params params ["_display"];
		{
			_x params ["_tabs", "_ctrlSearchEditIDC", "_ctrlSearchButtonIDC"];
			private _show = (_tabs findIf { ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _x)) }) isNotEqualTo -1;
			if (!_show) then { ["SearchReset", [_display displayCtrl _ctrlSearchButtonIDC]] call SCRT_fnc_arsenal_loadoutArsenal };
			{
				private _ctrlSearch = _display displayCtrl _x;
				_ctrlSearch ctrlShow _show;
				_ctrlSearch ctrlEnable _show;
			} forEach [_ctrlSearchEditIDC, _ctrlSearchButtonIDC];
		} forEach [
			[[IDCS_LEFT], A3A_IDC_SEARCH_LEFT_EDIT, A3A_IDC_SEARCH_LEFT_BUTTON],
			[[IDCS_RIGHT], A3A_IDC_SEARCH_RIGHT_EDIT, A3A_IDC_SEARCH_RIGHT_BUTTON]
		];
	};

	// Left-side lists are normally only built once, so need to rebuild them when filtering by search string
	case "RebuildLeftList": {
		_params params ["_display", "_index"];
		private _ctrlList = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _index);
		private _ctrlSort = _display displayCtrl (IDC_RSCDISPLAYARSENAL_SORT + _index);

		["CreateList", [_display, _index, jna_dataList select _index]] call SCRT_fnc_arsenal_loadoutArsenal;
		["UpdateListGui", [_display, _ctrlList, _index]] call SCRT_fnc_arsenal_loadoutArsenal;
		["UpdateItemAdd", [_index, ["ListCurSel", [_index]] call SCRT_fnc_arsenal_loadoutArsenal, 0]] call SCRT_fnc_arsenal_loadoutArsenal;
		["SortBy", [[_ctrlSort, lbCurSel _ctrlSort], _index]] call SCRT_fnc_arsenal_loadoutArsenal;

		uiNamespace setVariable ["jna_userInput", false];
		["ListSelectCurrent", [_display, _index]] call SCRT_fnc_arsenal_loadoutArsenal;

		private _searchString = toLower trim ctrlText (_display displayCtrl ([A3A_IDC_SEARCH_RIGHT_EDIT, A3A_IDC_SEARCH_LEFT_EDIT] select (_index in [IDCS_LEFT])));
		_ctrlList setVariable ["A3U_filtered", _searchString isNotEqualTo ""];
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "ReplaceBaseItems":{

		//replace all items to base type
		private _loadout = getUnitLoadout player;//this crap doesnt save weapon attachments in containers

			private _uniform = _loadout select 3;
			private _vest = _loadout select 4;
			private _backpack = _loadout select 5;

			private _primaryweapon = _loadout select 0;
			private _secondaryweapon = _loadout select 1;
			private _handgunweapon = _loadout select 2;

			_primaryweapon set [0,((_primaryweapon select 0) call BIS_fnc_baseWeapon)];
			_secondaryweapon set [0,((_secondaryweapon select 0) call BIS_fnc_baseWeapon)];
			_handgunweapon set [0,((_handgunweapon select 0) call BIS_fnc_baseWeapon)];

			//Some mod backpacks have no empty variant
			if (_backpack isNotEqualTo []) then {
				_backpack set [0,((_backpack select 0) call A3A_fnc_basicBackpack)];
			};

			private _uniformitems = _uniform param [1,[]];
			private _vestitems = _vest param [1,[]];
			private _backpackitems = _backpack param [1,[]];
			{
				{
					private _item = _x param [0,[]];
					private _itemname = _item param [0,""];
					if(typeName _item isEqualTo "ARRAY")then {
						if(typeName _itemname isEqualTo "STRING")then {
							if ( isClass (configFile >> "CFGweapons" >> _itemname)) then {
								_item set [0,(_itemname call bis_fnc_baseWeapon)];
							};
						;}
					};
				}forEach _x;
			}forEach [_uniformitems,_vestitems,_backpackitems]; //loop items in backpack
		player setUnitLoadout _loadout;

		//re-add attachmets, saved before opening arsenal
		{
			private _container = _x;
			{
				_container addItemCargoGlobal [_x,1];
			} forEach ((missionNamespace getVariable "jna_containerCargo_init") select _foreachindex);
		} forEach [uniformContainer player,vestContainer player,backpackContainer player];

		//replace magazines with partial filled, just like it was before entering the box, entering the arsenal refilles all ammo
		// Do this after setUnitLoadout, because that fills magazines when you have >1 with the same bullet count (BIS bug)
		private _mags = missionNamespace getVariable "jna_magazines_init";//get ammo list from before arsenal started
		{
			if!(isNil "_x")then{
				private _container = switch _foreachindex do{
					case 0: {uniformContainer player;};
					case 1: {vestContainer player;};
					case 2: {backpackContainer player;};
				};
				clearMagazineCargoGlobal _container;
				{
					private _item = _x select 0;
					private _amount = _x select 1;
					_container addMagazineAmmoCargo [_item,1,_amount];
				}forEach _x;
			};
		} forEach _mags;
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "TabSelectLeft": {
		_params params ["_display","_index"];		
		private _ctrlList = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _index);
		//create list
		["SearchReset",[_display displayCtrl A3A_IDC_SEARCH_LEFT_BUTTON]] call SCRT_fnc_arsenal_loadoutArsenal;
		["UpdateListGui",[ _display,_ctrlList,_index]] call SCRT_fnc_arsenal_loadoutArsenal;


		//add current selected items
		private _inventory_player = ["ListCurSel",[_index]] call SCRT_fnc_arsenal_loadoutArsenal;
		["UpdateItemAdd",[_index,_inventory_player,0]] call SCRT_fnc_arsenal_loadoutArsenal;


		//TODO sort (add select current item to sort?)
		["ListSelectCurrent",[_display,_index]] call SCRT_fnc_arsenal_loadoutArsenal;

		//show selected, disable others
		{
			private _idc = _x;
			private _active = _idc == _index;

			{
				_ctrlList = _display displayCtrl (_x + _idc);
				_ctrlList ctrlEnable _active;
				_ctrlList ctrlSetFade ([1,0] select _active);
				_ctrlList ctrlCommit FADE_DELAY;
			} forEach [IDC_RSCDISPLAYARSENAL_LIST,IDC_RSCDISPLAYARSENAL_SORT, IDC_RSCDISPLAYARSENAL_LISTDISABLED];

			private _ctrlTab = _display displayCtrl (IDC_RSCDISPLAYARSENAL_TAB + _idc);
			_ctrlTab ctrlEnable !_active;

			if (_active) then {
				_ctrlList = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _idc);
				private _ctrlLineTabLeft = _display displayCtrl IDC_RSCDISPLAYARSENAL_LINETABLEFT;
				_ctrlLineTabLeft ctrlSetFade 0;
				private _ctrlTabPos = ctrlPosition _ctrlTab;
				private _ctrlLineTabPosX = (_ctrlTabPos select 0) + (_ctrlTabPos select 2) - 0.01;
				private _ctrlLineTabPosY = (_ctrlTabPos select 1);
				_ctrlLineTabLeft ctrlSetPosition [
					safeZoneX,//_ctrlLineTabPosX,
					_ctrlLineTabPosY,
					(ctrlPosition _ctrlList select 0) - safeZoneX,//_ctrlLineTabPosX,
					ctrlPosition _ctrlTab select 3
				];
				_ctrlLineTabLeft ctrlCommit 0;
				ctrlSetFocus _ctrlList;
			};

			private _ctrlIcon = _display displayCtrl (IDC_RSCDISPLAYARSENAL_ICON + _idc);
			//_ctrlIcon ctrlsetfade ([1,0] select _active);
			_ctrlIcon ctrlShow _active;
			_ctrlIcon ctrlEnable !_active;

			private _ctrlIconBackground = _display displayCtrl (IDC_RSCDISPLAYARSENAL_ICONBACKGROUND + _idc);
			_ctrlIconBackground ctrlShow _active;
		} forEach [IDCS_LEFT];

		//Show left list background
		{
			private _ctrl = _display displayCtrl _x;
			_ctrl ctrlSetFade 0;
			_ctrl ctrlCommit FADE_DELAY;
		} forEach [
			IDC_RSCDISPLAYARSENAL_LINETABLEFT,
			IDC_RSCDISPLAYARSENAL_FRAMELEFT,
			IDC_RSCDISPLAYARSENAL_BACKGROUNDLEFT
		];

		//--- Weapon magazines and attachments
		private _showItems = _index in [IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON,IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON,IDC_RSCDISPLAYARSENAL_TAB_HANDGUN];
		private _fadeItems = [1,0] select _showItems;
		{
			private _idc = _x;
			private _ctrl = _display displayCtrl (IDC_RSCDISPLAYARSENAL_TAB + _idc);
			_ctrl ctrlEnable _showItems;
			_ctrl ctrlSetFade _fadeItems;
			_ctrl ctrlCommit 0;//FADE_DELAY;
			["OverrideTab", [_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _x), _index in (_ctrl getVariable ["OverrideIDCs", []])]] call SCRT_fnc_arsenal_loadoutArsenal;
			{
				_ctrl = _display displayCtrl (_x + _idc);
				_ctrl ctrlEnable _showItems;
				_ctrl ctrlSetFade _fadeItems;
				_ctrl ctrlCommit FADE_DELAY;
			} forEach [IDC_RSCDISPLAYARSENAL_LIST,IDC_RSCDISPLAYARSENAL_LISTDISABLED,IDC_RSCDISPLAYARSENAL_SORT];
		} forEach [
			IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG,
			IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG2,
			IDC_RSCDISPLAYARSENAL_TAB_ITEMOPTIC,
			IDC_RSCDISPLAYARSENAL_TAB_ITEMACC,
			IDC_RSCDISPLAYARSENAL_TAB_ITEMMUZZLE,
			IDC_RSCDISPLAYARSENAL_TAB_ITEMBIPOD
		];

		//Select right tab
		if (_showItems) then {
			switch true do {
				case (_index == IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON): { player selectWeapon (primaryWeapon player) };
				case (_index == IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON): { player selectWeapon (secondaryWeapon player) };
				case (_index == IDC_RSCDISPLAYARSENAL_TAB_HANDGUN): { player selectWeapon (handgunWeapon player) };
			};

			['TabSelectRight',[_display,IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG]] call SCRT_fnc_arsenal_loadoutArsenal;
		};

		//--- Containers
		private _showCargo = _index in [IDC_RSCDISPLAYARSENAL_TAB_UNIFORM,IDC_RSCDISPLAYARSENAL_TAB_VEST,IDC_RSCDISPLAYARSENAL_TAB_BACKPACK];
		private _fadeCargo = [1,0] select _showCargo;
		{
			private _idc = _x;
			private _ctrl = _display displayCtrl (IDC_RSCDISPLAYARSENAL_TAB + _idc);
			_ctrl ctrlEnable _showCargo;
			_ctrl ctrlSetFade _fadeCargo;
			_ctrl ctrlCommit 0;//FADE_DELAY;
			//["OverrideTab", [_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _x), _index in (_ctrl getVariable ["OverrideIDCs", []])]] call SCRT_fnc_arsenal_loadoutArsenal;
			{
				_ctrlList = _display displayCtrl (_x + _idc);
				_ctrlList ctrlEnable _showCargo;
				_ctrlList ctrlSetFade _fadeCargo;
				_ctrlList ctrlCommit FADE_DELAY;
			} forEach [IDC_RSCDISPLAYARSENAL_LIST,IDC_RSCDISPLAYARSENAL_LISTDISABLED];
		} forEach [
			IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG,
			IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL,
			IDC_RSCDISPLAYARSENAL_TAB_CARGOTHROW,
			IDC_RSCDISPLAYARSENAL_TAB_CARGOPUT,
			IDC_RSCDISPLAYARSENAL_TAB_CARGOMISC
		];
		private _ctrl = _display displayCtrl IDC_RSCDISPLAYARSENAL_LOADCARGO;
		_ctrl ctrlSetFade _fadeCargo;
		_ctrl ctrlCommit FADE_DELAY;
		if (_showCargo) then {
			//update weigth
			private _load = switch _index do{
				case IDC_RSCDISPLAYARSENAL_TAB_UNIFORM: {loadUniform player};
				case IDC_RSCDISPLAYARSENAL_TAB_VEST: {loadVest player};
				case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK: {loadBackpack player};
			};

			private _ctrlLoadCargo = _display displayCtrl IDC_RSCDISPLAYARSENAL_LOADCARGO;
			_ctrlLoadCargo progressSetPosition _load;

			['TabSelectRight',[_display, IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG]] call SCRT_fnc_arsenal_loadoutArsenal;
		};


		//Show right list background
		private _showRight = _showItems || _showCargo;
		private _fadeRight = [1,0] select _showRight;
		{
			_ctrl = _display displayCtrl _x;
			_ctrl ctrlSetFade _fadeRight;
			_ctrl ctrlCommit FADE_DELAY;
		} forEach [
			IDC_RSCDISPLAYARSENAL_LINETABRIGHT,
			IDC_RSCDISPLAYARSENAL_FRAMERIGHT,
			IDC_RSCDISPLAYARSENAL_BACKGROUNDRIGHT
		];
		["SearchUpdateVisibility", [_display]] call SCRT_fnc_arsenal_loadoutArsenal;

		private _selected = -1;
		{
			 _ctrl = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _x);
			if (ctrlEnabled _ctrlList) exitWith {_selected = _x;};
		} forEach [IDCS_LEFT];

		["updateItemInfo",[_display,_ctrlList, _index]] call SCRT_fnc_arsenal_loadoutArsenal;
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "TabSelectRight": {
		_params params ["_display","_index",["_searchReset", true]];
		private _ctrlList = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _index);
		private _type = (ctrlType _ctrlList == 102);

		// Don't clear the search string from the search bar unless we're switching right-side tabs
		// since this case is also used to rebuild the list *during* searches
		if (_searchReset) then {
			["SearchReset",[_display displayCtrl A3A_IDC_SEARCH_RIGHT_BUTTON]] call SCRT_fnc_arsenal_loadoutArsenal;
		};


		private _inventory = switch _index do {
			case IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG: {
				private _usableMagazines = [];
				{
					_usableMagazines append (compatibleMagazines _x);
				} forEach (weapons player - ["Throw","Put"]);
				_usableMagazines =_usableMagazines arrayIntersect _usableMagazines;

				[_usableMagazines] call _getUsableMagazines;
			};
			case IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG: {
				private _ctrlListPrimaryWeapon = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON);
				private _ctrlListSecondaryWeapon = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON);
				private _ctrlListHandgun = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_HANDGUN);

				private _weapon = switch true do {
					case (ctrlEnabled _ctrlListPrimaryWeapon): {primaryWeapon player};
					case (ctrlEnabled _ctrlListSecondaryWeapon): {secondaryWeapon player};
					case (ctrlEnabled _ctrlListHandgun): {handgunWeapon player};
				};

				[compatibleMagazines [_weapon, "this"]] call _getUsableMagazines;
			};
			case IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG2: {
				private _ctrlListPrimaryWeapon = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON);
				if (!ctrlEnabled _ctrlListPrimaryWeapon || {primaryWeapon player isEqualTo ""}) exitWith { [] };
				
				private _weapon = primaryWeapon player;
				// below from core\functions\Ammunition\fn_randomRifle.sqf
				// lookup real underbarrel GL magazine, because not everything is 40mm
				private _config = configFile >> "CfgWeapons" >> _weapon;
				private _glmuzzle = getArray (_config >> "muzzles") select 1;		// guaranteed by category
				_glmuzzle = configName (_config >> _glmuzzle);                      // bad-case fix. compatibleMagazines is case-sensitive as of 2.12
				[compatibleMagazines [_weapon, _glmuzzle]] call _getUsableMagazines;
			};
			default { (jna_datalist select _index) };
		};

		["CreateList",[ _display, _index, _inventory]] call SCRT_fnc_arsenal_loadoutArsenal;
		switch _index do {
			case IDC_RSCDISPLAYARSENAL_TAB_ITEMMUZZLE;
			case IDC_RSCDISPLAYARSENAL_TAB_ITEMACC;
			case IDC_RSCDISPLAYARSENAL_TAB_ITEMOPTIC;
			case IDC_RSCDISPLAYARSENAL_TAB_ITEMBIPOD: {
				private _ctrlListPrimaryWeapon = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON);
				private _ctrlListSecondaryWeapon = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON);
				private _ctrlListHandgun = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_HANDGUN);

				private _weaponItems = switch true do {
					case (ctrlEnabled _ctrlListPrimaryWeapon): {primaryWeaponItems player};
					case (ctrlEnabled _ctrlListSecondaryWeapon): {secondaryWeaponItems player};
					case (ctrlEnabled _ctrlListHandgun): {handgunItems player};
					default {["","","",""]};
				};
				private _accIndex = [
					IDC_RSCDISPLAYARSENAL_TAB_ITEMMUZZLE,
					IDC_RSCDISPLAYARSENAL_TAB_ITEMACC,
					IDC_RSCDISPLAYARSENAL_TAB_ITEMOPTIC,
					IDC_RSCDISPLAYARSENAL_TAB_ITEMBIPOD
				] find _index;

				private _item = _weaponItems select _accIndex;
				["UpdateItemAdd",[_index,_item,0]] call SCRT_fnc_arsenal_loadoutArsenal;
				["ListSelectCurrent",[_display,_index,_item]] call SCRT_fnc_arsenal_loadoutArsenal;
			};
			case IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG: {
				private _item = currentMagazine player;

				["UpdateItemAdd",[_index,_item,0]] call SCRT_fnc_arsenal_loadoutArsenal;
				["ListSelectCurrent",[_display,_index,_item]] call SCRT_fnc_arsenal_loadoutArsenal;
			};
			case IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG2: {
				private _weapon = primaryWeapon player;
				if (_weapon isEqualTo "") exitWith {};
				private _weaponCfg = configFile >> "CfgWeapons" >> _weapon;
				private _muzzle = configName (_weaponCfg >> (getArray (_weaponCfg >> "muzzles") select 1));
				private _item = "";
				{
					if (_x in compatibleMagazines [_weapon, _muzzle]) exitWith { _item = _x};
				} forEach (primaryWeaponMagazine player);
				
				["UpdateItemAdd",[_index,_item,0]] call SCRT_fnc_arsenal_loadoutArsenal;
				["ListSelectCurrent",[_display,_index,_item]] call SCRT_fnc_arsenal_loadoutArsenal;
			};
			case IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG;
			case IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL;
			case IDC_RSCDISPLAYARSENAL_TAB_CARGOTHROW;
			case IDC_RSCDISPLAYARSENAL_TAB_CARGOPUT;
			case IDC_RSCDISPLAYARSENAL_TAB_CARGOMISC:{
				private _ctrlListUniform = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_UNIFORM);
				private _ctrlListVest = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_VEST);
				private _ctrlListBackPack = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_BACKPACK);

				private _items = switch true do {
					case (ctrlEnabled _ctrlListUniform): {uniformItems player;};
					case (ctrlEnabled _ctrlListVest): {vestItems player;};
					case (ctrlEnabled _ctrlListBackPack): {backpackItems player;};
					default {[];};
				};

				private _itemsUnique = _items select {
					private _type = _x call jn_fnc_arsenal_itemType;
					_type isEqualTo _index || {_type isEqualTo IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL && {_index == IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG}}
				};

				if(_index == IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG)then{
					{
						{
							if([_itemsUnique, _x] call _arrayContains)then{
								["UpdateItemAdd",[_index,_x,0]] call SCRT_fnc_arsenal_loadoutArsenal;
							}
						} forEach (getArray (configFile >> "cfgweapons" >> _x >> "magazines"));
					}forEach [primaryWeapon player, secondaryWeapon player, handgunWeapon player];
				}else{
					{
						["UpdateItemAdd",[_index,_x,0]] call SCRT_fnc_arsenal_loadoutArsenal;
					} forEach _itemsUnique;
				}
			};
		};

		["UpdateListGui",[ _display,_ctrlList,_index]] call SCRT_fnc_arsenal_loadoutArsenal;

		private _ctrFrameRight = _display displayCtrl IDC_RSCDISPLAYARSENAL_FRAMERIGHT;
		private _ctrBackgroundRight = _display displayCtrl IDC_RSCDISPLAYARSENAL_BACKGROUNDRIGHT;

		{
			private _idc = _x;
			private _active = _idc == _index;
			{
				_ctrlList = _display displayCtrl (_x + _idc);
				_ctrlList ctrlEnable _active;
				_ctrlList ctrlSetFade ([1,0] select _active);
				_ctrlList ctrlCommit FADE_DELAY;
			} forEach [IDC_RSCDISPLAYARSENAL_LIST,IDC_RSCDISPLAYARSENAL_LISTDISABLED,IDC_RSCDISPLAYARSENAL_SORT];

			private _ctrlTab = _display displayCtrl (IDC_RSCDISPLAYARSENAL_TAB + _idc);
			_ctrlTab ctrlEnable (!_active && ctrlFade _ctrlTab == 0);

			if (_active) then {
				_ctrlList = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _idc);
				private _ctrlLineTabRight = _display displayCtrl IDC_RSCDISPLAYARSENAL_LINETABRIGHT;
				_ctrlLineTabRight ctrlSetFade 0;
				private _ctrlTabPos = ctrlPosition _ctrlTab;
				private _ctrlLineTabPosX = (ctrlPosition _ctrlList select 0) + (ctrlPosition _ctrlList select 2);
				private _ctrlLineTabPosY = (_ctrlTabPos select 1);
				_ctrlLineTabRight ctrlSetPosition [
					_ctrlLineTabPosX,
					_ctrlLineTabPosY,
					safeZoneX + safeZoneW - _ctrlLineTabPosX,//(_ctrlTabPos select 0) - _ctrlLineTabPosX + 0.01,
					ctrlPosition _ctrlTab select 3
				];
				_ctrlLineTabRight ctrlCommit 0;
				if (_searchReset) then { ctrlSetFocus _ctrlList };

				private _ctrlLoadCargo = _display displayCtrl IDC_RSCDISPLAYARSENAL_LOADCARGO;
				private _ctrlListPos = ctrlPosition _ctrlList;
				_ctrlListPos set [3,(_ctrlListPos select 3) + (ctrlPosition _ctrlLoadCargo select 3)];
				{
					_x ctrlSetPosition _ctrlListPos;
					_x ctrlCommit 0;
				} forEach [_ctrFrameRight,_ctrBackgroundRight];

				if (
					_idc in [
						IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG,
						IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL,
						IDC_RSCDISPLAYARSENAL_TAB_CARGOTHROW,
						IDC_RSCDISPLAYARSENAL_TAB_CARGOPUT,
						IDC_RSCDISPLAYARSENAL_TAB_CARGOMISC
					]
				) then {
					//to reselect same right-tab when switching between uniform vest backpack
					uiNamespace setVariable ["jna_lastCargoListSelected", _idc];

					//--- Update counts for all items in the list
					private _container = switch true do {
						case (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_UNIFORM))): {uniformContainer player};
						case (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_VEST))): {vestContainer player};
						case (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_BACKPACK))): {backpackContainer player};
						default {objNull};
					};

					private _items = if (!isNull _container) then {
						if(_idc == IDC_RSCDISPLAYARSENAL_TAB_CARGOMISC)then{
							itemCargo _container;
						} else {
							magazinesAmmoCargo _container;
						};
					} else {
						[];
					};

					for "_l" from 0 to ((lnbSize _ctrlList select 0) - 1) do {
						private _dataStr = _ctrlList lnbData [_l,0];
						private _data = call compile _dataStr;
						private _item = _data select 0;
						private _amount = 0;
						{
							private _itemX = if(_idc == IDC_RSCDISPLAYARSENAL_TAB_CARGOMISC)then{_x}else{_x select 0};
							private _amountX = if(_idc == IDC_RSCDISPLAYARSENAL_TAB_CARGOMISC)then{1}else{_x select 1};
							if(_itemX == _item)then{
								_amount = _amount + _amountX;
							}
						} forEach _items;

						_ctrlList lnbSetText [[_l,2],str (_amount)];
					};
					["SelectItemRight",[_display,_ctrlList,_idc]] call SCRT_fnc_arsenal_loadoutArsenal;
				};
			};

			private _ctrlIcon = _display displayCtrl (IDC_RSCDISPLAYARSENAL_ICON + _idc);
			//_ctrlIcon ctrlenable false;
			_ctrlIcon ctrlShow _active;
			_ctrlIcon ctrlEnable (!_active && ctrlFade _ctrlTab == 0);

			private _ctrlIconBackground = _display displayCtrl (IDC_RSCDISPLAYARSENAL_ICONBACKGROUND + _idc);
			_ctrlIconBackground ctrlShow _active;
		} forEach [IDCS_RIGHT];
		["SearchUpdateVisibility",[_display]] call SCRT_fnc_arsenal_loadoutArsenal;
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "CreateListAll":{
		_params params ["_display"];
		private _inventory_box_all = jna_dataList;
		{
			private _inventory_box = _x;
			private _index = _foreachindex;
			if(_index in [IDCS_LEFT])then{
				private _ctrlList = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _index);
				lbClear _ctrlList;
				//create list with avalable items
				["CreateList",[_display,_index,_inventory_box]] call SCRT_fnc_arsenal_loadoutArsenal;
			};
		} forEach _inventory_box_all;
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "ListCurSel":{
		_params params ["_index"];

		private _return = switch _index do {
			case IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON: {
				primaryWeapon player;
			};
			case IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON: {
				secondaryWeapon player;
			};
			case IDC_RSCDISPLAYARSENAL_TAB_HANDGUN: {
				handgunWeapon player;
			};
			case IDC_RSCDISPLAYARSENAL_TAB_UNIFORM: {
				uniform player;
			};
			case IDC_RSCDISPLAYARSENAL_TAB_VEST: {
				vest player;
			};
			case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK: {
				backpack player;
			};
			case IDC_RSCDISPLAYARSENAL_TAB_HEADGEAR: {
				headgear player;
			};
			case IDC_RSCDISPLAYARSENAL_TAB_GOGGLES: {
				goggles player;
			};
			case IDC_RSCDISPLAYARSENAL_TAB_NVGS: {
				hmd player;
			};
			case IDC_RSCDISPLAYARSENAL_TAB_BINOCULARS: {
				binocular player;
			};
			case IDC_RSCDISPLAYARSENAL_TAB_RADIO:{
				private _return1 = "";
				{
					if(_index == _x call jn_fnc_arsenal_itemType)exitWith{_return1 = _x};
				}forEach assignedItems player;

				//TFAR FIX
				private _radioName = getText(configFile >> "CfgWeapons" >> _return1 >> "tf_parent");
				if(_radioName isNotEqualTo "")then{_return1 = _radioName};

				_return1;

				//ACRE FIX
				_radioName = getText(configFile >> "CfgVehicles" >> _return1 >> "acre_baseClass");
				if(_radioName isNotEqualTo "")then{_return1 = _radioName};

				_return1;

			};
			case IDC_RSCDISPLAYARSENAL_TAB_MAP;
			case IDC_RSCDISPLAYARSENAL_TAB_GPS;
			case IDC_RSCDISPLAYARSENAL_TAB_COMPASS;
			case IDC_RSCDISPLAYARSENAL_TAB_WATCH:{
				private _return1 = "";
				{
					if(_index == _x call jn_fnc_arsenal_itemType)exitWith{_return1 = _x};
				}forEach assignedItems player;
				_return1;
			};
			case IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG;
			case IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG2;
			case IDC_RSCDISPLAYARSENAL_TAB_ITEMOPTIC;
			case IDC_RSCDISPLAYARSENAL_TAB_ITEMACC;
			case IDC_RSCDISPLAYARSENAL_TAB_ITEMMUZZLE;
			case IDC_RSCDISPLAYARSENAL_TAB_ITEMBIPOD: {
				private _weapon = switch true do {
					case (ctrlEnabled (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON)): { primaryWeapon player };
					case (ctrlEnabled (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON)): { secondaryWeapon player };
					case (ctrlEnabled (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_HANDGUN)): { handgunWeapon player };
				};
				private _weaponItems = weaponsItems player select { _x select 0 isEqualTo _weapon } select 0;

				private _return1 = switch (_index) do {
					case IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG: { _weaponItems select 4 };
					case IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG2: { _weaponItems select 5 };
					case IDC_RSCDISPLAYARSENAL_TAB_ITEMOPTIC: { _weaponItems select 3 };
					case IDC_RSCDISPLAYARSENAL_TAB_ITEMACC: { _weaponItems select 2 };
					case IDC_RSCDISPLAYARSENAL_TAB_ITEMMUZZLE: { _weaponItems select 1 };
					case IDC_RSCDISPLAYARSENAL_TAB_ITEMBIPOD: { _weaponItems select 6 };
				};
				if (_return1 isEqualType []) then { 
					_return1 = if (count _return1 > 0) then { _return1 select 0 } else { "" };
				};
				_return1;
			};
		};
		_return;
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "ListSelectCurrent":{
		_params params ["_display","_index","_item"];
		private _ctrlList = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _index);


		if(isNil "_item")then{
			_item = ["ListCurSel",[_index]] call SCRT_fnc_arsenal_loadoutArsenal;
		};

		for "_l" from 0 to (lbSize _ctrlList - 1) do {
			private _dataStr = _ctrlList lbData _l;
			private _data = call compile _dataStr;
			private _item_l = _data select 0;
			if (_item isEqualTo _item_l) exitWith {
				_ctrlList lbSetCurSel _l;
			};
		};
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "CreateList":{
		_params params ["_display","_index","_orgInventory"];
		private _ctrlList = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _index);
		private _type = (ctrlType _ctrlList == 102);
		if _type then{
			lnbClear _ctrlList;
		}else{
			lbClear _ctrlList;

			// add empty
			if!(
			_index in [
				IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG,
				IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL,
				IDC_RSCDISPLAYARSENAL_TAB_CARGOTHROW,
				IDC_RSCDISPLAYARSENAL_TAB_CARGOPUT,
				IDC_RSCDISPLAYARSENAL_TAB_CARGOMISC
			])then{

				//add empty
				private _emptyString =  ("            Qty:    Name:          <Empty>");
				if(
					_index in [
						IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON,
						IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON,
						IDC_RSCDISPLAYARSENAL_TAB_HANDGUN
					]
				)then{
					_emptyString = ("           ") + _emptyString; //little longer for bigger icons
				};
				private _lbAdd = _ctrlList lbAdd _emptyString;
				private _data = str ["",0,""];
				_ctrlList lbSetData [_lbAdd,_data];
			};
		};

		// * Filter primary and secondary weapons available according to unit type / class, all items to what's unlocked
		private _inventory = +_orgInventory;
		_inventory = switch (_index) do {
			// If item is in A3A_rebelGear, it should already be unlocked or its qty should be > jna_minItemMember select _index
			case (IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON): {
				if !(limitWeaponsByUnitType) exitWith { _inventory select { (_x select 1) == -1 || {minWeaps < 0 && {(_x select 1) >= ([_index, _x select 0] call _minItemsMember)}} } };
				private _loadoutName = currentRebelLoadout call SCRT_fnc_misc_getLoadoutName;
				switch (_loadoutName) do {
					case ("MACHINEGUNNER"): { 
						_inventory select { (_x select 0) in (A3A_rebelGear get "MachineGuns") }
					};
					case ("STATICCREW");
					case ("MEDIC"): {
						_inventory select { (_x select 0) in (A3A_rebelGear get "SMGs") }
					};
					case ("GRENADIER"): {
						_inventory select { (_x select 0) in (A3A_rebelGear get "GrenadeLaunchers") }
					};
					case ("SNIPER"): {
						_inventory select { (_x select 0) in (A3A_rebelGear get "SniperRifles") }
					};
					default {
						_inventory select { (_x select 0) in ((A3A_rebelGear get "Rifles") + (A3A_rebelGear get "SMGs") + (A3A_rebelGear get "Shotguns")) }
					};
				};
			};
			case (IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON): {
				if !(limitWeaponsByUnitType) exitWith { _inventory select { (_x select 1) == -1 || {minWeaps < 0 && {(_x select 1) >= ([_index, _x select 0] call _minItemsMember)}} } };
				private _loadoutName = currentRebelLoadout call SCRT_fnc_misc_getLoadoutName;
				switch (_loadoutName) do {
					case ("RIFLEMAN"): {
						_inventory select { (_x select 0) in (A3A_rebelGear get "RocketLaunchers") && {(_x select 0) in (missionNamespace getVariable "allDisposable")} }
					};
					case ("LAT"): {
						_inventory select { (_x select 0) in (A3A_rebelGear get "RocketLaunchers") }
					};
					case ("AT"): {
						_inventory select { (_x select 0) in ((A3A_rebelGear get "RocketLaunchers") + (A3A_rebelGear get "MissileLaunchersAT")) }
					};
					case ("AA"): {
						_inventory select { (_x select 0) in (A3A_rebelGear get "MissileLaunchersAA") }
					};
					default { [] };
				};
			};
			case (IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG);
			case (IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG2);
			case (IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG);
			case (IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL): {
				_inventory select { (_x select 1) == -1 || {minWeaps < 0 && {(_x select 1) >= ([_index, _x select 0] call _minItemsMember)}} }
			};

			default {
				// item unlocked (qty == -1) OR (unlocks disabled AND item qty more than min items)
				_inventory select { (_x select 1) == -1 || {minWeaps < 0 && {(_x select 1) >= ([_index, _x select 0] call _minItemsMember)}} }
			};
		};
		if (_index isEqualTo 0 && {_inventory isEqualTo []}) then {
			_inventory = _orgInventory select { (_x select 0) in flatten (A3A_faction_reb get "initialRebelEquipment") }
		};

		//fill
		{
			private _item = _x select 0;
			private _amount = _x select 1;
			["CreateItem", [_display,_ctrlList,_index,_item,_amount,true]] call SCRT_fnc_arsenal_loadoutArsenal;
		} forEach _inventory;

		//TODO better sorting of scopes gray items?
		["ListSort",[_display,_index]] call SCRT_fnc_arsenal_loadoutArsenal;
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "ListSort":{
		_params params ["_display","_index"];
		private _ctrlList = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _index);
		private _type = (ctrlType _ctrlList == 102);
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "UpdateListGui":{
		_params params ["_display","_ctrlList","_index"];

		private _type = (ctrlType _ctrlList == 102);
		private _rows = if _type then{ (lnbSize _ctrlList select 0) - 1}else{lbSize _ctrlList - 1};
		for "_l" from 0 to _rows do {
			["UpdateItemGui",[_display,_ctrlList,_index,_l]] call SCRT_fnc_arsenal_loadoutArsenal;
		};
	};

	///////////////////////////////////////////////////////////////////////////////////////////  GLOBAL
	case "UpdateItemAdd":{
		_params params ["_index","_item","_amount",["_updateDataList",false]];

		//update datalist
		if(_updateDataList) then {
			jna_dataList set [_index, [jna_dataList select _index, [_item, _amount]] call jn_fnc_arsenal_addToArray];
		};

		private _display =  uiNamespace getVariable ["arsenalDisplay","No display"];

		if (typeName _display == "STRING") exitWith {};
		if(str _display isEqualTo "No display")exitWith{};

		if(_item isEqualTo "")exitWith{};

		if(_index == IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL)then{
			switch true do {
				case (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG))): { _index = IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG; };
				case (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG))): { _index = IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG; };
				case (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG2))): { _index = IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG2; };
			};
		};

		private _indexList = _index;

		private _ctrlList = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _indexList);
		private _type = (ctrlType _ctrlList == 102);
		private _cursel = if _type then{-1}else{lbCurSel _ctrlList};

		if((_index in [IDCS_RIGHT]) && !(ctrlEnabled _ctrlList)) exitWith{};

		private _l_found = -1;
		private _rowSize = if _type then{((lnbSize _ctrlList select 0) - 1);}else{(lbSize _ctrlList - 1);};
		for "_l" from 0 to _rowSize do {
			private _dataStr = if _type then{_ctrlList lnbData [_l,0]}else{_ctrlList lbData _l};
			private _dataCurrent = call compile _dataStr;
			private _itemCurrent = _dataCurrent select 0;
			private _amountCurrent = _dataCurrent select 1;
			private _displayNameCurrent = _dataCurrent select 2;
			if(_item isEqualTo _itemCurrent)exitWith{
				_l_found = _l;
				if(_amount == -1 || {_amountCurrent == -1})then{
					_amount = -1;
				}else{
					_amount =_amountCurrent + _amount;
				};
				private _data = str [_item,_amount,_displayNameCurrent];
				if _type then{_ctrlList lnbSetData [[_l,0],_data]}else{_ctrlList lbSetData [_l,_data]};
			};
		};


		if(_l_found == -1)then{
			["CreateItem",[_display,_ctrlList,_index,_item,_amount]] call SCRT_fnc_arsenal_loadoutArsenal;
			_l_found = _rowSize + 1;
		};
		["UpdateItemGui",[_display,_ctrlList,_index,_l_found]] call SCRT_fnc_arsenal_loadoutArsenal;
	};

	///////////////////////////////////////////////////////////////////////////////////////////  GLOBAL
	case "UpdateItemRemove":{
		_params params ["_index","_item","_amount",["_updateDataList",false]];

		//update datalist
		if(_updateDataList)then{
			jna_dataList set [_index, [jna_dataList select _index, [_item, _amount]] call jn_fnc_arsenal_removeFromArray];
		};

		private _display =  uiNamespace getVariable ["arsenalDisplay","No display"];

		if (typeName _display == "STRING") exitWith {};
		if(str _display isEqualTo "No display")exitWith{};
		if(_item isEqualTo "")exitWith{};

		if(_index == IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL)then{
			switch true do {
				case (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG))): { _index = IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG; };
				case (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG))): { _index = IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG; };
				case (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG2))): { _index = IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG2; };
			};
		};

		private _indexList = _index;

		private _ctrlList = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _indexList);
		private _type = ctrlType _ctrlList == 102;
		private _cursel = if _type then{-1}else{lbCurSel _ctrlList};

		if((_index in [IDCS_RIGHT]) && !(ctrlEnabled _ctrlList)) exitWith{};

		private _l_found = -1;
		private _rowSize = if _type then{((lnbSize _ctrlList select 0) - 1);}else{(lbSize _ctrlList - 1);};
		for "_l" from 0 to _rowSize do {
			private _dataStr = if _type then{_ctrlList lnbData [_l,0]}else{_ctrlList lbData _l};
			private _dataCurrent = call compile _dataStr;
			private _itemCurrent = _dataCurrent select 0;
			private _amountCurrent = _dataCurrent select 1;
			private _displayNameCurrent = _dataCurrent select 2;
			if(_item isEqualTo _itemCurrent)exitWith{
				_l_found = _l;
				if(_amount == -1)then{
					_amount = 0;//unlimited remove
				}else{
					if(_amountCurrent == -1)then{
						_amount = -1;
					}else{
						_amount = _amountCurrent - _amount;
						if(_amount<0)then{_amount = 0};
					}
				};

				if(_amount == 0 && {
					if _type then{
						(parseNumber (_ctrlList lnbText [_l,2]) == 0);
					}else{
						(_l != _cursel);
					}
				})then{
					if(_type)then{_ctrlList lnbDeleteRow _l;}else{_ctrlList lbDelete _l;};
					if(_cursel > _l)then{
						//reselect item if a item above was removed
						_ctrlList lbSetCurSel (_cursel-1);
					};
				}else{
					private _data = str [_item,_amount,_displayNameCurrent];
					if _type then{_ctrlList lnbSetData [[_l,0],_data]}else{_ctrlList lbSetData [_l,_data]};
					["UpdateItemGui",[_display,_ctrlList,_index,_l_found]] call SCRT_fnc_arsenal_loadoutArsenal;
				};
			};
		};
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "CreateItem":{
		_params params ["_display","_ctrlList","_index","_item","_amount",["_rebuild", false]];
		if (_item isEqualTo "") exitWith {};

		private _xCfg = switch _index do {
			case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK:	{configFile >> "cfgvehicles" 	>> _item};
			case IDC_RSCDISPLAYARSENAL_TAB_GOGGLES:		{configFile >> "cfgglasses" 	>> _item};
			case IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG;
			case IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG2;
			case IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG;
			case IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL;
			case IDC_RSCDISPLAYARSENAL_TAB_CARGOTHROW;
			case IDC_RSCDISPLAYARSENAL_TAB_CARGOPUT: 	{configFile >> "cfgmagazines" 	>> _item};
			case IDC_RSCDISPLAYARSENAL_TAB_CARGOMISC:	{configFile >> "cfgweapons" 	>> _item};
			default										{configFile >> "cfgweapons" 	>> _item};
		};
		private _displayName = getText (_xCfg >> "displayName");

		// Skip adding item if it's not in the search results
		// (only filtered by search results when rebuilding the list)
		private _searchString = toLower trim ctrlText (_display displayCtrl ([A3A_IDC_SEARCH_RIGHT_EDIT, A3A_IDC_SEARCH_LEFT_EDIT] select (_index in [IDCS_LEFT])));
		if (
			_rebuild && {
			_searchString isNotEqualTo "" && {
			((toLower _displayName) find _searchString) isEqualTo -1 && {
			((toLower _item) find _searchString) isEqualTo -1
		}}}) exitWith {};

		private _dlcName = _xCfg call GETDLC;
		private _data = str [_item,_amount,_displayName,_dlcName];
		private _lbAdd = 0;

		if (ctrlType _ctrlList == 102) then {
			_lbAdd = _ctrlList lnbAddRow ["",_displayName,str 0];
			_ctrlList lnbSetData [[_lbAdd,0],_data];
			_ctrlList lnbSetPicture [[_lbAdd,0],getText (_xCfg >> "picture")];

			private _mass = if(_index == IDC_RSCDISPLAYARSENAL_TAB_CARGOMISC)then{
				getNumber (_xCfg >> "itemInfo" >> "mass");
			}else{
				getNumber (_xCfg >> "mass");
			};
			_ctrlList lnbSetValue [[_lbAdd,0], _mass];

		}else{
			_lbAdd = _ctrlList lbAdd _displayName;
			_ctrlList lbSetData [_lbAdd,_data];
			_ctrlList lbSetPicture [_lbAdd,getText (_xCfg >> "picture")];

			//add magazine icon to weapons
			if(_index in [
				IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON,
				IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON,
				IDC_RSCDISPLAYARSENAL_TAB_HANDGUN
			])then{
				private _ammo_logo = getText(configFile >> "RscDisplayArsenal" >> "Controls" >> "TabCargoMag" >> "text");
				_ctrlList lbSetPictureRight [_lbAdd,_ammo_logo];
				_xCfg call ADDMODICON;
			};

			if(_index in [
				IDC_RSCDISPLAYARSENAL_TAB_UNIFORM,
				IDC_RSCDISPLAYARSENAL_TAB_VEST,
				IDC_RSCDISPLAYARSENAL_TAB_BACKPACK,
				IDC_RSCDISPLAYARSENAL_TAB_HEADGEAR,
				IDC_RSCDISPLAYARSENAL_TAB_GOGGLES,
				IDC_RSCDISPLAYARSENAL_TAB_NVGS,
				IDC_RSCDISPLAYARSENAL_TAB_BINOCULARS,
				IDC_RSCDISPLAYARSENAL_TAB_MAP,
				IDC_RSCDISPLAYARSENAL_TAB_GPS,
				IDC_RSCDISPLAYARSENAL_TAB_RADIO,
				IDC_RSCDISPLAYARSENAL_TAB_COMPASS,
				IDC_RSCDISPLAYARSENAL_TAB_WATCH
			])then{
				_xCfg call ADDMODICON;
			};

			//grayout attachments
			if(_index in [
				IDC_RSCDISPLAYARSENAL_TAB_ITEMOPTIC,
				IDC_RSCDISPLAYARSENAL_TAB_ITEMACC,
				IDC_RSCDISPLAYARSENAL_TAB_ITEMMUZZLE,
				IDC_RSCDISPLAYARSENAL_TAB_ITEMBIPOD
			])then{
				private _weapon = switch true do {
					case (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON))): {primaryWeapon player};
					case (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON))): {secondaryWeapon player};
					case (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_HANDGUN))): {handgunWeapon player};
					default {""};
				};
				private _compatibleItems = compatibleItems _weapon;
				if not (({_x == _item} count _compatibleItems > 0) || _item isEqualTo "")exitWith{
					_ctrlList lbSetColor [_lbAdd, [1,1,1,0.25]];
				};
				_xCfg call ADDMODICON;
			};
		};
		//["UpdateItemGui",[_display,_index,_lbAdd]] call SCRT_fnc_arsenal_loadoutArsenal;
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "UpdateItemGui":{
		_params params ["_display","_ctrlList","_index","_l"];

		private _type = (ctrlType _ctrlList == 102);
		private _cursel = lbCurSel _ctrlList;
		private _dataStr = if _type then{_ctrlList lnbData [_l,0]}else{_ctrlList lbData _l};
		private _data = call compile _dataStr;
		private _item = _data select 0;
		private _amount = _data select 1;
		private _displayName = _data select 2;



		//skip empty
		if(_item isEqualTo "")exitWith{};

		//update name with counters and ammocounters (need to be done after sorting)
		//TODO change to define
		private _checkAmount = {
			private["_amount","_suffix","_prefix","_amountString"];
			_amount = _this;


			if(_amount == -1)exitWith{"[   ∞  ]  ";};

			_suffix = "";
			_prefix = "";
			if(_amount > 999)then{
				_amount = round(_amount/1000);_suffix="k";
				_prefix = switch true do{
					case(_amount>=100):{_amount = 99; "";};
					case(_amount>=10):{"";};
					case(_amount>=0):{"0";};
				};
			}else{
				_prefix = switch true do{
					case(_amount>=100):{"";};
					case(_amount>=10):{"0";};
					case(_amount>=0):{"00";};
				};
			};
			("[ " + _prefix + (str _amount) + _suffix + " ]  ");
		};

		//grayout items for non members, right items are done in selectRight
		// Except in the vehicle arsenal, where this function is used for the right items too
		private _grayout = false;
		private _min = [_index, _item] call _minItemsMember;
		private _initialEquipment = FactionGet(reb,"initialRebelEquipment");
		if (_amount <= _min && {_amount != -1 && {!([player] call A3A_fnc_isMember)}}) then{_grayout = true};

		//grayout attachments
		private _isIncompatible = if (_index in [
			IDC_RSCDISPLAYARSENAL_TAB_ITEMOPTIC,
			IDC_RSCDISPLAYARSENAL_TAB_ITEMACC,
			IDC_RSCDISPLAYARSENAL_TAB_ITEMMUZZLE,
			IDC_RSCDISPLAYARSENAL_TAB_ITEMBIPOD
		]) then {
			private _weapon = switch true do {
				case (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON))): {primaryWeapon player};
				case (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON))): {secondaryWeapon player};
				case (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_HANDGUN))): {handgunWeapon player};
				default {""};
			};
			private _compatibleItems = compatibleItems _weapon;

			!({_x == _item} count _compatibleItems > 0 || _item isEqualTo "")
		} else {
			false
		};

		private _color = switch (true) do {
			case (_isIncompatible): {
				INCOMPATIBLE_ITEM_COLOR;
			};
			case (_grayout): {
				FORBIDDEN_ITEM_COLOR;
			};
			case (605 in getArray (configFile >> "CfgWeapons" >> _item >>"ItemInfo" >> "allowedSlots") && {!(_item in allArmoredHeadgear)});
			case (_item in _initialEquipment): {
				INITIAL_EQUIPMENT_COLOR;
			};
			case (_amount <= _min && {_amount != -1}): {
				LIMITED_ITEM_COLOR;
			};
			default {
				DEFAULT_COLOR;
			};
		};

		if _type then {
			_ctrlList lnbSetColor [[_l,1], _color];
			_ctrlList lnbSetColor [[_l,2], _color];
		} else {
			_ctrlList lbSetColor [_l, _color];
		};


		//ammmo icon for weapons
		private _ammo_logo = getText(configFile >> "RscDisplayArsenal" >> "Controls" >> "TabCargoMag" >> "text");
		if _type then{
			private _text = ((_amount call _checkAmount) + _displayName);
			if(_index in [
				IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON,
				IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON,
				IDC_RSCDISPLAYARSENAL_TAB_HANDGUN
			])then{
				_text = "           " + _text;
			};
			_ctrlList lnbSetText [[_l,1],_text];

		}else{
			_ctrlList lbSetText [_l, ((_amount call _checkAmount) + _displayName)];

			//update ammo counter color on weapons
			if(_index in [
				IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON,
				IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON,
				IDC_RSCDISPLAYARSENAL_TAB_HANDGUN
			])then{
				//check how many useable mags there are
				private _ammoTotal = 0;
				//_compatableMagazines = server getVariable [format ["%1_mags", _item],[]];//TODO marker for changed entry
				scopeName "updateWeapon";//TODO marker for changed entry
				private _compatableMagazines = compatibleMagazines _item;

				{
					private ["_amount"];
					private _magName = _x select 0;
					_amount = _x select 1;
					//if(_amount == -1)exitWith{_ammoTotal = -1};//TODO marker for changed entry
					if ([_compatableMagazines, _magName] call _arrayContains) then {
						if (_amount == -1) then {_ammoTotal = -1; breakTo "updateWeapon"};//TODO marker for changed entry
						_ammoTotal = _ammoTotal + _amount;
					}
				} forEach (jna_dataList select IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL);

				//change color;
				private _colorMult = switch (_item call BIS_fnc_itemType select 1) do{
					case "AssaultRifle": {1500};
					case "Handgun": {400};
					case "MachineGun": {4000};
					case "Shotgun": {300};
					case "Rifle": {1500};
					case "SubmachineGun": {800};
					case "SniperRifle": {200};
					default {20};//launchers
				};
				_colorMult = _ammoTotal / _colorMult;
				if(_colorMult > 1 || _ammoTotal == -1)then{_colorMult = 1};
				private _red = -0.6*_colorMult+0.8;
				private _green = 0.6*_colorMult+0.2;
				_ctrlList lbSetPictureRightColorSelected [_l,[_red,_green,0.3,1]];
				_ctrlList lbSetPictureRightColor [_l,[_red,_green,0.3,1]];

				private _strAmount = switch true do {
					case (_amount == 0): {
						localize "STR_A3AP_arsenal_scarcity_0"
					};
					case (_amount > 50): {
						localize "STR_A3AP_arsenal_scarcity_1"
					};
					case (_amount > 10): {
						localize "STR_A3AP_arsenal_scarcity_2"
					};
					case (_amount > 3): {
						localize "STR_A3AP_arsenal_scarcity_3"
					};
					case (_amount > 1): {
						localize "STR_A3AP_arsenal_scarcity_4"
					};
					case (_amount == 1): {
						localize "STR_A3AP_arsenal_scarcity_5"
					};
					case (_amount == -1): {//TODO marker for changed entry
						localize "STR_A3AP_arsenal_scarcity_1"
					};
					default{""};
				};

				private _strAmmo = switch true do {
					case (_colorMult == 0): {
						localize "STR_A3AP_arsenal_scarcity_ammo_0"
					};
					case (_colorMult > 0.9): {
						localize "STR_A3AP_arsenal_scarcity_ammo_1"
					};
					case (_colorMult > 0.2): {
						localize "STR_A3AP_arsenal_scarcity_ammo_2"
					};
					case (_colorMult > 0): {
						localize "STR_A3AP_arsenal_scarcity_ammo_3"
					};
					default{""};
				};

				_ctrlList lbSetTooltip [_l, (_strAmount + _strAmmo)];
			};
		};
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "updateItemInfo": {
		_params params ["_display","_ctrlList","_index"];


		private _cursel = lbCurSel _ctrlList;
		private _type = (ctrlType _ctrlList == 102);
		private _dataStr = if _type then{_ctrlList lnbData [_cursel,0]}else{_ctrlList lbData _cursel};
		private _data = call compile _dataStr;
		private _item = _data select 0;


		//--- Calculate load
		private _ctrlLoad = _display displayCtrl IDC_RSCDISPLAYARSENAL_LOAD;
		_ctrlLoad progressSetPosition load player;

		//update weight
		private _load = switch true do {
			case (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_UNIFORM))): {loadUniform player};
			case (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_VEST))): {loadVest player};
			case (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_BACKPACK))): {loadBackpack player};
			default {0};
		};

		private _ctrlLoadCargo = _display displayCtrl IDC_RSCDISPLAYARSENAL_LOADCARGO;
		_ctrlLoadCargo progressSetPosition _load;

		private _itemCfg = switch _index do {
			case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK:	{configFile >> "cfgvehicles" >> _item};
			case IDC_RSCDISPLAYARSENAL_TAB_GOGGLES:		{configFile >> "cfgglasses" >> _item};
			case IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG;
			case IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG2;
			case IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG;
			case IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL;
			case IDC_RSCDISPLAYARSENAL_TAB_CARGOTHROW;
			case IDC_RSCDISPLAYARSENAL_TAB_CARGOPUT;
			case IDC_RSCDISPLAYARSENAL_TAB_CARGOMISC:	{configFile >> "cfgmagazines" >> _item};
			default										{configFile >> "cfgweapons" >> _item};
		};

		["ShowItemInfo",[_itemCfg, _index]] call SCRT_fnc_arsenal_loadoutArsenal;
		["ShowItemStats",[_itemCfg, _index]] call SCRT_fnc_arsenal_loadoutArsenal;
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "SelectItem": {
		_params params ["_display","_ctrlList","_index"];

		private _cursel = lbCurSel _ctrlList;
		private _type = (ctrlType _ctrlList == 102);
		private _dataStr = if _type then{_ctrlList lnbData [_cursel,0]}else{_ctrlList lbData _cursel};
		private _data = call compile _dataStr;
		private _item = _data select 0;
		private _amount = _data select 1;
		private _displayName = _data select 2;

		private _oldItem = "";

		private _ctrlListPrimaryWeapon = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON);
		private _ctrlListSecondaryWeapon = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON);
		private _ctrlListHandgun = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_HANDGUN);

		// Prevent equipping item when there aren't any left
		if (_amount == 0 and _item != "") exitWith{
			if(missionNamespace getVariable ["jna_reselect_item",true])then{//prefent loop when unavalable item was worn and a other unavalable item was selected
				missionNamespace setVariable ["jna_reselect_item",false];
				["ListSelectCurrent",[_display,_index]] call SCRT_fnc_arsenal_loadoutArsenal;
				missionNamespace setVariable ["jna_reselect_item",true];
			};
		};

		//check if weapon is unlocked
		private _min = [_index, _item] call _minItemsMember;
		if ((_amount <= _min) && {_amount != -1 AND {_item !="" && {!_type}}}) exitWith {
			['showMessage',[_display, (localize "STR_antistasi_dialogs_hq_button_rebel_set_loadout_unlocked_items")]] call SCRT_fnc_arsenal_loadoutArsenal;

			//reset _cursel
			if(missionNamespace getVariable ["jna_reselect_item",true])then{//prefent loop when unavalable item was worn and a other unavalable item was selected
				missionNamespace setVariable ["jna_reselect_item",false];
				["ListSelectCurrent",[_display,_index]] call SCRT_fnc_arsenal_loadoutArsenal;
				missionNamespace setVariable ["jna_reselect_item",true];
			};
		};

		switch _index do {
			case IDC_RSCDISPLAYARSENAL_TAB_UNIFORM;
			case IDC_RSCDISPLAYARSENAL_TAB_VEST;
			case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK: {
				_oldItem = switch _index do{
					case IDC_RSCDISPLAYARSENAL_TAB_UNIFORM:{ uniform player;};
					case IDC_RSCDISPLAYARSENAL_TAB_VEST:{ vest player;};
					case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK:{ backpack player;};
				};

				if (_oldItem != _item) then {

					private _container = switch _index do{
						case IDC_RSCDISPLAYARSENAL_TAB_UNIFORM:{uniformContainer player;};
						case IDC_RSCDISPLAYARSENAL_TAB_VEST:{vestContainer player;};
						case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK:{ backpackContainer player;};
					};

					private _magazines = magazinesAmmoCargo _container;

					private _items = [""] + (itemCargo _container);
					{
						_items append [
							(_x select 0), //weapon
							(_x select 1), //attachments
							(_x select 2),
							(_x select 3),
							(_x select 5)  //bipod
						];
					} forEach (weaponsItemsCargo _container);
					_items = _items - [""];


					//remove container
					switch _index do{
						case IDC_RSCDISPLAYARSENAL_TAB_UNIFORM:{removeUniform player;};
						case IDC_RSCDISPLAYARSENAL_TAB_VEST:{removeVest player;};
						case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK:{removeBackpack player;};
					};

					[_index, _oldItem] call jn_fnc_arsenal_addItem;

					if (_item != "") then{
						switch _index do{
							case IDC_RSCDISPLAYARSENAL_TAB_UNIFORM:{
								player forceAddUniform _item;
							};
							case IDC_RSCDISPLAYARSENAL_TAB_VEST:{
								player addVest _item;
							};
							case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK: {
								player addBackpack _item;
								//Some glitchy backpacks aren't empty. Make sure they are. NO FREE ITEMS.
								clearAllItemsFromBackpack player;
							};
						};



						//container changed
						_container = switch _index do{
							case IDC_RSCDISPLAYARSENAL_TAB_UNIFORM:{ uniformContainer player;};
							case IDC_RSCDISPLAYARSENAL_TAB_VEST:{vestContainer player;};
							case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK:{backpackContainer player;};
						};

						[_index, _item] call jn_fnc_arsenal_removeItem;
					};
					{
						private _canAdd = switch _index do{
							case IDC_RSCDISPLAYARSENAL_TAB_UNIFORM:{player canAddItemToUniform _x;};
							case IDC_RSCDISPLAYARSENAL_TAB_VEST:{player canAddItemToVest _x;};
							case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK:{player canAddItemToBackpack _x;};
						};
						if(_canAdd)then{
							switch _index do{
								case IDC_RSCDISPLAYARSENAL_TAB_UNIFORM:{player addItemToUniform _x;};
								case IDC_RSCDISPLAYARSENAL_TAB_VEST:{player addItemToVest _x;};
								case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK:{player addItemToBackpack _x;};
							};

						}else{
							private _indexItem = _x call jn_fnc_arsenal_itemType;
							if!(_indexItem in [
							   IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG,
							   IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL,
							   IDC_RSCDISPLAYARSENAL_TAB_CARGOTHROW,
							   IDC_RSCDISPLAYARSENAL_TAB_CARGOPUT
							])then{
								[_indexItem, _x] call jn_fnc_arsenal_addItem;
							};
						};
					} forEach _items;

					//add back ammo, if possible
					{
						private _magazine = _x select 0;
						private _count = _x select 1;

						private _canAdd = switch _index do{
							case IDC_RSCDISPLAYARSENAL_TAB_UNIFORM:{player canAddItemToUniform _magazine;};
							case IDC_RSCDISPLAYARSENAL_TAB_VEST:{player canAddItemToVest _magazine;};
							case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK:{player canAddItemToBackpack _magazine;};
						};
						if(_canAdd)then{
							_container addMagazineAmmoCargo [_magazine,1,_count];
						}else{
							private _indexItem = _magazine call jn_fnc_arsenal_itemType;
							[_indexItem, _magazine, _count] call jn_fnc_arsenal_addItem;
						};
					}forEach _magazines;

				};
				private _lastCargoListSelected = uiNamespace getVariable ["jna_lastCargoListSelected", IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG];
				['TabSelectRight',[_display,IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG]] call SCRT_fnc_arsenal_loadoutArsenal;
			};
			case IDC_RSCDISPLAYARSENAL_TAB_HEADGEAR: {
				_oldItem = headgear player;
				if (_oldItem != _item) then {
					removeHeadgear player;
					[_index, _oldItem] call jn_fnc_arsenal_addItem;
					if (_item != "") then{
						player addHeadgear _item;
						[_index, _item]call jn_fnc_arsenal_removeItem;
					};
				};

			};
			case IDC_RSCDISPLAYARSENAL_TAB_GOGGLES: {
				_oldItem = goggles player;
				if (_oldItem != _item) then {
					removeGoggles player;
					[_index, _oldItem] call jn_fnc_arsenal_addItem;
					if (_item != "") then{
						player addGoggles _item;
						[_index, _item]call jn_fnc_arsenal_removeItem;
					};
				};
			};
			case IDC_RSCDISPLAYARSENAL_TAB_NVGS:{
				_oldItem = hmd player;
				if (_oldItem != _item) then {
					player removeWeaponGlobal _oldItem;
					[_index, _oldItem] call jn_fnc_arsenal_addItem;
					if (_item != "") then{
						player addWeapon _item;
						[_index, _item]call jn_fnc_arsenal_removeItem;
					};
				};
			};
			case IDC_RSCDISPLAYARSENAL_TAB_BINOCULARS: {
				_oldItem = binocular player;
				if (_oldItem != _item) then {
					player removeWeaponGlobal _oldItem;
					[_index,_oldItem] call jn_fnc_arsenal_addItem;
					if (_item != "") then{
						player addWeapon _item;
						private _magazines = getArray (configFile >> "cfgweapons" >> _item >> "magazines");
						if (_magazines isNotEqualTo []) then {
							private _mag = (_magazines select 0);
							if([jna_dataList select IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL, _mag] call jn_fnc_arsenal_itemCount > 0)then{
								if((player canAddItemToUniform _mag)||(player canAddItemToVest _mag)||(player canAddItemToBackpack _mag))then{
									player addMagazine _mag;
									[IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL, _mag]call jn_fnc_arsenal_removeItem;
								}else{
									titleText["I can't take batteries, I have no space for it", "PLAIN"];
								};
							}else{
								titleText["Shit there are no more batteries", "PLAIN"];
							};
						};
						[_index, _item]call jn_fnc_arsenal_removeItem;
					};
				};
			};
			case IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON;
			case IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON;
			case IDC_RSCDISPLAYARSENAL_TAB_HANDGUN: {
				_oldItem = switch _index do {
					case IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON: {primaryWeapon player};
					case IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON: {secondaryWeapon player};
					case IDC_RSCDISPLAYARSENAL_TAB_HANDGUN: {handgunWeapon player};
					default {""};
				};

				if (_oldItem != _item) then {
					private _oldAttachments = switch _index do {
						case IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON: {primaryWeaponItems player};
						case IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON: {secondaryWeaponItems player};
						case IDC_RSCDISPLAYARSENAL_TAB_HANDGUN: {handgunItems player};
						default {""};
					};
					_oldAttachments = _oldAttachments - [""];

					//remove magazines
					private _oldMagazines = magazinesAmmoFull player;//["30Rnd_65x39_caseless_mag",30,false,-1,"Uniform"]
					private _loadout = getUnitLoadout player;
					{player removeMagazineGlobal _x} forEach magazines player;


					//remove weapon
					player removeWeaponGlobal _oldItem;
					[_index, _oldItem] call jn_fnc_arsenal_addItem;

					//add new weapon
					if (_item != "") then {
						//give player new weapon
						[player,_item,0] call bis_fnc_addweapon;
						[_index, _item]call jn_fnc_arsenal_removeItem;

						//Remove any attachments that spawn *with* the weapon.
						switch _index do {
							case IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON: {removeAllPrimaryWeaponItems player};
							case IDC_RSCDISPLAYARSENAL_TAB_HANDGUN: {removeAllHandgunItems player};
						};

						//try adding back attachments
						{
							switch _index do {
								case IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON: {player addPrimaryWeaponItem _x};
								case IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON: {player addSecondaryWeaponItem _x};
								case IDC_RSCDISPLAYARSENAL_TAB_HANDGUN: {player addHandgunItem _x};
								default {""};
							};
						}forEach _oldAttachments;

					};

					//re-add magazines
					private _loadoutNew = getUnitLoadout player;
					_loadout set[_index, _loadoutNew select _index];
					player setUnitLoadout _loadout;
					private _oldCompatableMagazines = compatibleMagazines _oldItem;
					private _newCompatableMagazines = compatibleMagazines _item;
					{
						private _magazine = _x select 0;
						_amount = _x select 1;
						private _loaded = _x select 2;
						private _location = _x select 3;
						if _loaded then{
							if	((_location == 1 && _index == IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON) ||
								(_location == 4 && _index == IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON) ||
								(_location == 2 && _index == IDC_RSCDISPLAYARSENAL_TAB_HANDGUN))
							then{
								player addWeaponItem [_item,[_magazine,_amount]];
							};
						}else{
							if([_oldCompatableMagazines, _magazine] call _arrayContains)then{
								if!([_newCompatableMagazines, _magazine] call _arrayContains)then{
									player removeMagazineGlobal _magazine;
								};
							};
						};
					}forEach _oldMagazines;

					{ _x resize 2 } forEach _oldMagazines;
					private _newMagazines = magazinesAmmoFull player;
					{ _x resize 2 } forEach _newMagazines;
					private _updateMagazineList = [];
					{
						private _magazine = _x select 0;
						_amount = _x select 1;
						private _indexItem = _magazine call jn_fnc_arsenal_itemType;

						[_indexItem, _magazine, _amount] call jn_fnc_arsenal_addItem;
					}forEach(_oldMagazines - _newMagazines);

					private _newAttachments = switch _index do {
						case IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON: {primaryWeaponItems player};
						case IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON: {secondaryWeaponItems player};
						case IDC_RSCDISPLAYARSENAL_TAB_HANDGUN: {handgunItems player};
						default {""};
					};
					_newAttachments = _newAttachments - [""];

					//save and load attachments
					{
						private["_idcList","_type"];
						_type = _x call bis_fnc_itemType;
						_idcList = switch (_type select 1) do {
							case "AccessoryMuzzle": {IDC_RSCDISPLAYARSENAL_TAB_ITEMMUZZLE};
							case "AccessoryPointer": {IDC_RSCDISPLAYARSENAL_TAB_ITEMACC};
							case "AccessorySights": {IDC_RSCDISPLAYARSENAL_TAB_ITEMOPTIC};
							case "AccessoryBipod": {IDC_RSCDISPLAYARSENAL_TAB_ITEMBIPOD};
							default {-1};
						};
						if(_idcList != -1)then{[_idcList, _x] call jn_fnc_arsenal_addItem};
					}forEach _oldAttachments - _newAttachments;
					{
						private["_idcList","_type"];
						_type = _x call bis_fnc_itemType;
						_idcList = switch (_type select 1) do {
							case "AccessoryMuzzle": {IDC_RSCDISPLAYARSENAL_TAB_ITEMMUZZLE};
							case "AccessoryPointer": {IDC_RSCDISPLAYARSENAL_TAB_ITEMACC};
							case "AccessorySights": {IDC_RSCDISPLAYARSENAL_TAB_ITEMOPTIC};
							case "AccessoryBipod": {IDC_RSCDISPLAYARSENAL_TAB_ITEMBIPOD};
							default {-1};
						};
						if(_idcList != -1)then{[_idcList, _x] call jn_fnc_arsenal_removeItem};
					}forEach _newAttachments - _oldAttachments;

					['TabSelectRight',[_display,IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG]] call SCRT_fnc_arsenal_loadoutArsenal;
				};
			};
			case IDC_RSCDISPLAYARSENAL_TAB_MAP;
			case IDC_RSCDISPLAYARSENAL_TAB_GPS;
			case IDC_RSCDISPLAYARSENAL_TAB_RADIO;
			case IDC_RSCDISPLAYARSENAL_TAB_COMPASS;
			case IDC_RSCDISPLAYARSENAL_TAB_WATCH: {
				_oldItem = "";
				{
					if(_index == (_x call jn_fnc_arsenal_itemType))exitWith{
						_oldItem = _x;
					};
				}forEach assignedItems player;

				//TFAR FIX
				private _OldItemUnequal = _oldItem;
				if(_index == IDC_RSCDISPLAYARSENAL_TAB_COMPASS)then{
					private _radioName = getText(configFile >> "CfgWeapons" >> _oldItem >> "tf_parent");
					if(_radioName isNotEqualTo "")exitWith{
						_OldItemUnequal = _radioName;
					};
				};

				//ACRE FIX
				_OldItemUnequal = _oldItem;
				if(_index == IDC_RSCDISPLAYARSENAL_TAB_COMPASS)then{
					private _radioName = getText(configFile >> "CfgVehicles" >> _oldItem >> "acre_baseClass");
					if(_radioName isNotEqualTo "")exitWith{
						_OldItemUnequal = _radioName;
					};
				};

				if (_oldItem != _item) then {
					player unassignItem _OldItemUnequal;
					player removeItem _OldItemUnequal;
					[_index, _oldItem] call jn_fnc_arsenal_addItem;
					if (_item != "") then {
						player linkItem _item;
						[_index, _item]call jn_fnc_arsenal_removeItem;
					};
				};
			};
			case IDC_RSCDISPLAYARSENAL_TAB_ITEMOPTIC;
			case IDC_RSCDISPLAYARSENAL_TAB_ITEMACC;
			case IDC_RSCDISPLAYARSENAL_TAB_ITEMMUZZLE;
			case IDC_RSCDISPLAYARSENAL_TAB_ITEMBIPOD: {

				private _weapon = switch true do {
					case (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON))): {primaryWeapon player};
					case (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON))): {secondaryWeapon player};
					case (ctrlEnabled (_display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + IDC_RSCDISPLAYARSENAL_TAB_HANDGUN))): {handgunWeapon player};
					default {""};
				};

				//prevent selecting grey items, needs to be this complicated because bis_fnc_compatibleItems returns some crap resolts like optic_aco instead of Optic_Aco
				private _compatibleItems = compatibleItems _weapon;
				if not (({_x == _item} count _compatibleItems > 0) || _item isEqualTo "")exitWith{
					['TabSelectRight',[_display,_index]] call SCRT_fnc_arsenal_loadoutArsenal;
				};

				private _accIndex = [
					IDC_RSCDISPLAYARSENAL_TAB_ITEMMUZZLE,
					IDC_RSCDISPLAYARSENAL_TAB_ITEMACC,
					IDC_RSCDISPLAYARSENAL_TAB_ITEMOPTIC,
					IDC_RSCDISPLAYARSENAL_TAB_ITEMBIPOD
				] find _index;

				switch true do {
				case (ctrlEnabled _ctrlListPrimaryWeapon): {

						_oldItem = (primaryWeaponItems player select _accIndex);
						if (_oldItem != _item) then {
							player removePrimaryWeaponItem _oldItem;
							[_index, _oldItem] call jn_fnc_arsenal_addItem;
							if (_item != "") then {
								player addPrimaryWeaponItem _item;
								[_index, _item]call jn_fnc_arsenal_removeItem;
							};
						};
					};
					case (ctrlEnabled _ctrlListSecondaryWeapon): {
						_oldItem = (secondaryWeaponItems player select _accIndex);
						if (_oldItem != _item) then {
							player removeSecondaryWeaponItem _oldItem;
							[_index, _oldItem] call jn_fnc_arsenal_addItem;
							if (_item != "") then {
								player addSecondaryWeaponItem _item;
								[_index, _item]call jn_fnc_arsenal_removeItem;
							};
						};
					};
					case (ctrlEnabled _ctrlListHandgun): {
						_oldItem = (handgunItems player select _accIndex);
						if (_oldItem != _item) then {
							player removeHandgunItem _oldItem;
							[_index, _oldItem] call jn_fnc_arsenal_addItem;
							if (_item != "") then {
								player addHandgunItem _item;
								[_index, _item]call jn_fnc_arsenal_removeItem;
							};
						};
					};
				};
			};
			case IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG: {
				private ["_weapon", "_weaponMagazines"];
				_index = IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL;
				switch true do {
					case (ctrlEnabled _ctrlListPrimaryWeapon): { _weapon = primaryWeapon player; _weaponMagazines = primaryWeaponMagazine player };
					case (ctrlEnabled _ctrlListSecondaryWeapon): { _weapon = secondaryWeapon player; _weaponMagazines = secondaryWeaponMagazine player };
					case (ctrlEnabled _ctrlListHandgun): { _weapon = handgunWeapon player; _weaponMagazines = handgunMagazine player };
				};
				private _oldMag = "";
				{
					if (_x in compatibleMagazines [_weapon, "this"]) exitWith { _oldMag = _x};
				} forEach _weaponMagazines;
				private _oldAmmoCount = 0;
				{ if ((_x#0 == _oldMag) && (_x#2)) exitWith { _oldAmmoCount = _x#1 }; } forEach (magazinesAmmoFull player);
				private _newMag = _item;
				private _cfgAmmoCount = getNumber (configFile >> "CfgMagazines" >> _newMag >> "count");
				private _newAmmoCount = [_amount, _cfgAmmoCount] select ((_amount == -1) || (_amount > _cfgAmmoCount));

				switch true do {
					case (ctrlEnabled _ctrlListPrimaryWeapon): {
						if (_oldMag != _newMag) then {
							player removePrimaryWeaponItem _oldMag;
							[_index, _oldMag, _oldAmmoCount] call jn_fnc_arsenal_addItem;
							if (_newMag != "") then {
								player addPrimaryWeaponItem _newMag;
								[_index, _newMag, _newAmmoCount] call jn_fnc_arsenal_removeItem;
							};
						};
					};
					case (ctrlEnabled _ctrlListSecondaryWeapon): {
						if (_oldMag != _newMag) then {
							player removeSecondaryWeaponItem _oldMag;
							[_index, _oldMag, _oldAmmoCount] call jn_fnc_arsenal_addItem;
							if (_newMag != "") then {
								player addSecondaryWeaponItem _newMag;
								[_index, _newMag, _newAmmoCount] call jn_fnc_arsenal_removeItem;
							};
						};
					};
					case (ctrlEnabled _ctrlListHandgun): {
						if (_oldMag != _newMag) then {
							player removeHandgunItem _oldMag;
							[_index, _oldMag, _oldAmmoCount] call jn_fnc_arsenal_addItem;
							if (_newMag != "") then {
								player addHandgunItem _newMag;
								[_index, _newMag, _newAmmoCount] call jn_fnc_arsenal_removeItem;
							};
						};
					};
				};
			};
			case IDC_RSCDISPLAYARSENAL_TAB_LOADEDMAG2: {
				// this all assumes a "standard" weapon with one primary muzzle, one and only one alternate muzzle (GL), and that the alternate muzzle only has one round (i.e. a normal rifle with single shot underbarrel grenade launcher)
				// will probably break with anything weird like a masterkey / underbarrel shotgun or something else I can't think of rn
				_index = IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL;
				private _weapon = primaryWeapon player;
				if (_weapon isEqualTo "") exitWith {};
				private _weaponCfg = configFile >> "CfgWeapons" >> _weapon;
				private _muzzle = configName (_weaponCfg >> (getArray (_weaponCfg >> "muzzles") select 1));
				private _oldMag = "";
				{
					if (_x in compatibleMagazines [_weapon, _muzzle]) exitWith { _oldMag = _x};
				} forEach (primaryWeaponMagazine player);
				private _newMag = _item;

				if (_oldMag != _newMag) then {
					player removePrimaryWeaponItem _oldMag;
					[_index, _oldMag] call jn_fnc_arsenal_addItem;
					if (_newMag != "") then {
						player addPrimaryWeaponItem _newMag;
						[_index, _newMag] call jn_fnc_arsenal_removeItem;
					};
				};
			};
			case IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG;
			case IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL;
			case IDC_RSCDISPLAYARSENAL_TAB_CARGOTHROW;
			case IDC_RSCDISPLAYARSENAL_TAB_CARGOPUT;
			case IDC_RSCDISPLAYARSENAL_TAB_CARGOMISC:{
				//handled in "buttonCargo"
			};
		};



		["updateItemInfo",[ _display,_ctrlList,_index]] call SCRT_fnc_arsenal_loadoutArsenal;
		["HighlightMissingIcons",[_display]] call SCRT_fnc_arsenal_loadoutArsenal;
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "SelectItemRight": {
		_params params ["_display","_ctrlList","_index"];
		private _center = (missionNamespace getVariable ["BIS_fnc_arsenal_center",player]);
		private _type = (ctrlType _ctrlList == 102);


		//--- Get container
		private _indexLeft = -1;
		{
			private _ctrlListLeft = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _x);
			if (ctrlEnabled _ctrlListLeft) exitWith {_indexLeft = _x;};
		} forEach [IDCS_LEFT];

		private _supply = switch _indexLeft do {
			case IDC_RSCDISPLAYARSENAL_TAB_UNIFORM: {
				getText (configFile >> "CfgWeapons" >> uniform _center >> "ItemInfo" >> "containerClass")
			};
			case IDC_RSCDISPLAYARSENAL_TAB_VEST: {
				getText (configFile >> "CfgWeapons" >> vest _center >> "ItemInfo" >> "containerClass")
			};
			case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK: {
				backpack _center
			};
			default {""};
		};

		private _maximumLoad = 1 max getNumber (configFile >> "CfgVehicles" >> _supply >> "maximumLoad");

		private _ctrlLoadCargo = _display displayCtrl IDC_RSCDISPLAYARSENAL_LOADCARGO;
		private _load = _maximumLoad * (1 - progressPosition _ctrlLoadCargo);



		//-- Disable too heavy items
		private _rows = lnbSize _ctrlList select 0;
		private _columns = lnbSize _ctrlList select 1;
		private _colorWarning = ["IGUI","WARNING_RGB"] call bis_fnc_displayColorGet;
		_columns = count lnbGetColumnsPosition _ctrlList;
		for "_r" from 0 to (_rows - 1) do {
			private _dataStr = _ctrlList lnbData [_r,0];
			private _data = call compile _dataStr;
			private _item = _data select 0;
			private _amount = _data select 1;
			private _grayout = false;

			private _min = [_index, _item] call _minItemsMember;
			if (_amount <= _min && {_amount != -1 && {_amount !=0}}) then{_grayout = true};

			private _isIncompatible = _ctrlList lnbValue [_r,1];
			private _mass = _ctrlList lbValue (_r * _columns);
			private _alpha = [1.0,0.25] select (_mass > parseNumber (str _load));
			private _color = [[1,1,1,_alpha],[1,0.5,0,_alpha]] select _isIncompatible;
			if(_grayout)then{_color = [1,1,0,0.60];};
			_ctrlList lnbSetColor [[_r,1],_color];
			_ctrlList lnbSetColor [[_r,2],_color];
			private _text = _ctrlList lnbText [_r,1];
			_ctrlList lbSetTooltip [_r * _columns,[_text,_text + "\n(Not compatible with currently equipped weapons)"] select _isIncompatible];
		};
	};

	///////////////////////////////////////////////////////////////////////////////////////////  event
	case "buttonCargo": {
		_params params ["_display","_add"];
		private _selected = -1;
		{
			private _ctrlList = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _x);
			if (ctrlEnabled _ctrlList) exitWith {_selected = _x;};
		} forEach [IDCS_LEFT];

		private _ctrlList = ctrlnull;
		private _index = -1;
		private _lbcursel = -1;
		{
			_ctrlList = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _x);
			if (ctrlEnabled _ctrlList) exitWith {_lbcursel = lbCurSel _ctrlList;_index = _x};
		} forEach [IDCS_RIGHT];

		private _dataStr = _ctrlList lnbData [_lbcursel,0];
		private _data = call compile _dataStr;
		private _item = _data select 0;
		private _amount = _data select 1;

		private _load = 0;
		private _items = [];
		private _itemChanged = false;

		private _ctrlLoadCargo = _display displayCtrl IDC_RSCDISPLAYARSENAL_LOADCARGO;

		//save old weight
		private _loadOld = switch _selected do{
			case IDC_RSCDISPLAYARSENAL_TAB_UNIFORM: {loadUniform player};
			case IDC_RSCDISPLAYARSENAL_TAB_VEST: {loadVest player};
			case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK: {loadBackpack player};
		};


		//remove or add
		private _count = 1;
		if(((_amount > 0 || _amount == -1) || _add < 0) && (_add != 0))then{

			if (_add > 0) then {//add
				private _min = [_index, _item] call _minItemsMember;
				if(_amount <= _min && {_amount != -1}) exitWith{
					['showMessage',[_display, (localize "STR_antistasi_dialogs_hq_button_rebel_set_loadout_unlocked_items")]] call SCRT_fnc_arsenal_loadoutArsenal;
				};
				if(_index in [IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG,IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL])then{//magazines are handeld by bullet count
					//check if full mag can be optaind
					_count = getNumber (configFile >> "CfgMagazines" >> _item >> "count");
					if(_amount != -1)then{
						if(_amount<_count)then{_count = _amount};
					};

					private _container = switch _selected do{
						case IDC_RSCDISPLAYARSENAL_TAB_UNIFORM: { uniformContainer player };
						case IDC_RSCDISPLAYARSENAL_TAB_VEST: { vestContainer player };
						case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK: { backpackContainer player };
						default { objNull };
					};

					if ([_container, _item] call SCRT_fnc_misc_canAddItemToContainer) then{
						_container addMagazineAmmoCargo [_item,1,_count];
					};
				}else{
					switch _selected do{
						case IDC_RSCDISPLAYARSENAL_TAB_UNIFORM: {player addItemToUniform _item;};
						case IDC_RSCDISPLAYARSENAL_TAB_VEST: {player addItemToVest _item;};
						case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK: {player addItemToBackpack _item;};
					};
				};
			} else {//remove
				if(_index in [IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG,IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL])then{

					private _container = switch _selected do{
						case IDC_RSCDISPLAYARSENAL_TAB_UNIFORM: {uniformContainer player};
						case IDC_RSCDISPLAYARSENAL_TAB_VEST: {vestContainer player;};
						case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK: {backpackContainer player;};
					};

					//save mags in list and remove them
					private _mags = magazinesAmmoCargo _container;
					if (_mags findIf {(_x select 0) isEqualTo _item} == -1) exitWith {};
					clearMagazineCargoGlobal _container;

					//add back magazines exept the one that needs to be removed
					private _removed = false;
					{
						if((_x select 0) isEqualTo _item && !_removed)then{
							_count = _x select 1;//this mag is removed
							_removed = true;
						}else{
							_container addMagazineAmmoCargo [(_x select 0),1,(_x select 1)];
						};
					} forEach _mags;

				}else{
					switch _selected do{
						case IDC_RSCDISPLAYARSENAL_TAB_UNIFORM: {player removeItemFromUniform _item;};
						case IDC_RSCDISPLAYARSENAL_TAB_VEST: {player removeItemFromVest _item;};
						case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK: {player removeItemFromBackpack _item;};
					};
				};
			};
		};

		//check if item was added
		_load = switch _selected do{
			case IDC_RSCDISPLAYARSENAL_TAB_UNIFORM: {loadUniform player};
			case IDC_RSCDISPLAYARSENAL_TAB_VEST: {loadVest player};
			case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK: {loadBackpack player};
		};

		private _loadChanged = (_loadOld isNotEqualTo _load);

		if (_loadChanged) then {
			private _amountOld = parseNumber (_ctrlList lnbText [_lbcursel,2]);
			if(_add > 0)then{
				_ctrlList lnbSetText [[_lbcursel,2],str (_amountOld + _count)];
				[_index, _item, _count]call jn_fnc_arsenal_removeItem;
			}else{
				_ctrlList lnbSetText [[_lbcursel,2],str (_amountOld - _count)];
				[_index, _item, _count] call jn_fnc_arsenal_addItem;
			};
		};

		_load = switch _selected do{
			case IDC_RSCDISPLAYARSENAL_TAB_UNIFORM: {[loadUniform player, getContainerMaxLoad uniform player, "STR_antistasi_dialogs_hq_button_rebel_loadouts_container_uniform"]};
			case IDC_RSCDISPLAYARSENAL_TAB_VEST: {[loadVest player, getContainerMaxLoad vest player, "STR_antistasi_dialogs_hq_button_rebel_loadouts_container_vest"]};
			case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK: {[loadBackpack player, getContainerMaxLoad backpack player, "STR_antistasi_dialogs_hq_button_rebel_loadouts_container_backpack"]};
		};

		_ctrlLoadCargo progressSetPosition (_load select 0);

		if (_loadChanged) then {
			private _loadPercentage = load player;
			private _loadAbs = loadAbs player;
			private _loadLimit = getNumber(configFile >> "CfgInventoryGlobalVariable" >> "maxSoldierLoad");
			private _message = [];

			_message pushBack format["%1 %2%3 (%4/%5)", 
				localize "STR_antistasi_dialogs_hq_button_rebel_loadouts_load_caption", 
				(_loadPercentage * 100) toFixed 1, "%", _loadAbs, _loadLimit
			];

			switch true do {
				case (_loadPercentage >= 1): {
					_message pushBack localize "STR_antistasi_dialogs_hq_button_rebel_loadouts_overload_fatal";
					playSound "A3AP_UiFailure";
				};
				case (_loadPercentage >= 0.8): {
					_message pushBack localize "STR_antistasi_dialogs_hq_button_rebel_loadouts_overload_warning";
				};
			};

			_message pushBack format["%1: %2%3 (%4/%5)", localize(_load select 2), 
				(100 * (_load select 0)) toFixed 1, "%",
				((_load select 0) * (_load select 1)) toFixed 1, _load select 1
			];

			['showMessage',[_display, _message joinString " | "]] call SCRT_fnc_arsenal_loadoutArsenal;
		};

		["SelectItemRight",[_display,_ctrlList,_index]] call SCRT_fnc_arsenal_loadoutArsenal;
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "showMessage": {
		if !(isNil {missionNamespace getVariable "BIS_fnc_arsenal_message"}) then {terminate (missionNamespace getVariable "BIS_fnc_arsenal_message")};

		private _spawn = _params spawn {
			disableSerialization;
			params ["_display","_message"];

			private _ctrlMessage = _display displayCtrl IDC_RSCDISPLAYARSENAL_MESSAGE;
			_ctrlMessage ctrlSetText _message;
			_ctrlMessage ctrlSetFade 1;
			_ctrlMessage ctrlCommit 0;
			_ctrlMessage ctrlSetFade 0;
			_ctrlMessage ctrlCommit FADE_DELAY;
			uiSleep 5;
			_ctrlMessage ctrlSetFade 1;
			_ctrlMessage ctrlCommit FADE_DELAY;
		};
		missionNamespace setVariable ["BIS_fnc_arsenal_message",_spawn];
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "hideMessage":{
		_params params ["_display"];
		if !(isNil {missionNamespace getVariable "BIS_fnc_arsenal_message"}) then {terminate (missionNamespace getVariable "BIS_fnc_arsenal_message")};
		private _ctrlMessage = _display displayCtrl IDC_RSCDISPLAYARSENAL_MESSAGE;
		_ctrlMessage ctrlSetFade 1;
		_ctrlMessage ctrlCommit FADE_DELAY;
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "showMessageEndless": {
		if !(isNil {missionNamespace getVariable "BIS_fnc_arsenal_message"}) then {terminate (missionNamespace getVariable "BIS_fnc_arsenal_message")};

		private _spawn = _params spawn {
			disableSerialization;
			params ["_display","_message"];

			private _ctrlMessage = _display displayCtrl IDC_RSCDISPLAYARSENAL_MESSAGE;
			_ctrlMessage ctrlSetText _message;
			_ctrlMessage ctrlSetFade 1;
			_ctrlMessage ctrlCommit 0;
			_ctrlMessage ctrlSetFade 0;
			_ctrlMessage ctrlCommit FADE_DELAY;
		};
		missionNamespace setVariable ["BIS_fnc_arsenal_message",_spawn];
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "ShowItemInfo": {
		_params params ["_itemCfg","_index"];
		
		private _display = uiNamespace getVariable "arsenalDisplay";

		if (isClass _itemCfg) then {			
			private _ctrlList = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _index);
			private _curSel = lbCurSel _ctrlList;
			private _dataStr = if (ctrlType _ctrlList == 102) then {_ctrlList lnbData [_curSel,0]} else {_ctrlList lbData _curSel};
			private _data = call compile _dataStr;
			private _item = _data select 0;

			private _ctrlInfo = _display displayCtrl IDC_RSCDISPLAYARSENAL_INFO_INFO;
			_ctrlInfo ctrlSetFade 0;
			_ctrlInfo ctrlCommit FADE_DELAY;

			private _ctrlInfoName = _display displayCtrl IDC_RSCDISPLAYARSENAL_INFO_INFONAME;
			_ctrlInfoName ctrlSetText ((_item call bis_fnc_itemType) select 1);

			private _ctrlInfoAuthor = _display displayCtrl IDC_RSCDISPLAYARSENAL_INFO_INFOAUTHOR;
			_ctrlInfoAuthor ctrlSetText "";
			[_itemCfg,_ctrlInfoAuthor] call bis_fnc_overviewauthor;

			//--- DLC / mod icon
			private _ctrlDLC = _display displayCtrl IDC_RSCDISPLAYARSENAL_INFO_DLCICON;
			private _ctrlDLCBackground = _display displayCtrl IDC_RSCDISPLAYARSENAL_INFO_DLCBACKGROUND;
			private _dlc = _itemCfg call GETDLC;
			if (_dlc != "" /*  && _fullVersion */) then {

				private _dlcParams = modParams [_dlc,["name","logo","logoOver"]];
				private _name = _dlcParams param [0,""];
				private _logo = _dlcParams param [1,""];
				private _logoOver = _dlcParams param [2,""];
				private _fieldManualTopicAndHint = getArray (configFile >> "cfgMods" >> _dlc >> "fieldManualTopicAndHint");

				_ctrlDLC ctrlSetTooltip _name;
				_ctrlDLC ctrlSetText _logo;
				_ctrlDLC ctrlSetFade 0;
				_ctrlDLC ctrlSetEventHandler ["mouseexit",format ["(_this select 0) ctrlsettext '%1';",_logo]];
				_ctrlDLC ctrlSetEventHandler ["mouseenter",format ["(_this select 0) ctrlsettext '%1';",_logoOver]];
				_ctrlDLC ctrlSetEventHandler ["buttonclick",format ["if (count %1 > 0) then {(%1 + [ctrlparent (_this select 0)]) call bis_fnc_openFieldManual;};",_fieldManualTopicAndHint]];
				_ctrlDLCBackground ctrlSetFade 0;
			} else {
				_ctrlDLC ctrlSetFade 1;
				_ctrlDLCBackground ctrlSetFade 1;
			};
			_ctrlDLC ctrlCommit FADE_DELAY;
			_ctrlDLCBackground ctrlCommit FADE_DELAY;

		} else {
			private _ctrlInfo = _display displayCtrl IDC_RSCDISPLAYARSENAL_INFO_INFO;
			_ctrlInfo ctrlSetFade 1;
			_ctrlInfo ctrlCommit FADE_DELAY;

			private _ctrlStats = _display displayCtrl IDC_RSCDISPLAYARSENAL_STATS_STATS;
			_ctrlStats ctrlSetFade 1;
			_ctrlStats ctrlCommit FADE_DELAY;
		};
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "ShowItemStats": {
		_params params ["_itemCfg", "_index"];

		private _display = uiNamespace getVariable "arsenalDisplay";

		if (isClass _itemCfg) then {
			private _ctrlStats = _display displayCtrl IDC_RSCDISPLAYARSENAL_STATS_STATS;

			private _ctrlStatsPos = ctrlPosition _ctrlStats;
			_ctrlStatsPos set [0,0];
			_ctrlStatsPos set [1,0];
			private _ctrlBackground = _display displayCtrl IDC_RSCDISPLAYARSENAL_STATS_STATSBACKGROUND;
			private _barMin = 0.01;
			private _barMax = 1;

			private _statControls = [
				[IDC_RSCDISPLAYARSENAL_STATS_STAT1,IDC_RSCDISPLAYARSENAL_STATS_STATTEXT1],
				[IDC_RSCDISPLAYARSENAL_STATS_STAT2,IDC_RSCDISPLAYARSENAL_STATS_STATTEXT2],
				[IDC_RSCDISPLAYARSENAL_STATS_STAT3,IDC_RSCDISPLAYARSENAL_STATS_STATTEXT3],
				[IDC_RSCDISPLAYARSENAL_STATS_STAT4,IDC_RSCDISPLAYARSENAL_STATS_STATTEXT4],
				[IDC_RSCDISPLAYARSENAL_STATS_STAT5,IDC_RSCDISPLAYARSENAL_STATS_STATTEXT5]
			];
			private _rowH = 1 / (count _statControls + 1);
			private _fnc_showStats = {
				private _h = _rowH;
				{
					private _ctrlStat = _display displayCtrl ((_statControls select _foreachindex) select 0);
					private _ctrlText = _display displayCtrl ((_statControls select _foreachindex) select 1);
					if (_x isNotEqualTo []) then {
						_ctrlStat progressSetPosition (_x select 0);
						_ctrlText ctrlSetText toUpper (_x select 1);
						_ctrlText ctrlSetFade 0;
						_ctrlText ctrlCommit 0;
						//_ctrlText ctrlshow true;
						_h = _h + _rowH;
					} else {
						_ctrlStat progressSetPosition 0;
						_ctrlText ctrlSetFade 1;
						_ctrlText ctrlCommit 0;
						//_ctrlText ctrlshow false;
					};
				} forEach _this;
				_ctrlStatsPos set [1,(_ctrlStatsPos select 3) * (1 - _h)];
				_ctrlStatsPos set [3,(_ctrlStatsPos select 3) * _h];
				_ctrlBackground ctrlSetPosition _ctrlStatsPos;
				_ctrlBackground ctrlCommit 0;
			};

			switch _index do {
				case IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON;
				case IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON;
				case IDC_RSCDISPLAYARSENAL_TAB_HANDGUN: {
					_ctrlStats ctrlSetFade 0;
					private _statsExtremes = uiNamespace getVariable "bis_fnc_arsenal_weaponStats";
					if !(isNil "_statsExtremes") then {
						private _statsMin = _statsExtremes select 0;
						private _statsMax = _statsExtremes select 1;

						private _stats = [
							[_itemCfg],
							STATS_WEAPONS,
							_statsMin
						] call bis_fnc_configExtremes;
						_stats = _stats select 1;

						private _statReloadSpeed = linearConversion [_statsMin select 0,_statsMax select 0,_stats select 0,_barMax,_barMin];
						private _statDispersion = linearConversion [_statsMin select 1,_statsMax select 1,_stats select 1,_barMax,_barMin];
						private _statMaxRange = linearConversion [_statsMin select 2,_statsMax select 2,_stats select 2,_barMin,_barMax];
						private _statHit = linearConversion [_statsMin select 3,_statsMax select 3,_stats select 3,_barMin,_barMax];
						private _statMass = linearConversion [_statsMin select 4,_statsMax select 4,_stats select 4,_barMin,_barMax];
						private _statInitSpeed = linearConversion [_statsMin select 5,_statsMax select 5,_stats select 5,_barMin,_barMax];
						if (getNumber (_itemCfg >> "type") == 4) then {
							[
								[],
								[],
								[_statMaxRange,localize "str_a3_rscdisplayarsenal_stat_range"],
								[_statHit,localize "str_a3_rscdisplayarsenal_stat_impact"],
								[_statMass,localize "str_a3_rscdisplayarsenal_stat_weight"]
							] call _fnc_showStats;
						} else {
							_statHit = sqrt(_statHit^2 * _statInitSpeed); //--- Make impact influenced by muzzle speed
							[
								[_statReloadSpeed,localize "str_a3_rscdisplayarsenal_stat_rof"],
								[_statDispersion,localize "str_a3_rscdisplayarsenal_stat_dispersion"],
								[_statMaxRange,localize "str_a3_rscdisplayarsenal_stat_range"],
								[_statHit,localize "str_a3_rscdisplayarsenal_stat_impact"],
								[_statMass,localize "str_a3_rscdisplayarsenal_stat_weight"]
							] call _fnc_showStats;
						};
					};
				};
				case IDC_RSCDISPLAYARSENAL_TAB_UNIFORM;
				case IDC_RSCDISPLAYARSENAL_TAB_VEST;
				case IDC_RSCDISPLAYARSENAL_TAB_BACKPACK;
				case IDC_RSCDISPLAYARSENAL_TAB_HEADGEAR: {
					_ctrlStats ctrlSetFade 0;
					private _statsExtremes = uiNamespace getVariable "bis_fnc_arsenal_equipmentStats";
					if !(isNil "_statsExtremes") then {
						private _statsMin = _statsExtremes select 0;
						private _statsMax = _statsExtremes select 1;

						private _stats = [
							[_itemCfg],
							STATS_EQUIPMENT,
							_statsMin
						] call bis_fnc_configExtremes;
						_stats = _stats select 1;

						private _statArmorShot = linearConversion [_statsMin select 0,_statsMax select 0,_stats select 0,_barMin,_barMax];
						private _statArmorExpl = linearConversion [_statsMin select 1,_statsMax select 1,_stats select 1,_barMin,_barMax];
						private _statMaximumLoad = linearConversion [_statsMin select 2,_statsMax select 2,_stats select 2,_barMin,_barMax];
						private _statMass = linearConversion [_statsMin select 3,_statsMax select 3,_stats select 3,_barMin,_barMax];

						if (getNumber (_itemCfg >> "isbackpack") == 1) then {
							_statArmorShot = _barMin;
							_statArmorExpl = _barMin;
						}; //--- Force no backpack armor

						[
							if ((configName _itemCfg) == "H_Beret_blk") then {[0.95,localize "STR_difficulty3"]} else {[]}, //--- Easter egg
							[_statArmorShot,localize "str_a3_rscdisplayarsenal_stat_passthrough"],
							[_statArmorExpl,localize "str_a3_rscdisplayarsenal_stat_armor"],
							[_statMaximumLoad,localize "str_a3_rscdisplayarsenal_stat_load"],
							[_statMass,localize "str_a3_rscdisplayarsenal_stat_weight"]
						] call _fnc_showStats;
					};
				};
				default {
					if((configName _itemCfg) == "G_Sport_Blackred")then{
						_ctrlStats ctrlSetFade 0;
						[
							[],
							[],
							[],
							[],
							[0.75,"Thee drinker"]
						] call _fnc_showStats;

					}else{
						_ctrlStats ctrlSetFade 1;
					};

				};
			};
			_ctrlStats ctrlCommit FADE_DELAY;
		} else {
			private _ctrlStats = _display displayCtrl IDC_RSCDISPLAYARSENAL_STATS_STATS;
			_ctrlStats ctrlSetFade 1;
			_ctrlStats ctrlCommit FADE_DELAY;
		};
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	case "HighlightMissingIcons": {
		_params params ["_display"];

		{
			private _index = _x;
			private _item = ["ListCurSel",[_index]] call SCRT_fnc_arsenal_loadoutArsenal;
			private _ctrlTab = _display displayCtrl(IDC_RSCDISPLAYARSENAL_TAB + _index);

			//check if some item was selected
			if(_item isEqualTo "")then{
				_ctrlTab ctrlSetTextColor [1,0.3,0.3,1];
			}else{
				_ctrlTab ctrlSetTextColor [1,1,1,1];
			};
		} forEach [IDCS_LEFT];
	};

	/////////////////////////////////////////////////////////////////////////////////////////// event
	case "KeyDown": {
		_params params ["_display","_key","_shift","_ctrl","_alt"];
		private _center = (missionNamespace getVariable ["BIS_fnc_arsenal_center",player]);
		private _return = false;
		private _ctrlTemplate = _display displayCtrl IDC_RSCDISPLAYARSENAL_TEMPLATE_TEMPLATE;
		private _inTemplate = ctrlFade _ctrlTemplate == 0;

		// Skip special keybinds if we're typing in the search bar
		if (_key != DIK_ESCAPE && {ctrlIDC (focusedCtrl _display) in [A3A_IDC_SEARCH_LEFT_EDIT, A3A_IDC_SEARCH_RIGHT_EDIT]}) exitWith { false };

		switch true do {
			case (_key == DIK_ESCAPE): {
				if (_inTemplate) then {
					_ctrlTemplate ctrlSetFade 1;
					_ctrlTemplate ctrlCommit 0;
					_ctrlTemplate ctrlEnable false;

					private _ctrlMouseBlock = _display displayCtrl IDC_RSCDISPLAYARSENAL_MOUSEBLOCK;
					_ctrlMouseBlock ctrlEnable false;
				} else {
					if (true) then {["buttonClose",[_display]] spawn SCRT_fnc_arsenal_loadoutArsenal;} else {_display closeDisplay 2;};
				};
				_return = true;
			};

			// //--- Enter
			// case (_key in [DIK_RETURN,DIK_NUMPADENTER]): {
			// 	_ctrlTemplate = _display displayctrl IDC_RSCDISPLAYARSENAL_TEMPLATE_TEMPLATE;
			// 	if (ctrlfade _ctrlTemplate == 0) then {
			// 		if (BIS_fnc_arsenal_type == 0) then {
			// 			["buttonTemplateOK",[_display]] spawn SCRT_fnc_arsenal_loadoutArsenal;
			// 		} else {
			// 			["buttonTemplateOK",[_display]] spawn SCRT_fnc_arsenal_loadoutArsenal;
			// 		};
			// 		_return = true;
			// 	};
			// };

			//--- Prevent opening the commanding menu
			case (_key == DIK_1);
			case (_key == DIK_2);
			case (_key == DIK_3);
			case (_key == DIK_4);
			case (_key == DIK_5);
			case (_key == DIK_6);
			case (_key == DIK_7);
			case (_key == DIK_8);
			case (_key == DIK_9);
			case (_key == DIK_0);

			//--- Tab to browse tabs
			case (_key == DIK_TAB): {
			};

			case (_key == DIK_LSHIFT): {
				uiNamespace setVariable ["arsenalShift", true];
				_return = true;
			};
			case (_key == DIK_LCONTROL): {
				uiNamespace setVariable ["arsenalCtrl", true];
				_return = true;
			};
			case (_key == DIK_LALT): {
				uiNamespace setVariable ["arsenalAlt", true];
				_return = true;
			};

			//--- Save
			case (_key == DIK_S): {
				if (_ctrl && (isNull objectParent player)) then {['buttonSave',[_display]] call SCRT_fnc_arsenal_loadoutArsenal;};
			};
			//--- Open
			case (_key == DIK_O): {
				if (_ctrl && (isNull objectParent player)) then {['buttonLoad',[_display]] call SCRT_fnc_arsenal_loadoutArsenal;};
			};

			//--- Vision mode
			case (_key in (actionKeys "nightvision") && !_inTemplate): {
				_mode = missionNamespace getVariable ["BIS_fnc_arsenal_visionMode",-1];
				_mode = (_mode + 1) % 3;
				missionNamespace setVariable ["BIS_fnc_arsenal_visionMode",_mode];
				switch _mode do {
					//--- Normal
					case 0: {
						camUseNVG false;
						false setCamUseTI 0;
					};
					//--- NVG
					case 1: {
						camUseNVG true;
						false setCamUseTI 0;
					};
					//--- TI
					default {
						camUseNVG false;
						true setCamUseTI 0;
					};
				};
				playSound ["RscDisplayCurator_visionMode",true];
				_return = true;

			};
		};
		_return
	};

	/////////////////////////////////////////////////////////////////////////////////////////// event
 	case "KeyUp": {
		_params params ["_display","_key","_shift","_ctrl","_alt"];
		private _return = false;
		switch true do {
			case (_key == DIK_LSHIFT): {
				uiNamespace setVariable ["arsenalShift", false];
				_return = true;
			};
			case (_key == DIK_LCONTROL): {
				uiNamespace setVariable ["arsenalCtrl", false];
				_return = true;
			};
			case (_key == DIK_LALT): {
				uiNamespace setVariable ["arsenalAlt", false];
				_return = true;
			};
		};
		_return
	};

	/////////////////////////////////////////////////////////////////////////////////////////// event
	case "buttonClose": {
		_params params ["_display"];

		["RestoreTFAR"] call SCRT_fnc_arsenal_loadoutArsenal;

		//remove missing item message
		titleText["", "PLAIN"];

		_display closeDisplay 2;
		if (missionName == "Arsenal") then {endMission "end1";};
		["#(argb,8,8,3)color(0,0,0,1)",false,nil,0,[0,0.5]] call bis_fnc_textTiles;
	};

	case "buttonSetLoadoutMenu": {
		_params params ["_display"];

		private _loadout = getUnitLoadout player;
		
		{
			private _ctrlIDC = _x;
			private _control = _display displayCtrl (IDC_RSCDISPLAYARSENAL_TAB + _x);
			private _item = _loadout select _forEachIndex;

			switch (_forEachIndex) do {
				case (0); // primary weapon
				case (1); // secondary weapon
				case (2): { // handgun
				//case (8): { // binoculars don't currently support accessory tabs in the arsenal
					if !(_control getVariable ["OverrideTab", false]) exitWith { _loadout set [_forEachIndex, nil] };
					{
						private _controlRight = _display displayCtrl (IDC_RSCDISPLAYARSENAL_TAB + _x);
						if !(_ctrlIDC in (_controlRight getVariable ["OverrideIDCs", []])) then { _item set [_forEachIndex + 1, nil] };
					} forEach IDCS_WEAPON_ACCESSORIES;
				};
				case (3); // uniform
				case (4); // vest
				case (5): { // backpack
					if !(_control getVariable ["OverrideTab", false]) exitWith { _loadout set [_forEachIndex, nil] };
					if !(_item isEqualType []) exitWith {};
					/*{
						private _controlRight = _display displayCtrl (IDC_RSCDISPLAYARSENAL_TAB + _x);
						//if !(_controlRight getVariable ["OverrideTab", false]) then { _item set [_forEachIndex + 1, nil] };
					} forEach IDCS_CARGO;*/
				};
				case (6); // headgear
				case (7); // goggles
				case (8): { // binoculars
					if !(_control getVariable ["OverrideTab", false]) then { _loadout set [_forEachIndex, nil]; };
				};
			};
		} forEach IDCS_LOADOUT;

		{
			private _control = _display displayCtrl (IDC_RSCDISPLAYARSENAL_TAB + _x);
			private _item = _loadout select 9;
			if !(_control getVariable ["OverrideTab", false]) then { _item set [_forEachIndex, nil] };
		} forEach IDCS_ASSIGNED_ITEMS;

		rebelLoadouts deleteAt currentRebelLoadout;
		rebelLoadouts set [currentRebelLoadout, _loadout];
		publicVariable "rebelLoadouts";

		private _loadoutName = currentRebelLoadout call SCRT_fnc_misc_getLoadoutName;
		private _text = localize "STR_antistasi_dialogs_hq_button_rebel_set_loadout_loadout_saved";
		['showMessage',[_display, format ["%1 %2", _loadoutName, _text]]] call SCRT_fnc_arsenal_loadoutArsenal;
		playSound "A3AP_UiSuccess";
	};

	case "applyInitialLoadout": {
		_params params ["_display"];
		private _loadoutName = currentRebelLoadout call SCRT_fnc_misc_getLoadoutName;
		private _text = localize "STR_antistasi_dialogs_hq_button_rebel_set_loadout_loadout_title";
		['showMessage',[_display, format ["%1 %2", _loadoutName,_text]]] call SCRT_fnc_arsenal_loadoutArsenal;

		localNamespace setVariable ["commanderLoadout", getUnitLoadout player];

		//prevents from dropping backpack on floor
		if (backpack player != "") then {
			removeBackpack player;
		};

		private _rebelLoadouts = +rebelLoadouts;
		private _loadout = _rebelLoadouts get currentRebelLoadout;
		player setUnitLoadout (configFile >> "EmptyLoadout"); // need to give the player an empty loadout first, so that non-unlocked items from player loadouts aren't carried over into the AI loadout
		[player, 0, currentRebelLoadout] call A3A_fnc_equipRebel;
		
		private _fnc_overrideTab = {
			params ["_ctrlIDC", "_override"];
			private _control = _display displayCtrl (IDC_RSCDISPLAYARSENAL_LIST + _ctrlIDC);
			["OverrideTab", [_control, _override]] call SCRT_fnc_arsenal_loadoutArsenal;
		};

		if (isNil "_loadout") exitWith {
			{
				[_x, loadoutArsenalDefaultOverride] call _fnc_overrideTab;
				if !(_forEachIndex in [0,1,2,8]) then { continue };
				{ [_x, loadoutArsenalDefaultOverride] call _fnc_overrideTab } forEach IDCS_WEAPON_ACCESSORIES;
			} forEach IDCS_LOADOUT;

			{ [_x, loadoutArsenalDefaultOverride] call _fnc_overrideTab } forEach IDCS_ASSIGNED_ITEMS;
		};

		player setUnitLoadout +_loadout;
		{
			private _category = _forEachIndex;
			private _item = _loadout select _category;

			switch (_forEachIndex) do {
				case (0); // primary weapon
				case (1); // secondary weapon
				case (2): { // handgun
				//case (8): { // binoculars don't currently support accessory tabs in the arsenal
					if (isNil "_item") exitWith {};
					[_x, true] call _fnc_overrideTab;
					if (_item isEqualTo []) exitWith {};
					{
						if (_item isEqualType [] && {!isNil {_item select (_forEachIndex + 1)}}) then {
							private _ctrlTabRight = _display displayCtrl (IDC_RSCDISPLAYARSENAL_TAB + _x);
							private _idcs_override = (_ctrlTabRight getVariable ["OverrideIDCs", []]) + [_category];
							_ctrlTabRight setVariable ["OverrideIDCs", _idcs_override];
							[_x, true] call _fnc_overrideTab;
						};
					} forEach IDCS_WEAPON_ACCESSORIES;
				};
				case (3); // uniform
				case (4); // vest
				case (5);
				case (6); // headgear
				case (7); // goggles
				case (8): { // binoculars
					if (!isNil "_item") exitWith { [_x, true] call _fnc_overrideTab };
				};
			};
		} forEach IDCS_LOADOUT;

		{
			private _item = _loadout select 9;
			if (!isNil "_item" && {!isNil {_item select _forEachIndex}}) then { [_x, true] call _fnc_overrideTab };
		} forEach IDCS_ASSIGNED_ITEMS;
	};

	case "Close": {
		private _commanderLoadout = localNamespace getVariable ["commanderLoadout", [[],[],[],[],[],[],"","",[],["","","","","",""]]];
		player setUnitLoadout _commanderLoadout;
		localNamespace setVariable ["commanderLoadout", nil];

		currentRebelLoadout = nil;

		[] call SCRT_fnc_ui_toggleCommanderMenu;
		[] call SCRT_fnc_ui_createRebelLoadoutMenu;
	};

	///////////////////////////////////////////////////////////////////////////////////////////
	default {
		["Error: wrong input given '%1' for mode '%2'",_params,_mode] call BIS_fnc_error;
	};
};
