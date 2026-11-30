#include "..\script_component.hpp"
/*
 * Checks if a marker is deleted. Edits win over deletes:
 * the "deleted" field holds the [field, version, uid] of every marker field the
 * deleter had, if any field has changed since (an edit the deleter never saw),
 * the marker is alive again. Deleting it again covers the edit.
 *
 * Arguments:
 * 0: Marker id <STRING>
 *
 * Return Value:
 * Deleted <BOOL>
 */

params ["_id"];

private _state = GVAR(store) getOrDefault [_id, createHashMap];
private _deleted = _state get "deleted";
if (isNil "_deleted") exitWith { false };

private _covered = _deleted select 0;
if !(_covered isEqualType []) exitWith { false };

private _coveredHash = createHashMapFromArray (_covered select { _x isEqualTypeParams ["", 0, ""] } apply { [_x select 0, _x select [1, 2]] });

(FIELDS_MARKER findIf {
    private _entry = _state get _x;
    !isNil "_entry" && {(_entry select [1, 2]) isNotEqualTo (_coveredHash getOrDefault [_x, []])}
}) == -1
