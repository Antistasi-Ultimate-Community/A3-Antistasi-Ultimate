/*
	Author: Jeroen Notenbomer

	Description:
	Return a array of all items that are in a inventory of a vehicle/crate in the form of the jna_datalist

	Parameter(s):
	VEHICLE with a inventory

	Returns:
	ARRAY of arrays of arrays of items and amounts
*/


#include "\a3\ui_f\hpp\definedikcodes.inc"
#include "\a3\ui_f\hpp\defineresincldesign.inc"


private["_array","_addToArray","_unloadContainer"];
params ["_container", ["_isPlayer", false]];
_array = [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]];


_addToArray = {
	private ["_array","_index","_item","_amount"];
	_array = _this select 0;
	_index = _this select 1;
	_item = _this select 2;
	_amount = _this select 3;

	if!(_index == -1 || _item isEqualTo ""|| _amount == 0)then{
		_array set [_index,[_array select _index,[_item,_amount]] call jn_fnc_arsenal_addToArray];
	};
};

//recursion function to check all sub containers
_unloadContainer = {
	private _container_sub = _this;

	//magazines(exl. loaded ones)
	private _mags = [magazinesAmmoCargo _container_sub, magazinesAmmo _container_sub] select (_isPlayer);
	{
		private _item = _x select 0;
		private _amount = _x select 1;
		private _index = _item call jn_fnc_arsenal_itemType;
		[_array,_index,_item,_amount]call _addToArray;
	} forEach _mags;

	//items
	private _items = [itemCargo _container_sub, (items _container_sub) + (assignedItems player)] select (_isPlayer);
	{
		private _item = _x;
		private _index = _item call jn_fnc_arsenal_itemType;
		[_array,_index,_item,1]call _addToArray;
	} forEach _items;

	//backpacks
	private _backpacks = [backpackCargo _container_sub, [backpack _container_sub]] select (_isPlayer);
	{
		private _item = _x call A3A_fnc_basicBackpack;
		private _index = IDC_RSCDISPLAYARSENAL_TAB_BACKPACK;
		[_array,_index,_item,1]call _addToArray;
	} forEach _backpacks;

	//weapons and attachmetns
	private _attItems = [weaponsItemsCargo _container_sub, weaponsItems _container_sub] select (_isPlayer);
	// [["arifle_TRG21_GL_F","","","optic_dms",["ammo"],""]]
	{
		{
			private["_index","_item","_amount"];
			if(_x  isEqualType [] && {_x isNotEqualTo []})then{
				_item = _x select 0;
				_amount = _x select 1;
				_index = IDC_RSCDISPLAYARSENAL_TAB_CARGOMAGALL;
				[_array,_index,_item,_amount]call _addToArray;
			}else{
				if(_x isNotEqualTo "")then{
					_item = _x;
					_amount = 1;
					_index = _item call jn_fnc_arsenal_itemType;

					if(_index in [IDC_RSCDISPLAYARSENAL_TAB_PRIMARYWEAPON, IDC_RSCDISPLAYARSENAL_TAB_SECONDARYWEAPON, IDC_RSCDISPLAYARSENAL_TAB_HANDGUN])then{
						_item = _x call bis_fnc_baseWeapon;
					};


					if(_index != -1)then{
						[_array,_index,_item,_amount]call _addToArray;
					};
				};
			};
		}forEach _x;
	}forEach _attItems;



	//sub containers;
	if (_isPlayer) then {
		{
			private _item = _x;
			if (_x isNotEqualTo "") then {
				private _index = _item call jn_fnc_arsenal_itemType;
				[_array,_index,_item,1]call _addToArray;
			};
		} forEach [uniform _container_sub, vest _container_sub, headgear _container_sub, goggles _container_sub];
	} else {
		{
			_x select 1 call _unloadContainer;
		} forEach (everyContainer _container_sub);
	};
};

//startloop
_container call _unloadContainer;

//return array of items
_array;
