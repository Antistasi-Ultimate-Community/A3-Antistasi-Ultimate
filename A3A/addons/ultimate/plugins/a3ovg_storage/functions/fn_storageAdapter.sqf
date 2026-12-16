#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_storage_au_fnc_storageAdapter

Description:
    Storage adapter implementation for Antistasi Ultimate.
    Storage is an in-memory hashmap, persisted to - and loaded from - campaign save data hashmap (saveDataPlugins),
        via GAME_LOAD and GAME_SAVE event handlers.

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
    ["#base", "A3OVG_storage"],
    ["#flags", ["sealed", "unscheduled"]],

    // Properties
    ["_data", nil], // in memory hashmap of garage data, copied to / from (and persisted in) campaign save hashmap via event handlers

    // Methods
    METHOD_DEFINE_BODY(commitChanges,nil),
    METHOD_DEFINE(deleteKey),
    METHOD_DEFINE_BODY(getPrefixSeparator,QUOTE(_)),
    METHOD_DEFINE(getStorage),
    METHOD_DEFINE(initialize),
    METHOD_DEFINE(readKey),
    METHOD_DEFINE(readSectionKeys),
    METHOD_DEFINE(writeKey)
];
