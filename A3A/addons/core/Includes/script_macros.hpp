#ifndef A3A_SCRIPT_MACROS_HPP
#define A3A_SCRIPT_MACROS_HPP
#include "\x\cba\addons\main\script_macros_common.hpp"
#include "script_macros_defines.hpp"
#include "cba_events.hpp"

// Define CfgPatches class name for, well, patches.
#define PATCHNAME(x) TRIPLES(PREFIX,COMPONENT,x)

#ifndef FUNCTION_NAME_INSERT
    // CBA uses "fnc", we use "fn" to look for function source files ...
    #define FUNCTION_NAME_INSERT fn
#endif // FUNCTION_NAME_INSERT

#define SET_PUBLIC_VAR(var,value) \
    var = value; \
    publicVariable QUOTE(var); \

/* -------------------------------------------
Sub-component support

    If SUBCOMPONENT is defined in "script_component.hpp", adjust various macros
    to account for the subcomponent structure.

    Subcomponents live inside a component folder, e.g.
        addons\<component>\<subcomponent>\
    but otherwise replicate main component structure.

    Still, file locator macros (e.g. PATHTOF) will need to be adjusted for the
    additional folder layer.

Author:
    UnseenKill/gor3Splatter
------------------------------------------- */
#ifndef SUBCOMPONENT
    #define COMPONENT_PATH_FRAGMENT COMPONENT
    #define COMPONENT_PATH_FRAGMENT_F COMPONENT_F
#else // SUBCOMPONENT
    #ifndef SUBCOMPONENT_PATH_BASE
        #define COMPONENT_PATH_FRAGMENT COMPONENT\SUBCOMPONENT
        #define COMPONENT_PATH_FRAGMENT_F COMPONENT_F\SUBCOMPONENT
    #else
        #define COMPONENT_PATH_FRAGMENT COMPONENT\SUBCOMPONENT_PATH_BASE\SUBCOMPONENT
        #define COMPONENT_PATH_FRAGMENT_F COMPONENT_F\SUBCOMPONENT_PATH_BASE\SUBCOMPONENT
    #endif // SUBCOMPONENT_PATH_BASE

    #undef COMPILE_FILE
    #define COMPILE_FILE(var1) COMPILE_FILE_SYS(PREFIX,COMPONENT_PATH_FRAGMENT_F,var1)

    #undef COMPILE_FILE_CFG
    #define COMPILE_FILE_CFG(var1) COMPILE_FILE_CFG_SYS(PREFIX,COMPONENT_PATH_FRAGMENT_F,var1)

    #undef COMPILE_SCRIPT
    #define COMPILE_SCRIPT(var1) compileScript ['PATHTO_SYS(PREFIX,COMPONENT_PATH_FRAGMENT_F,var1)']

    #undef FUNC
    #define FUNC(var1) TRIPLES(SUBADDON,fnc,var1)

    #undef GVAR
    #define GVAR(var1) DOUBLES(SUBADDON,var1)

    #undef LOG_SYS_FORMAT
    #define LOG_SYS_FORMAT(LEVEL,MESSAGE) format ['[%1] (%2) %3: %4', toUpper 'PREFIX', 'SUBADDON', LEVEL, MESSAGE]

    #undef PATHTOF
    #define PATHTOF(var1) PATHTOF_SYS(PREFIX,COMPONENT_PATH_FRAGMENT,var1)

    #ifndef QSUBADDON
        #define QSUBADDON QUOTE(SUBADDON)
    #endif // QSUBADDON

    // Localization strings macros
    #undef CSTRING
    #define CSTRING(var1) QUOTE(TRIPLES($STR,SUBADDON,var1))
    #undef LSTRING
    #define LSTRING(var1) QUOTE(TRIPLES(STR,SUBADDON,var1))
    #undef LLSTRING
    #define LLSTRING(var1) (localize LSTRING(var1))
#endif // SUBCOMPONENT

// Access to functions of subcomponents
#define ESFUNC(component1,subcomponent1,func1) TRIPLES(PREFIX,DOUBLES(component1,subcomponent1),DOUBLES(fnc,func1))
#define QESFUNC(component1,subcomponent1,func1) QUOTE(ESFUNC(component1,subcomponent1,func1))

// Functions _usually_ live within this directory of their addon.
// It's guarded with an `#ifndef` to allow overriding the default directory.
#ifndef PATHTO_FNC_DIRECTORY
    #define PATHTO_FNC_DIRECTORY functions
#endif // PATHTO_FNC_DIRECTORY

// Additional headers given to functions in `CfgFunctions.hpp`
#define PATHTO_FNC_HEADERS \
    CFGFUNCTION_HEADER; \
    RECOMPILE

// Glue function base directory and actual function path fragment
#ifndef PATHTO_FNC_DIRECTORY_PATH
    #define PATHTO_FNC_DIRECTORY_PATH(fragment) PATHTO_FNC_DIRECTORY\fragment
#endif // PATHTO_FNC_DIRECTORY_PATH

// CBA's native `PATHTO_FNC` macro, but it expects functions to live in their
// own subdirectory (defaults to `PATHTO_FNC_DIRECTORY` - "functions").
#undef PATHTO_FNC
#define PATHTO_FNC(func) class func { \
    file = QUOTE(PATHTO_SYS(PREFIX,COMPONENT_PATH_FRAGMENT_F,PATHTO_FNC_DIRECTORY_PATH(DOUBLES(FUNCTION_NAME_INSERT,func)))); \
    PATHTO_FNC_HEADERS; \
}

