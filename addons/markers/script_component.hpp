#define COMPONENT markers
#define COMPONENT_BEAUTIFIED Markers

#include "..\main\script_mod.hpp"
#include "..\main\script_macros.hpp"
#include "\a3\ui_f\hpp\defineResincl.inc"

#define IDC_MARKER_HOVER 436503
#define IDC_MARKER_HOVER_INFO 436504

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
