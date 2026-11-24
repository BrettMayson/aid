#include "..\script_component.hpp"

_this call ace_markers_fnc_initInsertMarker;

[{
    disableSerialization;
    params ["_display"];

    private _buttonOK = _display displayCtrl 1;
    _buttonOK ctrlRemoveAllEventHandlers "ButtonClick"; // good enough right now (right now means until the end of time)
    _buttonOK ctrlAddEventHandler ["ButtonClick", {
        params ["_ctrl"];
        private _display = ctrlParent _ctrl;
        private _text = _display displayCtrl IDC_INSERT_MARKER;
        GVAR(editing_text) = ctrlText _text;
        _display closeDisplay 3;
    }];
}, _this] call CBA_fnc_execNextFrame;
