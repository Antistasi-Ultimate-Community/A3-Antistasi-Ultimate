#ifndef __HAVE_CBA_EVENTS_HPP__
#define __HAVE_CBA_EVENTS_HPP__

/**
 * CBA event name macros defined here
 *
 * Note the locality of events and their targets. Non-broadcast events sent by
 * a client to a client are usually limited to a player's machine whereas
 * broadcast events reach multiple machines. While server-to-client events might
 * always be regarded as broadcast events, in specific cases (e.g.
 * `CBA_EVENT_CLIENT_PLAYER_LOAD` or `CBA_EVENT_CLIENT_PLAYER_SAVE`), they are
 * targeted events from the server to a specific client.
 *
 * Relevant methods
 *   - A3A_fnc_addEventHandler - Subscribe to an event.
 *   - A3A_fnc_removeEventHandler - Unsubscribe from an event.
 *   - A3A_fnc_triggerGlobalEvent - Raises event on all machines including the
 *      local one.
 *   - A3A_fnc_triggerLocalEvent - Raises event on the local machine only.
 *   - A3A_fnc_triggerOwnerEvent - Raises a CBA event on the target client ID’s
 *      machine.
 *   - A3A_fnc_triggerRemoteEvent - Raises a CBA event on all machines, except
 *      the local one.
 *   - A3A_fnc_triggerResultEvent - Raises a local CBA event until the first
 *      subscriber function returns a non-nil value.
 *   - A3A_fnc_triggerServerEvent - Raises a CBA event on the server machine.
 *   - A3A_fnc_triggerTargetEvent - Raises a CBA event on all machines where an
 *      object is local.
 */

////////////////////////////////////////////////////////////////////////////////
///  CLIENT CBA EVENTS /////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////

/* -------------------------------------------
    Event: CBA_EVENT_CLIENT_BUILDER_ABORT
        Triggered when player aborts builder mode.

    Parameters:

    Broadcast:
        No

    Sent by:
        Client
    
    Recipients:
        Client
------------------------------------------- */
#define CBA_EVENT_CLIENT_BUILDER_ABORT QUOTE(TRIPLES(PREFIX_CONST,event,clientBuilderAbort))

/* -------------------------------------------
    Event: CBA_EVENT_CLIENT_BUILDER_START
        Triggered when player starts builder mode.

    Parameters:
        0: builderPos - Center position (ATL) of builder sphere <ARRAY>
        1: builderRadius - Radius of builder sphere <NUMBER>

    Broadcast:
        No

    Sent by:
        Client
    
    Recipients:
        Client
------------------------------------------- */
#define CBA_EVENT_CLIENT_BUILDER_START QUOTE(TRIPLES(PREFIX_CONST,event,clientBuilderStart))

/* -------------------------------------------
    Event: CBA_EVENT_CLIENT_HQ_PLACED
        Triggered when moving HQ is complete.

    Parameters:
        0: position - the new HQ position <ARRAY>
        1: player - the player who placed the HQ <OBJECT>

    Broadcast:
        No

    Sent by:
        Client
    
    Recipients:
        All machines including sender
    
    Replaces:
        "HQPlaced" event
------------------------------------------- */
#define CBA_EVENT_CLIENT_HQ_PLACED QUOTE(TRIPLES(PREFIX_CONST,event,clientHqPlaced))

/* -------------------------------------------
    Event: CBA_EVENT_CLIENT_IMPORTEXPORT_DIALOG_LOADED
        Triggered when import / export dialog is loaded, in case extenders want to ...extend... the functionality of the dialog.

    Parameters:
        None

    Broadcast:
        No

    Sent by:
        Client (setup player)
    
    Recipients:
        Client (setup player)
------------------------------------------- */
#define CBA_EVENT_CLIENT_IMPORTEXPORT_DIALOG_LOADED QUOTE(TRIPLES(PREFIX_CONST,event,clientImportExportDialogLoaded))

