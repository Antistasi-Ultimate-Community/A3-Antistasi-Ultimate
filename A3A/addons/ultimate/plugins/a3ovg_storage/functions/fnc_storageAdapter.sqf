#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_storage_fnc_storageAdapter

Description:
    Storage adapter implementation for Antistasi Ultimate.

    Storage relies on the native namespace storage. Events for saving and
    loading will transfer from the adapter's namespace to save data hashmap and
    vice versa.

Parameters:

Optional:

Returns:
    <HASHMAP> Class definition

Environment:
    Any, Unscheduled

Author:
    Creep'nCrunch / jwoodruff40
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(storageAdapter),_this);

createHashMapFromArray [
    ["#type", [QSUBADDON]],
    ["#base", "a3ovg_storage_ns"],
    ["#flags", ["sealed", "unscheduled"]],

    // Properties
    ["_namespace", nil],

    // Methods
    METHOD_DEFINE(getNamespace),
    METHOD_DEFINE(initialize),
    METHOD_DEFINE(saveNamespace)
];
