#include "..\..\script_component.hpp"

if !assert(params[
    ["_unit", nil, [objNull]]
]) exitWith {};

private _loadout = if (side group _unit isNotEqualTo teamPlayer) then {
    [];
} else {
    if (toLowerANSI worldName isEqualTo "enoch") then {
        [
            [], [], [],
            [selectRandom(FactionGet(civ,"uniforms") + FactionGet(reb,"uniforms")), []],
            [], [], "H_Hat_Tinfoil_F", "", [],
            [selectRandom unlockedmaps, "", "", selectRandom unlockedCompasses, selectRandom unlockedwatches, ""]
        ];
    } else {
        [
            [], [], [],
            [selectRandom(FactionGet(civ,"uniforms") + FactionGet(reb,"uniforms")), []],
            [], [], selectRandom FactionGet(civ,"headgear"), "", [],
            [selectRandom unlockedmaps, "", "", selectRandom unlockedCompasses, selectRandom unlockedwatches, ""]
        ];
    };
};

_unit setUnitLoadout _loadout;
_unit selectWeapon primaryWeapon _unit;

nil;
