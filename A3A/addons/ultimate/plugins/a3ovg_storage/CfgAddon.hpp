#include "\z\a3ovg\addons\api\forward.hpp"

class A3OVG_Config: A3OVG_Config_Base {
    class Storage: Storage {
        class Adapter_NS;
        class Adapter_AU: Adapter_NS {
            scope = 1;
            className = QSUBADDON;
            name = "Antistasi Ultimate campaign save storage adapter";
            autoCommit = 1;
        };
    };
};
