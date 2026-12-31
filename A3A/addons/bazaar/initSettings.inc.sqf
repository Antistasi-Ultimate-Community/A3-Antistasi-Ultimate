// --- CBA settings (server-synced) ---
// Subcategories use CBA's documented "Category|Subcategory" pipe syntax.

// Most settings previously here in CBA settings have been moved to AU parameters, under the blackmarket and loot section
// The settings that remain here are either:
// - client-specific,
// - need rework of other systems (e.g. trader UI) before moving to parameter, and / or
// - questionable on whether we want to keep them at all
// -- Creep'nCrunch / jwoodruff40

// GENERAL
// a price setting changed mid-mission: rows already on the tables are
// brought up to the new rules (never down) on the server - fn_repriceRows
private _abzReprice = {
	if (isServer && {isNil "ABZ_repricePending"}) then {
		ABZ_repricePending = true;	// several settings changed at once: one pass
		[{
			ABZ_repricePending = nil;
			if ((call ABZ_fnc_repriceRows) > 0) then { call ABZ_fnc_queueSave };
		}] call CBA_fnc_execNextFrame;
	};
};

// v1.1.2 - per client (isGlobal 0): the dialog's fonts read it (config.cpp ABZ_S)
[
	"ABZ_uiScale", "SLIDER",
	["$STR_A3U_Bazaar_Settings_UIScale", "$STR_A3U_Bazaar_Settings_UIScale_Tooltip"],
	"Antistasi Bazaar|General",
	[0.7, 1.8, 1, 2],
	0, {}
] call CBA_fnc_addSetting;

[
	"ABZ_announce", "CHECKBOX",
	["$STR_A3U_Bazaar_Settings_Announce", "$STR_A3U_Bazaar_Settings_Announce_Tooltip"],
	"Antistasi Bazaar|General",
	true,
	1, {}
] call CBA_fnc_addSetting;

// STOCK
[
	"ABZ_bulkUnlockAnyway", "CHECKBOX",
	["$STR_A3U_Bazaar_Settings_BulkUnlockAnyway", "$STR_A3U_Bazaar_Settings_BulkUnlockAnyway_Tooltip"],
	"Antistasi Bazaar|Stock",
	false,
	1, _abzReprice
] call CBA_fnc_addSetting;

[
	"ABZ_bulkUnlockedToo", "CHECKBOX",
	["$STR_A3U_Bazaar_Settings_BulkUnlockedToo", "$STR_A3U_Bazaar_Settings_BulkUnlockedToo_Tooltip"],
	"Antistasi Bazaar|Stock",
	false,
	1, {}
] call CBA_fnc_addSetting;

// VEHICLES
[
	"ABZ_vehDelivery", "LIST",
	["$STR_A3U_Bazaar_Settings_VehDelivery", "$STR_A3U_Bazaar_Settings_VehDelivery_Tooltip"],
	"Antistasi Bazaar|Vehicles",
	[[0, 1], ["$STR_A3U_Bazaar_Settings_VehDelivery_Parked", "$STR_A3U_Bazaar_Settings_VehDelivery_HQ"], 0],
	1, {}
] call CBA_fnc_addSetting;

// MONEY
[
	"ABZ_funds", "LIST",
	["$STR_A3U_Bazaar_Settings_Funds", "$STR_A3U_Bazaar_Settings_Funds_Tooltip"],
	"Antistasi Bazaar|Money",
	[[0, 1], ["$STR_A3U_Bazaar_Settings_Funds_Personal", "$STR_A3U_Bazaar_Settings_Funds_Faction"], 0],
	1, {}
] call CBA_fnc_addSetting;
