// --------- Garage events -----------------------------------------------------
#define A3OVG_PREFIX_CONST A3OVG

// All clients event; when something was added/removed/changed in the garage; params: None
#define A3OVG_EVENT_GARAGE_CHANGED_AFTER QUOTE(TRIPLES(A3OVG_PREFIX_CONST,event,garageChangedAfter))
// Client-to-server event; when client wants to commit changes to the garage; params: None
#define A3OVG_EVENT_GARAGE_COMMIT_CHANGES QUOTE(TRIPLES(A3OVG_PREFIX_CONST,event,garageCommitChanges))
// Server local event; during garage singleton initialization; params: None
#define A3OVG_EVENT_GARAGE_INIT_BEFORE QUOTE(TRIPLES(A3OVG_PREFIX_CONST,event,garageInitBefore))
// Server local event; during garage singleton initialization; params: [Garage _garageSingleton]
#define A3OVG_EVENT_GARAGE_INIT_AFTER QUOTE(TRIPLES(A3OVG_PREFIX_CONST,event,garageInitAfter))
// Client event; triggered on client machine after garage UI is opened; params: None
#define A3OVG_EVENT_GARAGE_OPEN_AFTER QUOTE(TRIPLES(A3OVG_PREFIX_CONST,event,garageOpenAfter))
// Client event; triggered on client machine before garage UI is opened; params: None
#define A3OVG_EVENT_GARAGE_OPEN_BEFORE QUOTE(TRIPLES(A3OVG_PREFIX_CONST,event,garageOpenBefore))
// Server local event; after garage data, TOC loaded, API ONLY; params: None
#define A3OVG_EVENT_GARAGE_LOADED_AFTER QUOTE(TRIPLES(A3OVG_PREFIX_CONST,event,garageDataLoaded))

// Server broadcast event; when vehicle data is changed; params: [Vehicle _vehicle]
#define A3OVG_EVENT_VEHICLE_DATA_CHANGED QUOTE(TRIPLES(A3OVG_PREFIX_CONST,event,vehicleDataChanged))
// Server local event; after deleted from storage; params: [String _vehicleUUID]
#define A3OVG_EVENT_VEHICLE_DELETE_AFTER QUOTE(TRIPLES(A3OVG_PREFIX_CONST,event,vehicleDeleteAfter))
// Server local event; after storing into storage, before object deletion; params: [Vehicle _vehicle, Object _player, Object _vehicleObject]
#define A3OVG_EVENT_VEHICLE_GARAGE_AFTER QUOTE(TRIPLES(A3OVG_PREFIX_CONST,event,vehicleGarageAfter))
// Server local event; before putting into storage; params: [Vehicle _vehicle, Object _player]
#define A3OVG_EVENT_VEHICLE_GARAGE_BEFORE QUOTE(TRIPLES(A3OVG_PREFIX_CONST,event,vehicleGarageBefore))
// Server local event; not put into storage; params: [Vehicle _vehicle, Object _player, Object _vehicleObject]
#define A3OVG_EVENT_VEHICLE_GARAGE_FAILED QUOTE(TRIPLES(A3OVG_PREFIX_CONST,event,vehicleGarageFailed))
// Client event; after placement of vehicle aborted; params: [Hashmap _request, String _uuid, Object _player]
#define A3OVG_EVENT_VEHICLE_PLACEMENT_ABORT QUOTE(TRIPLES(A3OVG_PREFIX_CONST,event,vehiclePlacedAbort))
// Client event; after placement of vehicle started; params: [Hashmap _request, Object _object, Object _player]
#define A3OVG_EVENT_VEHICLE_PLACEMENT_START QUOTE(TRIPLES(A3OVG_PREFIX_CONST,event,vehiclePlacementStart))
// Global event; after placing vehicle down; params: [Hashmap _request, Object _object, Object _player]
#define A3OVG_EVENT_VEHICLE_PLACED_AFTER QUOTE(TRIPLES(A3OVG_PREFIX_CONST,event,vehiclePlacedAfter))
// Global event; after creation, before placing vehicle down; params: [Vehicle _vehicle, Hashmap _request, Object _object, Object _player]
#define A3OVG_EVENT_VEHICLE_PLACED_BEFORE QUOTE(TRIPLES(A3OVG_PREFIX_CONST,event,vehiclePlacedBefore))
