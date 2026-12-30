// note use of preInit & postInit will run for EVERY mission, use sparingly or with non a3a mission aborts in place, example check if the class (missionConfigFile >> "A3A") exists
class CfgFunctions
{
    class A3A
    {
        class AI {
            SPATHTO_FNC(AI,aiDrag);
            SPATHTO_FNC(AI,aiReactOnKill);
            SPATHTO_FNC(AI,airbomb);
            SPATHTO_FNC(AI,approachSpeedControl);
            SPATHTO_FNC(AI,artySupport);
            SPATHTO_FNC(AI,askHelp);
            SPATHTO_FNC(AI,assaultBuilding);
            SPATHTO_FNC(AI,attackDrillAI);
            SPATHTO_FNC(AI,attackHeli);
            SPATHTO_FNC(AI,autoLoot);
            SPATHTO_FNC(AI,autoRearm);
            SPATHTO_FNC(AI,callForSupport);
            SPATHTO_FNC(AI,callForSupportInfantry);
            SPATHTO_FNC(AI,canConquer);
            SPATHTO_FNC(AI,canFight);
            SPATHTO_FNC(AI,captureX);
            SPATHTO_FNC(AI,chargeWithSmoke);
            SPATHTO_FNC(AI,checkAndSpawnAttack);
            SPATHTO_FNC(AI,combatLanding);
            SPATHTO_FNC(AI,coverage);
            SPATHTO_FNC(AI,destroyBuilding);
            SPATHTO_FNC(AI,doFlank);
            SPATHTO_FNC(AI,enemyGarrison);
            SPATHTO_FNC(AI,enemyList);
            SPATHTO_FNC(AI,enemyReturnToBase);
            SPATHTO_FNC(AI,fastrope);
            SPATHTO_FNC(AI,fastropeVTOL);
            SPATHTO_FNC(AI,findSafeRoadToUnload);
            SPATHTO_FNC(AI,fireCMFlare);
            SPATHTO_FNC(AI,fleeToSide);
            SPATHTO_FNC(AI,getNearFriendly);
            SPATHTO_FNC(AI,guardDog);
            SPATHTO_FNC(AI,hasRadio);
            SPATHTO_FNC(AI,heliDoors);
            SPATHTO_FNC(AI,help);
            SPATHTO_FNC(AI,hideInBuilding);
            SPATHTO_FNC(AI,inmuneConvoy);
            SPATHTO_FNC(AI,interrogate);
            SPATHTO_FNC(AI,isBuildingPosition);
            SPATHTO_FNC(AI,landThreatEval);
            SPATHTO_FNC(AI,liberateDeserter);
            SPATHTO_FNC(AI,liberateFlee);
            SPATHTO_FNC(AI,liberatePOW);
            SPATHTO_FNC(AI,liberaterefugee);
            SPATHTO_FNC(AI,liberateVIP);
            SPATHTO_FNC(AI,mineSweep);
            SPATHTO_FNC(AI,mortyAI);
            SPATHTO_FNC(AI,napalm);
            SPATHTO_FNC(AI,napalmDamage);
            SPATHTO_FNC(AI,napalmParticles);
            SPATHTO_FNC(AI,nearEnemy);
            SPATHTO_FNC(AI,orbitalLanding);
            SPATHTO_FNC(AI,orbitalLandingSinglePod);
            SPATHTO_FNC(AI,paradrop);
            SPATHTO_FNC(AI,podsDoors);
            SPATHTO_FNC(AI,rearmCall);
            SPATHTO_FNC(AI,recallGroup);
            SPATHTO_FNC(AI,smokeCoverAuto);
            SPATHTO_FNC(AI,staticMGDrill);
            SPATHTO_FNC(AI,suppressingFire);
            SPATHTO_FNC(AI,surrenderAction);
            SPATHTO_FNC(AI,typeOfSoldier);
            SPATHTO_FNC(AI,undercoverAI);
            SPATHTO_FNC(AI,unitGetToCover);
            SPATHTO_FNC(AI,useFlares);
            SPATHTO_FNC(AI,vantInfo);
            SPATHTO_FNC(AI,vehicleConvoyTravel);
            SPATHTO_FNC(AI,vehicleMarkers);
        };

        class Ammunition {
            SPATHTO_FNC(Ammunition,ACEpvpReDress);
            SPATHTO_FNC(Ammunition,allMagazines);
            SPATHTO_FNC(Ammunition,ammunitionTransfer);
            SPATHTO_FNC(Ammunition,arsenalManage);
            SPATHTO_FNC(Ammunition,categoryOverrides);
            SPATHTO_FNC(Ammunition,checkRadiosUnlocked);
            SPATHTO_FNC(Ammunition,compatibleMagazinesWithExceptions);
            SPATHTO_FNC(Ammunition,configSort);
            SPATHTO_FNC(Ammunition,dress);
            SPATHTO_FNC(Ammunition,Empty);
            SPATHTO_FNC(Ammunition,equipmentClassToCategories);
            SPATHTO_FNC(Ammunition,equipmentIsValidForCurrentModset);
            SPATHTO_FNC(Ammunition,equipmentSort);
            SPATHTO_FNC(Ammunition,fetchRebelGear);
            SPATHTO_FNC(Ammunition,fillLootCrate);
            SPATHTO_FNC(Ammunition,generateRebelGear);
            SPATHTO_FNC(Ammunition,getRadio);
            SPATHTO_FNC(Ammunition,hasARadio);
            SPATHTO_FNC(Ammunition,itemArrayWeight);
            SPATHTO_FNC(Ammunition,itemConfig);
            SPATHTO_FNC(Ammunition,itemConfigMass);
            SPATHTO_FNC(Ammunition,itemSort);
            SPATHTO_FNC(Ammunition,itemType);
            SPATHTO_FNC(Ammunition,launcherInfo);
            SPATHTO_FNC(Ammunition,loot);
            SPATHTO_FNC(Ammunition,randomWeapon);
            SPATHTO_FNC(Ammunition,transfer);
            SPATHTO_FNC(Ammunition,unlockEquipment);
            SPATHTO_FNC(Ammunition,vehicleSort);
        };

