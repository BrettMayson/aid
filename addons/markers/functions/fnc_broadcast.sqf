#include "..\script_component.hpp"
/*
 * Sends an event to every current radio contact.
 *
 * Arguments:
 * 0: Event <STRING>
 * 1: Arguments <ANY>
 * 2: Unit to skip, usually who we got the data from <OBJECT> (default: objNull)
 *
 * Return Value:
 * None
 */

params ["_event", "_args", ["_exclude", objNull]];

if (!isMultiplayer || {!alive player}) exitWith {};

private _targets = [];
{
    {
        _targets pushBackUnique _x;
    } forEach ([_x] call FUNC(contactUnits));
} forEach (keys GVAR(contacts));

_targets = _targets - [_exclude];
if (_targets isEqualTo []) exitWith {};

if (aid_debug) then {
    systemChat format ["markers: %1 to %2 contacts", _event, count _targets];
};

[_event, _args, _targets] call CBA_fnc_targetEvent;
