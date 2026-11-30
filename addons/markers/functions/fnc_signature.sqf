#include "..\script_component.hpp"
/*
 * Hashes the versions of a marker's fields, two machines with the same
 * signature for a marker have the same state for it.
 *
 * Arguments:
 * 0: Marker id <STRING>
 *
 * Return Value:
 * Signature <STRING>
 */

params ["_id"];

private _versions = [];
{
    _versions pushBack [_x, _y select 1, _y select 2];
} forEach (GVAR(store) getOrDefault [_id, createHashMap]);
_versions sort true;

hashValue _versions
