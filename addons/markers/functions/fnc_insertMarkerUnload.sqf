#include "..\script_component.hpp"

params ["_display", "_closeNum"];

systemChat format ["insertMarkerUnload called with closeNum: %1", _closeNum];

private _editingMarker = (ace_markers_editingMarker isNotEqualTo "");

if (_closeNum != 3) exitWith {
    if (_editingMarker) then {
        ace_markers_editingMarker setMarkerAlphaLocal 1;
    };
};

private _name = GETGVAR(currentMarkerConfigName,"");
private _text = missionNamespace getVariable [QGVAR(editing_text),""];
private _color = GETGVAR(currentMarkerColorConfigName,"");
private _position = GETGVAR(currentMarkerPosition,[]);
private _angle = GETGVAR(currentMarkerAngle,0);
private _scale = GETGVAR(currentMarkerScale,1);

systemChat format ["Marker: name=%1, color=%2, position=%3, angle=%4, scale=%5, text=%6", _name, _color, _position, _angle, _scale, _text];