        class Base {
            SPATHTO_FNC(Base,addActionBreachVehicle);
            SPATHTO_FNC(Base,addAggression);
            SPATHTO_FNC(Base,addEnemyResources);
            SPATHTO_FNC(Base,addHC);
            SPATHTO_FNC(Base,addRecentDamage);
            SPATHTO_FNC(Base,addTimeForIdle);
            SPATHTO_FNC(Base,aggressionUpdateLoop);
            SPATHTO_FNC(Base,aiLoadInfo);
            SPATHTO_FNC(Base,airspaceControl);
            SPATHTO_FNC(Base,arePositionsConnected);
            SPATHTO_FNC(Base,blackout);
            SPATHTO_FNC(Base,buildHQ);
            SPATHTO_FNC(Base,calculateAggression);
            SPATHTO_FNC(Base,canAIMountVehicle);
            SPATHTO_FNC(Base,canMoveHQ);
            SPATHTO_FNC(Base,checkLossCondition);
            SPATHTO_FNC(Base,checkWinCondition);
            SPATHTO_FNC(Base,chooseAttack);
            SPATHTO_FNC(Base,citiesToCivPatrol);
            SPATHTO_FNC(Base,cityChangeSide);
            SPATHTO_FNC(Base,citySupportChange);
            SPATHTO_FNC(Base,citySupportReset);
            SPATHTO_FNC(Base,commsMP);
            SPATHTO_FNC(Base,createBreachChargeText);
            SPATHTO_FNC(Base,createPetros);
            SPATHTO_FNC(Base,deleteControls);
            SPATHTO_FNC(Base,despawnQueueEntity);
            SPATHTO_FNC(Base,despawnQueueProcessor);
            SPATHTO_FNC(Base,destroyCity);
            SPATHTO_FNC(Base,distance);
            SPATHTO_FNC(Base,distanceUnits);
            SPATHTO_FNC(Base,fiaRadio);
            SPATHTO_FNC(Base,findAttackTargets);
            SPATHTO_FNC(Base,findBasesForConvoy);
            SPATHTO_FNC(Base,findNearestGoodRoad);
            SPATHTO_FNC(Base,flagaction);
            SPATHTO_FNC(Base,fogCheck);
            SPATHTO_FNC(Base,garbageCleaner);
            SPATHTO_FNC(Base,garbageCleanerTracker);
            SPATHTO_FNC(Base,garrisonInfo);
            SPATHTO_FNC(Base,getAggroLevelString);
            SPATHTO_FNC(Base,getLocationName);
            SPATHTO_FNC(Base,getRecentDamage);
            SPATHTO_FNC(Base,getSideRadioTowerInfluence);
            SPATHTO_FNC(Base,getVehicleSellPrice);
            SPATHTO_FNC(Base,getVehiclesAirSupport);
            SPATHTO_FNC(Base,getVehiclesGroundSupport);
            SPATHTO_FNC(Base,getVehiclesGroundTransport);
            SPATHTO_FNC(Base,initPetros);
            SPATHTO_FNC(Base,isFrontline);
            SPATHTO_FNC(Base,isFrontlineNoFIA);
            SPATHTO_FNC(Base,isRiverportMap);
            SPATHTO_FNC(Base,isSeaportMap);
            SPATHTO_FNC(Base,joinMultipleGroups);
            SPATHTO_FNC(Base,localizar);
            SPATHTO_FNC(Base,lockStatic);
            SPATHTO_FNC(Base,logPerformance);
            SPATHTO_FNC(Base,manageFlagAccess);
            SPATHTO_FNC(Base,markerChange);
            SPATHTO_FNC(Base,moveHQ);
            SPATHTO_FNC(Base,moveOutCrew);
            SPATHTO_FNC(Base,mrkUpdate);
            SPATHTO_FNC(Base,mrkWIN);
            SPATHTO_FNC(Base,numericRank);
            SPATHTO_FNC(Base,onHeadlessClientDisconnect);
            SPATHTO_FNC(Base,onPlayerDisconnect);
            SPATHTO_FNC(Base,patrolDestinations);
            SPATHTO_FNC(Base,petrosDeathMonitor);
            SPATHTO_FNC(Base,placementSelection);
            SPATHTO_FNC(Base,playableUnits);
            SPATHTO_FNC(Base,preparePostMortem);
            SPATHTO_FNC(Base,rebuildAssets);
            SPATHTO_FNC(Base,rebuildEconomicAssets);
            SPATHTO_FNC(Base,rebuildRadioTower);
            SPATHTO_FNC(Base,relocateHQObjects);
            SPATHTO_FNC(Base,repairRuinedBuilding);
            SPATHTO_FNC(Base,resourceCheckSkipTime);
            SPATHTO_FNC(Base,resourcesFIA);
            SPATHTO_FNC(Base,returnMuzzle);
            SPATHTO_FNC(Base,revealToPlayer);
            SPATHTO_FNC(Base,scheduler);
            SPATHTO_FNC(Base,sellVehicle);
            SPATHTO_FNC(Base,setMarkerAlphaForSide);
            SPATHTO_FNC(Base,setPlaneLoadout);
            SPATHTO_FNC(Base,sizeMarker);
            SPATHTO_FNC(Base,splitVehicleCrewIntoOwnGroups);
            SPATHTO_FNC(Base,startBreachVehicle);
            SPATHTO_FNC(Base,startTestingTimer);
            SPATHTO_FNC(Base,statistics);
            SPATHTO_FNC(Base,stripGearFromLoadout);
            SPATHTO_FNC(Base,teleportVehicleToBase);
            SPATHTO_FNC(Base,timingCA);
            SPATHTO_FNC(Base,unlockStatic);
            SPATHTO_FNC(Base,unlockVehicle);
            SPATHTO_FNC(Base,updateRebelStatics);
            SPATHTO_FNC(Base,vehicleBoxRestore);
            SPATHTO_FNC(Base,zoneCheck);
            SPATHTO_FNC(Base,zoneCountUnits);
        };

