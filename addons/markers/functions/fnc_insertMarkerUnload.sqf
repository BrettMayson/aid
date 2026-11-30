#include "..\script_component.hpp"

params ["_display", "_closeNum"];

private _editing = GETGVAR(editingMarker,"");
AM(editingMarker) = "";

// 3 is our OK button, 1 is the engine OK (enter key, ACE quick numbering)
if !(_closeNum in [1, 3]) exitWith {
    if (_editing != "") then {
        _editing setMarkerAlphaLocal 1;
    };
};

private _text = if (_closeNum == 3) then {
    missionNamespace getVariable [QGVAR(editing_text), ""]
} else {
    // The engine will create its own marker as well, throw it away
    GVAR(swallowUntil) = diag_frameNo + 10;
    ctrlText (_display displayCtrl IDC_INSERT_MARKER)
};
GVAR(editing_text) = "";

private _type = GETGVAR(currentMarkerConfigName,"");
if (GETGVAR(numberNextMarker,false)) then {
    AM(numberNextMarker) = false;
    _type = QAM(textOnly);
};
private _scale = GETGVAR(currentMarkerScale,1);

private _changes = createHashMapFromArray [
    ["shape", "ICON"],
    ["type", _type],
    ["color", GETGVAR(currentMarkerColorConfigName,"")],
    ["dir", GETGVAR(currentMarkerAngle,0)],
    ["size", [_scale, _scale]],
    ["text", _text]
];

private _id = GVAR(ids) getOrDefault [_editing, ""];

if (_id == "") then {
    if (_editing != "") then {
        // Editing a marker we don't track (mission marker), leave it alone and place a new one
        _editing setMarkerAlphaLocal 1;
    };
    _changes set ["pos", (GETGVAR(currentMarkerPosition,[ARR_2(0,0)])) select [0, 2]];
    [call FUNC(newId), _changes] call FUNC(localChange);
} else {
    // Only bump what actually changed, so concurrent edits to other fields survive.
    // Compare to what the engine reports (ACE fills the dialog from it), not the stored
    // value, so normalisation (e.g. -90 vs 270 dir) isn't mistaken for an edit
    private _seen = GVAR(seen) getOrDefault [_editing, createHashMap];
    {
        private _old = _seen get _x;
        if (!isNil "_old" && {_old isEqualTo _y}) then {
            _changes deleteAt _x;
        };
    } forEach +_changes;
    if (count _changes == 0) then {
        [_id] call FUNC(render);
    } else {
        [_id, _changes] call FUNC(localChange);
    };
};
