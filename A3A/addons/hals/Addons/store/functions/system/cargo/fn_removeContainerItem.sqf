/*
	Function: HALs_store_fnc_removeContainerItem
	Author: HallyG
	Removes up to the given number of an item from a container.

	The container's cargo is read once, the items are removed from that copy,
	and the container is rebuilt once at the end. Rebuilding it once per item
	(clear + re-add every item with global commands) made big sales freeze the server.

	Argument(s):
	0: Container <OBJECT>
	1: Item classname <STRING>
	2: Number of items to remove (Default: 1) <NUMBER>

	Return Value:
	Number of items removed <NUMBER>

	Example:
	[_container, "hgun_P07_F", 5] call HALs_store_fnc_removeContainerItem;
__________________________________________________________________*/
params [
    ["_container", objNull, [objNull]],
    ["_classname", "", [""]],
    ["_amount", 1, [0]]
];

if (isNull _container) exitWith {0};
if (_classname isEqualTo "") exitWith {0};
if (_amount < 1) exitWith {0};

private _data = (_container call HALs_store_fnc_getContainerCargo);
_data params ["_magazines", "_items", "_weapons", "_containers"];

// Removes one item from the cargo arrays above, returns true if one was found
private _fnc_removeOne = {
    private _found = false;

    try {
        {
            if ((_x select 0) isEqualTo _classname) then {
                _magazines deleteAt _forEachIndex;
                throw true;
            };
        } forEach _magazines;

        private _curIndex = 0;
        {
            _curIndex = _forEachIndex;
            private _weapon = _x;
            {
                private _wepClassname = if (_x isEqualType []) then {_x select 0} else {_x};

                if (_classname isEqualTo _wepClassname) then {
                    if (_forEachIndex isEqualTo 0) then {
                        _weapon set [_forEachIndex, ""];

                        private _mags = _weapon select [4, 2];
                        {
                            _magazines pushBack _x
                        } forEach (_mags select {count _x > 0});

                        private _itemArr = _weapon;
                        {
                            if (!(_forEachIndex in [0, 4, 5]) && {count _x > 0}) then {
                                _items pushBack [_x, 1];
                            };
                        } forEach _itemArr;

                        _weapons set [_curIndex, []];
                    } else {
                        _weapon set [_forEachIndex, ["", []] select (_forEachIndex in [4, 5])];
                    };

                    throw true;
                };
            } forEach _weapon;
        } forEach _weapons;

        {
            if ((_x select 0) isEqualTo _classname) then {
                private _amt = _x select 1;

                if (_amt isEqualTo 1) then {
                    _items deleteAt _forEachIndex;
                } else {
                    (_items select _forEachIndex) set [1, _amt - 1];
                };

                throw true;
            };
        } forEach _items;
    } catch {
        _found = _exception;
    };

    _found
};

private _removed = 0;
while {_removed < floor _amount && {call _fnc_removeOne}} do {
    _removed = _removed + 1;
};

if (_removed > 0) then {
    [_container] call HALs_store_fnc_clearContainerCargo;
    [_container, _data] call HALs_store_fnc_addContainerCargo;
};

_removed
