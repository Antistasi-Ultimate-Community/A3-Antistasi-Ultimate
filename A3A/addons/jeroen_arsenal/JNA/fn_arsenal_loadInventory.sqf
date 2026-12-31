#include "..\defineCommon.inc"

//items that need to be removed from arsenal
private _arrayPlaced = [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]];
private _arrayTaken = [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]];
private _arrayMissing = [];
private _arrayReplaced = [];

private _addToArray = {
	params["_array","_index","_item","_amount"];

	if!(_index == -1 || _item isEqualTo ""||_amount == 0)then{
		_array set [_index,[_array select _index,[_item,_amount]] call jn_fnc_arsenal_addToArray];
	};
};

private _removeFromArray = {
	params["_array","_index","_item","_amount"];

	if!(_index == -1 || _item isEqualTo ""|| _amount == 0)then{
		_array set [_index,[_array select _index,[_item,_amount]] call jn_fnc_arsenal_removeFromArray];
	};
};

private _addArrays = {
	private _array1 = +(_this select 0);
	private _array2 = +(_this select 1);
	{
		private _index = _foreachindex;
		{
			private _item = _x select 0;
			private _amount = _x select 1;
			[_array1,_index,_item,_amount]call _addToArray;
		} forEach _x;
	} forEach _array2;
	_array1;
};

private _subtractArrays = {
	private _array1 = +(_this select 0);
	private _array2 = +(_this select 1);
	{
		private _index = _foreachindex;
		{
			private _item = _x select 0;
			private _amount = _x select 1;
			[_array1,_index,_item,_amount]call _removeFromArray;
		} forEach _x;
	} forEach _array2;
	_array1;
};

private _isItemBino = {
	getNumber(configFile >> "CfgWeapons" >> _this >> "type") == 4096;
};

//name that needed to be loaded
private _saveName = _this;
private _saveData = profileNamespace getVariable ["bis_fnc_saveInventory_data",[]];
private _inventory = [];
{
	if(_x isEqualType "STRING" && {_x == _saveName})exitWith{
		_inventory = _saveData select (_foreachindex + 1);
	};
} forEach _saveData;

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////// REMOVE
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////// magazines (loaded)
{

	//["30Rnd_65x39_caseless_green",30,false,-1,"Uniform"]

	private _loaded = _x select 2;
	if(_loaded)then{
		private _item = _x select 0;
		private _amount = _x select 1;
		private _index = _item call jn_fnc_arsenal_itemType;
		//no need to remove because uniform, vest and backpack get replaced.
		[_arrayPlaced,_index,_item,_amount]call _addToArray;
	};
}forEach magazinesAmmoFull player;

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////// assinged items
private _assignedItems_old = assignedItems player + [headgear player] + [goggles player];
{
	private _item = _x;
	private _amount = 1;
	private _index = _item call jn_fnc_arsenal_itemType;

	if (_item call _isItemBino) then {
		player removeWeaponGlobal _item;
	} else {
		player unlinkItem _item;
	};

	[_arrayPlaced,_index,_item,_amount]call _addToArray;
} forEach _assignedItems_old - [""];

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////  weapon attachments
private _attachments = primaryWeaponItems player + secondaryWeaponItems player + handgunItems player;
{
	private _item = _x;
	private _amount = 1;
	private _index = _item call jn_fnc_arsenal_itemType;
	[_arrayPlaced,_index,_item,_amount]call _addToArray;
} forEach _attachments;

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////	weapons
private _weapons = [primaryWeapon player, secondaryWeapon player, handgunWeapon player];
{
	private _item = _x;
	private _amount = 1;
	private _index = _foreachindex;
	player removeWeaponGlobal _item;
	[_arrayPlaced,_index,_item,_amount]call _addToArray;
} forEach _weapons;

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////	uniform backpack vest (inc itmes)
private _uniform_old = uniform player;
private _vest_old = vest player;
private _backpack_old = backpack player;

