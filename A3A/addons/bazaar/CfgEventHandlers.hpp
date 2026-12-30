class Extended_PreInit_EventHandlers
{
    class ABZ_main {
        init = QUOTE(call COMPILE_SCRIPT(XEH_preInit));
        serverInit = QUOTE(call COMPILE_SCRIPT(XEH_preInitServer));
    };
};

class Extended_PostInit_EventHandlers
{
    class ABZ_main {
        clientInit = QUOTE(call COMPILE_SCRIPT(XEH_postInitClient));
    };
};
