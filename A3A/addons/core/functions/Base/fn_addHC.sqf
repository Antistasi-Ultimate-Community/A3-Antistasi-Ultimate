#include "..\..\script_component.hpp"
params["_clientID"];
hcArray pushBackUnique _clientID;
Info_1("Headless Client Connected: %1.",hcArray);

if (isNil "hasHeadlessClients") then {
	hasHeadlessClients = true;
	publicVariable "hasHeadlessClients";
};
