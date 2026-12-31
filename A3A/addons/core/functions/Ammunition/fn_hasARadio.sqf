/*
Author: Håkon
Description:
    checks if passed unit has a radio or backpack radio.
    compatible with vanilla, TFAR, vn, ACRE and TRE (ACRE and TRE radios are inventory items marked acre_isRadio)

Argument: <Object> Unit to check if has a radio

Return Value: <Bool> unit has radio or backpack radio

Scope: Any
Environment: Any
Public: Yes
Dependencies:
Performance: 0.009 - 0.011ms

Example: _unit call A3A_fnc_hasRadio;

License: MIT License
*/
(_this getSlotItemName 611 isNotEqualTo "") || { backpack _this in allBackpacksRadio }
|| { A3A_hasACRE && { (items _this) findIf { getNumber (configFile >> "CfgWeapons" >> _x >> "acre_isRadio") == 1 } > -1 } };