        class Builder {
            SPATHTO_FNC(Builder,addBuildingActions);
            SPATHTO_FNC(Builder,buildingComplete);
            SPATHTO_FNC(Builder,buildingPlacer);
            SPATHTO_FNC(Builder,buildingPlacerStart);
            SPATHTO_FNC(Builder,handlerBaseVehicleSpawnPostInitClient);
            SPATHTO_FNC(Builder,handlerTerrainManipulator);
            SPATHTO_FNC(Builder,handlerTerrainObjectHiderPostInitClient);
            SPATHTO_FNC(Builder,initBuildableObjects);
            SPATHTO_FNC(Builder,initBuilderCollisionHelper);
            SPATHTO_FNC(Builder,initBuilderEvents);
            SPATHTO_FNC(Builder,initBuilderMonitors);
            SPATHTO_FNC(Builder,initPlacerDB);
            SPATHTO_FNC(Builder,lockBuilderBox);
            SPATHTO_FNC(Builder,onBuilderAbort);
            SPATHTO_FNC(Builder,onBuilderStart);
            SPATHTO_FNC(Builder,onTeardownModeChanged);
            SPATHTO_FNC(Builder,placeBuilderObjects);
            SPATHTO_FNC(Builder,processBuildingTimeouts);
            SPATHTO_FNC(Builder,terrainCleaner);
            SPATHTO_FNC(Builder,terrainSmoother);
        };

        class Collections {
            SPATHTO_FNC(Collections,getNestedObject);
            SPATHTO_FNC(Collections,remNestedObject);
            SPATHTO_FNC(Collections,setNestedObject);
        };

        class Convoy {
            SPATHTO_FNC(Convoy,cleanConvoyMarker);
            SPATHTO_FNC(Convoy,convoyDebug);
            SPATHTO_FNC(Convoy,convoyMovement);
            SPATHTO_FNC(Convoy,createConvoy);
            SPATHTO_FNC(Convoy,despawnConvoy);
            SPATHTO_FNC(Convoy,findAirportForAirstrike);
            SPATHTO_FNC(Convoy,followVehicle);
            SPATHTO_FNC(Convoy,onConvoyArrival);
            SPATHTO_FNC(Convoy,roadblockFight);
            SPATHTO_FNC(Convoy,spawnConvoy);
            SPATHTO_FNC(Convoy,spawnConvoyLine);
        };

        class CREATE {
            SPATHTO_FNC(CREATE,AAFroadPatrol);
            SPATHTO_FNC(CREATE,airportCanAttack);
            SPATHTO_FNC(CREATE,AIVEHinit);
            SPATHTO_FNC(CREATE,attackHQ);
            SPATHTO_FNC(CREATE,availableBasesAir);
            SPATHTO_FNC(CREATE,availableBasesLand);
            SPATHTO_FNC(CREATE,calculateMarkerArea);
            SPATHTO_FNC(CREATE,cargoSeats);
            SPATHTO_FNC(CREATE,civVEHinit);
            SPATHTO_FNC(CREATE,cleanserVeh);
            SPATHTO_FNC(CREATE,countFreeSpawnPositions);
            SPATHTO_FNC(CREATE,createAIAirplane);
            SPATHTO_FNC(CREATE,createAICities);
            SPATHTO_FNC(CREATE,createAIcontrols);
            SPATHTO_FNC(CREATE,createAIMilAdmin);
            SPATHTO_FNC(CREATE,createAIMilbase);
            SPATHTO_FNC(CREATE,createAIOutposts);
            SPATHTO_FNC(CREATE,createAIResources);
            SPATHTO_FNC(CREATE,createAttackForceAir);
            SPATHTO_FNC(CREATE,createAttackForceLand);
            SPATHTO_FNC(CREATE,createAttackForceLandMilitia);
            SPATHTO_FNC(CREATE,createAttackForceMixed);
            SPATHTO_FNC(CREATE,createAttackForceOrbital);
            SPATHTO_FNC(CREATE,createAttackForcePolice);
            SPATHTO_FNC(CREATE,createAttackVehicle);
            SPATHTO_FNC(CREATE,createAttackVehicleOrbital);
            SPATHTO_FNC(CREATE,createSDKGarrisons);
            SPATHTO_FNC(CREATE,createSDKgarrisonsTemp);
            SPATHTO_FNC(CREATE,createUnit);
            SPATHTO_FNC(CREATE,createVehicleCrew);
            SPATHTO_FNC(CREATE,createVehicleQRFBehaviour);
            SPATHTO_FNC(CREATE,createZoneAmmoBox);
            SPATHTO_FNC(CREATE,createZoneFlag);
            SPATHTO_FNC(CREATE,createZoneGarrison);
            SPATHTO_FNC(CREATE,createZoneMortars);
            SPATHTO_FNC(CREATE,createZoneSamSite);
            SPATHTO_FNC(CREATE,createZoneVehicles);
            SPATHTO_FNC(CREATE,createZoneVehiclesPool);
            SPATHTO_FNC(CREATE,crewTypeForVehicle);
            SPATHTO_FNC(CREATE,FIAinitBases);
            SPATHTO_FNC(CREATE,findSpawnPosition);
            SPATHTO_FNC(CREATE,freeSpawnPositions);
            SPATHTO_FNC(CREATE,garrisonReorg);
            SPATHTO_FNC(CREATE,garrisonSize);
            SPATHTO_FNC(CREATE,garrisonUpdate);
            SPATHTO_FNC(CREATE,groupDespawner);
            SPATHTO_FNC(CREATE,invaderPunish);
            SPATHTO_FNC(CREATE,milBuildings);
            SPATHTO_FNC(CREATE,minefieldAAF);
            SPATHTO_FNC(CREATE,mortarPos);
            SPATHTO_FNC(CREATE,NATOinit);
            SPATHTO_FNC(CREATE,patrolReinf);
            SPATHTO_FNC(CREATE,registerUnitType);
            SPATHTO_FNC(CREATE,reinforcementsAI);
            SPATHTO_FNC(CREATE,remoteBattle);
            SPATHTO_FNC(CREATE,RivalsCargoSeats);
            SPATHTO_FNC(CREATE,RivalsCreateUnit);
            SPATHTO_FNC(CREATE,RivalsCreateVehicleCrew);
            SPATHTO_FNC(CREATE,RivalsCrewTypeForVehicle);
            SPATHTO_FNC(CREATE,RivalsSpawnGroup);
            SPATHTO_FNC(CREATE,RivalsSpawnVehicle);
            SPATHTO_FNC(CREATE,safeVehicleSpawn);
            SPATHTO_FNC(CREATE,singleAttack);
            SPATHTO_FNC(CREATE,spawnGroup);
            SPATHTO_FNC(CREATE,spawnVehicle);
            SPATHTO_FNC(CREATE,spawnVehicleAtMarker);
            SPATHTO_FNC(CREATE,townBattle);
            SPATHTO_FNC(CREATE,VEHdespawner);
            SPATHTO_FNC(CREATE,vehKilledOrCaptured);
            SPATHTO_FNC(CREATE,wavedAttack);
            SPATHTO_FNC(CREATE,WPCreate);
        };

