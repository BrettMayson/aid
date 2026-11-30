#include "..\script_component.hpp"
/*
 * Starts a resync with a radio contact.
 *
 * Flow:
 *   us   -> digest -> them  (onDigest)
 *   them -> sync   -> us    (onSync: what they have that differs, and what they want)
 *   us   -> delta  -> them  (receive: what they wanted)
 *
 * Arguments:
 * 0: Contact netId <STRING>
 *
 * Return Value:
 * None
 */

params ["_netId"];

if (!alive player) exitWith {};

GVAR(lastSync) set [_netId, CBA_missionTime];

private _units = [_netId] call FUNC(contactUnits);
if (_units isEqualTo []) exitWith {};

if (aid_debug) then {
    systemChat format ["markers: digest to %1", _units apply { name _x }];
};

[QGVAR(digest), [player, call FUNC(digest)], _units] call CBA_fnc_targetEvent;
