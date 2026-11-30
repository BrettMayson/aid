#include "..\script_component.hpp"
/*
 * Handles the reply to our digest, or a request for markers.
 *
 * Arguments:
 * 0: Sender <OBJECT>
 * 1: Entries they have <ARRAY>
 * 2: Marker ids they want <ARRAY of STRING>
 *
 * Return Value:
 * None
 */

params [["_sender", objNull, [objNull]], ["_entries", [], [[]]], ["_want", [], [[]]]];

if (!alive player) exitWith {};

[_sender, _entries] call FUNC(receive);

if (isNull _sender || {_want isEqualTo []}) exitWith {};

private _reply = (_want select { _x in GVAR(store) }) apply { [_x] call FUNC(entry) };
if (_reply isEqualTo []) exitWith {};

[QGVAR(delta), [player, _reply], _sender] call CBA_fnc_targetEvent;
