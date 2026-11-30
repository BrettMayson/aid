#include "..\script_component.hpp"
/*
 * Checks if we know enough about a marker to draw it (or that it is deleted).
 * Relayed deltas can arrive for markers we have never seen, those are kept
 * until a full copy arrives.
 *
 * Arguments:
 * 0: Marker id <STRING>
 *
 * Return Value:
 * Complete <BOOL>
 */

params ["_id"];

private _state = GVAR(store) getOrDefault [_id, createHashMap];

if ([_id] call FUNC(isDeleted)) exitWith { true };
if !("pos" in _state) exitWith { false };

if (((_state getOrDefault ["shape", ["ICON"]]) select 0) == "POLYLINE") then {
    "poly" in _state
} else {
    "type" in _state
}
