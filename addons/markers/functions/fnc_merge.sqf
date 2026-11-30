#include "..\script_component.hpp"
/*
 * Merges a remote marker entry into the store, per field.
 * A field is accepted if its version is higher, ties are broken by editor uid
 * so every machine ends up with the same result.
 *
 * Arguments:
 * 0: Marker id <STRING>
 * 1: Fields <ARRAY of [field, value, version, uid]>
 *
 * Return Value:
 * Accepted fields <ARRAY of [field, value, version, uid]>
 */

params ["_id", "_fields"];

private _state = GVAR(store) getOrDefaultCall [_id, { createHashMap }, true];
private _accepted = [];

{
    if !(_x isEqualTypeParams ["", nil, 0, ""]) then { continue };
    _x params ["_field", "_value", "_version", "_uid"];
    if !(_field in FIELDS_ALL) then { continue };

    (_state getOrDefault [_field, [nil, -1, ""]]) params ["", "_localVersion", "_localUid"];

    private _newer = _version > _localVersion || {
        _version == _localVersion && {_uid != _localUid} && {
            private _pair = [_uid, _localUid];
            _pair sort true;
            (_pair select 1) == _uid
        }
    };

    if (_newer) then {
        _state set [_field, [_value, _version, _uid]];
        _accepted pushBack _x;
    };
} forEach _fields;

if (_accepted isEqualTo []) then {
    if (count _state == 0) then {
        GVAR(store) deleteAt _id;
    };
} else {
    [_id] call FUNC(render);
};

_accepted