/* -------------------------------------------
    Event: CBA_EVENT_CLIENT_IMPORTEXPORT_HASHMAPTOJSON
        Triggered after save data is converted into a json-serializable format, but before it is actually serialized to JSON.
        Extenders needing to modify their data stored in the A3A_saveData_<UUID> hashmap to a json-serializable format should do so here.

    Parameters:
        0: saveDataHM - the hashmap containing the save data <HASHMAP>

    Broadcast:
        No

    Sent by:
        Client (setup player)
    
    Recipients:
        Client (setup player)
------------------------------------------- */
#define CBA_EVENT_CLIENT_IMPORTEXPORT_HASHMAPTOJSON QUOTE(TRIPLES(PREFIX_CONST,event,clientImportExportHashmapToJson))

/* -------------------------------------------
    Event: CBA_EVENT_CLIENT_INIT_DONE
        Triggered after `A3A_fnc_clientInit` finished and client is fully set up.

    Parameters:
        None

    Broadcast:
        No

    Sent by:
        Client
    
    Recipients:
        Client
------------------------------------------- */
#define CBA_EVENT_CLIENT_INIT_DONE QUOTE(TRIPLES(PREFIX_CONST,event,clientInitDone))

/* -------------------------------------------
    Event: CBA_EVENT_CLIENT_IMPORTEXPORT_JSONTOHASHMAP
        Triggered after JSON-serialized save data is converted back to a hashmap, but before the local hashmap is passed to any further logic.
        Extenders needing to convert their json-compatible data back into its original Arma-native format (e.g. SIDE or OBJECT) should do so here.

    Parameters:
        0: saveDataHM - the hashmap containing the save data <HASHMAP>

    Broadcast:
        No

    Sent by:
        Client (setup player)
    
    Recipients:
        Client (setup player)
------------------------------------------- */
#define CBA_EVENT_CLIENT_IMPORTEXPORT_JSONTOHASHMAP QUOTE(TRIPLES(PREFIX_CONST,event,clientImportExportJsonToHashmap))

/* -------------------------------------------
    Event: CBA_EVENT_CLIENT_OBJECT_ACTION_ADDED
        Triggered after a scroll-menu action is added to an object.

        User actions are added by `A3A_fnc_flagAction`. This client-only event
        may be used to add additional actions to whatever object.

    Parameters:
        0: object - the object the action was added to <OBJECT>
        1: actionType - the type of action added <STRING>

    Broadcast:
        No

    Sent by:
        Client
    
    Recipients:
        Client
------------------------------------------- */
#define CBA_EVENT_CLIENT_OBJECT_ACTION_ADDED QUOTE(TRIPLES(PREFIX_CONST,event,clientObjectActionAdded))

/* -------------------------------------------
    Event: CBA_EVENT_CLIENT_PLAYER_LOAD
        Triggered when the server loads players' personal save data.

        Subscribers should hook into this event to extract previously saved
        custom save data (via `CBA_EVENT_CLIENT_PLAYER_SAVE`) onto the player
        object.

    Parameters:
        0: saveData - player's custom save data <HASHMAP>

    See:
        CBA_EVENT_CLIENT_PLAYER_SAVE

    Example:
        (begin example)
        [CBA_EVENT_CLIENT_PLAYER_LOAD, {
            if !assert(params[
                ["_saveData", nil, [createHashMap]]
            ]) exitWith {};

            player setVariable["MyCustomVar1", _saveData get "MyCustomVar1"];
            player setVariable["MyCustomVar2", _saveData get "MyCustomVar2"];
        }] call A3A_fnc_addEventHandler;
        (end example)

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Client
------------------------------------------- */
#define CBA_EVENT_CLIENT_PLAYER_LOAD QUOTE(TRIPLES(PREFIX_CONST,event,clientPlayerLoad))

/* -------------------------------------------
    Event: CBA_EVENT_CLIENT_PLAYER_RESPAWNED
        Triggered when the player respawns, after new unit is created and initialized.

    Parameters:
        0: newUnit - the newly spawned player unit <OBJECT>

    Example:
        (begin example)
        [CBA_EVENT_CLIENT_PLAYER_RESPAWNED, {
            if !assert(params[
                ["_newUnit", objNull, [objNull]]
            ]) exitWith {};

            _newUnit addAction ["some action", {}];
        }] call A3A_fnc_addEventHandler;
        (end example)

    Broadcast:
        No

    Sent by:
        Client
    
    Recipients:
        Client
------------------------------------------- */
#define CBA_EVENT_CLIENT_PLAYER_RESPAWNED QUOTE(TRIPLES(PREFIX_CONST,event,clientPlayerRespawned))

