#include "script_component.hpp"
#include "dialogues\ids.inc"

[
    "Antistasi Bazaar", "ABZ_rumours",
    ["$STR_A3U_Bazaar_Keybinds_Rumours", "$STR_A3U_Bazaar_Keybinds_Rumours_Tooltip"],
    {
        if (isNull (findDisplay 49) && {isNull (findDisplay ABZ_IDD_SHOP)} && {alive player}) then {
            private _id = [call CBA_fnc_currentUnit] call ABZ_fnc_nearVendor;
            if (_id >= 0) then {
                [_id] call ABZ_fnc_openShop;
            } else {
                call ABZ_fnc_rumours;
            };
        };
        true
    },
    ""
] call CBA_fnc_addKeybind;

[
    "Antistasi Bazaar", "ABZ_reset",
    ["$STR_A3U_Bazaar_Keybinds_Reset", "$STR_A3U_Bazaar_Keybinds_Reset_Tooltip"],
    {
        private _t = missionNamespace getVariable ["ABZ_resetArm", -100];
        if (time - _t < 8) then {
            ABZ_resetArm = -100;
            ["ABZ_reset", [player]] call CBA_fnc_serverEvent;
        } else {
            ABZ_resetArm = time;
            ["Press the key again within 8 seconds to confirm (host/admin only).", "Bazaar RESET"] call ABZ_fnc_notify;
        };
        true
    },
    ""
] call CBA_fnc_addKeybind;

// scroll-wheel actions follow the player through respawns / unit changes
["unit", {
    params ["_new"];
    if (isNull _new) exitWith {};
    [_new] call ABZ_fnc_applyPlayerActions;
}, true] call CBA_fnc_addPlayerEventHandler;

// ACE interaction on the trader (ACE groups interact with people through
// the ACE menu, not the scroll wheel)
if (!isNil "ace_interact_menu_fnc_createAction") then {
    ABZ_aceAction = [
        "ABZ_browse", "Browse the Bazaar", "",
        { params ["_target"]; [_target getVariable ["ABZ_vendorId", -1]] call ABZ_fnc_openShop },
        { params ["_target"]; alive _target && {(_target getVariable ["ABZ_vendorId", -1]) >= 0} }
    ] call ace_interact_menu_fnc_createAction;
};

[CBA_EVENT_CLIENT_INIT_DONE, {
    [] spawn ABZ_fnc_playerActionsLoop;

    // readouts: the sealed crate you're looking at, and traders near you
    addMissionEventHandler ["Draw3D", {
        private _o = cursorObject;
        if (!isNull _o && {player distance _o < 20}) then {
            private _d = _o getVariable ["ABZ_crate", []];
            private _ri = _o getVariable ["ABZ_runInfo", []];
            if (_d isEqualTo [] && {_ri isNotEqualTo []}) then {
                _ri params [["_who", ""], ["_dn", ""], ["_dt", ""]];
                drawIcon3D [
                    "\A3\ui_f\data\map\markers\military\box_CA.paa",
                    [1, 0.6, 0.25, 1],
                    (ASLToAGL getPosASL _o) vectorAdd [0, 0, 0.9],
                    0.8, 0.8, 0,
                    format ["SMUGGLED CRATE (%1) - hand it to %2 near %3", _who, _dn, _dt],
                    2, 0.033, "PuristaMedium"
                ];
            };
            if (_d isNotEqualTo []) then {
                _d params ["_c", "_n"];
                drawIcon3D [
                    "\A3\ui_f\data\map\markers\military\box_CA.paa",
                    [1, 0.8, 0.4, 1],
                    (ASLToAGL getPosASL _o) vectorAdd [0, 0, 0.9],
                    0.8, 0.8, 0,
                    format ["BAZAAR CRATE - %1x %2 (haul to HQ, unpack via scroll menu)", _n, [_c] call ABZ_fnc_displayNameOf],
                    2, 0.033, "PuristaMedium"
                ];
            };
        };
        {
            if (alive _x) then {
                drawIcon3D [
                    "\A3\ui_f\data\map\markers\military\dot_CA.paa",
                    [1, 0.75, 0.3, 0.9],
                    (ASLToAGL getPosASL _x) vectorAdd [0, 0, 2.2],
                    0.6, 0.6, 0,
                    format ["BAZAAR - %1", _x getVariable ["ABZ_vendorName", "trader"]],
                    2, 0.03, "PuristaMedium"
                ];
            };
        } forEach ABZ_nearTraders;
    }];
}] call CBA_fnc_addEventHandler;

[CBA_EVENT_CLIENT_PLAYER_RESPAWNED, {
    // handle player respawn logic here
}] call CBA_fnc_addEventHandler;

[CBA_EVENT_CLIENT_PLAYER_REVIVED, {
    // handle player revived logic here
}] call CBA_fnc_addEventHandler;

// every machine: build the Arms Dealer lookup (fn_dealerReach) in the
// background, so the first sell menu doesn't stall on it
[{ call ABZ_fnc_dealerReach }, 20] call CBA_fnc_waitAndExecute;

nil;
