#include "..\script_component.hpp"

_this call ace_markers_fnc_initInsertMarker;

[{
    disableSerialization;
    params ["_display"];

    // Markers are shared over the radio, not chat channels
    (_display displayCtrl IDC_INSERT_MARKER_CHANNELS) ctrlShow false;
    (_display displayCtrl 1101) ctrlShow false;

    private _buttonOK = _display displayCtrl IDC_OK;
    _buttonOK ctrlRemoveAllEventHandlers "ButtonClick"; // good enough right now (right now means until the end of time)
    _buttonOK ctrlAddEventHandler ["ButtonClick", {
        params ["_ctrl"];
        private _display = ctrlParent _ctrl;
        private _text = _display displayCtrl IDC_INSERT_MARKER;
        GVAR(editing_text) = ctrlText _text;
        // Not 1 (OK), so the engine doesn't create a global marker
        _display closeDisplay 3;
    }];
}, _this] call CBA_fnc_execNextFrame;
