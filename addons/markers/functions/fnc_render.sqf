#include "..\script_component.hpp"
/*
 * Makes the local map marker match the stored state.
 * Creates it if needed, deletes it if the marker was deleted.
 *
 * Arguments:
 * 0: Marker id <STRING>
 *
 * Return Value:
 * None
 */

params ["_id"];

private _state = GVAR(store) get _id;
if (isNil "_state") exitWith {};

private _name = GVAR(names) getOrDefault [_id, ""];

if ([_id] call FUNC(isDeleted)) exitWith {
    if (_name == "") exitWith {};
    // Unmap before deleting so the MarkerDeleted handler ignores it
    GVAR(names) deleteAt _id;
    GVAR(ids) deleteAt _name;
    GVAR(seen) deleteAt _name;
    GVAR(dirty) deleteAt _name;
    GVAR(received) deleteAt _id;
    deleteMarkerLocal _name;
};

if !([_id] call FUNC(isComplete)) exitWith {};

if (_name == "") then {
    // clientOwner keeps names unique per machine, so global commands ACE or the engine
    // run on a marker name can never touch the copy someone else has
    _name = format ["%1%2|%3", LOCAL_PREFIX, clientOwner, _id];
    createMarkerLocal [_name, (_state get "pos") select 0];
    GVAR(names) set [_id, _name];
    GVAR(ids) set [_name, _id];
};

{
    private _entry = _state get _x;
    if (isNil "_entry") then { continue };
    private _value = _entry select 0;
    switch (_x) do {
        case "shape": { _name setMarkerShapeLocal _value; };
        case "type": { _name setMarkerTypeLocal _value; };
        case "brush": { _name setMarkerBrushLocal _value; };
        case "color": { _name setMarkerColorLocal _value; };
        case "size": { _name setMarkerSizeLocal _value; };
        case "dir": { _name setMarkerDirLocal _value; };
        case "text": { _name setMarkerTextLocal _value; };
        case "pos": { _name setMarkerPosLocal _value; };
        case "poly": {
            if (count _value >= 4) then {
                _name setMarkerPolylineLocal _value;
            };
        };
    };
} forEach FIELDS_MARKER;

// ACE hides a marker while it is being edited
_name setMarkerAlphaLocal 1;

// Read back what the engine actually has, so the flush only sees real user changes
GVAR(seen) set [_name, [_name] call FUNC(snapshot)];
