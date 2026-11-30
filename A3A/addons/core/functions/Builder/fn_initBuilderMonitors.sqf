/*
Description:
    Client-side spawned function to run continuous monitor/render functions for builder

Environment: Client, spawned
Arguments: None
*/

#include "..\..\script_component.hpp"
FIX_LINE_NUMBERS()

Info("initBuilderMonitors started");

// delay execution since `A3A_fnc_unitTraits` is also spawned before this spawn
// on busy servers, player might not be recognized as engineer yet
uiSleep 10;

if !(player call A3A_fnc_isEngineer) exitWith { Info("initBuilderMonitors: Player is not an engineer, exiting"); };
Info("initBuilderMonitors starting handlers");

// EH to draw icons for nearby under-construction objects
A3A_buildDrawIconsEH = addMissionEventHandler ["Draw3D", {
    {
        // when we get farther away we increase the transparency
        private _normalizedDistance = 1 - ((_x distance player) / 100);
        _normalizedDistance = 0 max _normalizedDistance;
        _normalizedDistance = 1 min _normalizedDistance;
        drawIcon3D [
            "\A3\ui_f\data\map\markers\handdrawn\objective_CA.paa",
            [1,0,0,_normalizedDistance],
            getPosATLVisual _x vectorAdd [0,0,2],
            1,1,0,
            _x getVariable "A3A_build_name",
            2,0.06,"RobotoCondensedLight"
        ];
    } forEach (A3A_unbuiltObjects inAreaArray [getPosATL player, 150, 150]);
}];

// cursorObject monitor loop to add deconstruction actions to built structures
// (better than spamming 1000 extra remoteExecs on init, probably)
while { true } do {
    if (isNil { cursorObject getVariable "A3A_building" }) then { sleep 1; continue };
    if (!isNil { cursorObject getVariable "A3A_build_removeAction" }) then { sleep 1; continue };

    Debug_1("Adding remove action for item %1",cursorObject);
    cursorObject setVariable ["A3A_build_removeAction", true];
    [
        cursorObject,
        localize "STR_A3A_teardownModeDestroyObject_text",
        "a3\ui_f\data\igui\cfg\actions\repair_ca.paa",
        "a3\ui_f\data\igui\cfg\actions\repair_ca.paa",
        QUOTE((isNull objectParent player) && { player getVariable[ARR_2(QQGVAR(isTeardownActive),false)] }),
        "[player] call A3A_fnc_canFight",
        {},
        {},
        {
            params["_object"];

            [CBA_CLIENT_EVENT_TEARDOWN_OBJECT_DESTROYED, [_object]] call FUNCMAIN(triggerLocalEvent);
            [{ deleteVehicle _this }, _object] call CBA_fnc_execNextFrame;
        },
        {},
        [],
        10,
        -100
    ] call BIS_fnc_holdActionAdd;
};
