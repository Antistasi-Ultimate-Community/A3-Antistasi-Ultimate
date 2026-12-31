/*
    Maintainer:
        Creep'nCrunch / jwoodruff40
    
    Description:
        Returns consolidated array of all weapons, magazines, explosives, items, uniforms, and backpacks from the mods used by the campaign's factions,
            for use in building a pool of all available equipment to be stocked at bazaar vendors when 'Faction Mods' is selected as the stock source,
            without needing another full config scan unique to the bazaar.
        In addition to being much faster since we don't need to do another full config scan,
            the config sorting backing the allXXX arrays does a better job of filtering out useless entries, such as vehicle ammo and weapons
    
    Params:
        None
    
    Dependencies:
        allXXX equipment arrays, built from fn_configSort, fn_equipmentSort, fn_itemSort, fn_equipmentIsValidForCurrentModset
    
    Scope:
        Server
    
    Environment:
        Unscheduled
    
    Usage:
        _classes = call ABZ_fnc_poolFromFactionMods;
    
    Return:
        <ARRAY> of all weapons, magazines, explosives, items, uniforms, and backpacks
*/

allWeapons + allMagazines + allExplosives + allItems + allUniforms + allBackpacks;
