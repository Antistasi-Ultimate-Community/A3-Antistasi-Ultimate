#include "script_component.hpp"
#pragma hemtt suppress pw3_padded_arg config

class CfgPatches 
{
    class ADDON 
    {
        name = COMPONENT_NAME;
        magazines[] = {QGVAR(LockpickKit_MultiUse), QGVAR(LockpickKit_SingleUse)};
        units[] = {
            "A3AU_RebHelipad_CircleNC_F",
            "A3AU_RebHelipad_Circle_F",
            "A3AU_RebHelipad_SquareNC_F",
            "A3AU_RebHelipad_Square_F",
            QGVAR(BaseAssemblyAreaSign),
            QGVAR(BaseVehicleSpawnHelperArrow)
        };
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {"A3A_events"};
        author = AUTHOR;
        authors[] = { AUTHORS };
        authorUrl = "";
        VERSION_CONFIG;
    };
};

class CBA_Extended_EventHandlers_base; // Needed for CfgVehicles.hpp

#include "CfgEventHandlers.hpp"
#include "CfgFunctions.hpp"

class A3U
{
    #include "config\cargo\CfgCargo.hpp"
    #include "config\plane\cfgPlaneLoadouts.hpp"
    #include "config\cfgForbiddenItems.hpp"
    #include "config\trader\cfgTraderMods.hpp"
};

class CfgMagazines
{
    #include "CfgMagazines.hpp"
};

class CfgSounds
{
    #include "CfgSounds.hpp"
};

class CfgEditorCategories
{
	class A3U_EditorCategory
	{
		displayName = "Antistasi Ultimate";
	};
};

class CfgEditorSubcategories
{
	class A3U_EditorSubcategoryStatics
	{
		displayName = "Static Holders";
	};
	class A3U_EditorSubcategoryLogistics
	{
		displayName = "Logistics";
	};
};

class CfgVehicles
{
    #include "CfgVehicles.hpp"
};

class CfgMarkerClasses
{
    class A3AU_MRK
    {
        displayName="Antistasi Ultimate Markers";
    };
};

class CfgMarkers
{
    #include "CfgMarkers.hpp"
};

class CfgMarkerColors
{
    #include "CfgMarkerColors.hpp"
};
