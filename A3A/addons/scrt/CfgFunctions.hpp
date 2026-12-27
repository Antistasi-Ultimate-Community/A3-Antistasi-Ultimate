class CfgFunctions {
    class SCRT {
        class Arsenal {
            SPATHTO_FNC(..\Arsenal,arsenal_clearLoadout);
            SPATHTO_FNC(..\Arsenal,arsenal_getSimilarWeapons);
            SPATHTO_FNC(..\Arsenal,arsenal_loadoutArsenal);
        };

        class Common {
            SPATHTO_FNC(..\Common,common_addActionMove);
            SPATHTO_FNC(..\Common,common_addRandomMoneyCargo);
            SPATHTO_FNC(..\Common,common_addRandomMoneyMagazine);
            SPATHTO_FNC(..\Common,common_airdropCargo);
            SPATHTO_FNC(..\Common,common_attachLightSource);
            SPATHTO_FNC(..\Common,common_buyReviveKitBox);
            SPATHTO_FNC(..\Common,common_chemicalDamage);
            SPATHTO_FNC(..\Common,common_defeatFactionIfPossible);
            SPATHTO_FNC(..\Common,common_fillSupplyDrop);
            SPATHTO_FNC(..\Common,common_findSafePositionForVehicle);
            SPATHTO_FNC(..\Common,common_fixCupRhsLaunchers);
            SPATHTO_FNC(..\Common,common_getMilAdminGarrisonPositions);
            SPATHTO_FNC(..\Common,common_getNearPlayers);
            SPATHTO_FNC(..\Common,common_getPromotionThreshold);
            SPATHTO_FNC(..\Common,common_givePrisonerReleasePaycheck);
            SPATHTO_FNC(..\Common,common_hcTransfer);
            SPATHTO_FNC(..\Common,common_moveObject);
            SPATHTO_FNC(..\Common,common_moveOutpostStatic);
            SPATHTO_FNC(..\Common,common_moveStatic);
            SPATHTO_FNC(..\Common,common_panicFlee);
            SPATHTO_FNC(..\Common,common_paradropVehicle);
            SPATHTO_FNC(..\Common,common_rebelSalary);
            SPATHTO_FNC(..\Common,common_recon);
            SPATHTO_FNC(..\Common,common_removeActionMove);
            SPATHTO_FNC(..\Common,common_reveal);
            SPATHTO_FNC(..\Common,common_revive);
            SPATHTO_FNC(..\Common,common_scanHorizon);
            SPATHTO_FNC(..\Common,common_selectAndApplyLeaderIntel);
            SPATHTO_FNC(..\Common,common_set3dIcons);
            SPATHTO_FNC(..\Common,common_shareFactionMoneyWithMembers);
            SPATHTO_FNC(..\Common,common_sinkShip);
            SPATHTO_FNC(..\Common,common_supplyDrop);
            SPATHTO_FNC(..\Common,common_triggerArtilleryResponseEH);
            SPATHTO_FNC(..\Common,common_unconsciousEventHandler);
            SPATHTO_FNC(..\Common,common_unflipVehicle);
            SPATHTO_FNC(..\Common,common_updateArsenal);
        };

        class Effect {
            SPATHTO_FNC(..\Effect,effect_createBurningDebrisEffect);
            SPATHTO_FNC(..\Effect,effect_createGasEffect);
            SPATHTO_FNC(..\Effect,effect_createSmallExplosionEffect);
            SPATHTO_FNC(..\Effect,effect_crashingEffects);
            SPATHTO_FNC(..\Effect,effect_orbitalDropEffect);
        };

        class Rally {
            SPATHTO_FNC(..\Rally,rally_deleteRallyPoint);
            SPATHTO_FNC(..\Rally,rally_placeRallyPoint);
            SPATHTO_FNC(..\Rally,rally_toggleRallyPoint);
            SPATHTO_FNC(..\Rally,rally_travelToRallyPoint);
        };

        class Trader {
            SPATHTO_FNC(..\Trader,trader_addVehicleMarketAction);
            SPATHTO_FNC(..\Trader,trader_createTrader);
            SPATHTO_FNC(..\Trader,trader_prepareTraderQuest);
            SPATHTO_FNC(..\Trader,trader_removeUnlockedItemsFromStock);
            SPATHTO_FNC(..\Trader,trader_rerollTrader);
            SPATHTO_FNC(..\Trader,trader_setStockType);
            SPATHTO_FNC(..\Trader,trader_setTraderDiscount);
        };

        class Loot {
            SPATHTO_FNC(..\Loot,loot_addactionloot);
            SPATHTO_FNC(..\Loot,loot_createlootcrate);
            SPATHTO_FNC(..\Loot,loot_gatherloot);
            SPATHTO_FNC(..\Loot,loot_removeactionloot);
        };

        class Misc {
            SPATHTO_FNC(..\Misc,misc_canAddItemToContainer);
            SPATHTO_FNC(..\Misc,misc_createBelonging);
            SPATHTO_FNC(..\Misc,misc_deniedHint);
            SPATHTO_FNC(..\Misc,misc_extendPosition);
            SPATHTO_FNC(..\Misc,misc_followCamera);
            SPATHTO_FNC(..\Misc,misc_getAccentColor);
            SPATHTO_FNC(..\Misc,misc_getLoadoutName);
            SPATHTO_FNC(..\Misc,misc_getMissionTitle);
            SPATHTO_FNC(..\Misc,misc_getRebelPlayers);
            SPATHTO_FNC(..\Misc,misc_getTimeLimit);
            SPATHTO_FNC(..\Misc,misc_getWorldName);
            SPATHTO_FNC(..\Misc,misc_getWorldPlaces);
            SPATHTO_FNC(..\Misc,misc_isInHouse);
            SPATHTO_FNC(..\Misc,misc_orbitingCamera);
            SPATHTO_FNC(..\Misc,misc_tryInitVehicle);
            SPATHTO_FNC(..\Misc,misc_updateRichPresence);
        };

        class Paradrop {
            file = QPATHTOFOLDER(Paradrop);
            SPATHTO_FNC(..\Paradrop,paradrop_getPlayersToParadrop);
            SPATHTO_FNC(..\Paradrop,paradrop_jump);
            SPATHTO_FNC(..\Paradrop,paradrop_movePlayerToPlane);
            SPATHTO_FNC(..\Paradrop,paradrop_prepare);
        };

        class Unit {
            file = QPATHTOFOLDER(Unit);
            SPATHTO_FNC(..\Unit,UNIT_GETUNITMAP);
            SPATHTO_FNC(..\Unit,UNIT_GETTIERED);
            SPATHTO_FNC(..\Unit,UNIT_FLATTENTIER);
        };

        class Garrison {
            file = QPATHTOFOLDER(Garrison);
            SPATHTO_FNC(..\Garrison,garrison_rollOversizeGarrison);
            SPATHTO_FNC(..\Garrison,garrison_rollOversizeVehicle);
        };

        class Build {
            SPATHTO_FNC(..\Build,build_addConstruction);
            SPATHTO_FNC(..\Build,build_initZeusPersistence);
            SPATHTO_FNC(..\Build,build_prepareAndStartConstruction);
            SPATHTO_FNC(..\Build,build_removeConstruction);
            SPATHTO_FNC(..\Build,build_saveConstruction);
            SPATHTO_FNC(..\Build,build_trimConstructions);
            SPATHTO_FNC(..\Build,build_updateConstruction);
        };

        class Location {
            SPATHTO_FNC(..\Location,location_createpatrols);
            SPATHTO_FNC(..\Location,location_removemiladmin);
        };

        class Outpost {
            SPATHTO_FNC(..\Outpost,outpost_cancelOutpostTask);
            SPATHTO_FNC(..\Outpost,outpost_createAa);
            SPATHTO_FNC(..\Outpost,outpost_createAaDistance);
            SPATHTO_FNC(..\Outpost,outpost_createAt);
            SPATHTO_FNC(..\Outpost,outpost_createAtDistance);
            SPATHTO_FNC(..\Outpost,outpost_createHmg);
            SPATHTO_FNC(..\Outpost,outpost_createHmgDistance);
            SPATHTO_FNC(..\Outpost,outpost_createRoadblock);
            SPATHTO_FNC(..\Outpost,outpost_createRoadblockDistance);
            SPATHTO_FNC(..\Outpost,outpost_createWatchpost);
            SPATHTO_FNC(..\Outpost,outpost_createWatchpostDistance);
        };

        class UI {
            SPATHTO_FNC(..\UI,ui_assignRivalsAttackLocationEventHandler);
            SPATHTO_FNC(..\UI,ui_changeTab);
            SPATHTO_FNC(..\UI,ui_clearOutpost);
            SPATHTO_FNC(..\UI,ui_clearRivals);
            SPATHTO_FNC(..\UI,ui_clearSupport);
            SPATHTO_FNC(..\UI,ui_createConstructionMenu);
            SPATHTO_FNC(..\UI,ui_createRebelLoadoutMenu);
            SPATHTO_FNC(..\UI,ui_disbandGarrisonEventHandler);
            SPATHTO_FNC(..\UI,ui_dispose);
            SPATHTO_FNC(..\UI,ui_editParamsMenu);
            SPATHTO_FNC(..\UI,ui_establishOutpostEventHandler);
            SPATHTO_FNC(..\UI,ui_getSwitchLookup);
            SPATHTO_FNC(..\UI,ui_hqTabEventHandler);
            SPATHTO_FNC(..\UI,ui_launchSupport);
            SPATHTO_FNC(..\UI,ui_manageSupportTabEventHandler);
            SPATHTO_FNC(..\UI,ui_minefieldEventHandler);
            SPATHTO_FNC(..\UI,ui_populateBlackMarket);
            SPATHTO_FNC(..\UI,ui_populateCommanderMenu);
            SPATHTO_FNC(..\UI,ui_populateGameOptionsMenu);
            SPATHTO_FNC(..\UI,ui_populateRebelMenu);
            SPATHTO_FNC(..\UI,ui_populateVehicleBox);
            SPATHTO_FNC(..\UI,ui_prepareConstructionBuild);
            SPATHTO_FNC(..\UI,ui_prepareConstructionRemoval);
            SPATHTO_FNC(..\UI,ui_recruitGarrisonEventHandler);
            SPATHTO_FNC(..\UI,ui_respawnPetros);
            SPATHTO_FNC(..\UI,ui_setAssignRivalsAttackLocationMode);
            SPATHTO_FNC(..\UI,ui_setAvailableBuildingTypes);
            SPATHTO_FNC(..\UI,ui_setBuildTypeCostText);
            SPATHTO_FNC(..\UI,ui_setDisbandMode);
            SPATHTO_FNC(..\UI,ui_setEstablishOutpostMode);
            SPATHTO_FNC(..\UI,ui_setMinefieldCost);
            SPATHTO_FNC(..\UI,ui_setMinefieldMode);
            SPATHTO_FNC(..\UI,ui_setOutpostCost);
            SPATHTO_FNC(..\UI,ui_setRebuildAssetMode);
            SPATHTO_FNC(..\UI,ui_setRecruitMode);
            SPATHTO_FNC(..\UI,ui_setSupportCostText);
            SPATHTO_FNC(..\UI,ui_showDynamicTextMessage);
            SPATHTO_FNC(..\UI,ui_showMessage);
            SPATHTO_FNC(..\UI,ui_showRivalsActivity);
            SPATHTO_FNC(..\UI,ui_switchButton);
            SPATHTO_FNC(..\UI,ui_toggleCommanderMenu);
            SPATHTO_FNC(..\UI,ui_toggleMenuBlur);
            SPATHTO_FNC(..\UI,ui_updateSupportMenu);
        };

        class Encounter  {
            SPATHTO_FNC(..\Encounter,encounter_civHeli);
            SPATHTO_FNC(..\Encounter,encounter_civPlane);
            SPATHTO_FNC(..\Encounter,encounter_fleeingCivConvoy);
            SPATHTO_FNC(..\Encounter,encounter_frontlineSkirmish);
            SPATHTO_FNC(..\Encounter,encounter_gameEventLoop);
            SPATHTO_FNC(..\Encounter,encounter_HeliSlingloadCargo);
            SPATHTO_FNC(..\Encounter,encounter_MedEvac);
            SPATHTO_FNC(..\Encounter,encounter_police);
            SPATHTO_FNC(..\Encounter,encounter_policeHostages);
            SPATHTO_FNC(..\Encounter,encounter_policeSkirmish);
            SPATHTO_FNC(..\Encounter,encounter_postAmbush);
            SPATHTO_FNC(..\Encounter,encounter_postAmbushConvoy);
            SPATHTO_FNC(..\Encounter,encounter_postBattle);
            SPATHTO_FNC(..\Encounter,encounter_repair);
            SPATHTO_FNC(..\Encounter,encounter_selectAndExecuteEvent);
            SPATHTO_FNC(..\Encounter,encounter_SpecOpsAirdrop);
            SPATHTO_FNC(..\Encounter,encounter_vehicleMove);
            SPATHTO_FNC(..\Encounter,encounter_vehiclePatrol);
        };

        class Support {
            SPATHTO_FNC(..\Support,support_chemicalBomb);
            SPATHTO_FNC(..\Support,support_flareBarrage);
            SPATHTO_FNC(..\Support,support_lootHeli);
            SPATHTO_FNC(..\Support,support_planeParadropRun);
            SPATHTO_FNC(..\Support,support_planePayloadedRun);
            SPATHTO_FNC(..\Support,support_planeReconRun);
            SPATHTO_FNC(..\Support,support_smokeBarrage);
        };

        class Composition {
            SPATHTO_FNC(..\Composition,composition_rivals1);
            SPATHTO_FNC(..\Composition,composition_rivals2);
            SPATHTO_FNC(..\Composition,composition_rivals3);
        };

        class Rivals {
            SPATHTO_FNC(..\Rivals,rivals_activate);
            SPATHTO_FNC(..\Rivals,rivals_activityUpdateLoop);
            SPATHTO_FNC(..\Rivals,rivals_addProgressToRivalsLocationReveal);
            SPATHTO_FNC(..\Rivals,rivals_calculateActivity);
            SPATHTO_FNC(..\Rivals,rivals_chooseGroupToSpawn);
            SPATHTO_FNC(..\Rivals,rivals_createLaptop);
            SPATHTO_FNC(..\Rivals,rivals_defeat);
            SPATHTO_FNC(..\Rivals,rivals_destroyLocation);
            SPATHTO_FNC(..\Rivals,rivals_encounter_carDemo);
            SPATHTO_FNC(..\Rivals,rivals_encounter_heliRaid);
            SPATHTO_FNC(..\Rivals,rivals_encounter_OccVsRivalsskirmish);
            SPATHTO_FNC(..\Rivals,rivals_encounter_policeVsRivalsskirmish);
            SPATHTO_FNC(..\Rivals,rivals_encounter_rovingMortar);
            SPATHTO_FNC(..\Rivals,rivals_encounter_uavFlyby);
            SPATHTO_FNC(..\Rivals,rivals_eventLoop);
            SPATHTO_FNC(..\Rivals,rivals_excludeLocation);
            SPATHTO_FNC(..\Rivals,rivals_findSuitableEncounterPosition);
            SPATHTO_FNC(..\Rivals,rivals_getActivityLevelString);
            SPATHTO_FNC(..\Rivals,rivals_getEventCooldown);
            SPATHTO_FNC(..\Rivals,rivals_getLocations);
            SPATHTO_FNC(..\Rivals,rivals_getOperationRadius);
            SPATHTO_FNC(..\Rivals,rivals_imprison);
            SPATHTO_FNC(..\Rivals,rivals_mortarRoutine);
            SPATHTO_FNC(..\Rivals,rivals_plantCarDemoCharge);
            SPATHTO_FNC(..\Rivals,rivals_prepareQuest);
            SPATHTO_FNC(..\Rivals,rivals_reduceActivity);
            SPATHTO_FNC(..\Rivals,rivals_revealLocation);
            SPATHTO_FNC(..\Rivals,rivals_rollProbability);
            SPATHTO_FNC(..\Rivals,rivals_searchDataOnLaptop);
            SPATHTO_FNC(..\Rivals,rivals_searchDataOnLaptopTask);
            SPATHTO_FNC(..\Rivals,rivals_selectAndExecuteEvent);
            SPATHTO_FNC(..\Rivals,rivals_selectIntel);
            SPATHTO_FNC(..\Rivals,rivals_trySpawnCarDemo);
            SPATHTO_FNC(..\Rivals,rivals_trySpawnWanderingGroup);
        };

        class AI {
            SPATHTO_FNC(..\AI,ai_getNearFriendlyUnits);
            SPATHTO_FNC(..\AI,ai_possessFriendlyUnit);
        };
    };
};
