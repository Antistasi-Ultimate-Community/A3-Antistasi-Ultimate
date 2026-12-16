// KEEPER LOOP. Antistasi (and other mods) can strip every action off the
// player without changing the unit - its revive does it on every pick-up.
// Every 1.5s: make sure our actions exist on whatever unit we control,
// refresh the nearby-trader cache (3D labels), and give new trader units
// the ACE interaction.

#include "..\script_component.hpp"

while { true } do {
    private _u = call CBA_fnc_currentUnit;
    if (!isNull _u && {alive _u}) then {
        // unscheduled, so it can't interleave with the CBA unit event
        // doing the same and leave a duplicate, untracked action set
        isNil { if (_u isEqualTo (call CBA_fnc_currentUnit)) then { [_u] call ABZ_fnc_applyPlayerActions } };
        ABZ_nearTraders = (_u nearEntities ["CAManBase", 50]) select { alive _x && {(_x getVariable ["ABZ_vendorId", -1]) >= 0} };
        // my smuggling run (v1.1.0): its destination, and its map marker
        // (kept even across a reconnect or a server restart)
        private _uid = getPlayerUID player;
        private _mine = (missionNamespace getVariable ["ABZ_runsPub", []]) select { (_x select 0) == _uid };
        ABZ_myRunDest = if (_mine isEqualTo []) then { -1 } else { (_mine select 0) select 2 };
        if (ABZ_myRunDest < 0) then {
            if (markerType "ABZ_myrun" != "") then { deleteMarkerLocal "ABZ_myrun" };
        } else {
            private _st = (missionNamespace getVariable ["ABZ_stalls", []]) select { (_x select 0) == ABZ_myRunDest };
            if (_st isNotEqualTo [] && {markerType "ABZ_myrun" == "" || {((getMarkerPos "ABZ_myrun") distance2D ((_st select 0) select 1)) > 5}}) then {
                deleteMarkerLocal "ABZ_myrun";
                createMarkerLocal ["ABZ_myrun", (_st select 0) select 1];
                "ABZ_myrun" setMarkerTypeLocal "mil_end";
                "ABZ_myrun" setMarkerColorLocal "ColorOrange";
                "ABZ_myrun" setMarkerTextLocal "Smuggling run: hand the crate over here";
            };
        };
        // "Unpack From The Truck" (v1.1.0): sealed crates within 20m, at HQ
        // (each crate - or the vehicle carrying it - at HQ itself, like the server checks)
        private _n = 0;
        if ([_u] call ABZ_fnc_atHQ) then {
            _n = {
                (_x getVariable ["ABZ_crate", []]) isNotEqualTo [] && {[[_x, attachedTo _x] select (!isNull attachedTo _x)] call ABZ_fnc_atHQ}
            } count (nearestObjects [_u, [ABZ_crateClass], 20]);
            {
                private _holder = _x;
                if ([_holder] call ABZ_fnc_atHQ) then {
                    _n = _n + ({ _x isEqualType objNull && {(_x getVariable ["ABZ_crate", []]) isNotEqualTo []} } count (_holder getVariable ["ace_cargo_loaded", []]));
                };
            } forEach (nearestObjects [_u, missionNamespace getVariable ["ace_cargo_cargoHolderTypes", ["LandVehicle", "Air", "Ship"]], 20]);
        };
        ABZ_unpackHere = _n;
        if (!isNil "ABZ_aceAction") then {
            {
                if !(_x getVariable ["ABZ_aceAdded", false]) then {
                    _x setVariable ["ABZ_aceAdded", true];
                    [_x, 0, ["ACE_MainActions"], ABZ_aceAction] call ace_interact_menu_fnc_addActionToObject;
                };
            } forEach ABZ_nearTraders;
        };
    } else {
        ABZ_nearTraders = [];
        ABZ_unpackHere = 0;
    };
    sleep 1.5;
};

nil;
