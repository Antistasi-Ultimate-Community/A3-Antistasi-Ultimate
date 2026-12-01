class A3OVG_Config_Base {
    class Storage {
        class Adapter;
        class Adapter_AU: Adapter {
            scope = 1;
            className = QSUBADDON;
            name = "Antistasi Ultimate campaign save storage adapter";
            autoCommit = 0; // no need for this; changes are persisted during campaign save
        };
    };
};
