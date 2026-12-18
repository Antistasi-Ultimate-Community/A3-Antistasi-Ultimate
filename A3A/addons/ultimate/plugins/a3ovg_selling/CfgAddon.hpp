class A3OVG_Config_Base {
    class Callbacks;
};

#define CONDITION(Q,MESSAGE) QUOTE((Q) || { throw localize QUOTE(LSTRING(MESSAGE)) };nil)

class A3OVG_Config: A3OVG_Config_Base {
    class Callbacks: Callbacks {
        // Conditions for selling a vehicle; params: [HashmapObject vehicle, Object playerTryingToSell]
        canSellVehicle[] = {
            CONDITION(!([(_this select 0) call[QQUOTE(getUUID)]] call a3ovg_core_fnc_isMutexLocked),ErrorVehicleInUse),
            CONDITION(!((_this select 0) call[QQUOTE(isLocked)]),ErrorVehicleLocked),
            CONDITION((_this select 1) isNotEqualTo theBoss,ErrorNotTheBoss)
        };
    };
};