//remove items from containers
{
	private _array = (_x call jn_fnc_arsenal_cargoToArray);
	//remove because they where already added
	_arrayPlaced = [_arrayPlaced, _array] call _addArrays;
} forEach [uniformContainer player, vestContainer player, backpackContainer player];

//remove containers
removeUniform player;
[_arrayPlaced,IDC_RSCDISPLAYARSENAL_TAB_UNIFORM,_uniform_old,1]call _addToArray;
removeVest player;
[_arrayPlaced,IDC_RSCDISPLAYARSENAL_TAB_VEST,_vest_old,1]call _addToArray;
removeBackpack player;
[_arrayPlaced,IDC_RSCDISPLAYARSENAL_TAB_BACKPACK,_backpack_old,1]call _addToArray;


//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////  ADD
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
private _isMember = player call A3A_fnc_isMember;
private _availableItems = [jna_dataList, _arrayPlaced] call _addArrays;
private _itemCounts =+ _availableItems;
// reduce available items by guest limits for non-members
{
	private _index = _foreachindex;
	private _subArray = _x;
	private _isMagArray = (_index == IDC_RSCDISPLAYARSENAL_TAB_CARGOMAG) || (_index == IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL);
	private _arrayMin = jna_minItemMember select _index;
	{
		private _item = _x select 0;
		private _amount = (_x select 1);
		if (_amount != -1 && !_isMember) then {
			private _itemMin = A3A_arsenalLimits getOrDefault [_item, _arrayMin];
			if (_isMagArray) then { _itemMin = _itemMin * getNumber (configFile >> "CfgMagazines" >> _item >> "count") };
			_subArray set [_foreachindex, [_item, (_amount - _itemMin) max 0]];
		};
	} forEach _subArray;
	_availableItems set [_index, _subArray];
} forEach _availableItems;

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////  assinged items
private _assignedItems = ((_inventory select 9) + [_inventory select 3] + [_inventory select 4] + [_inventory select 5]);					//todo add binocular batterys
{
	private _item = _x;
	private _amount = 1;
	private _index = _item call jn_fnc_arsenal_itemType;

	if(_index == -1) then {
		_arrayMissing = [_arrayMissing,[_item,_amount]] call jn_fnc_arsenal_addToArray;
	} else {

		//TFAR fix
		private _radioName = getText(configFile >> "CfgWeapons" >> _item >> "tf_parent");
		if(_radioName isNotEqualTo "")then{
			_item =_radioName;
		};

		//ACRE fix
		private _radioName = getText(configFile >> "CfgVehicles" >> _item >> "acre_baseClass");
		if(_radioName isNotEqualTo "")then{
			_item =_radioName;
		};
		
        //Weapon Stack fix
        private _weaponname = getText(configFile >> "CfgWeapons" >> _item >> "baseWeapon");
        if(_weaponname isNotEqualTo "")then{
            _item = _weaponname
        };

        //RHS Sight Stack fix
        private _sightname = getText(configFile >> "CfgWeapons" >> _item >> "rhs_optic_base");
        if(_sightname isNotEqualTo "")then{
            _item = _sightname
        };

		private _isBino = _item call _isItemBino;

		call {
			if ([_itemCounts select _index, _item] call jn_fnc_arsenal_itemCount == -1) exitWith {
				if (_isBino) then {
					player addWeapon _item;
				} else {
					player linkItem _item;
				};
			};
			if ([_availableItems select _index, _item] call jn_fnc_arsenal_itemCount > 0) then {
				if (_isBino) then {
					player addWeapon _item;
				} else {
					player linkItem _item;
				};
				[_arrayTaken,_index,_item,_amount]call _addToArray;
				[_availableItems,_index,_item,_amount]call _removeFromArray;
			} else {
				_arrayMissing = [_arrayMissing,[_item,_amount]] call jn_fnc_arsenal_addToArray;
			};
		};

	};
} forEach _assignedItems - [""];

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////// weapons and attachments
removeBackpack player;
player addBackpack "B_Carryall_oli"; //add ammo to gun, can only be done by first adding a mag.
_weapons = [_inventory select 6,_inventory select 7,_inventory select 8];
{
	private ["_item"];
	_item = _x select 0;

	if(_item isNotEqualTo "")then{
		private ["_itemAttachmets","_itemMag","_amount","_amountMag","_index","_indexMag"];
		_itemAttachmets = _x select 1;
		_itemMag = _x select 2;
		_amount = 1;
		_amountMag = getNumber (configFile >> "CfgMagazines" >> _itemMag >> "count");
		_index = _foreachindex;
		_indexMag = IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL;

		//add ammo to backpack, which need to be loaded in the gun.
		call {
			if ([_itemCounts select _indexMag, _itemMag] call jn_fnc_arsenal_itemCount == -1) exitWith {
				player addMagazine [_itemMag, _amountMag];
			};

			private _amountMagAvailable = [_availableItems select _indexMag, _itemMag] call jn_fnc_arsenal_itemCount;
			if (_amountMagAvailable > 0) then {
				if (_amountMagAvailable < _amountMag) then {
					_arrayMissing = [_arrayMissing,[_itemMag,_amountMag]] call jn_fnc_arsenal_addToArray;
					_amountMag = _amountMagAvailable max 0;
				};
				[_arrayTaken,_indexMag,_itemMag,_amountMag] call _addToArray;
				[_availableItems,_indexMag,_itemMag,_amountMag] call _removeFromArray;
				player addMagazine [_itemMag, _amountMag];
			} else {
				_arrayMissing = [_arrayMissing,[_itemMag,_amountMag]] call jn_fnc_arsenal_addToArray;
			};
		};

		//adding the gun
		call {
			if ((_index != -1) AND ([_itemCounts select _index, _item] call jn_fnc_arsenal_itemCount == -1)) exitWith {
				player addWeapon _item;
			};

			if ((_index != -1) AND {[_availableItems select _index, _item] call jn_fnc_arsenal_itemCount > 0}) then {
				player addWeapon _item;
				[_arrayTaken,_index,_item,_amount] call _addToArray;
				[_availableItems,_index,_item,_amount] call _removeFromArray;
			} else {
				_arrayMissing = [_arrayMissing,[_item,_amount]] call jn_fnc_arsenal_addToArray;
			};
		};

		//add attachments
		{
			private _itemAcc = _x;
			if(_itemAcc isNotEqualTo "")then{
				private _amountAcc = 1;

				private _indexAcc = _itemAcc call jn_fnc_arsenal_itemType;

				call {
					if ((_indexAcc != -1) AND ([_itemCounts select _indexAcc, _itemAcc] call jn_fnc_arsenal_itemCount == -1)) exitWith {
						switch _index do{
							case IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON:{player addPrimaryWeaponItem _itemAcc;};
							case IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON:{player addSecondaryWeaponItem _itemAcc;};
							case IDC_RSCDISPLAYARSENAL_TAB_HANDGUN:{player addHandgunItem _itemAcc;};
						};
					};

					if ((_indexAcc != -1) AND {[_availableItems select _indexAcc, _itemAcc] call jn_fnc_arsenal_itemCount > 0}) then {
						switch _index do{
							case IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON:{player addPrimaryWeaponItem _itemAcc;};
							case IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON:{player addSecondaryWeaponItem _itemAcc;};
							case IDC_RSCDISPLAYARSENAL_TAB_HANDGUN:{player addHandgunItem _itemAcc;};
						};
						[_arrayTaken,_indexAcc,_itemAcc,_amountAcc] call _addToArray;
						[_availableItems,_indexAcc,_itemAcc,_amountAcc] call _removeFromArray;
					} else {
						_arrayMissing = [_arrayMissing,[_itemAcc,_amountAcc]] call jn_fnc_arsenal_addToArray;
					};
				};
			};
		}forEach _itemAttachmets;
	};
} forEach _weapons;
removeBackpack player;

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////  vest, uniform and backpack
private _uniform = _inventory select 0 select 0;
private _vest = _inventory select 1 select 0;
private _backpack = _inventory select 2 select 0;

