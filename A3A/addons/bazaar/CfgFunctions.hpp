class CfgFunctions
{
	class ABZ
	{
		class main
		{
			// --- shared helpers ---
			PATHTO_FNC(isAntistasi);
			PATHTO_FNC(saveKey);
			PATHTO_FNC(getMoney);
			PATHTO_FNC(addMoney);
			PATHTO_FNC(getFactionMoney);
			PATHTO_FNC(getFunds);
			PATHTO_FNC(itemKind);
			PATHTO_FNC(itemPrice);
			PATHTO_FNC(tierOf);
			PATHTO_FNC(rarityInfo);
			PATHTO_FNC(classValid);
			PATHTO_FNC(displayNameOf);
			PATHTO_FNC(pictureOf);
			PATHTO_FNC(bulkSize);
			PATHTO_FNC(unlocksEnabled);
			PATHTO_FNC(atHQ);
			PATHTO_FNC(enemySides);
			PATHTO_FNC(enemiesNear);
			PATHTO_FNC(townName);
			PATHTO_FNC(notify);

			// --- stock pool (server) ---
			PATHTO_FNC(buildPool);
			PATHTO_FNC(poolFromFactionMods);
			PATHTO_FNC(poolFromFactions);
			PATHTO_FNC(poolFromConfigs);
			PATHTO_FNC(isUnlocked);
			PATHTO_FNC(rollStock);
			PATHTO_FNC(buildVehPool);
			PATHTO_FNC(vehReq);
			PATHTO_FNC(vehPrice);
			PATHTO_FNC(vehResale);
			PATHTO_FNC(vehSpot);
			PATHTO_FNC(waterNear);
			PATHTO_FNC(rollJob);
			PATHTO_FNC(tierFactor);

			// --- vendors (server) ---
			PATHTO_FNC(civClass);
			PATHTO_FNC(vendorNames);
			PATHTO_FNC(vendorEntry);
			PATHTO_FNC(vendorUnit);
			PATHTO_FNC(vendorPick);
			PATHTO_FNC(vendorPos);
			PATHTO_FNC(vendorCreate);
			PATHTO_FNC(vendorSpawn);
			PATHTO_FNC(vendorPrep);
			PATHTO_FNC(publishStalls);
			PATHTO_FNC(vendorDespawn);
			PATHTO_FNC(vendorKilled);
			PATHTO_FNC(vendorRestock);
			PATHTO_FNC(vendorRelocate);
			PATHTO_FNC(vendorMarker);
			PATHTO_FNC(vendorLoop);
			PATHTO_FNC(vendorTick);

			// --- trade (server) ---
			PATHTO_FNC(serverCanTrade);
			PATHTO_FNC(undercoverOk);
			PATHTO_FNC(serverDeliverVeh);
			PATHTO_FNC(serverShopReq);
			PATHTO_FNC(serverBuy);
			PATHTO_FNC(serverCharge);
			PATHTO_FNC(serverDeliverCrate);
			PATHTO_FNC(serverSell);
			PATHTO_FNC(serverPay);
			PATHTO_FNC(serverOpenCrate);
			PATHTO_FNC(addCargo);
			PATHTO_FNC(serverUnpack);
			PATHTO_FNC(serverRumours);
			PATHTO_FNC(serverReset);
			PATHTO_FNC(serverCrateLoad);
			PATHTO_FNC(serverCrateUnload);
			PATHTO_FNC(seizureLoop);

			// --- persistence (server) ---
			PATHTO_FNC(save);
			PATHTO_FNC(load);
			PATHTO_FNC(queueSave);
			PATHTO_FNC(saveStamp);
			PATHTO_FNC(syncCommit);

			// --- v1.1.0 ---
			PATHTO_FNC(entryPad);
			PATHTO_FNC(shopPayload);
			PATHTO_FNC(runFind);
			PATHTO_FNC(crateRelease);
			PATHTO_FNC(crateRemove);
			PATHTO_FNC(makeCrate);
			PATHTO_FNC(dropSpot);
			PATHTO_FNC(runSpawnCrate);
			PATHTO_FNC(runEnemyShare);
			PATHTO_FNC(runAllowance);
			PATHTO_FNC(runOffer);
			PATHTO_FNC(runPublish);
			PATHTO_FNC(runNews);
			PATHTO_FNC(serverRunAccept);
			PATHTO_FNC(serverRunDeliver);
			PATHTO_FNC(runFail);
			PATHTO_FNC(runCheck);
			PATHTO_FNC(progressGate);
			PATHTO_FNC(announceRoll);
			PATHTO_FNC(wantedList);
			PATHTO_FNC(wantedValid);
			PATHTO_FNC(wantedToggle);
			PATHTO_FNC(wantedCheck);
			PATHTO_FNC(wantedFind);
			PATHTO_FNC(factionPays);
			PATHTO_FNC(receiptAdd);
			PATHTO_FNC(receiptSync);
			PATHTO_FNC(unpackCrate);
			PATHTO_FNC(serverUnpackAll);
			PATHTO_FNC(shopPin);
			PATHTO_FNC(shopRun);
			PATHTO_FNC(runWatch);
			PATHTO_FNC(runPay);
			PATHTO_FNC(wantedBase);

			// --- v1.1.1 ---
			PATHTO_FNC(handsCheck);
			PATHTO_FNC(weaponParts);
			PATHTO_FNC(weaponSplit);
			PATHTO_FNC(weaponStored);
			PATHTO_FNC(cargoTakeWeapon);
			PATHTO_FNC(sellBoxOk);
			PATHTO_FNC(sellSource);
			PATHTO_FNC(cargoInventory);
			PATHTO_FNC(cargoGive);
			PATHTO_FNC(serverSellCargo);
			PATHTO_FNC(shopSellCargo);

			// --- client ---
			PATHTO_FNC(openShop);
			PATHTO_FNC(shopFill);
			PATHTO_FNC(shopFillList);
			PATHTO_FNC(shopUpdateInfo);
			PATHTO_FNC(shopBuy);
			PATHTO_FNC(shopSell);
			PATHTO_FNC(sellCheck);
			PATHTO_FNC(sellClass);
			PATHTO_FNC(isWeaponType);
			PATHTO_FNC(dealerPrice);
			PATHTO_FNC(unitPrice);
			PATHTO_FNC(isUnlockedAny);
			PATHTO_FNC(switchFamily);
			PATHTO_FNC(turnsInto);
			PATHTO_FNC(yields);
			PATHTO_FNC(dealerReach);
			PATHTO_FNC(cratePrice);
			PATHTO_FNC(dealerMap);
			PATHTO_FNC(repriceRows);
			PATHTO_FNC(myInventory);
			PATHTO_FNC(removeMine);
			PATHTO_FNC(sellPrice);
			PATHTO_FNC(jobPrice);
			PATHTO_FNC(nearVendor);
			PATHTO_FNC(shopTick);
			PATHTO_FNC(playerActionsLoop);

			// --- v1.1.2 (the menu fills the screen) ---
			PATHTO_FNC(uiFit);
			PATHTO_FNC(uiScale);
			PATHTO_FNC(uiText);
			PATHTO_FNC(receiveItems);
			PATHTO_FNC(crateInfo);
			PATHTO_FNC(loadTarget);
			PATHTO_FNC(cargoTarget);
			PATHTO_FNC(rumours);

			// --- Event Handlers ---
			PATHTO_FNC(onEventServerGameLoad);
			PATHTO_FNC(onEventServerGameNew);
			PATHTO_FNC(onEventServerGameSave);
		};
	};
};