// No #undef here, as SPATHTO_FNC is new. Adapt to folder layouts where
// functions live in categorized subfolders.
#define SPATHTO_FNC(folder,func) class func { \
    file = QUOTE(PATHTO_SYS(PREFIX,COMPONENT_PATH_FRAGMENT_F,PATHTO_FNC_DIRECTORY_PATH(folder\DOUBLES(FUNCTION_NAME_INSERT,func)))); \
    PATHTO_FNC_HEADERS; \
}

// SPATHTO_FNC_PHASE is similar to SPATHTO_FNC but allows specifying a phase
// for the function. (postInit, preInit, etc.)
#define SPATHTO_FNC_PHASE(folder,func,phase) class func { \
    phase = 1; \
    file = QUOTE(PATHTO_SYS(PREFIX,COMPONENT_PATH_FRAGMENT_F,PATHTO_FNC_DIRECTORY_PATH(folder\DOUBLES(FUNCTION_NAME_INSERT,func)))); \
    PATHTO_FNC_HEADERS; \
}

// Function definition macros with compile cache support.
// Need to be overwritten from CBA because of our different function source file
// naming convention (CBA functions\fnc_foo.sqf vs our functions\fn_foo.sqf). 
#undef PREP
#undef PREPMAIN
#ifdef DISABLE_COMPILE_CACHE
    #define LINKFUNC(var1) { call FUNC(var1) }
    #define LINKFUNCMAIN(var1) { call FUNCMAIN(var1) }
    #define PREP(var1) FUNC(var1) = compile preprocessFileLineNumbers 'PATHTO_SYS(PREFIX,COMPONENT_PATH_FRAGMENT_F,PATHTO_FNC_DIRECTORY_PATH(DOUBLES(FUNCTION_NAME_INSERT,var1)))'
    #define PREPMAIN(var1) FUNCMAIN(var1) = compile preprocessFileLineNumbers 'PATHTO_SYS(PREFIX,COMPONENT_PATH_FRAGMENT_F,PATHTO_FNC_DIRECTORY_PATH(DOUBLES(FUNCTION_NAME_INSERT,var1)))'
#else
    #define LINKFUNC(var1) FUNC(var1)
    #define LINKFUNCMAIN(var1) FUNCMAIN(var1)
    #define PREP(var1) ['PATHTO_SYS(PREFIX,COMPONENT_PATH_FRAGMENT_F,PATHTO_FNC_DIRECTORY_PATH(DOUBLES(FUNCTION_NAME_INSERT,var1)))', 'FUNC(var1)'] call SLX_XEH_COMPILE_NEW
    #define PREPMAIN(var1) ['PATHTO_SYS(PREFIX,COMPONENT_PATH_FRAGMENT_F,PATHTO_FNC_DIRECTORY_PATH(DOUBLES(FUNCTION_NAME_INSERT,var1)))', 'FUNCMAIN(var1)'] call SLX_XEH_COMPILE_NEW
#endif

// Quote prefix
#ifndef QPREFIX
    #define QPREFIX QUOTE(PREFIX)
#endif // QPREFIX

// Quote quote
#ifndef QQUOTE
    #define QQUOTE(var1) QUOTE(QUOTE(var1))
#endif // QQUOTE

// VARDEF used everywhere is CBA's RETDEF.
#ifdef VARDEF
#undef VARDEF
#endif
#define VARDEF(a,b) RETDEF(a,b)

// More or less alias macros for PATHTOF, but used everywhere in Antistasi to
// especially locate UI resources etc. Keep it as an alias to avoid changing
// hundreds of files.
#define PATHTOFOLDER(var1) PATHTOF_SYS(PREFIX,COMPONENT,var1)
#define QPATHTOFOLDER(var1) QUOTE(PATHTOFOLDER(var1))

#define EPATHTOFOLDER(var1,var2) PATHTOF_SYS(PREFIX,var1,var2)
#define QEPATHTOFOLDER(var1,var2) QUOTE(EPATHTOFOLDER(var1,var2))

// Should akshually be called QEPATHTOFOLDER ...
// Keep the typo as an alias so ~1000 files don't show up in PR
#define EQPATHTOFOLDER(var1,var2) QEPATHTOFOLDER(var1,var2)

/* -------------------------------------------
Macro: SNOOZE
    A "sleep" command that isn't arbitrarily either 0.1 or 0.2 seconds,
    but a consistent value to maybe be used across the codebase. Will
    roughly equate to "one frame".

Parameters:
    None

Example:
    (begin example)
        waitUntil { SNOOZE(); someCondition };
    (end)

Author:
    UnseenKill/gor3Splatter
------------------------------------------- */
#define SNOOZE() sleep 0.001

/* -------------------------------------------
Macro: XOR
    Evaluates to true if exactly one of both values is true

Parameters:
    VAR1 - the first variable to evaluate
    VAR2 - the second variable to evaluate

Example:
    (begin example)
        // return "true" if exactly one of a and b is true
        XOR(a, b);
    (end)

Author:
    Bohemia Interactive (https://community.bistudio.com/wiki/Operators)
------------------------------------------- */
#define XOR(VAR1,VAR2) (((VAR1) || (VAR2)) && !((VAR1) && (VAR2)))

/* -------------------------------------------
Macro: MARKER_EXISTS
    Evaluates to true if the given marker exists.

Parameters:
    VAR1 - the name of the marker to check for existence

Example:
    (begin example)
        // return "true" if the marker "airport_2" exists
        MARKER_EXISTS("airport_2");
    (end)

Author:
    UnseenKill/gor3Splatter
------------------------------------------- */
#define MARKER_EXISTS(VAR1) (((VAR1) isEqualType "") && { (VAR1) in allMapMarkers })
#endif