private _uniformItems = _inventory select 0 select 1;
private _vestItems = _inventory select 1 select 1;
private _backpackItems = _inventory select 2 select 1;

//add containers
private _containers = [_uniform,_vest,_backpack];
private _removeContainerFuncs = [{removeUniform player;},{removeVest player;},{removeBackpackGlobal player;}];
private _addContainerFuncs = [
                              {player forceAddUniform (_this select 0);},
                              {player addVest (_this select 0);},
                              {player addBackpack (_this select 0);}
														 ];
{
	private _item = _x;
	if(_item isNotEqualTo "")then{
		private _amount = 1;
		private _index = [
			IDC_RSCDISPLAYARSENAL_TAB_UNIFORM,
			IDC_RSCDISPLAYARSENAL_TAB_VEST,
			IDC_RSCDISPLAYARSENAL_TAB_BACKPACK
		] select _foreachindex;
		
		private _addContainerFunc = (_addContainerFuncs select _foreachindex);
		
		call {
			if ([_itemCounts select _index, _item] call jn_fnc_arsenal_itemCount == -1) exitWith {
				[_item] call _addContainerFunc;
			};

			if ([_availableItems select _index, _item] call jn_fnc_arsenal_itemCount > 0) then {
				[_item] call _addContainerFunc;
				[_arrayTaken,_index,_item,_amount] call _addToArray;
				[_availableItems,_index,_item,_amount] call _removeFromArray;
			} else {
				private _oldItem = [_uniform_old,_vest_old,_backpack_old] select _foreachindex;
				if (_oldItem isNotEqualTo "") then {
					[_oldItem] call _addContainerFunc;
					_arrayReplaced = [_arrayReplaced,[_item,_oldItem]] call jn_fnc_arsenal_addToArray;
					[_arrayTaken,_index,_oldItem,1] call _addToArray;
				} else {
					_arrayMissing = [_arrayMissing,[_item,_amount]] call jn_fnc_arsenal_addToArray;
				};
			};
		};
	};
} forEach _containers;

