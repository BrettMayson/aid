#include "..\script_component.hpp"
/*
 * Map Draw handler, shows info about the radio synced marker under the cursor.
 *
 * Arguments:
 * 0: Map control <CONTROL>
 *
 * Return Value:
 * None
 */

params ["_map"];

private _group = (ctrlParent _map) displayCtrl IDC_MARKER_HOVER;

(ctrlMapMouseOver _map) params [["_type", ""], ["_marker", ""]];
private _id = if (_type == "marker") then { GVAR(ids) getOrDefault [_marker, ""] } else { "" };

// Out of the way while placing, editing, or moving a marker
if (_id == "" || {!isNull findDisplay IDD_INSERT_MARKER} || {missionNamespace getVariable ["ace_markers_moving", false]}) exitWith {
    if (GVAR(hovered) != "") then {
        GVAR(hovered) = "";
        _group ctrlShow false;
    };
};

// Refresh the text when the marker changes, and periodically in case an update arrives
if (_id != GVAR(hovered) || {diag_tickTime > GVAR(hoverRefresh)}) then {
    GVAR(hovered) = _id;
    GVAR(hoverRefresh) = diag_tickTime + 1;
    ([_id] call FUNC(formatHover)) params ["_title", "_text"];
    (_group controlsGroupCtrl IDC_MARKER_HOVER_NAME) ctrlSetText _title;
    private _info = _group controlsGroupCtrl IDC_MARKER_HOVER_INFO;
    _info ctrlSetStructuredText parseText _text;
    private _height = ctrlTextHeight _info;
    _info ctrlSetPosition [0, 0.04, HOVER_WIDTH, _height];
    _info ctrlCommit 0;
    GVAR(hoverHeight) = _height + 0.04;
};

// Follow the cursor, but stay on screen
getMousePosition params ["_x", "_y"];
// Always set the full position, setting only x and y keeps the old committed size
private _h = GVAR(hoverHeight);
_group ctrlSetPosition [
    (_x + 0.02) min (safeZoneX + safeZoneW - HOVER_WIDTH),
    (_y + 0.02) min (safeZoneY + safeZoneH - _h),
    HOVER_WIDTH,
    _h
];
_group ctrlCommit 0;
_group ctrlShow true;