/* -------------------------------------------
    Event: CBA_EVENT_CLIENT_PLAYER_REVIVED
        Triggered when the player is revived.
        Note: If _medic isEqualTo _cured, we can surmise this was a self-revive / withstand - no need for a dedicated param for that

    Parameters:
        0: medic - the unit that performed the revive <OBJECT>
        1: cured - the revived player unit <OBJECT>

    Example:
        (begin example)
        [CBA_EVENT_CLIENT_PLAYER_REVIVED, {
            if !assert(params[
                ["_medic", objNull, [objNull]],
                ["_cured", objNull, [objNull]]
            ]) exitWith {};

            _cured setVariable ["some_variable", "some_value"];
        }] call A3A_fnc_addEventHandler;
        (end example)

    Broadcast:
        No

    Sent by:
        Client
    
    Recipients:
        Client
------------------------------------------- */
#define CBA_EVENT_CLIENT_PLAYER_REVIVED QUOTE(TRIPLES(PREFIX_CONST,event,clientPlayerRevived))

/* -------------------------------------------
    Event: CBA_EVENT_CLIENT_PLAYER_SAVE
        Triggered when the server saves players' personal save data.

        This event is broadcast to players when the server collects data to
        write into the save. Subscribers can augment the save data with their
        own custom data at that stage.

    Parameters:
        0: saveData - player's custom save data <HASHMAP>

    See:
        CBA_EVENT_CLIENT_PLAYER_LOAD
    
    Example:
        (begin example)
        [CBA_EVENT_CLIENT_PLAYER_SAVE, {
            if !assert(params[
                ["_saveData", nil, [createHashMap]]
            ]) exitWith {};

            _saveData set["MyCustomVar1", player getVariable "MyCustomVar1"];
            _saveData set["MyCustomVar2", player getVariable "MyCustomVar2"];
        }] call A3A_fnc_addEventHandler;
        (end example)

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Client
------------------------------------------- */
#define CBA_EVENT_CLIENT_PLAYER_SAVE QUOTE(TRIPLES(PREFIX_CONST,event,clientPlayerSave))

/* -------------------------------------------
    Event: CBA_EVENT_CLIENT_RESOURCE_CHANGE
        Triggered when player resources (money) are changed.

    Parameters:
        0: money - the amount of money the player gained or lost <SCALAR>

    Broadcast:
        No

    Sent by:
        Client
    
    Recipients:
        Client
------------------------------------------- */
#define CBA_EVENT_CLIENT_RESOURCE_CHANGE QUOTE(TRIPLES(PREFIX_CONST,event,clientResourceChange))

/* -------------------------------------------
    Event: CBA_EVENT_CLIENT_TEARDOWN_MODE_CHANGED
        Triggered when the client changes teardown mode.

    Parameters:
        0: player - the player object <OBJECT>
        1: isInTeardownMode - whether the player is in teardown mode <BOOL>

    Broadcast:
        No

    Sent by:
        Client
    
    Recipients:
        Client
------------------------------------------- */
#define CBA_EVENT_CLIENT_TEARDOWN_MODE_CHANGED QUOTE(TRIPLES(PREFIX_CONST,event,clientTeardownModeChanged))

/* -------------------------------------------
    Event: CBA_EVENT_CLIENT_TEARDOWN_OBJECT_DESTROYED
        Triggered before a base object is destroyed during teardown mode.

    Parameters:
        0: object - the object that was destroyed <OBJECT>

    Broadcast:
        No

    Sent by:
        Client
    
    Recipients:
        Client
------------------------------------------- */
#define CBA_EVENT_CLIENT_TEARDOWN_OBJECT_DESTROYED QUOTE(TRIPLES(PREFIX_CONST,event,clientTeardownObjectDestroyed))

/* -------------------------------------------
    Event: CBA_EVENT_CLIENT_UNDERCOVER_CHANGED
        Triggered when the player changes undercover status.

    Parameters:
        0: undercoverStatus - the player's undercover status <BOOL>
        1: undercoverBrokenReason - the reason why the player's undercover
            status was broken <STRING> (optional)

    Broadcast:
        No

    Sent by:
        Client
    
    Recipients:
        Client

    Replaces:
        "Undercover" event
------------------------------------------- */
#define CBA_EVENT_CLIENT_UNDERCOVER_CHANGED QUOTE(TRIPLES(PREFIX_CONST,event,clientUndercoverChanged))