        class debug {
            SPATHTO_FNC(DEBUG,deleteEmptyGroupsOnSide);
            SPATHTO_FNC(DEBUG,installSchrodingersBuildingFix);
            SPATHTO_FNC(DEBUG,spawnDebuggingLoop);

            // Deliberately leave those without recompile instructions
            file = QPATHTOFOLDER(functions\debug);
            #ifndef __A3_DEBUG__
            class prepFunctions {};
            #else
            class prepFunctions { preInit = 1; };
            class runPostInitFuncs { postInit = 1; };
            #endif // __A3_DEBUG__
       };

        class Dialogs {
            SPATHTO_FNC(DIALOGS,clearForest);
            SPATHTO_FNC(DIALOGS,createDialog_shouldLoadPersonalSave);
            SPATHTO_FNC(DIALOGS,fastTravelRadio);
            SPATHTO_FNC(DIALOGS,mineDialog);
            SPATHTO_FNC(DIALOGS,persistentSave);
            SPATHTO_FNC(DIALOGS,skiptime);
            SPATHTO_FNC(DIALOGS,squadOptions);
            SPATHTO_FNC(DIALOGS,squadRecruit);
            SPATHTO_FNC(DIALOGS,unit_recruit);
        };

        class Events {
            SPATHTO_FNC(Events,addEventHandler);
            SPATHTO_FNC(Events,removeEventHandler);
            SPATHTO_FNC(Events,triggerGlobalEvent);
            SPATHTO_FNC(Events,triggerLocalEvent);
            SPATHTO_FNC(Events,triggerOwnerEvent);
            SPATHTO_FNC(Events,triggerRemoteEvent);
            SPATHTO_FNC(Events,triggerResultEvent);
            SPATHTO_FNC(Events,triggerServerEvent);
            SPATHTO_FNC(Events,triggerTargetEvent);
        };

        class EventHandler {
            SPATHTO_FNC(EventHandler,addArtilleryTrailEH);
            SPATHTO_FNC(EventHandler,enemyUnitDeletedEH);
            SPATHTO_FNC(EventHandler,enemyUnitKilledEH);
            SPATHTO_FNC(EventHandler,vehicleDeletedEH);
        };

        class Garrison {
            SPATHTO_FNC(Garrison,addGarrison);
            SPATHTO_FNC(Garrison,checkGroupType);
            SPATHTO_FNC(Garrison,checkVehicleType);
            SPATHTO_FNC(Garrison,countGarrison);
            SPATHTO_FNC(Garrison,createGarrison);
            SPATHTO_FNC(Garrison,createGarrisonLine);
            SPATHTO_FNC(Garrison,crewLocationStatics);
            SPATHTO_FNC(Garrison,getGarrison);
            SPATHTO_FNC(Garrison,getGarrisonLimit);
            SPATHTO_FNC(Garrison,getGarrisonRatio);
            SPATHTO_FNC(Garrison,getGarrisonStatus);
            SPATHTO_FNC(Garrison,getRequested);
            SPATHTO_FNC(Garrison,getVehicleCrew);
            SPATHTO_FNC(Garrison,initPreference);
            SPATHTO_FNC(Garrison,replenishGarrison);
            SPATHTO_FNC(Garrison,selectGroupType);
            SPATHTO_FNC(Garrison,selectReinfUnits);
            SPATHTO_FNC(Garrison,selectVehicleType);
            SPATHTO_FNC(Garrison,shouldReinforce);
            SPATHTO_FNC(Garrison,updatePreference);
            SPATHTO_FNC(Garrison,updateReinfState);
            SPATHTO_FNC(Garrison,updateVehicles);
        };

        class init {
            SPATHTO_FNC(init,briefing);
            SPATHTO_FNC(init,cityinfo);
            SPATHTO_FNC(init,clientIdleChecker);
            SPATHTO_FNC(init,credits);
            SPATHTO_FNC(init,generateRoadblock);
            SPATHTO_FNC(init,getCityData);
            SPATHTO_FNC(init,getMapInfo);
            SPATHTO_FNC(init,initACE);
            SPATHTO_FNC(init,initACEUnconsciousHandler);
            SPATHTO_FNC(init,initBases);
            SPATHTO_FNC(init,initCities);
            SPATHTO_FNC(init,initClient);
            SPATHTO_FNC(init,initExtenderDetection);
            SPATHTO_FNC(init,initGarrisons);
            SPATHTO_FNC_PHASE(init,initPreJIP,preInit);
            SPATHTO_FNC(init,initRivalsVehClassToCrew);
            SPATHTO_FNC(init,initServer);
            SPATHTO_FNC(init,initSpawnPlaces);
            SPATHTO_FNC(init,initUtilityItems);
            SPATHTO_FNC(init,initVarCommon);
            SPATHTO_FNC(init,initVarServer);
            SPATHTO_FNC(init,initVehClassToCrew);
            SPATHTO_FNC(init,initZeusLogging);
            SPATHTO_FNC(init,initZones);
            SPATHTO_FNC(init,modBlacklist);
            SPATHTO_FNC(init,playerMarkers);
            SPATHTO_FNC(init,prepareMarkerArrays);
            SPATHTO_FNC(init,resourcecheck);
            SPATHTO_FNC(init,resourceCheck_BM);
            SPATHTO_FNC(init,resourceCheck_cities);
            SPATHTO_FNC(init,resourceCheck_initBM);
            SPATHTO_FNC(init,resourceCheck_main);
            SPATHTO_FNC(init,resourceCheck_misc);
            SPATHTO_FNC(init,resourceCheck_missions);
            SPATHTO_FNC(init,resourceCheck_resources);
            SPATHTO_FNC(init,setGameParameters);
            SPATHTO_FNC(init,startGame);
            SPATHTO_FNC(init,tags);
            SPATHTO_FNC(init,validateExtenderCompat);
        };

