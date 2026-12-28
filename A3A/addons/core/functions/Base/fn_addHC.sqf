#include "..\..\script_component.hpp"
FIX_LINE_NUMBERS()
params["_clientID"];
hcArray pushBackUnique _clientID;
Info_1("Headless Client Connected: %1.",hcArray);

if (isNil "hasHeadlessClients") then {
	hasHeadlessClients = true;
	publicVariable "hasHeadlessClients";
};
