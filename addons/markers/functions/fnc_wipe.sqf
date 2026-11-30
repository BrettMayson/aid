#include "..\script_component.hpp"
/*
 * Forgets every marker, used when the player dies.
 *
 * Return Value:
 * None
 */

private _names = keys GVAR(ids);

// Unmap first so the MarkerDeleted handler doesn't share the deletions
GVAR(store) = createHashMap;
GVAR(names) = createHashMap;
GVAR(ids) = createHashMap;
GVAR(seen) = createHashMap;
GVAR(dirty) = createHashMap;
GVAR(received) = createHashMap;
GVAR(hovered) = "";

{
    deleteMarkerLocal _x;
} forEach _names;

// Resync with everyone as soon as we are alive again
GVAR(lastSync) = createHashMap;
