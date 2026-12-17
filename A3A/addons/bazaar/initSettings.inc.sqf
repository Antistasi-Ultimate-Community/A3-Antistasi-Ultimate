// --- CBA settings (server-synced) ---
// Subcategories use CBA's documented "Category|Subcategory" pipe syntax.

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
	"ABZ_vendorCount", "SLIDER",
	["$STR_A3U_Bazaar_Settings_VendorCount", "$STR_A3U_Bazaar_Settings_VendorCount_Tooltip"],
	"Antistasi Bazaar|General",
	[1, 8, 3, 0],
	1, {}
] call CBA_fnc_addSetting;

[
	"ABZ_rotationMinutes", "SLIDER",
	["$STR_A3U_Bazaar_Settings_RotationMinutes", "$STR_A3U_Bazaar_Settings_RotationMinutes_Tooltip"],
	"Antistasi Bazaar|General",
	[5, 360, 90, 0],
	1, {}
] call CBA_fnc_addSetting;

[
	"ABZ_relocateEvery", "SLIDER",
	["$STR_A3U_Bazaar_Settings_RelocateEvery", "$STR_A3U_Bazaar_Settings_RelocateEvery_Tooltip"],
	"Antistasi Bazaar|General",
	[0, 20, 3, 0],
	1, {}
] call CBA_fnc_addSetting;

[
	"ABZ_markerMode", "LIST",
	["$STR_A3U_Bazaar_Settings_MarkerMode", "$STR_A3U_Bazaar_Settings_MarkerMode_Tooltip"],
	"Antistasi Bazaar|General",
	[[0, 1, 2], ["$STR_A3U_Bazaar_Settings_MarkerMode_None", "$STR_A3U_Bazaar_Settings_MarkerMode_Town", "$STR_A3U_Bazaar_Settings_MarkerMode_Exact"], 1],
	1, {}
] call CBA_fnc_addSetting;

[
	"ABZ_announce", "CHECKBOX",
	["$STR_A3U_Bazaar_Settings_Announce", "$STR_A3U_Bazaar_Settings_Announce_Tooltip"],
	"Antistasi Bazaar|General",
	true,
	1, {}
] call CBA_fnc_addSetting;

[
	"ABZ_persistence", "CHECKBOX",
	["$STR_A3U_Bazaar_Settings_Persistence", "$STR_A3U_Bazaar_Settings_Persistence_Tooltip"],
	"Antistasi Bazaar|General",
	true,
	1, {}
] call CBA_fnc_addSetting;

// STOCK
[
	"ABZ_stockSource", "LIST",
	["$STR_A3U_Bazaar_Settings_StockSource", "$STR_A3U_Bazaar_Settings_StockSource_Tooltip"],
	"Antistasi Bazaar|Stock",
	[[0, 1], ["$STR_A3U_Bazaar_Settings_StockSource_Factions", "$STR_A3U_Bazaar_Settings_StockSource_Everything"], 0],
	1, {}
] call CBA_fnc_addSetting;

[
	"ABZ_slotCount", "SLIDER",
	["$STR_A3U_Bazaar_Settings_SlotCount", "$STR_A3U_Bazaar_Settings_SlotCount_Tooltip"],
	"Antistasi Bazaar|Stock",
	[4, 24, 12, 0],
	1, {}
] call CBA_fnc_addSetting;

[
	"ABZ_bulkSlots", "SLIDER",
	["$STR_A3U_Bazaar_Settings_BulkSlots", "$STR_A3U_Bazaar_Settings_BulkSlots_Tooltip"],
	"Antistasi Bazaar|Stock",
	[0, 4, 2, 0],
	1, {}
] call CBA_fnc_addSetting;

[
	"ABZ_bulkSize", "SLIDER",
	["$STR_A3U_Bazaar_Settings_BulkSize", "$STR_A3U_Bazaar_Settings_BulkSize_Tooltip"],
	"Antistasi Bazaar|Stock",
	[0, 100, 0, 0],
	1, _abzReprice
] call CBA_fnc_addSetting;

