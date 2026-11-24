#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = COMPONENT_NAME;
        units[] = {};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = { "aid_main", "ace_markers" };
        author = "Brett Mayson";
        VERSION_CONFIG;
    };
};

#include "CfgEventHandlers.hpp"

#include "RscDisplayMainMap.hpp"
#include "RscDisplayInsertMarker.hpp"
