#include "..\script_component.hpp"
/*
 * Reads the synced properties of a map marker.
 *
 * Arguments:
 * 0: Map marker name <STRING>
 *
 * Return Value:
 * field -> value <HASHMAP>
 */

params ["_name"];

private _shape = markerShape _name;

private _snapshot = createHashMapFromArray [
    ["shape", _shape],
    ["type", markerType _name],
    ["brush", markerBrush _name],
    ["color", markerColor _name],
    ["size", markerSize _name],
    ["dir", markerDir _name],
    ["text", markerText _name],
    ["pos", (markerPos _name) select [0, 2]]
];

if (_shape == "POLYLINE") then {
    _snapshot set ["poly", markerPolyline _name];
};

_snapshot
