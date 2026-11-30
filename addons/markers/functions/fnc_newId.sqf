#include "..\script_component.hpp"
/*
 * Generates a globally unique marker id.
 * The session part keeps ids unique if the player reconnects and the counter restarts.
 *
 * Return Value:
 * Marker id <STRING>
 */

GVAR(counter) = GVAR(counter) + 1;

format ["%1.%2.%3", getPlayerUID player, GVAR(session), GVAR(counter)]
