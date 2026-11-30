#include "..\script_component.hpp"
/*
 * Builds the hover info for a marker.
 *
 * Arguments:
 * 0: Marker id <STRING>
 *
 * Return Value:
 * [title <STRING>, structured text <STRING>] <ARRAY>
 */

params ["_id"];

private _state = GVAR(store) getOrDefault [_id, createHashMap];
private _value = {
    params ["_field", "_default"];
    (_state getOrDefault [_field, [_default]]) select 0
};
private _time = {
    if (_this < 0) exitWith { "??:??" };
    [_this, "HH:MM"] call BIS_fnc_timeToString
};
// Label on the left, time on the right, on one line
private _line = {
    params ["_label", "_time", ["_color", "#FFFFFF"]];
    format ["<t color='%1'><t align='left'>%2</t><t align='right'>%3</t></t>", _color, _label, _time]
};
private _escape = {
    (_this regexReplace ["&", "&amp;"]) regexReplace ["<", "&lt;"]
};

private _title = ["text", ""] call _value;
if (_title == "") then {
    _title = getText (configFile >> "CfgMarkers" >> (["type", ""] call _value) >> "name");
};
if (_title == "") then {
    _title = "Marker";
};

private _author = ["author", "Unknown"] call _value;
private _created = ["created", -1] call _value;
private _editor = ["editor", ""] call _value;
private _edited = ["edited", -1] call _value;

private _lines = [
    [format ["Placed by %1", _author call _escape], _created call _time] call _line
];

if (_editor != "" && {_edited != _created || {_editor != _author}}) then {
    _lines pushBack ([format ["Edited by %1", _editor call _escape], _edited call _time, "#FFD700"] call _line);
};

private _received = GVAR(received) get _id;
if (!isNil "_received") then {
    _received params ["_at", "_from"];
    _lines pushBack ([format ["Received via %1", _from call _escape], _at call _time, "#90EE90"] call _line);
};

if (aid_debug) then {
    _lines pushBack format ["<t size='0.8'>%1</t>", _id call _escape];
};

[_title, _lines joinString "<br/>"]