        class Intel {
            SPATHTO_FNC(Intel,placeIntel);
            SPATHTO_FNC(Intel,searchEncryptedIntel);
            SPATHTO_FNC(Intel,searchIntelOnDocument);
            SPATHTO_FNC(Intel,searchIntelOnLaptop);
            SPATHTO_FNC(Intel,searchIntelOnLeader);
            SPATHTO_FNC(Intel,selectIntel);
            SPATHTO_FNC(Intel,showIntel);
            SPATHTO_FNC(Intel,showNoIntelMessage);
        };

        class keybinds {
            SPATHTO_FNC(keybinds,keyActions);
        };

        class Missions {
            SPATHTO_FNC(Missions,AS_Ambush);
            SPATHTO_FNC(Missions,AS_Official);
            SPATHTO_FNC(Missions,AS_Smasher);
            SPATHTO_FNC(Missions,AS_specOP);
            SPATHTO_FNC(Missions,AS_Traitor);
            SPATHTO_FNC(Missions,AS_Zombies);
            SPATHTO_FNC(Missions,CON_MilAdmin);
            SPATHTO_FNC(Missions,CON_Outpost);
            SPATHTO_FNC(Missions,CON_Outpost_Compet);
            SPATHTO_FNC(Missions,CON_Outpost_Zombies);
            SPATHTO_FNC(Missions,convoy);
            SPATHTO_FNC(Missions,DES_Antenna);
            SPATHTO_FNC(Missions,DES_Artillery);
            SPATHTO_FNC(Missions,DES_Heli);
            SPATHTO_FNC(Missions,DES_Vehicle);
            SPATHTO_FNC(Missions,ENC_Trader);
            SPATHTO_FNC(Missions,findIfNearAndHostile);
            SPATHTO_FNC(Missions,LOG_Airdrop);
            SPATHTO_FNC(Missions,LOG_Ammo);
            SPATHTO_FNC(Missions,LOG_Bank);
            SPATHTO_FNC(Missions,LOG_Crashsite);
            SPATHTO_FNC(Missions,LOG_Helicrash);
            SPATHTO_FNC(Missions,LOG_Salvage);
            SPATHTO_FNC(Missions,missionRequest);
            SPATHTO_FNC(Missions,REP_Antenna);
            SPATHTO_FNC(Missions,RES_Deserters);
            SPATHTO_FNC(Missions,RES_Informer);
            SPATHTO_FNC(Missions,RES_Prisoners);
            SPATHTO_FNC(Missions,RES_Refugees);
            SPATHTO_FNC(Missions,RES_Shipwreck);
            SPATHTO_FNC(Missions,RIV_AS_Traitor);
            SPATHTO_FNC(Missions,RIV_ATT_Cell);
            SPATHTO_FNC(Missions,RIV_ATT_Hideout);
            SPATHTO_FNC(Missions,RIV_ATT_Transfer);
            SPATHTO_FNC(Missions,RIV_ENC_Rivals);
            SPATHTO_FNC(Missions,RIV_RES_Prisoners);
            SPATHTO_FNC(Missions,RIV_SUPP_Salvage);
            SPATHTO_FNC(Missions,SUPP_Supplies);
            SPATHTO_FNC(Missions,taskDelete);
            SPATHTO_FNC(Missions,taskSetState);
            SPATHTO_FNC(Missions,taskUpdate);
            SPATHTO_FNC(Missions,underAttack);
        };

        class ModsAndDLC {
            SPATHTO_FNC(ModsAndDLC,addEWJammer);
            SPATHTO_FNC(ModsAndDLC,darkMapFix);
            SPATHTO_FNC(ModsAndDLC,getModOfConfigClass);
        };

        class OrgPlayers {
            SPATHTO_FNC(OrgPlayers,addMoneyPlayer);
            SPATHTO_FNC(OrgPlayers,addScorePlayer);
            SPATHTO_FNC(OrgPlayers,assignBossIfNone);
            SPATHTO_FNC(OrgPlayers,donateMoney);
            SPATHTO_FNC(OrgPlayers,donateMoneyPercentage);
            SPATHTO_FNC(OrgPlayers,isMember);
            SPATHTO_FNC(OrgPlayers,makePlayerBossIfEligible);
            SPATHTO_FNC(OrgPlayers,memberAdd);
            SPATHTO_FNC(OrgPlayers,membersList);
            SPATHTO_FNC(OrgPlayers,promotePlayer);
            SPATHTO_FNC(OrgPlayers,radioJam);
            SPATHTO_FNC(OrgPlayers,ranksMP);
            SPATHTO_FNC(OrgPlayers,resourcesPlayer);
            SPATHTO_FNC(OrgPlayers,theBossToggleEligibility);
            SPATHTO_FNC(OrgPlayers,theBossTransfer);
            SPATHTO_FNC(OrgPlayers,theBossSteal);
            SPATHTO_FNC(OrgPlayers,toggleTeardownMode);
            SPATHTO_FNC(OrgPlayers,tierCheck);
            SPATHTO_FNC(OrgPlayers,unitTraits);
        };

        class Pathfinding {
            SPATHTO_FNC(Pathfinding,addToNavCells);
            SPATHTO_FNC(Pathfinding,addNodesNearMarkers);
            SPATHTO_FNC(Pathfinding,areNodesConnected);
            SPATHTO_FNC(Pathfinding,calculateH);
            SPATHTO_FNC(Pathfinding,convoyTest);
            SPATHTO_FNC(Pathfinding,drawGrid);
            SPATHTO_FNC(Pathfinding,drawLine);
            SPATHTO_FNC(Pathfinding,drawPath);
            SPATHTO_FNC(Pathfinding,findLandSupportMarkers);
            SPATHTO_FNC(Pathfinding,findNavDistance);
            SPATHTO_FNC(Pathfinding,findNodesInDistance);
            SPATHTO_FNC(Pathfinding,findPath);
            SPATHTO_FNC(Pathfinding,findPathPrecheck);
            SPATHTO_FNC(Pathfinding,findPosOnRoute);
            SPATHTO_FNC(Pathfinding,getMarkerNavPoint);
            SPATHTO_FNC(Pathfinding,getNearestNavPoint);
            SPATHTO_FNC(Pathfinding,listInsert);
            SPATHTO_FNC(Pathfinding,loadNavGrid);
            SPATHTO_FNC(Pathfinding,markNode);
            SPATHTO_FNC(Pathfinding,roadAStar);
            SPATHTO_FNC(Pathfinding,roadConnPoint);
            SPATHTO_FNC(Pathfinding,trimPath);
        };

