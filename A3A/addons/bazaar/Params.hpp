class PREFIX {
    class Params {
        class AllParams;
        class BMParams;
        class disableTrader;

        class ABZParamsSpacer : AllParams
        {
            after = "A3U_blackMarketDiscountWeapon";
            type = "BlackMarket";
        };
        class ABZGeneralParams : BMParams
        {
            title = "$STR_A3U_Bazaar_Params_GeneralParams";
            lockInGame = 1;
            lockOnSave = 0;
        };
        class GVAR(disableBazaar) : disableTrader
        {
            title = "$STR_A3U_Bazaar_Params_disableBazaar";
            tooltip = "$STR_A3U_Bazaar_Params_disableBazaar_desc";
            lockOnSave = 0;
            class dependencies {};
        };
        class GVAR(vendorCount) : ABZGeneralParams
        {
            title = "$STR_A3U_Bazaar_Params_vendorCount";
            tooltip = "$STR_A3U_Bazaar_Params_vendorCount_desc";
            values[] = {1, 2, 3, 4, 5, 6, 7, 8};
            texts[] = {"1", "2", "3", "4", "5", "6", "7", "8"};
            default = 3;
        };
        class GVAR(rotationMinutes) : ABZGeneralParams
        {
            title = "$STR_A3U_Bazaar_Params_rotationMinutes";
            tooltip = "$STR_A3U_Bazaar_Params_rotationMinutes_desc";
            values[] = {10, 30, 60, 90, 120, 180, 360};
            texts[] = {"10", "30", "60", "90", "120", "180", "360"};
            default = 90;
        };
        class GVAR(relocateEvery) : ABZGeneralParams
        {
            title = "$STR_A3U_Bazaar_Params_relocateEvery";
            tooltip = "$STR_A3U_Bazaar_Params_relocateEvery_desc";
            values[] = {0, 1, 2, 3, 4, 5, 10, 20};
            texts[] = {"$STR_params_helmetLossChance_0", "1", "2", "3", "4", "5", "10", "20"};
            default = 3;
        };
        class GVAR(markerMode) : ABZGeneralParams
        {
            title = "$STR_A3U_Bazaar_Params_markerMode";
            tooltip = "$STR_A3U_Bazaar_Params_markerMode_desc";
            values[] = {0, 1, 2};
            texts[] = {"$STR_A3U_Bazaar_Params_markerMode_None", "$STR_A3U_Bazaar_Params_markerMode_Town", "$STR_A3U_Bazaar_Params_markerMode_Exact"};
            default = 1;
            class difficulty
            {
                class solo
                {
                    easy = 2;
                    medium = 1;
                    hard = 0;
                };
                class small : solo {};
                class medium : solo {};
                class large : solo {};
            };
        };
        class GVAR(undercoverMode) : ABZGeneralParams
        {
            title = "$STR_A3U_Bazaar_Params_undercoverMode";
            tooltip = "$STR_A3U_Bazaar_Params_undercoverMode_desc";
            values[] = {0, 1, 2};
            texts[] = {"$STR_A3U_Bazaar_Params_undercoverMode_Never", "$STR_A3U_Bazaar_Params_undercoverMode_Always", "$STR_A3U_Bazaar_Params_undercoverMode_NotInRebelTowns"};
            default = 2;
            class difficulty
            {
                class solo
                {
                    easy = 0;
                    medium = 2;
                    hard = 2;
                };
                class small : solo {};
                class medium : solo {};
                class large : solo {};
            };
        };
        class GVAR(enemyRadius) : ABZGeneralParams
        {
            title = "$STR_A3U_Bazaar_Params_enemyRadius";
            tooltip = "$STR_A3U_Bazaar_Params_enemyRadius_desc";
            values[] = {0, 60, 120, 180, 240, 300};
            texts[] = {"$STR_params_afk_disabled", "60m", "120m", "180m", "240m", "300m"};
            default = 60;
        };
        class ABZParamsSpacer2 : AllParams
        {
            type = "BlackMarket";
        };
        class ABZStockParams : ABZGeneralParams
        {
            title = "$STR_A3U_Bazaar_Params_StockParams";
        };
        class GVAR(stockSource) : ABZStockParams
        {
            title = "$STR_A3U_Bazaar_Params_stockSource";
            tooltip = "$STR_A3U_Bazaar_Params_stockSource_desc";
            values[] = {1, 2, 3};
            texts[] = {"$STR_A3U_Bazaar_Params_stockSource_Factions", "$STR_A3U_Bazaar_Params_stockSource_FactionMods", "$STR_A3U_Bazaar_Params_stockSource_Everything"};
            default = 2;
        };
        class GVAR(slotCount) : ABZStockParams
        {
            title = "$STR_A3U_Bazaar_Params_slotCount";
            tooltip = "$STR_A3U_Bazaar_Params_slotCount_desc";
            values[] = {4, 8, 12, 16, 20, 24};
            texts[] = {"4", "8", "12", "16", "20", "24"};
            default = 12;
        };
        class GVAR(bulkSlots) : ABZStockParams
        {
            title = "$STR_A3U_Bazaar_Params_bulkSlots";
            tooltip = "$STR_A3U_Bazaar_Params_bulkSlots_desc";
            values[] = {0, 1, 2, 3, 4};
            texts[] = {"0", "1", "2", "3", "4"};
            default = 1;
        };
        class GVAR(bulkSize) : ABZStockParams
        {
            title = "$STR_A3U_Bazaar_Params_bulkSize";
            tooltip = "$STR_A3U_Bazaar_Params_bulkSize_desc";
            values[] = {0, 25, 50, 75, 100};
            texts[] = {"0", "25", "50", "75", "100"};
            default = 0;
        };
        class GVAR(vehSlots) : ABZStockParams
        {
            title = "$STR_A3U_Bazaar_Params_vehSlots";
            tooltip = "$STR_A3U_Bazaar_Params_vehSlots_desc";
            values[] = {0, 1, 2, 3, 4};
            texts[] = {"0", "1", "2", "3", "4"};
            default = 2;
        };
        class GVAR(tierScaling) : ABZStockParams
        {
            title = "$STR_A3U_Bazaar_Params_tierScaling";
            tooltip = "$STR_A3U_Bazaar_Params_tierScaling_desc";
            values[] = {0, 1};
            texts[] = {"$STR_antistasi_dialogs_generic_button_no_text", "$STR_antistasi_dialogs_generic_button_yes_text"};
            default = 1;
        };
        class GVAR(progression) : ABZStockParams
        {
            title = "$STR_A3U_Bazaar_Params_progression";
            tooltip = "$STR_A3U_Bazaar_Params_progression_desc";
            values[] = {0, 1, 2};
            texts[] = {"$STR_A3U_Bazaar_Params_progression_Off", "$STR_A3U_Bazaar_Params_progression_Gentle", "$STR_A3U_Bazaar_Params_progression_Strict"};
            default = 1;
            class difficulty
            {
                class solo
                {
                    easy = 0;
                    medium = 1;
                    hard = 2;
                };
                class small : solo {};
                class medium : solo {};
                class large : solo {};
            };
        };
        class ABZParamsSpacer3 : AllParams
        {
            type = "BlackMarket";
        };
        class ABZJobsRunsParams : ABZGeneralParams
        {
            title = "$STR_A3U_Bazaar_Params_JobsRunsParams";
        };
        class GVAR(jobs) : ABZJobsRunsParams
        {
            title = "$STR_A3U_Bazaar_Params_jobs";
            tooltip = "$STR_A3U_Bazaar_Params_jobs_desc";
            values[] = {0, 1};
            texts[] = {"$STR_antistasi_dialogs_generic_button_no_text", "$STR_antistasi_dialogs_generic_button_yes_text"};
            default = 1;
        };
        class GVAR(jobReward) : ABZJobsRunsParams
        {
            title = "$STR_A3U_Bazaar_Params_jobReward";
            tooltip = "$STR_A3U_Bazaar_Params_jobReward_desc";
            values[] = {5, 10, 15, 20, 25, 30};
            texts[] = {"0.5", "1", "1.5", "2", "2.5", "3"};
            default = 15;
        };
        class GVAR(runsEnabled) : ABZJobsRunsParams
        {
            title = "$STR_A3U_Bazaar_Params_runsEnabled";
            tooltip = "$STR_A3U_Bazaar_Params_runsEnabled_desc";
            values[] = {0, 1};
            texts[] = {"$STR_antistasi_dialogs_generic_button_no_text", "$STR_antistasi_dialogs_generic_button_yes_text"};
            default = 1;
        };
        class GVAR(runPayout) : ABZJobsRunsParams
        {
            title = "$STR_A3U_Bazaar_Params_runPayout";
            tooltip = "$STR_A3U_Bazaar_Params_runPayout_desc";
            values[] = {25, 50, 100, 200, 300};
            texts[] = {"0.25x", "0.5x", "1x", "2x", "3x"};
            default = 100;
        };
        class GVAR(seizure) : ABZJobsRunsParams
        {
            title = "$STR_A3U_Bazaar_Params_seizure";
            tooltip = "$STR_A3U_Bazaar_Params_seizure_desc";
            values[] = {0, 1};
            texts[] = {"$STR_params_afk_disabled", "$STR_params_afk_enabled"};
            default = 1;
            class dependencies
            {
                class GVAR(seizureSeconds)
                {
                    value = 0;
                    lockedByDependency = 1;
                };
            };
            class difficulty
            {
                class solo
                {
                    easy = 0;
                    medium = 1;
                    hard = 1;
                };
                class small : solo {};
                class medium : solo {};
                class large : solo {};
            };
        };
        class GVAR(seizureSeconds) : ABZJobsRunsParams
        {
            title = "$STR_A3U_Bazaar_Params_seizureSeconds";
            tooltip = "$STR_A3U_Bazaar_Params_seizureSeconds_desc";
            values[] = {15, 30, 60, 120, 180, 300};
            texts[] = {"15s", "30s", "1min", "2min", "3min", "5min"};
            default = 60;
            class difficulty
            {
                class solo
                {
                    easy = 300;
                    medium = 120;
                    hard = 60;
                };
                class small : solo {};
                class medium : solo {};
                class large : solo {};
            };
        };
        class ABZParamsSpacer4 : AllParams
        {
            type = "BlackMarket";
        };
        class ABZMoneyParams : ABZGeneralParams
        {
            title = "$STR_A3U_Bazaar_Params_MoneyParams";
        };
        class GVAR(vehMarkup) : ABZMoneyParams
        {
            title = "$STR_A3U_Bazaar_Params_vehMarkup";
            tooltip = "$STR_A3U_Bazaar_Params_vehMarkup_desc";
            values[] = {25, 50, 100, 200, 300};
            texts[] = {"25%", "50%", "100%", "200%", "300%"};
            default = 100;
        };
        class GVAR(priceMultiplier) : ABZMoneyParams
        {
            title = "$STR_A3U_Bazaar_Params_priceMultiplier";
            tooltip = "$STR_A3U_Bazaar_Params_priceMultiplier_desc";
            values[] = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10};
            texts[] = {"0x", "1x", "2x", "3x", "4x", "5x", "6x", "7x", "8x", "9x", "10x"};
            default = 1;
        };
        class GVAR(sellFraction) : ABZMoneyParams
        {
            title = "$STR_A3U_Bazaar_Params_sellFraction";
            tooltip = "$STR_A3U_Bazaar_Params_sellFraction_desc";
            values[] = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10};
            texts[] = {"0", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%"};
            default = 3;
        };
        class GVAR(bulkMultiplier) : ABZMoneyParams
        {
            title = "$STR_A3U_Bazaar_Params_bulkMultiplier";
            tooltip = "$STR_A3U_Bazaar_Params_bulkMultiplier_desc";
            values[] = {5, 10, 15, 20, 25, 30, 35, 40, 45, 50};
            texts[] = {"0.5x", "1x", "1.5x", "2x", "2.5x", "3x", "3.5x", "4x", "4.5x", "5x"};
            default = 15;
        };
        class GVAR(bulkDiscount) : ABZMoneyParams
        {
            title = "$STR_A3U_Bazaar_Params_bulkDiscount";
            tooltip = "$STR_A3U_Bazaar_Params_bulkDiscount_desc";
            values[] = {2, 4, 6, 8, 10, 12, 14, 16, 18, 20};
            texts[] = {"0.2x", "0.4x", "0.6x", "0.8x", "1x", "1.2x", "1.4x", "1.6x", "1.8x", "2x"};
            default = 6;
        };
        class GVAR(buyBackSeconds) : ABZMoneyParams
        {
            title = "$STR_A3U_Bazaar_Params_buyBackSeconds";
            tooltip = "$STR_A3U_Bazaar_Params_buyBackSeconds_desc";
            values[] = {0, 60, 120, 180, 240, 300};
            texts[] = {"$STR_params_afk_disabled", "1 min", "2 min", "3 min", "4 min", "5 min"};
            default = 60;
        };
        class ABZParamsSpacer5 : AllParams
        {
            type = "BlackMarket";
        };
        #if __A3_DEBUG__
        class GVAR(vehRequirements) : ABZGeneralParams
        {
            title = "$STR_A3U_Bazaar_Params_vehRequirements";
            tooltip = "$STR_A3U_Bazaar_Params_vehRequirements_desc";
            values[] = {0, 1};
            texts[] = {"$STR_A3U_Bazaar_Params_vehRequirements_None", "$STR_A3U_Bazaar_Params_vehRequirements_Same"};
            default = 1;
        };
        #endif
    };
};
