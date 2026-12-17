#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_storage_fnc_method_getNamespace

Description:
    Retrieves the namespace associated with the storage adapter

Parameters:

Optional:

Returns:
    <NAMESPACE> The namespace associated with the storage adapter

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(method_getNamespace),_this);

_self get "_namespace";
