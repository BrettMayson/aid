#include "..\script_component.hpp"
/*
 * Summary of everything this machine knows, used to find what a contact is missing.
 *
 * Return Value:
 * [[id, signature], ...] <ARRAY>
 */

(keys GVAR(store)) apply { [_x, [_x] call FUNC(signature)] }