// because addItemCargo doesn't enable grenades
private _addItemToContainer = {
	params ["_containerIndex", "_item"];
	switch (_containerIndex) do {
		case 0: { player addItemToUniform _item };
		case 1: { player addItemToVest _item };
		default { player addItemToBackpack _item };
	};
};

//add items to containers
{
	private _container = call (_x select 0);
	private _items = _x select 1;
	private _containerIndex = _forEachIndex;

	{
		private _item = _x;
		private _index = _item call jn_fnc_arsenal_itemType;
		if(_index == -1)then{
			private _amount = 1; // we will never know the ammo count in the magazines anymore :c
			_arrayMissing = [_arrayMissing,[_item,_amount]] call jn_fnc_arsenal_addToArray;
		} else {
			private _amountAvailable = [_availableItems select _index, _item] call jn_fnc_arsenal_itemCount;
			if (_index == IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL) then {
				private _amount = getNumber (configFile >> "CfgMagazines" >> _item >> "count");
				call {
					if ([_itemCounts select _index, _item] call jn_fnc_arsenal_itemCount == -1) exitWith {
						_container addMagazineAmmoCargo  [_item,1, _amount];
					};

					if(_amountAvailable < _amount) then {
						_arrayMissing = [_arrayMissing,[_item,(_amount - _amountAvailable)]] call jn_fnc_arsenal_addToArray;
						_amount = _amountAvailable max 0;
					};
					if (_amount == 0) exitWith {};				// Don't add empty mags
					[_arrayTaken,_index,_item,_amount] call _addToArray;
					[_availableItems,_index,_item,_amount] call _removeFromArray;
					_container addMagazineAmmoCargo  [_item,1, _amount];
				};
			} else {
				private _amount = 1;
				call {
					if ([_itemCounts select _index, _item] call jn_fnc_arsenal_itemCount == -1) exitWith {
						[_containerIndex, _item] call _addItemToContainer;
					};

					if (_amountAvailable >= _amount) then {
						[_containerIndex, _item] call _addItemToContainer;
						[_arrayTaken,_index,_item,_amount] call _addToArray;
						[_availableItems,_index,_item,_amount] call _removeFromArray;
					} else {
						_arrayMissing = [_arrayMissing,[_item,_amount]] call jn_fnc_arsenal_addToArray;
					};
				};
			};
		};
	} forEach _items;
} forEach [
	[{uniformContainer player},_uniformItems],
	[{vestContainer player},_vestItems],
	[{backpackContainer player},_backpackItems]
];


