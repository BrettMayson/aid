#include "..\script_component.hpp"
/*
 * Gets the players behind a radio contact.
 * A contact is the object holding the radio, a unit, or a vehicle for racks.
 *
 * Arguments:
 * 0: Contact netId <STRING>
 *
 * Return Value:
 * Players <ARRAY of OBJECT>
 */

params ["_netId"];

private _object = objectFromNetId _netId;
if (isNull _object) exitWith { [] };

private _units = if (_object isKindOf "CAManBase") then { [_object] } else { crew _object };

_units select { alive _x && {isPlayer _x} && {_x isNotEqualTo player} }