[
	"ABZ_tierScaling", "CHECKBOX",
	["$STR_A3U_Bazaar_Settings_TierScaling", "$STR_A3U_Bazaar_Settings_TierScaling_Tooltip"],
	"Antistasi Bazaar|Stock",
	true,
	1, {}
] call CBA_fnc_addSetting;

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

// JOBS
[
	"ABZ_jobs", "CHECKBOX",
	["$STR_A3U_Bazaar_Settings_Jobs", "$STR_A3U_Bazaar_Settings_Jobs_Tooltip"],
	"Antistasi Bazaar|Jobs",
	true,
	1, {}
] call CBA_fnc_addSetting;

[
	"ABZ_jobReward", "SLIDER",
	["$STR_A3U_Bazaar_Settings_JobReward", "$STR_A3U_Bazaar_Settings_JobReward_Tooltip"],
	"Antistasi Bazaar|Jobs",
	[0.5, 3, 1.5, 2],
	1, {}
] call CBA_fnc_addSetting;

// VEHICLES
[
	"ABZ_vehSlots", "SLIDER",
	["$STR_A3U_Bazaar_Settings_VehSlots", "$STR_A3U_Bazaar_Settings_VehSlots_Tooltip"],
	"Antistasi Bazaar|Vehicles",
	[0, 4, 2, 0],
	1, {}
] call CBA_fnc_addSetting;

[
	"ABZ_vehRequirements", "LIST",
	["$STR_A3U_Bazaar_Settings_VehRequirements", "$STR_A3U_Bazaar_Settings_VehRequirements_Tooltip"],
	"Antistasi Bazaar|Vehicles",
	[[0, 1], ["$STR_A3U_Bazaar_Settings_VehRequirements_Same", "$STR_A3U_Bazaar_Settings_VehRequirements_None"], 0],
	1, {}
] call CBA_fnc_addSetting;

[
	"ABZ_vehDelivery", "LIST",
	["$STR_A3U_Bazaar_Settings_VehDelivery", "$STR_A3U_Bazaar_Settings_VehDelivery_Tooltip"],
	"Antistasi Bazaar|Vehicles",
	[[0, 1], ["$STR_A3U_Bazaar_Settings_VehDelivery_Parked", "$STR_A3U_Bazaar_Settings_VehDelivery_HQ"], 0],
	1, {}
] call CBA_fnc_addSetting;

[
	"ABZ_vehMarkup", "SLIDER",
	["$STR_A3U_Bazaar_Settings_VehMarkup", "$STR_A3U_Bazaar_Settings_VehMarkup_Tooltip"],
	"Antistasi Bazaar|Vehicles",
	[0.25, 3, 1, 2],
	1, {}
] call CBA_fnc_addSetting;

// MONEY
[
	"ABZ_priceMultiplier", "SLIDER",
	["$STR_A3U_Bazaar_Settings_PriceMultiplier", "$STR_A3U_Bazaar_Settings_PriceMultiplier_Tooltip"],
	"Antistasi Bazaar|Money",
	[0, 10, 1, 2],
	1, _abzReprice
] call CBA_fnc_addSetting;

[
	"ABZ_sellFraction", "SLIDER",
	["$STR_A3U_Bazaar_Settings_SellFraction", "$STR_A3U_Bazaar_Settings_SellFraction_Tooltip"],
	"Antistasi Bazaar|Money",
	[0, 1, 0.3, 2],
	1, {}
] call CBA_fnc_addSetting;

[
	"ABZ_bulkMultiplier", "SLIDER",
	["$STR_A3U_Bazaar_Settings_BulkMultiplier", "$STR_A3U_Bazaar_Settings_BulkMultiplier_Tooltip"],
	"Antistasi Bazaar|Money",
	[0.5, 5, 1.5, 2],
	1, _abzReprice
] call CBA_fnc_addSetting;

