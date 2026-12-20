#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_cargo_loading_fnc_isCargoLoadable

Description:
    Determine is vehicle class name could be cargo loaded

    Internal "can cargo load" method from logistics addons is called later to
    validate the result; this function is for filtering the cargo loadables
    list in the UI, only.

    To hook into this function, sub-addons may subscribe to the
    "A3A_ultimate_a3ovg_cargo_loading_Event_isCargoLoadable" result event
    (see `A3A_fnc_triggerResultEvent`).

Parameters:
    0: _vehicleClassName - Vehicle class name to check <STRING>

Optional:

Example:
    (begin example)
    [typeOf vehicle player] call A3A_ultimate_a3ovg_cargo_loading_fnc_isCargoLoadable;
    (end example)

Returns:
    <BOOL> - whether the vehicle class name can be cargo loaded

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(isCargoLoadable),_this);

if !assert(params[
    ["_vehicleClassName", nil, [""]]
]) exitWith { false };

// Logistics addon dictates whether the vehicle class is loadable at all
if !([_vehicleClassName] call EFUNC(logistics,isLoadable)) exitWith { false };

// Ask around if any sub-addons consider this vehicle class cargo loadable
private _event = QUOTE(TRIPLES(SUBADDON,Event,isCargoLoadable));
private _result = [_event, [_vehicleClassName]] call FUNCMAIN(triggerResultEvent);

// Fall back to considering static weapons as cargo loadable
_result = !(isNil "_result") || (_vehicleClassName isKindOf "StaticWeapon");

TRACE_2(QFUNC(isCargoLoadable),_vehicleClassName,_result);

_result;
