#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_garage_ovg_fnc_confirmPlacement

Description:
    Used to visually place bought vehicles/items into world.

Parameters:
    0: _className - class name of the vehicle/item to place <STRING>
    1: _callbackPlace - callback function when placement is done <CODE>
    2: _callbackCheck - callback function to check placement validity <CODE>

Optional:
    3: _arguments - arguments to pass to the callback functions <ARRAY>
    4: _mounts - arrays of [className of Mount, Index of mount in garage] <ARRAY>
    5: _unusedPylons - <ARRAY>
    6: _unusedState - <STRING>
    7: _extraMessage - extra message to display during placement <STRING>

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(confirmPlacement),_this);

if !assert(params[
    ["_className", nil, [""]],
    ["_callbackPlace", nil, [{}]],
    ["_callbackCheck", nil, [{}]]
]) exitWith {};

private _arguments = param[3, nil];
private _mounts = param[4, nil, [[]]];
private _extraMessage = param[7, nil, [""]];

private _vehicle = _className createVehicle[0, 0, 1000];

// Attempt to attach any specified mounts to the vehicle
RETDEF(_mounts,[]) apply {
    _x params["_mountClassName"];

    private _mount = _mountClassName createVehicle[0, 0, 1000];
    _mount enableSimulation false;
    _mount allowDamage false;

    private _nodes = [_vehicle, _mount] call A3A_Logistics_fnc_canLoad;

    if (_nodes isEqualType 0) then {
        WARNING_3("failed to cargo load mount ""%1"" into ""%2"": canLoad returned %3",_mount,_vehicle,_nodes);
        deleteVehicle _mount;
        continue;
    };

    _mount setVariable["ownerX", getPlayerUID player, true];
    [_mount, teamPlayer] call A3A_fnc_AIVEHinit;

    [_nodes + [true]] remoteExecCall["A3A_Logistics_fnc_load", 2];
};

// Show extra message if provided as a lazy custom hint
if !(isNil "_extraMessage") then {
    [localize "$STR_A3OVG_Main_Title", _extraMessage] call A3A_fnc_customHint;
};

[
    _vehicle,
    createHashMapFromArray[
        [
            "callbackCheck",
            [
                {
                    params["_vehicle","_position","_parameters"];
                    _parameters params["_callbackCheck","_arguments"];
                    if (isNil "_callbackCheck") exitWith {};
                    private _result = ([_vehicle] + _arguments) call _callbackCheck;

                    if (_result isEqualTo false || _result isEqualTo [false]) exitWith {};
                    if !assert(_result isEqualType []) exitWith {};

                    private _first = _result findIf { _x select 0 };
                    if (_first isEqualTo -1) exitWith {};
                    private _entry = _result select _first;
                    _entry params["","_message"];

                    throw _message;
                },
                [RETNIL(_callbackCheck), RETDEF(_arguments,[])]
            ]
        ],
        [
            "callbackPlaced",
            [
                {
                    params["_vehicle","_position","_vdup","_arguments"];
                    ([_vehicle] + _arguments) call _callbackPlace;
                },
                RETDEF(_arguments,[])
            ]
        ]
    ]
] call a3ovg_pp_visual_fnc_playerPlaceVehicle;

nil;