        class proxy {
            SPATHTO_FNC(proxy,onPlayerRespawn);
        };

        class Punishment {
            SPATHTO_FNC(Punishment,outOfBounds);
            SPATHTO_FNC(Punishment,punishment);
            SPATHTO_FNC(Punishment,punishment_addActionForgive);
            SPATHTO_FNC(Punishment,punishment_checkStatus);
            SPATHTO_FNC(Punishment,punishment_evaluateEvent);
            SPATHTO_FNC(Punishment,punishment_FF_checkNearHQ);
            SPATHTO_FNC(Punishment,punishment_FF_addEH);
            SPATHTO_FNC(Punishment,punishment_oceanGulag);
            SPATHTO_FNC(Punishment,punishment_release);
            SPATHTO_FNC(Punishment,punishment_removeActionForgive);
            SPATHTO_FNC(Punishment,punishment_sentence_client);
            SPATHTO_FNC(Punishment,punishment_sentence_server);
        };

        class REINF {
            SPATHTO_FNC(REINF,addBombRun);
            SPATHTO_FNC(REINF,addFIAsquadHC);
            SPATHTO_FNC(REINF,addFIAveh);
            SPATHTO_FNC(REINF,addBlackMarketVeh);
            SPATHTO_FNC(REINF,addSquadVeh);
            SPATHTO_FNC(REINF,addToGarrison);
            SPATHTO_FNC(REINF,buildCreateVehicleCallback);
            SPATHTO_FNC(REINF,buildMinefield);
            SPATHTO_FNC(REINF,controlHCsquad);
            SPATHTO_FNC(REINF,controlunit);
            SPATHTO_FNC(REINF,dismissPlayerGroup);
            SPATHTO_FNC(REINF,dismissSquad);
            SPATHTO_FNC(REINF,enemyNearCheck);
            SPATHTO_FNC(REINF,equipRebel);
            SPATHTO_FNC(REINF,FIAinit);
            SPATHTO_FNC(REINF,FIAskillAdd);
            SPATHTO_FNC(REINF,garrisonAdd);
            SPATHTO_FNC(REINF,garrisonDialog);
            SPATHTO_FNC(REINF,postmortem);
            SPATHTO_FNC(REINF,reDress);
            SPATHTO_FNC(REINF,reDressFaction);
            SPATHTO_FNC(REINF,reinfPlayer);
            SPATHTO_FNC(REINF,spawnHCGroup);
            SPATHTO_FNC(REINF,vehiclePrice);
            SPATHTO_FNC(REINF,vehStats);
        };

        class Revive {
            SPATHTO_FNC(Revive,actionRevive);
            SPATHTO_FNC(Revive,carry);
            SPATHTO_FNC(Revive,handleDamage);
            SPATHTO_FNC(Revive,handleDamageAAF);
            SPATHTO_FNC(Revive,initRevive);
            SPATHTO_FNC(Revive,isMedic);
            SPATHTO_FNC(Revive,selfRevive);
            SPATHTO_FNC(Revive,selfReviveReset);
            SPATHTO_FNC(Revive,respawn);
            SPATHTO_FNC(Revive,unconscious);
            SPATHTO_FNC(Revive,unconsciousAAF);
        };

        class Runways {
            SPATHTO_FNC(Runways,getRunwayTakeoffForAirportMarker);
            SPATHTO_FNC(Runways,runwayInfo);
        };

        class SalvageRope {
            SPATHTO_FNC(SalvageRope,SalvageRope);
        };

        class Save {
            SPATHTO_FNC(Save,addToStaticsToSave);
            SPATHTO_FNC(Save,applyObjectSaveData);
            SPATHTO_FNC(Save,collectParamPresetData);
            SPATHTO_FNC(Save,collectSaveData);
            SPATHTO_FNC(Save,deleteSave);
            SPATHTO_FNC(Save,loadPlayer);
            SPATHTO_FNC(Save,loadServer);
            SPATHTO_FNC(Save,savePlayer);
            SPATHTO_FNC(Save,generateSaveID);
            SPATHTO_FNC(Save,getObjectSaveData);
            SPATHTO_FNC(Save,getStatVariable);
            SPATHTO_FNC(Save,loadStat);
            SPATHTO_FNC(Save,resetPlayer);
            SPATHTO_FNC(Save,retrievePlayerStat);
            SPATHTO_FNC(Save,returnSavedStat);
            SPATHTO_FNC(Save,savePlayerStat);
            SPATHTO_FNC(Save,setStatVariable);
            SPATHTO_FNC(Save,saveLoop);
            SPATHTO_FNC(Save,saveParamPreset);
            SPATHTO_FNC(Save,writebackSaveVar);
        };

        class String {
            SPATHTO_FNC(String,pad_2Digits);
            SPATHTO_FNC(String,pad_3Digits);
        };

        class ShortID {
            SPATHTO_FNC(Utility\ShortID,shortID_create);
            SPATHTO_FNC(Utility\ShortID,shortID_format);
            SPATHTO_FNC(Utility\ShortID,shortID_init);
        };

