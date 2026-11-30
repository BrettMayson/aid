#include "script_component.hpp"
ADDON = false;
#include "XEH_PREP.hpp"

// Marker knowledge of this machine
// id -> field -> [value, version, editor uid]
GVAR(store) = createHashMap;

// id <-> local map marker name
GVAR(names) = createHashMap;
GVAR(ids) = createHashMap;

// local map marker name -> snapshot of its properties after we last rendered / changed it
GVAR(seen) = createHashMap;
// local map marker names that may have been changed outside of our code (ACE alt + drag)
GVAR(dirty) = createHashMap;

// id -> [dayTime, sender name] of the last update received over the radio, not synced
GVAR(received) = createHashMap;

// Marker id under the cursor, and when its hover info is next refreshed
GVAR(hovered) = "";
GVAR(hoverRefresh) = 0;
GVAR(hoverHeight) = 0.14;

// netId -> true, radio contacts we currently have
GVAR(contacts) = createHashMap;
// netId -> CBA_missionTime of the last digest sent to them
GVAR(lastSync) = createHashMap;

// Used to generate unique marker ids
GVAR(counter) = 0;
GVAR(session) = (diag_tickTime * 1000) toFixed 0;

// Frame number until which an engine created marker is swallowed (dialog closed with OK)
GVAR(swallowUntil) = -1;

ADDON = true;