[
	"ABZ_bulkDiscount", "SLIDER",
	["$STR_A3U_Bazaar_Settings_BulkDiscount", "$STR_A3U_Bazaar_Settings_BulkDiscount_Tooltip"],
	"Antistasi Bazaar|Money",
	[0.2, 2, 0.6, 2],
	1, _abzReprice
] call CBA_fnc_addSetting;

[
	"ABZ_funds", "LIST",
	["$STR_A3U_Bazaar_Settings_Funds", "$STR_A3U_Bazaar_Settings_Funds_Tooltip"],
	"Antistasi Bazaar|Money",
	[[0, 1], ["$STR_A3U_Bazaar_Settings_Funds_Personal", "$STR_A3U_Bazaar_Settings_Funds_Faction"], 0],
	1, {}
] call CBA_fnc_addSetting;

// RISK
[
	"ABZ_undercoverMode", "LIST",
	["$STR_A3U_Bazaar_Settings_UndercoverMode", "$STR_A3U_Bazaar_Settings_UndercoverMode_Tooltip"],
	"Antistasi Bazaar|Risk",
	[[0, 1, 2], ["$STR_A3U_Bazaar_Settings_UndercoverMode_Never", "$STR_A3U_Bazaar_Settings_UndercoverMode_Always", "$STR_A3U_Bazaar_Settings_UndercoverMode_NotInRebelTowns"], 1],
	1, {}
] call CBA_fnc_addSetting;

[
	"ABZ_enemyRadius", "SLIDER",
	["$STR_A3U_Bazaar_Settings_EnemyRadius", "$STR_A3U_Bazaar_Settings_EnemyRadius_Tooltip"],
	"Antistasi Bazaar|Risk",
	[0, 300, 60, 0],
	1, {}
] call CBA_fnc_addSetting;

[
	"ABZ_seizure", "CHECKBOX",
	["$STR_A3U_Bazaar_Settings_Seizure", "$STR_A3U_Bazaar_Settings_Seizure_Tooltip"],
	"Antistasi Bazaar|Risk",
	true,
	1, {}
] call CBA_fnc_addSetting;

[
	"ABZ_seizureSeconds", "SLIDER",
	["$STR_A3U_Bazaar_Settings_SeizureSeconds", "$STR_A3U_Bazaar_Settings_SeizureSeconds_Tooltip"],
	"Antistasi Bazaar|Risk",
	[15, 300, 60, 0],
	1, {}
] call CBA_fnc_addSetting;

// MONEY (v1.1.0)
[
	"ABZ_buyBackSeconds", "SLIDER",
	["$STR_A3U_Bazaar_Settings_BuyBackSeconds", "$STR_A3U_Bazaar_Settings_BuyBackSeconds_Tooltip"],
	"Antistasi Bazaar|Money",
	[0, 300, 60, 0],
	1, {}
] call CBA_fnc_addSetting;

// SMUGGLING RUNS (v1.1.0)
[
	"ABZ_runsEnabled", "CHECKBOX",
	["$STR_A3U_Bazaar_Settings_RunsEnabled", "$STR_A3U_Bazaar_Settings_RunsEnabled_Tooltip"],
	"Antistasi Bazaar|Smuggling Runs",
	true,
	1, {}
] call CBA_fnc_addSetting;

[
	"ABZ_runPayout", "SLIDER",
	["$STR_A3U_Bazaar_Settings_RunPayout", "$STR_A3U_Bazaar_Settings_RunPayout_Tooltip"],
	"Antistasi Bazaar|Smuggling Runs",
	[0.25, 3, 1, 2],
	1, {}
] call CBA_fnc_addSetting;

// PROGRESSION (v1.1.0)
[
	"ABZ_progression", "LIST",
	["$STR_A3U_Bazaar_Settings_Progression", "$STR_A3U_Bazaar_Settings_Progression_Tooltip"],
	"Antistasi Bazaar|Progression",
	[[0, 1, 2], ["$STR_A3U_Bazaar_Settings_Progression_Off", "$STR_A3U_Bazaar_Settings_Progression_Gentle", "$STR_A3U_Bazaar_Settings_Progression_Strict"], 0],
	1, {}
] call CBA_fnc_addSetting;