        class Supports {
            SPATHTO_FNC(Supports,addSupportTarget);
            SPATHTO_FNC(Supports,calculateSupportCallReveal);
            SPATHTO_FNC(Supports,clearTargetArea);
            SPATHTO_FNC(Supports,createSupport);
            SPATHTO_FNC(Supports,getArtilleryRanges);
            SPATHTO_FNC(Supports,initSupports);
            SPATHTO_FNC(Supports,maxDefenceSpend);
            SPATHTO_FNC(Supports,requestArtillery);
            SPATHTO_FNC(Supports,requestSupport);
            SPATHTO_FNC(Supports,showInterceptedSetupCall);
            SPATHTO_FNC(Supports,showInterceptedSupportCall);
            SPATHTO_FNC(Supports,SUP_airstrike);
            SPATHTO_FNC(Supports,SUP_airstrikeAvailable);
            SPATHTO_FNC(Supports,SUP_airstrikeRoutine);
            SPATHTO_FNC(Supports,SUP_artillery);
            SPATHTO_FNC(Supports,SUP_artilleryAvailable);
            SPATHTO_FNC(Supports,SUP_ASF);
            SPATHTO_FNC(Supports,SUP_ASFAvailable);
            SPATHTO_FNC(Supports,SUP_ASFRoutine);
            SPATHTO_FNC(Supports,SUP_carpetBombs);
            SPATHTO_FNC(Supports,SUP_carpetBombsAvailable);
            SPATHTO_FNC(Supports,SUP_carpetBombsRoutine);
            SPATHTO_FNC(Supports,SUP_CAS);
            SPATHTO_FNC(Supports,SUP_CASApproach);
            SPATHTO_FNC(Supports,SUP_CASAvailable);
            SPATHTO_FNC(Supports,SUP_CASDive);
            SPATHTO_FNC(Supports,SUP_CASDiveAvailable);
            SPATHTO_FNC(Supports,SUP_CASDiveBomb);
            SPATHTO_FNC(Supports,SUP_CASDiveBombRun);
            SPATHTO_FNC(Supports,SUP_CASDiveRoutine);
            SPATHTO_FNC(Supports,SUP_CASDiveRun);
            SPATHTO_FNC(Supports,SUP_CASRoutine);
            SPATHTO_FNC(Supports,SUP_CASRun);
            SPATHTO_FNC(Supports,SUP_cruiseMissile);
            SPATHTO_FNC(Supports,SUP_cruiseMissileAvailable);
            SPATHTO_FNC(Supports,SUP_cruiseMissileRoutine);
            SPATHTO_FNC(Supports,SUP_gunship);
            SPATHTO_FNC(Supports,SUP_gunshipAvailable);
            SPATHTO_FNC(Supports,SUP_gunshipRoutine3CBAC47);
            SPATHTO_FNC(Supports,SUP_gunshipRoutineDefault);
            SPATHTO_FNC(Supports,SUP_gunshipRoutineNickelSteel);
            SPATHTO_FNC(Supports,SUP_gunshipRoutinePelican);
            SPATHTO_FNC(Supports,SUP_gunshipRoutineStarWarsHMP);
            SPATHTO_FNC(Supports,SUP_gunshipRoutineStarWarsLAAT);
            SPATHTO_FNC(Supports,SUP_gunshipRoutineUSAF);
            SPATHTO_FNC(Supports,SUP_gunshipRoutineV44);
            SPATHTO_FNC(Supports,SUP_gunshipSpawn);
            SPATHTO_FNC(Supports,SUP_howitzer);
            SPATHTO_FNC(Supports,SUP_howitzerAvailable);
            SPATHTO_FNC(Supports,SUP_mortar);
            SPATHTO_FNC(Supports,SUP_mortarAvailable);
            SPATHTO_FNC(Supports,SUP_mortarRoutine);
            SPATHTO_FNC(Supports,SUP_orbitalStrike);
            SPATHTO_FNC(Supports,SUP_orbitalStrikeAvailable);
            SPATHTO_FNC(Supports,SUP_orbitalStrikeBeamEffects);
            SPATHTO_FNC(Supports,SUP_orbitalStrikeImpactEffects);
            SPATHTO_FNC(Supports,SUP_orbitalStrikeRoutine);
            SPATHTO_FNC(Supports,SUP_QRFAir);
            SPATHTO_FNC(Supports,SUP_QRFAirAvailable);
            SPATHTO_FNC(Supports,SUP_QRFLand);
            SPATHTO_FNC(Supports,SUP_QRFLandAvailable);
            SPATHTO_FNC(Supports,SUP_QRFOrbital);
            SPATHTO_FNC(Supports,SUP_QRFOrbitalAvailable);
            SPATHTO_FNC(Supports,SUP_QRFRoutine);
            SPATHTO_FNC(Supports,SUP_QRFVehAirdrop);
            SPATHTO_FNC(Supports,SUP_QRFVehAirdropAvailable);
            SPATHTO_FNC(Supports,SUP_SAM);
            SPATHTO_FNC(Supports,SUP_SAMAvailable);
            SPATHTO_FNC(Supports,SUP_SAMRoutine);
            SPATHTO_FNC(Supports,SUP_tank);
            SPATHTO_FNC(Supports,SUP_tankAvailable);
            SPATHTO_FNC(Supports,SUP_tankRoutine);
            SPATHTO_FNC(Supports,SUP_UAVAttack);
            SPATHTO_FNC(Supports,SUP_UAVAttackAvailable);
            SPATHTO_FNC(Supports,SUP_UAVAttackRoutine);
            SPATHTO_FNC(Supports,SUP_UAVRoutine);
            SPATHTO_FNC(Supports,useRadioKey);
        };

        class FunctionsTemplates {
            SPATHTO_FNC(Templates,aceModCompat);
            SPATHTO_FNC(Templates,compatibilityLoadFaction);
            SPATHTO_FNC(Templates,compileGroups);
            SPATHTO_FNC(Templates,compileMissionAssets);
            SPATHTO_FNC(Templates,getLoadout);
            SPATHTO_FNC(Templates,loadFaction);
            SPATHTO_FNC(Templates,loadRivals);
            SPATHTO_FNC(Templates,loadAddon);
            SPATHTO_FNC(Templates,rhsModCompat);
        };

        class ItemSets {
            SPATHTO_FNC(Templates\Itemsets,itemset_medicalSupplies);
            SPATHTO_FNC(Templates\Itemsets,itemset_miscEssentials);
        };

