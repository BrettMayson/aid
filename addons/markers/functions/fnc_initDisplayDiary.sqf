#include "..\script_component.hpp"
/*
 * Sets up a map display for radio synced markers:
 * - delete key, the engine only deletes its own user markers, so this handles ours
 * - hover info
 *
 * Arguments:
 * 0: Map display <DISPLAY>
 *
 * Return Value:
 * None
 */

#include "\a3\ui_f\hpp\defineDIKCodes.inc"

params ["_display"];

_display displayAddEventHandler ["KeyDown", {
    params ["_display", "_key", "_shift", "_ctrl", "_alt"];
    if (_key != DIK_DELETE || {_shift || _ctrl || _alt}) exitWith { false };
    private _map = _display displayCtrl ID_DIARY_MAP;
    if (isNull _map) exitWith { false };
    (ctrlMapMouseOver _map) params [["_type", ""], ["_marker", ""]];
    if (_type == "marker" && {_marker in GVAR(ids)}) then {
        // The MarkerDeleted handler shares the deletion
        deleteMarkerLocal _marker;
    };
    false
}];

private _map = _display displayCtrl ID_DIARY_MAP;
if (isNull _map || {isNull (_display displayCtrl IDC_MARKER_HOVER)}) exitWith {};

_map ctrlAddEventHandler ["Draw", {
    call FUNC(hover);
}];
