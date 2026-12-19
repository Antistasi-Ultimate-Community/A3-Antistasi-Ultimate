/*
    Author:
        Silence, Maxx
    
    Description:
        Gets a cargo list from CfgCargo
    
    Params:
        _type <STRING> <Default: ""> - "supplies", "armaments", "food" or "vehicleParts". "" picks a category by weight
        _count <NUMBER> <Default: -1> - number of cargo pieces. -1 uses the amount from config
    
    Dependencies:
        A3A_factionEquipFlags
    
    Scope:
        Server, Client
    
    Environment:
        Unscheduled
    
    Usage:
        call A3U_fnc_LOG_delivery_getCargo;
        ["food", 4] call A3U_fnc_LOG_delivery_getCargo;
    
    Return:
        [_cargo, _cargoNum, _type] <[STRING|ARRAY, NUMBER, STRING]>
        _cargo is a classname when _cargoNum > 0, or an array of classnames (one piece each) when _cargoNum is -1
*/

#include "..\..\script_component.hpp"

params [["_type", "", [""]], ["_count", -1, [0]]];

private _cfg = (configFile >> "A3U" >> "CfgCargo");
private _cfgConditionEra = ["modern", "lowTech"] select ("lowTech" in A3A_factionEquipFlags);
private _cfgCondition = format [
    "!('base' in configName _x) && {configName _x isNotEqualTo 'cargoValues'} && {'%1' in (getArray (_x >> 'flag'))}",
    _cfgConditionEra
];

private _cfgCategories = _cfgCondition configClasses _cfg;
private _cfgCategoriesOfType = _cfgCategories select {getText (_x >> "type") isEqualTo _type};

private _cfgCategory = if (_type isNotEqualTo "" && {_cfgCategoriesOfType isNotEqualTo []}) then {
    selectRandom _cfgCategoriesOfType // Asked for a type: weight doesn't matter, so weight 0 categories still work
} else {
    if (_type isNotEqualTo "") then {Error_1("Delivery cargo type %1 not found, picking a random type",_type)};
    private _weighted = [];
    {_weighted append [_x, getNumber (_x >> "weight")]} forEach _cfgCategories;
    selectRandomWeighted _weighted
};

_type = getText (_cfgCategory >> "type");

private _cfgCargoTypes = "true" configClasses (_cfgCategory >> "cargoTypes");
private _cargoTypes = createHashMap;
private _cargoTypesWeighted = [];

_cfgCargoTypes apply {
    private _name = configName _x;
    _cargoTypes set [_name, getArray (_x >> "cargo")];
    _cargoTypesWeighted append [_name, getNumber (_x >> "weight")];
};

private _cargoTypeRandom = selectRandomWeighted _cargoTypesWeighted;
private _cargoFull = selectRandom (_cargoTypes get _cargoTypeRandom);
// {"class", amount} spawns amount of one class. {"classA", "classB", ...} spawns one of each listed class.
private _isClassList = (_cargoFull#1) isEqualType "";
private _cargoNum = [_cargoFull#1, -1] select _isClassList;
private _cargo = [_cargoFull#0, _cargoFull] select _isClassList;

// Requested piece count overrides the config amount
if (_count > 0) then {
    if (_isClassList) then {
        private _classes = _cargo;
        _cargo = [];
        for "_i" from 1 to _count do {_cargo pushBack selectRandom _classes};
    } else {
        _cargoNum = _count;
    };
};

Debug_4("Delivery cargo picked: %1 > %2 > %3 > %4",configName _cfgCategory,_cargoTypeRandom,_cargo,_cargoNum);

[_cargo, _cargoNum, _type];