/* -------------------------------------------
    Event: CBA_EVENT_CLIENT_VEHICLE_BOX_RESTORE
        Triggered when a client triggers "restore nearby vehicles" at the
        vehicle box.

    Parameters:
        0: position - the position of the vehicle box <ARRAY>

    Broadcast:
        No

    Sent by:
        Client
    
    Recipients:
        Client
    
    Replaces:
        "vehicleBoxRestore" event
------------------------------------------- */
#define CBA_EVENT_CLIENT_VEHICLE_BOX_RESTORE QUOTE(TRIPLES(PREFIX_CONST,event,clientVehicleBoxRestore))

////////////////////////////////////////////////////////////////////////////////
///  SERVER CBA EVENTS /////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_AGGROUPDATE_DONE
        Triggered after completion of the server aggression update loop (every 1min after server startup).

    Parameters:
        None

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
------------------------------------------- */
#define CBA_EVENT_SERVER_AGGROUPDATE_DONE QUOTE(TRIPLES(PREFIX_CONST,event,serverAggroupdateDone))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_BUILDER_OBJECT_BUILT
        Triggered after an object is built.

        After the "build" hold action/progress bar on a plank object is
        complete.

    Parameters:
        0: object - the object that was built <OBJECT>

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
------------------------------------------- */
#define CBA_EVENT_SERVER_BUILDER_OBJECT_BUILT QUOTE(TRIPLES(PREFIX_CONST,event,serverBuilderObjectBuilt))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_BUILDER_OBJECT_REPAIRED
        Triggered after an object (building) is repaired.

    Parameters:
        0: object - the object that was repaired <OBJECT>

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
------------------------------------------- */
#define CBA_EVENT_SERVER_BUILDER_OBJECT_REPAIRED QUOTE(TRIPLES(PREFIX_CONST,event,serverBuilderObjectRepaired))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_CREATE_REBEL_CONTROL
        Triggered when a rebel control (watchpost, emplacements, etc.) is
        established (i.e.: HC moved to task point and control is built).

    Parameters:
        0: marker - the marker of the rebel control <STRING>
        1: controlType - the type of control <STRING>

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
    
    Replaces:
        "RebelControlCreated" event
------------------------------------------- */
#define CBA_EVENT_SERVER_CREATE_REBEL_CONTROL QUOTE(TRIPLES(PREFIX_CONST,event,serverCreateRebelControl))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_ENTITY_POSTMORTEM
        Triggered when an entity dies.

    Parameters:
        0: entity - the entity that died <OBJECT>
    
    Optional:
        1: killer - the entity that killed the entity (if any) <OBJECT>

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
------------------------------------------- */
#define CBA_EVENT_SERVER_ENTITY_POSTMORTEM QUOTE(TRIPLES(PREFIX_CONST,event,serverEntityPostMortem))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_GAME_DELETED
        Triggered when a game is deleted on the server.

    Parameters:
        0: serverID - the ID of the server <STRING|BOOLEAN>
        1: campaignID - the ID of the campaign <STRING>
        2: mapName - the name of the map <STRING>

    Broadcast:
        Yes

    Sent by:
        Server
    
    Recipients:
        Server + Clients
