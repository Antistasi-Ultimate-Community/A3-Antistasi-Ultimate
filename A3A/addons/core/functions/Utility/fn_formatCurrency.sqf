#include "..\..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_fnc_formatCurrency

Description:
    Formats a number as currency, formatting the number and adding the
    appropriate currency symbol.

    Next to their "currencySymbol", templates may now also define
    "currencySymbolIsPrefix" key to determine if the symbol should be placed
    before the amount.

Parameters:
    0: _amount - The numeric amount to format <NUMBER>

Optional:

Example:
    (begin example)
    [12] call A3A_fnc_formatCurrency;
    (end example)

Returns:
    <STRING> - formatted currency string

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(formatCurrency),_this);

if !assert(params[
    ["_amount", nil, [0]]
]) exitWith {""};

// No such key, but available for config now...
private _symbolGoesBefore = A3A_faction_civ getOrDefault["currencySymbolIsPrefix", false];
private _currencySymbol = A3A_faction_civ getOrDefault["currencySymbol", "€"];
private _formatted = [round _amount, 0, 0, true] call CBA_fnc_formatNumber;

private _args = [["%1 %2", "%2 %1"] select _symbolGoesBefore];

format(_args + [_formatted, _currencySymbol]);
