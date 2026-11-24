#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = COMPONENT_NAME;
        units[] = {};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = { "aid_main" };
        author = "Brett Mayson";
        VERSION_CONFIG;
    };
};

class CfgFunctions {
    class GVAR(acre_override) {
        tag = "acre_sys_signal";
        class acre_sys_signal {
            class getSignalCore {
                file = QPATHTOF(functions\fnc_getMeshedSignal.sqf);
            };
        };
    };
};

#include "CfgEventHandlers.hpp"