------------------------------------------- */
#define CBA_EVENT_SERVER_GAME_DELETED QUOTE(TRIPLES(PREFIX,event,onGameDeleted))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_GAME_LOAD
        Triggered when the game is loaded on the server.

        Third-party plugins (i.e., extenders) should retrieve their previously
        stored save data from this event's hashmap parameter. Executed in
        scheduled environment.

    See:
        CBA_EVENT_SERVER_GAME_SAVE

    Parameters:
        0: saveData - save data for plugins <HASHMAP>

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
------------------------------------------- */
#define CBA_EVENT_SERVER_GAME_LOAD QUOTE(TRIPLES(PREFIX_CONST,event,serverGameLoad))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_GAME_NEW
        Triggered when a new game is created on the server after server init.

    Parameters:

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
------------------------------------------- */
#define CBA_EVENT_SERVER_GAME_NEW QUOTE(TRIPLES(PREFIX_CONST,event,serverGameNew))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_GAME_SAVE
        Triggered when the game is saved on the server.

        The hashmap parameter should be written to by any third-party plugins
        (read: extenders) that need to save their custom data. Refrain from
        using generic keys like "position" or "object" to avoid conflicts with
        other plugins, rather, used _tagged_ values.

    Parameters:
        0: saveData - save data for plugins <HASHMAP>

    See:
        CBA_EVENT_SERVER_GAME_LOAD

    Example:
        (begin example)
        [CBA_EVENT_SERVER_GAME_SAVE, {
            if !assert(params[
                ["_saveData", nil, [createHashMap]]
            ]) exitWith {};

            // _PLEEEASE_ don't use "MYTAG" either; think of something else
            // Also, try to write one payload of your save data in an
            // encapsulation object rather than individual values
            _saveData set["MYTAG_saveData", createHashMapFromArray[
                ["object", someObject],
                ["position", somePosition]
            ]];
        }] call A3A_fnc_addEventHandler;
        (end example)

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
------------------------------------------- */
#define CBA_EVENT_SERVER_GAME_SAVE QUOTE(TRIPLES(PREFIX_CONST,event,serverGameSave))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_GAME_SAVED
        Triggered when the game is saved on the server, after successfully saving to the appropriate namespace.

    Parameters:
        0: useMPNamespace - whether to use the missionProfileNamespace (as opposed to legacy profileNamespace) <BOOL>
        1: serverID - the server ID <STRING> (profileNamespace save) or false <BOOL> (missionProfileNamespace save)
        2: campaignID - the ID of the campaign that was active during the save <STRING> (UUID)
        3: worldName - the name of the world where the save occurred <STRING>
        
    Optional:
        4: oldCampaignID - the ID of the legacy campaign being migrated <STRING> (5-digit numeric ID)

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
------------------------------------------- */
#define CBA_EVENT_SERVER_GAME_SAVED QUOTE(TRIPLES(PREFIX_CONST,event,serverGameSaved))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_GARBAGECLEAN_DONE
        Triggered after completion of the server garbage clean.

    Parameters:
        None

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
------------------------------------------- */
#define CBA_EVENT_SERVER_GARBAGECLEAN_DONE QUOTE(TRIPLES(PREFIX_CONST,event,serverGarbagecleanDone))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_INIT_AI_UNIT
        Triggered when an AI unit is initialized on the server.

    Parameters:
        0: unit - the AI unit object <OBJECT>
        1: side - the side the unit belongs to <SIDE>
        2: marker - the marker associated with the AI unit <STRING>
        3: isSpawner - if the unit is a spawner <BOOL>

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
    
    Replaces:
        "AIInit" event
------------------------------------------- */
#define CBA_EVENT_SERVER_INIT_AI_UNIT QUOTE(TRIPLES(PREFIX_CONST,event,serverInitAiUnit))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_INIT_AI_VEHICLE
        Triggered when an AI vehicle is initialized on the server.

    Parameters:
        0: vehicle - the AI vehicle object <OBJECT>
        1: side - the side the vehicle belongs to <SIDE>

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
    
    Replaces:
        "AIVehInit" event
------------------------------------------- */
#define CBA_EVENT_SERVER_INIT_AI_VEHICLE QUOTE(TRIPLES(PREFIX_CONST,event,serverInitAiVehicle))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_INIT_CIVILIAN_UNIT
        Triggered when a civilian unit is initialized on the server.

    Parameters:
        0: unit - the civilian unit object <OBJECT>

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
    
    Replaces:
        "civInit" event
------------------------------------------- */
#define CBA_EVENT_SERVER_INIT_CIVILIAN_UNIT QUOTE(TRIPLES(PREFIX_CONST,event,serverInitCivilianUnit))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_INIT_CIVILIAN_VEHICLE
        Triggered when a civilian vehicle is initialized on the server.

    Parameters:
        0: vehicle - the civilian vehicle object <OBJECT>

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
    
    Replaces:
        "civVehInit" event
