#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_cargo_loading_fnc_onDialogUpdateCargoLoadingList

Description:
    Synchronize the cargo loadables list with preview vehicle

Parameters:
    0: _dialog - Garage dialog <DISPLAY>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onDialogUpdateCargoLoadingList),_this);

if !assert(_thisArgs params[
    ["_dialog", nil, [displayNull]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};

[_dialog] spawn {
    params["_dialog"];

    private _controls = _dialog getVariable QUOTE(a3ovg_ui_controls);
    private _cargoLoadingList = _controls get "cargoLoadingList";
    private _result = waitUntil[{
        !isNull(uiNamespace getVariable[QUOTE(a3ovg_ui_customize_previewVehicle), objNull])
    }, 2];

    if !assert(!isNil "_result") exitWith {};

    private _cargoLoaded = _dialog getVariable QGVAR(cargoLoading);
    private _cargoLoadables = _dialog getVariable QGVAR(cargoLoadables);
    private _previewVehicle = uiNamespace getVariable QUOTE(a3ovg_ui_customize_previewVehicle);

    for "_row" from 0 to (lnbSize _cargoLoadingList select 0) - 1 do {
        private _uuid = _cargoLoadingList lnbData[_row, 0];
        private _picture = ["checkbox-0.paa", "checkbox-1.paa"] select(_uuid in _cargoLoaded);
        _picture = format["\z\a3ovg\addons\ui\icons\%1", _picture];

        _cargoLoadingList lnbSetPicture[[_row, 0], _picture];

        if !(_uuid in _cargoLoaded) then {
            private _enabled = (_cargoLoadingList lnbValue[_row, 0] isNotEqualTo 0);
            private _canLoad = [_previewVehicle, _cargoLoadables get _uuid get "class"] call EFUNC(logistics,canLoad);

            if (_canLoad isEqualType 0) then {
                _cargoLoadingList lnbSetValue[[_row, 0], 0]; // disable
                _cargoLoadingList lnbSetColor[[_row, 0], [0.5, 0.5, 0.5, 1]]; // grey out
                _cargoLoadingList lnbSetPicture[[_row, 0], ""]; // no checkbox
                _cargoLoadingList lnbSetTooltip[[_row, 0], format["Cannot load this cargo: %1", _canLoad]];
            } else {
                _cargoLoadingList lnbSetValue[[_row, 0], 1]; // enable
                _cargoLoadingList lnbSetColor[[_row, 0], [1, 1, 1, 1]]; // reset color
                _cargoLoadingList lnbSetPicture[[_row, 0], _picture]; // set checkbox
                _cargoLoadingList lnbSetTooltip[[_row, 0], ""];
            };
        };
    };

    _cargoLoadingList ctrlEnable true;
};

nil;
