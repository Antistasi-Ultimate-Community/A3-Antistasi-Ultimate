#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_storage_au_fnc_method_getStorage

Description:
    Get campaign save storage backend hashmap.

Parameters:

Optional:

Example:
    (begin example)
    _storage call["getStorage", []];
    (end example)

Returns:
    <HASHMAP> garage data hashmap

Environment:
    Client/Server, Unscheduled

Author:
    Creep'nCrunch / jwoodruff40
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(getStorage);

_self get "_data";
