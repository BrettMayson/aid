#include "..\script_component.hpp"
/*
 * Gets everything known about a marker, in the format used on the network.
 *
 * Arguments:
 * 0: Marker id <STRING>
 *
 * Return Value:
 * [id, [[field, value, version, uid], ...]] <ARRAY>
 */

params ["_id"];

private _fields = [];
{
    _fields pushBack ([_x] + _y);
} forEach (GVAR(store) getOrDefault [_id, createHashMap]);

[_id, _fields]
