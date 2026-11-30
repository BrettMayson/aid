#define COMPONENT markers
#define COMPONENT_BEAUTIFIED Markers

#include "..\main\script_mod.hpp"
#include "..\main\script_macros.hpp"
#include "\a3\ui_f\hpp\defineResincl.inc"

#define IDC_MARKER_HOVER 436503
#define IDC_MARKER_HOVER_INFO 436504
#define IDC_MARKER_HOVER_NAME 436505
#define HOVER_WIDTH 0.35

#define AM(VAR) ace_markers_##VAR
#define QAM(VAR) QUOTE(AM(VAR))

#define GETGVAR(VAR,DEFAULT) missionNamespace getVariable [QAM(VAR), DEFAULT]

#define CHANNEL_NAMES [ \
    localize "str_channel_global", \
    localize "str_channel_side", \
    localize "str_channel_command", \
    localize "str_channel_group", \
    localize "str_channel_vehicle" \
]

#define MOVE_RESTRICTION_NOBODY -1
#define MOVE_RESTRICTION_ALL 0
#define MOVE_RESTRICTION_ADMINS 1
#define MOVE_RESTRICTION_GROUP_LEADERS 2
#define MOVE_RESTRICTION_GROUP_LEADERS_ADMINS 3
#define MOVE_RESTRICTION_OWNER 4

#define IDC_ACE_INSERT_MARKER_TIMESTAMP 1210
#define IDC_ACE_INSERT_MARKER_TIMESTAMP_TEXT 1211
#define IDC_ACE_INSERT_MARKER_SHAPE 1220
#define IDC_ACE_INSERT_MARKER_COLOR 1221
#define IDC_ACE_INSERT_MARKER_ANGLE 1230
#define IDC_ACE_INSERT_MARKER_ANGLE_TEXT 1231
#define IDC_ACE_INSERT_MARKER_SCALE 1240
#define IDC_ACE_INSERT_MARKER_SCALE_TEXT 1241

// Prefix for the local map markers we create. Must contain "_USER_DEFINED" so ACE
// lets players edit (double click) and move (alt + drag) them, but must not be
// "_USER_DEFINED #", which is what the engine uses for its own global markers.
#define LOCAL_PREFIX "_USER_DEFINED aid|"
#define ENGINE_PREFIX "_USER_DEFINED #"

// Marker properties that are synced, in the order they are applied
#define FIELDS_MARKER ["shape", "type", "brush", "color", "size", "dir", "text", "pos", "poly"]
// Metadata that is synced alongside the marker
#define FIELDS_META ["author", "created", "editor", "edited", "deleted"]
#define FIELDS_ALL (FIELDS_MARKER + FIELDS_META)

// How often local changes made outside the dialog (alt + drag) are flushed
#define FLUSH_INTERVAL 0.5
// How often to check if a contact is due for a resync
#define SYNC_INTERVAL 15
// A contact is resynced if it has not been synced for this long
#define SYNC_STALE 60
// Minimum time between digests to the same contact (contacts can flap at the edge of range)
#define SYNC_MIN_GAP 5
