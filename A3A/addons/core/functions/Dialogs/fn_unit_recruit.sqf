#include "..\..\script_component.hpp"
FIX_LINE_NUMBERS()

#ifdef UseDoomGUI
    ERROR("Disabled due to UseDoomGUI Switch.")
#else
	createDialog "unitRecruit";
#endif

sleep 1;

private _display = findDisplay 100;

if (isNull _display) exitWith {};

[
    [104, "unitRifle"],
    [105, "unitMG"],
    [107, "unitEng"],
    [108, "unitExp"],
    [109, "unitGL"],
    [110, "unitSniper"],
    [111, "unitLAT"],
    [112, "unitAT"],
    [113, "unitAA"],
    [126, "unitMedic"]
] apply {
    _x params ["_idc", "_unitType"];
    _display displayCtrl _idc ctrlSetTooltip format[localize "STR_dialog_cost_hire_no_HR", server getVariable FactionGet(reb,_unitType), A3A_faction_civ get "currencySymbol"];
};
