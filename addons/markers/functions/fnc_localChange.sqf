#include "..\script_component.hpp"
/*
 * Applies a change made by the local player and shares it over the radio.
 *
 * Arguments:
 * 0: Marker id <STRING>
 * 1: field -> value <HASHMAP>
 *
 * Return Value:
 * None
 */

params ["_id", "_changes"];

if (count _changes == 0) exitWith {};

private _state = GVAR(store) getOrDefaultCall [_id, { createHashMap }, true];
private _uid = getPlayerUID player;

// A delete isn't an edit, if an edit brings the marker back it should show who edited it
if !("deleted" in _changes) then {
    if !("author" in _state) then {
        _changes set ["author", name player];
        _changes set ["created", dayTime];
    };
    _changes set ["editor", name player];
    _changes set ["edited", dayTime];
};

private _fields = [];
{
    private _version = ((_state getOrDefault [_x, [0, 0, ""]]) select 1) + 1;
    private _entry = [_y, _version, _uid];
    _state set [_x, _entry];
    _fields pushBack ([_x] + _entry);
} forEach _changes;

[_id] call FUNC(render);

[QGVAR(delta), [player, [[_id, _fields]]]] call FUNC(broadcast);
