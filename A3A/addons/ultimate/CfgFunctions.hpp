class CfgFunctions {
    class A3U {
        class Ammunition {
            SPATHTO_FNC(Ammunition,grabForbiddenItems);
            SPATHTO_FNC(Ammunition,removeForbiddenItems);
            SPATHTO_FNC(Ammunition,grabBlackMarketVehicles);
            SPATHTO_FNC(Ammunition,removeUnlockedItems);
        };

        class blackmarket {
            SPATHTO_FNC(blackmarket,hasRequirements);
            SPATHTO_FNC(blackmarket,sidesX);
        };

        class cba {
            SPATHTO_FNC(cba,settings);
        };

        class effects {
            SPATHTO_FNC(effects,createCrashedVehicle);
            SPATHTO_FNC(effects,createDeadSoldier);
            SPATHTO_FNC(effects,createDeadSoldiers);
            SPATHTO_FNC(effects,createFire);
            SPATHTO_FNC(effects,createFires);
            SPATHTO_FNC(effects,damageBuilding);
        };

        class init {
            SPATHTO_FNC(init,checkMods);
            SPATHTO_FNC(init,init);
            SPATHTO_FNC(init,initZones);
            SPATHTO_FNC(init,popup);
            SPATHTO_FNC(init,postInit);
        };

        class main_menu {
            SPATHTO_FNC(main_menu,isInMenu);
            SPATHTO_FNC(main_menu,menuImage);
        };

        class map {
            SPATHTO_FNC(map,handleMrkUpdate);
            SPATHTO_FNC(map,isMarkerHidden);
            SPATHTO_FNC(map,mapHover);
            SPATHTO_FNC(map,mapHoverEH);
            SPATHTO_FNC(map,mapTooltip);
            SPATHTO_FNC(map,markerBrowser);
            SPATHTO_FNC(map,markerContextMenu);
            SPATHTO_FNC(map,mrkUpdateBulk);
            SPATHTO_FNC(map,tooltipCreate);
        };

        class REINF {
            SPATHTO_FNC(REINF,blackMarketVehiclePrice);
            SPATHTO_FNC(REINF,invaderComeback);
            SPATHTO_FNC(REINF,setInvaderState);
            SPATHTO_FNC(REINF,simpleAttack);
        };

        class patches {
            SPATHTO_FNC(patches,getTierModifier);
            SPATHTO_FNC(patches,IMS_stealthKill);
        };

        class STALKER {
            SPATHTO_FNC(STALKER,createAnomalyField);
            SPATHTO_FNC(STALKER,emission);
            SPATHTO_FNC(STALKER,fillMapAnomalies);
        };

        class Utility {
            SPATHTO_FNC(Utility,addInteractionCondition);
            SPATHTO_FNC(Utility,canInteract);
            SPATHTO_FNC(Utility,exportCrate);
            SPATHTO_FNC(Utility,exportPylons);
            SPATHTO_FNC(Utility,exportTowns);
            SPATHTO_FNC(Utility,hasAddon);
            SPATHTO_FNC(Utility,log);
            SPATHTO_FNC(Utility,logisticsGrabSeats);
            SPATHTO_FNC(Utility,useMagazineItem);
            SPATHTO_FNC(Utility,weightTest);
        };

        class vehicles {
            SPATHTO_FNC(vehicles,addLockpickAction);
            SPATHTO_FNC(vehicles,canLockpick);
            SPATHTO_FNC(vehicles,isLocked);
            SPATHTO_FNC(vehicles,lockpick);
            SPATHTO_FNC(vehicles,lockpickCleanup);
            SPATHTO_FNC(vehicles,lockpickGetPlayerItem);
            SPATHTO_FNC(vehicles,lockpickOnFail);
            SPATHTO_FNC(vehicles,lockpickOnStart);
            SPATHTO_FNC(vehicles,lockpickOnSuccess);
            SPATHTO_FNC(vehicles,lockpickZones);
            SPATHTO_FNC(vehicles,setLock);
        };

        class zombie {
            SPATHTO_FNC(zombie,attackHeli);
            SPATHTO_FNC(zombie,handleZombieDeath);
            SPATHTO_FNC(zombie,spawnZombie);
            SPATHTO_FNC(zombie,spawnZombieCrater);
            SPATHTO_FNC(zombie,spawnZombieRoar);
            SPATHTO_FNC(zombie,spawnZombieWave);
            SPATHTO_FNC(zombie,spawnZombieWaves);
        };

        class zones {
            SPATHTO_FNC(zones,revealRandomZones);
            SPATHTO_FNC(zones,revealZone);
            SPATHTO_FNC(zones,revealZones);
            SPATHTO_FNC(zones,revealZonesDistance);
        };
    };
};
