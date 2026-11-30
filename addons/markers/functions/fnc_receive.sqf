#include "..\script_component.hpp"
/*
 * Handles marker data received over the radio.
 * Anything new is passed on to our own contacts (store and forward).
 *
 * Arguments:
 * 0: Sender <OBJECT>
 * 1: Entries <ARRAY of [id, fields]>
 *
 * Return Value:
 * None
 */

params [["_sender", objNull, [objNull]], ["_entries", [], [[]]]];

if (!alive player) exitWith {};

private _relay = [];
private _incomplete = [];

{
    if !(_x isEqualTypeParams ["", []]) then { continue };
    _x params ["_id", "_fields"];
    private _accepted = [_id, _fields] call FUNC(merge);
    if (_accepted isEqualTo []) then { continue };
    _relay pushBack [_id, _accepted];
    GVAR(received) set [_id, [dayTime, [name _sender, "Unknown"] select (isNull _sender)]];
    // Only ask when something changed, so two machines with the same partial marker don't ping pong
    if !([_id] call FUNC(isComplete)) then {
        _incomplete pushBack _id;
    };
} forEach _entries;

if (_relay isNotEqualTo []) then {
    [QGVAR(delta), [player, _relay], _sender] call FUNC(broadcast);
};

if (_incomplete isNotEqualTo [] && {!isNull _sender}) then {
    [QGVAR(sync), [player, [], _incomplete], _sender] call CBA_fnc_targetEvent;
};
