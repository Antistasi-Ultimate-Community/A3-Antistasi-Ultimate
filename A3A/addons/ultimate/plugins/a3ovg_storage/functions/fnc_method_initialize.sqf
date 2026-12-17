#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3A_ultimate_a3ovg_storage_fnc_method_initialize

Description:
    Initialize campaign save storage backend.

Parameters:

Optional:

Example:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    Creep'nCrunch / jwoodruff40
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(initialize);

call SUPER(initialize);

_self set["_namespace", localNamespace];

nil;