//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////  Update global
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

private _lookupConfigName = {
	private _class = param [0];
	private _configs = "configName _x == _class" configClasses (configFile >> "CfgWeapons");
	if (_configs isNotEqualTo []) exitWith {
		[_configs select 0] call BIS_fnc_displayName;
	};
	private _configs = "configName _x == _class" configClasses (configFile >> "CfgMagazines");
	if (_configs isNotEqualTo []) exitWith {
		[_configs select 0] call BIS_fnc_displayName;
	};
	_class;
};

private _arrayAdd = [_arrayPlaced, _arrayTaken] call _subtractArrays; //remove items that where not added
private _arrayRemove = [_arrayTaken, _arrayPlaced] call _subtractArrays;

_arrayAdd call jn_fnc_arsenal_addItem;
_arrayRemove call jn_fnc_arsenal_removeItem;

//create text for missing and replaced items
//we could use ingame names here but some items might not be ingame(disabled mod), but if you feel like it you can still add it.

private _reportTotal = "";
private _reportReplaced = "";
{
	private _nameNew = [_x select 0] call _lookupConfigName;
	private _nameOld = [_x select 1] call _lookupConfigName;
	_reportReplaced = _reportReplaced + _nameOld + " has been kept, because there is no " + _nameNew + "\n";
} forEach _arrayReplaced;

if(_reportReplaced isNotEqualTo "")then{
	_reportTotal = ("These items were not in the Arsenal, so the originals have been kept:\n" + _reportReplaced+"\n");
};

private _reportMissing = "";
{
	private _name = [_x select 0] call _lookupConfigName;
	private _amount = _x select 1;
	_reportMissing = _reportMissing + _name + " (" + (str _amount) + "x)\n";
}forEach _arrayMissing;

if(_reportMissing isNotEqualTo "")then{
	_reportTotal = (_reportTotal+"These items were not in the Arsenal:\n" + _reportMissing+"\n");
};

if(_reportTotal isNotEqualTo "")then{
	titleText[_reportTotal, "PLAIN"];
};


/*
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
[
	"13",
	[
		["U_BG_Guerilla2_3",["30Rnd_65x39_caseless_green","30Rnd_65x39_caseless_green","30Rnd_65x39_caseless_green"]],
		["",[]],
		["B_Carryall_oli",["30Rnd_65x39_caseless_green","30Rnd_65x39_caseless_green","30Rnd_65x39_caseless_green","30Rnd_65x39_caseless_green","30Rnd_65x39_caseless_green","30Rnd_65x39_caseless_green","30Rnd_65x39_caseless_green","30Rnd_65x39_caseless_green","30Rnd_65x39_caseless_green","30Rnd_65x39_caseless_green","30Rnd_65x39_caseless_green","30Rnd_65x39_caseless_green","30Rnd_65x39_caseless_green","30Rnd_65x39_caseless_green"]],
		"H_Beret_blk",
		"G_Bandanna_blk",
		"Binocular",
		["arifle_TRG21_F",["","","",""],""],
		["launch_I_Titan_F",["","","",""],"Titan_AA"],
		["",["","","",""],""],
		["ItemMap","ItemCompass","ItemWatch","ItemRadio","ItemGPS","NVGoggles"],
		["GreekHead_A3_01","Male01GRE",""]
	]
]
*/




