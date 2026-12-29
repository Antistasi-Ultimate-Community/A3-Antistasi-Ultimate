// KEEPER LOOP. Antistasi (and other mods) can strip every action off the
// player without changing the unit - its revive does it on every pick-up.
// Every 1.5s: make sure our actions exist on whatever unit we control,
// refresh the nearby-trader cache (3D labels), and give new trader units
// the ACE interaction.

#include "..\script_component.hpp"

while { true } do {
    private _u = call CBA_fnc_currentUnit;
    if (!isNull _u && {alive _u}) then {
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
    } else {
        ABZ_unpackHere = 0;
    };
    sleep 1.5;
};

nil;
