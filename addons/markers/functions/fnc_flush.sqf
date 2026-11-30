#include "..\script_component.hpp"
/*
 * Shares changes made to our markers outside of the dialog (ACE alt + drag).
 *
 * Return Value:
 * None
 */

if (count GVAR(dirty) == 0) exitWith {};
// Wait for the drag to finish, don't send every position along the way
if (missionNamespace getVariable ["ace_markers_moving", false]) exitWith {};

private _dirty = keys GVAR(dirty);
GVAR(dirty) = createHashMap;

{
    private _id = GVAR(ids) get _x;
    if (isNil "_id") then { continue };
    private _seen = GVAR(seen) getOrDefault [_x, createHashMap];
    private _changes = createHashMap;
    {
        private _old = _seen get _x;
        if (isNil "_old" || {_old isNotEqualTo _y}) then {
            _changes set [_x, _y];
        };
    } forEach ([_x] call FUNC(snapshot));
    [_id, _changes] call FUNC(localChange);
} forEach _dirty;
