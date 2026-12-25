class GVAR(ForbiddenItemsBase): forbidden_limited_base {
    addons[] = { QADDON };
};

class GVAR(LockpickKit_MultiUse): GVAR(ForbiddenItemsBase) {};
class GVAR(LockpickKit_SingleUse): GVAR(ForbiddenItemsBase) {};
