#include "..\script_component.hpp"
/*
 * Handles a digest from someone who has us as a radio contact.
 * Replies with what we have that differs, and asks for what they have that we don't.
 *
 * Arguments:
 * 0: Sender <OBJECT>
 * 1: Digest <ARRAY of [id, signature]>
 *
 * Return Value:
 * None
 */

params [["_sender", objNull, [objNull]], ["_digest", [], [[]]]];

if (!alive player || {isNull _sender}) exitWith {};

private _theirs = createHashMapFromArray (_digest select { _x isEqualTypeParams ["", ""] });

private _entries = [];
private _want = [];

{
    private _signature = [_x] call FUNC(signature);
    private _theirSignature = _theirs getOrDefault [_x, ""];
    if (_theirSignature != _signature) then {
        _entries pushBack ([_x] call FUNC(entry));
        if (_theirSignature != "") then {
            // Both sides changed, both send everything and the merge sorts it out
            _want pushBack _x;
        };
    };
} forEach GVAR(store);

{
    if !(_x in GVAR(store)) then {
        _want pushBack _x;
    };
} forEach _theirs;

if (_entries isEqualTo [] && {_want isEqualTo []}) exitWith {};

[QGVAR(sync), [player, _entries, _want], _sender] call CBA_fnc_targetEvent;