------------------------------------------- */
#define CBA_EVENT_SERVER_INIT_CIVILIAN_VEHICLE QUOTE(TRIPLES(PREFIX_CONST,event,serverInitCivilianVehicle))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_INIT_DONE
        Triggered early after server has completed its preliminary
        initialization.

        Subscribers are executed in _scheduled environment_ after
        `serverInitDone` is set to true and broadcast and the startup state is
        set to "completed", but before loops and compatibility stuff happens.

    Parameters:
        0: serverID - Antistasi server ID <STRING>
        1: campaignID - Antistasi campaign ID (save game ID) <STRING>
        2: worldName - map name <STRING>

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
------------------------------------------- */
#define CBA_EVENT_SERVER_INIT_DONE QUOTE(TRIPLES(PREFIX_CONST,event,serverInitDone))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_INIT_PETROS
        Triggered when Petros is initialized on the server.

    Parameters:
        0: unit - Petros unit reference <OBJECT>

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
------------------------------------------- */
#define CBA_EVENT_SERVER_INIT_PETROS QUOTE(TRIPLES(PREFIX_CONST,event,serverInitPetros))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_INIT_REBEL_UNIT
        Triggered when a Rebel unit is initialized on the server.

    Parameters:
        0: unit - the rebel unit object <OBJECT>
        1: preserveIdentity - if the unit's identity (name/face/voice) should be left alone instead of re-generated <BOOL>
        2: equipRebel - if the unit should be equipped with weapons and gear according to their unit type <BOOL>

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
------------------------------------------- */
#define CBA_EVENT_SERVER_INIT_REBEL_UNIT QUOTE(TRIPLES(PREFIX_CONST,event,serverInitRebelUnit))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_MARKER_CHANGE
        Triggered when marker ownership changes on the server.

    Parameters:
        0: marker - the marker that changed <STRING>
        1: winner - side of new owner <SIDE>
        2: loser - side of previous owner <SIDE>

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
    
    Replaces:
        "markerChange" event
------------------------------------------- */
#define CBA_EVENT_SERVER_MARKER_CHANGE QUOTE(TRIPLES(PREFIX_CONST,event,serverMarkerChange))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_PLAYER_SAVE
        Triggered when the server saves a player's data.

    Parameters:
        0: uuid - the unique identifier of the player <STRING>

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Client
------------------------------------------- */
#define CBA_EVENT_SERVER_PLAYER_SAVE QUOTE(TRIPLES(PREFIX_CONST,event,serverPlayerSave))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_RESOURCE_CHANGE
        Triggered when faction resources (HR, money) are changed.

    Parameters:
        0: hr - the amount of HR changed <SCALAR>
        1: money - the amount of money changed <SCALAR>

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
------------------------------------------- */
#define CBA_EVENT_SERVER_RESOURCE_CHANGE QUOTE(TRIPLES(PREFIX_CONST,event,serverResourceChange))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_RESOURCE_CHECK_DONE
        Triggered after completion of the server resource check loop (every 10min after server startup).

    Parameters:
        None

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
------------------------------------------- */
#define CBA_EVENT_SERVER_RESOURCE_CHECK_DONE QUOTE(TRIPLES(PREFIX_CONST,event,serverResourceCheckDone))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_SPAWN_LOCATION
        Triggered when a location is spawned on the server.

    Parameters:
        0: location - the spawn location marker <STRING>
        1: locationType - the type of location being spawned <STRING>
        2: isSpawning - whether the location is currently being spawned (true)
            or despawned (false) <BOOL>

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
    
    Replaces:
        "locationSpawned" event
------------------------------------------- */
#define CBA_EVENT_SERVER_SPAWN_LOCATION QUOTE(TRIPLES(PREFIX_CONST,event,serverSpawnLocation))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_STARTUP
        Triggered very early in `fn_initServer.sqf` when the server starts up.

    Parameters:
        None

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
------------------------------------------- */
#define CBA_EVENT_SERVER_STARTUP QUOTE(TRIPLES(PREFIX_CONST,event,serverStartup))

/* -------------------------------------------
    Event: CBA_EVENT_SERVER_TIERWAR_CHANGED
        Triggered after the war level changed.

    Parameters:
        0: newTier - the new war tier <NUMBER>
        1: oldTier - the previous war tier <NUMBER>

    Broadcast:
        No

    Sent by:
        Server
    
    Recipients:
        Server
------------------------------------------- */
#define CBA_EVENT_SERVER_TIERWAR_CHANGED QUOTE(TRIPLES(PREFIX_CONST,event,serverTierwarChanged))

#endif // __HAVE_CBA_EVENTS_HPP__