        class Loadouts {
            SPATHTO_FNC(Templates\Loadouts,loadout_setBackpack);
            SPATHTO_FNC(Templates\Loadouts,loadout_addEquipment);
            SPATHTO_FNC(Templates\Loadouts,loadout_setHelmet);
            SPATHTO_FNC(Templates\Loadouts,loadout_setFacewear);
            SPATHTO_FNC(Templates\Loadouts,loadout_addItems);
            SPATHTO_FNC(Templates\Loadouts,loadout_additionalMuzzleMags);
            SPATHTO_FNC(Templates\Loadouts,loadout_setUniform);
            SPATHTO_FNC(Templates\Loadouts,loadout_setVest);
            SPATHTO_FNC(Templates\Loadouts,loadout_setWeapon);
            SPATHTO_FNC(Templates\Loadouts,loadout_builder);
            SPATHTO_FNC(Templates\Loadouts,loadout_createBase);
            SPATHTO_FNC(Templates\Loadouts,loadout_defaultWeaponMag);
            SPATHTO_FNC(Templates\Loadouts,loadout_itemLoad);
        };

        class TemplateVerification {
            SPATHTO_FNC(Templates\Verification,TV_verifyLoadout);
            SPATHTO_FNC(Templates\Verification,TV_verifyLoadoutsData);
            SPATHTO_FNC(Templates\Verification,TV_verifyAssets);
        };

        class Time {
            SPATHTO_FNC(Time,dateToTimeString);
            SPATHTO_FNC(Time,secondsToTimeSpan);
            SPATHTO_FNC(Time,systemTime_format_S);
            SPATHTO_FNC(Time,systemTimeDurationToTimeSpan);
            SPATHTO_FNC(Time,timeSpan_format);
        };

        class UI {
            SPATHTO_FNC(UI,customHint);
            SPATHTO_FNC(UI,customHintDismiss);
            SPATHTO_FNC(UI,customHintInit);
            SPATHTO_FNC(UI,customHintRender);
            SPATHTO_FNC(UI,disableInfoBar);
            SPATHTO_FNC(UI,shader_ratioToHex);
            SPATHTO_FNC(UI,updateInfoBarShown);
        };

        class uintToHex {
            SPATHTO_FNC(Utility\uintToHex,uint12ToHex);
            SPATHTO_FNC(Utility\uintToHex,uint16ToHex);
            SPATHTO_FNC(Utility\uintToHex,uint20ToHex);
            SPATHTO_FNC(Utility\uintToHex,uint24ToHex);
            SPATHTO_FNC(Utility\uintToHex,uintToHexGenTables);
        };

        class Undercover {
            SPATHTO_FNC(Undercover,canGoUndercover);
            SPATHTO_FNC(Undercover,goUndercover);
            SPATHTO_FNC(Undercover,initUndercover);
        };

        class Utility {
            SPATHTO_FNC(Utility,arrayRange);
            SPATHTO_FNC(Utility,attachLight);
            SPATHTO_FNC(Utility,attachLightFromConfig);
            SPATHTO_FNC(Utility,basicBackpack);
            SPATHTO_FNC(Utility,classNameToModel);
            SPATHTO_FNC(Utility,confirmDialog);
            SPATHTO_FNC(Utility,confirmOkCancel);
            SPATHTO_FNC(Utility,confirmYesNo);
            SPATHTO_FNC(Utility,countAttachedObjects);
            SPATHTO_FNC(Utility,createDataObject);
            SPATHTO_FNC(Utility,createNamespace);
            SPATHTO_FNC(Utility,createRandomIdentity);
            SPATHTO_FNC(Utility,deleteNamespace);
            SPATHTO_FNC(Utility,findAiSpawnPosition);
            SPATHTO_FNC(Utility,findSpawnHelperPosition);
            SPATHTO_FNC(Utility,formatCurrency);
            SPATHTO_FNC(Utility,getAdmin);
            SPATHTO_FNC(Utility,isDayTime);
            SPATHTO_FNC(Utility,isEmplacementMarker);
            SPATHTO_FNC(Utility,isEngineer);
            SPATHTO_FNC(Utility,isSiteDestroyed);
            SPATHTO_FNC(Utility,isTeardownEnabled);
            SPATHTO_FNC(Utility,isWithinMarkerArea);
            SPATHTO_FNC(Utility,isWithinNearestFriendlyMarker);
            SPATHTO_FNC(Utility,localLog);
            SPATHTO_FNC(Utility,log);
            SPATHTO_FNC(Utility,makeObjectLocal);
            SPATHTO_FNC(Utility,nearestFriendlyMarker);
            SPATHTO_FNC(Utility,onClientInitDone);
            SPATHTO_FNC(Utility,onServerInitDone);
            SPATHTO_FNC(Utility,randomRange);
            SPATHTO_FNC(Utility,setIdentity);
            SPATHTO_FNC(Utility,setIdentityLocal);
            SPATHTO_FNC(Utility,setPos);
            SPATHTO_FNC(Utility,vehicleHasCargo);
            SPATHTO_FNC(Utility,vehicleTextureSync);
            SPATHTO_FNC(Utility,vehicleWillCollideAtPosition);
            SPATHTO_FNC(Utility,getRoadDirection);
            SPATHTO_FNC(Utility,getItemListFromDLC);
        };

        class UtilityItems {
            SPATHTO_FNC(UtilityItems,applyObjectSaveData_BuildBox);
            SPATHTO_FNC(UtilityItems,attachedObjects);
            SPATHTO_FNC(UtilityItems,buyItem);
            SPATHTO_FNC(UtilityItems,carryItem);
            SPATHTO_FNC(UtilityItems,dropItem);
            SPATHTO_FNC(UtilityItems,getObjectSaveData_BuildBox);
            SPATHTO_FNC(UtilityItems,initMovableObject);
            SPATHTO_FNC(UtilityItems,initObject);
            SPATHTO_FNC(UtilityItems,initObjectRemote);
            SPATHTO_FNC(UtilityItems,isCarrying);
            SPATHTO_FNC(UtilityItems,remainingAmmo);
            SPATHTO_FNC(UtilityItems,remainingFuel);
            SPATHTO_FNC(UtilityItems,rotateItem);
        };

        // This is outside the usual SPATHTO_FNC structure, no headers for you
        class reload_repack_turret_magazines {
            file = QPATHTOFOLDER(Scripts\RRTurretMagazines\scripts);
            class reloadTurret {};
            class monitorMagazines {};
        };
    };
};
