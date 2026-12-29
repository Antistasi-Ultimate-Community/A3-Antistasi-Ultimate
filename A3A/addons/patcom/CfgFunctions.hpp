class CfgFunctions {
    class A3A {
        class Artillery {
            SPATHTO_FNC(Artillery,artilleryAdd);
            SPATHTO_FNC(Artillery,artilleryDangerClose);
            SPATHTO_FNC(Artillery,artilleryFireMission);
            SPATHTO_FNC(Artillery,getReloadTime);
        };

        class Civilian {
            SPATHTO_FNC(Civilian,civilianFiredNearEH);
            SPATHTO_FNC(Civilian,civilianInitEH);
            SPATHTO_FNC(Civilian,civilianPanic);
            SPATHTO_FNC(Civilian,createAmbientCiv);
            SPATHTO_FNC(Civilian,createAmbientCivTraffic);
            SPATHTO_FNC(Civilian,createCivilianTracks);
            SPATHTO_FNC(Civilian,createMusicSource);
            SPATHTO_FNC(Civilian,createResourceCiv);
            SPATHTO_FNC(Civilian,createRoomLight);
            SPATHTO_FNC(Civilian,destroyObject);
            SPATHTO_FNC(Civilian,destroyObjectAction);
            SPATHTO_FNC(Civilian,getDayState);
            SPATHTO_FNC(Civilian,dialogCiv);
            SPATHTO_FNC(Civilian,dialogCivAction);
            SPATHTO_FNC(Civilian,dialogCivFinished);
            SPATHTO_FNC(Civilian,unitAmbient);
            SPATHTO_FNC(Civilian,unitAmbientPlay);
        };

        class Patcom {
            SPATHTO_FNC(Patcom,clearVehicleCargo);
            SPATHTO_FNC(Patcom,debugText3D);
            SPATHTO_FNC(Patcom,debug3DPath);
            SPATHTO_FNC(Patcom,getSafePos);
            SPATHTO_FNC(Patcom,patrolArea);
            SPATHTO_FNC(Patcom,patrolArmStatics);
            SPATHTO_FNC(Patcom,patrolAttack);
            SPATHTO_FNC(Patcom,patrolBuildingEnterable);
            SPATHTO_FNC(Patcom,patrolCivilianCommander);
            SPATHTO_FNC(Patcom,patrolCommander);
            SPATHTO_FNC(Patcom,patrolCreateWaypoint);
            SPATHTO_FNC(Patcom,patrolDefend);
            SPATHTO_FNC(Patcom,patrolEnterableBuildings);
            SPATHTO_FNC(Patcom,patrolGetEnemies);
            SPATHTO_FNC(Patcom,patrolGroupGarrison);
            SPATHTO_FNC(Patcom,patrolGroupVariables);
            SPATHTO_FNC(Patcom,patrolHandleFormation);
            SPATHTO_FNC(Patcom,patrolInit);
            SPATHTO_FNC(Patcom,patrolLoop);
            SPATHTO_FNC(Patcom,patrolSearchBuilding);
            SPATHTO_FNC(Patcom,patrolSetCombatModes);
            SPATHTO_FNC(Patcom,patrolWater);
        };
    };
};
