#include "script_component.hpp"

ace_markers_timestampEnabled = false;

if (!hasInterface) exitWith {};

// Engine created user markers (vanilla dialog OK, polylines) are global, convert them to radio synced markers
addMissionEventHandler ["MarkerCreated", {
    call FUNC(engineMarkerCreated);
}];

// A marker we track was deleted (engine delete key, scripts)
addMissionEventHandler ["MarkerDeleted", {
    params ["_marker"];
    private _id = GVAR(ids) get _marker;
    if (isNil "_id") exitWith {};
    GVAR(ids) deleteAt _marker;
    GVAR(names) deleteAt _id;
    GVAR(seen) deleteAt _marker;
    GVAR(dirty) deleteAt _marker;
    // Record what the deletion covers, an edit made without seeing it will bring the marker back
    private _state = GVAR(store) getOrDefault [_id, createHashMap];
    private _covered = (FIELDS_MARKER select { _x in _state }) apply { [_x] + ((_state get _x) select [1, 2]) };
    [_id, createHashMapFromArray [["deleted", _covered]]] call FUNC(localChange);
}];

// A marker we track was changed, it is diffed in the flush
addMissionEventHandler ["MarkerUpdated", {
    params ["_marker"];
    if (_marker in GVAR(ids)) then {
        GVAR(dirty) set [_marker, true];
    };
}];

["ace_markers_markerMoveEnded", {
    params ["", "_marker"];
    if (_marker in GVAR(ids)) then {
        GVAR(dirty) set [_marker, true];
    };
    nil // anything else could overrule the move
}] call CBA_fnc_addEventHandler;

[FUNC(flush), FLUSH_INTERVAL] call CBA_fnc_addPerFrameHandler;

// Knowledge is lost on death, it has to be re-learned over the radio
addMissionEventHandler ["EntityKilled", {
    params ["_unit"];
    if (_unit isEqualTo player) then {
        call FUNC(wipe);
    };
}];

if (!isMultiplayer) exitWith {};

// Network
[QGVAR(delta), FUNC(receive)] call CBA_fnc_addEventHandler;
[QGVAR(digest), FUNC(onDigest)] call CBA_fnc_addEventHandler;
[QGVAR(sync), FUNC(onSync)] call CBA_fnc_addEventHandler;

// Radio contacts
[QEGVAR(contacts,added), {
    params ["_netId"];
    GVAR(contacts) set [_netId, true];
    if (CBA_missionTime - (GVAR(lastSync) getOrDefault [_netId, -1e9]) > SYNC_MIN_GAP) then {
        [_netId] call FUNC(sendDigest);
    };
}] call CBA_fnc_addEventHandler;

[QEGVAR(contacts,lost), {
    params ["_netId"];
    GVAR(contacts) deleteAt _netId;
}] call CBA_fnc_addEventHandler;

// Anti-entropy, catches anything missed while in contact (respawn, dropped messages)
[{
    {
        if (CBA_missionTime - (GVAR(lastSync) getOrDefault [_x, -1e9]) > SYNC_STALE) then {
            [_x] call FUNC(sendDigest);
        };
    } forEach (keys GVAR(contacts));
}, SYNC_INTERVAL] call CBA_fnc_addPerFrameHandler;
