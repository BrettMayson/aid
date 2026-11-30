#include "..\script_component.hpp"
/*
 * MarkerCreated handler. Markers the engine creates for players are global,
 * the creator converts them to a radio synced marker and deletes the original,
 * everyone else hides it straight away.
 *
 * Arguments:
 * 0: Marker <STRING>
 * 1: Channel <NUMBER>
 * 2: Owner <OBJECT>
 * 3: Local <BOOL>
 *
 * Return Value:
 * None
 */

params ["_marker", "", ["_owner", objNull]];

if (_marker find ENGINE_PREFIX != 0) exitWith {};

private _creator = ((_marker select [count ENGINE_PREFIX]) splitString "/") param [0, ""];
private _mine = !isMultiplayer || {_owner isEqualTo player} || {_creator == getPlayerID player};

if (!_mine) exitWith {
    deleteMarkerLocal _marker;
};

// Polyline points might not be set yet in this frame
[{
    params ["_marker"];
    if !(_marker in allMapMarkers) exitWith {};

    // Dialog closed with OK, the dialog handler already took care of it
    if (diag_frameNo <= GVAR(swallowUntil)) exitWith {
        GVAR(swallowUntil) = -1;
        deleteMarker _marker;
    };

    private _snapshot = [_marker] call FUNC(snapshot);
    deleteMarker _marker;

    [call FUNC(newId), _snapshot] call FUNC(localChange);
}, [_marker]] call CBA_fnc_execNextFrame;
