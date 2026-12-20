#include "RscDefine.hpp"

FORWARD(a3ovg_ui_customize_RscFrame);
FORWARD(RscControlsGroup);
FORWARD(RscListNBox);

class GVAR(RscListNBox): RscListNBox {
    sizeEx = QUOTE(0.75 * UI_LINE_HEIGHT);

    columns[] = {QUOTE(UI_GRID_W + 2 * UI_PADDING_X)};
    drawSideArrows = 0;
    idcLeft = -2;
    idcRight = -2;
    tooltipPerColumn = 0;

    FONT_DEFAULT;
};

class a3ovg_ui_customize_TabControl: RscControlsGroup {
    class Controls {
        class CargoLoadingGroup: RscControlsGroup {
            idc = IDC_RSCGARAGEDIALOG_GROUP_CARGO_LOADING;

            x = QUOTE(6 * UI_GRID_W + 2 * UI_PADDING_X);
            y = QUOTE(UI_TABHOSTCTL_HEIGHT - 8 * UI_LINE_HEIGHT);
            w = QUOTE(8 * UI_GRID_W);
            h = QUOTE(6.5 * UI_LINE_HEIGHT);

            class Controls {
                class CargoListFrame: a3ovg_ui_customize_RscFrame {
                    text = CSTRING(Group_Label);

                    w = QUOTE(8 * UI_GRID_W);
                    h = QUOTE(6.5 * UI_LINE_HEIGHT);
                };

                class CargoListbox: GVAR(RscListNBox) {
                    idc = IDC_RSCGARAGEDIALOG_LIST_CARGO_LOADING;

                    x = QUOTE(2 * UI_PADDING_X);
                    y = QUOTE(UI_LINE_HEIGHT);
                    w = QUOTE(6 * UI_GRID_W - 4 * UI_PADDING_X);
                    h = QUOTE(5 * UI_LINE_HEIGHT);
                };
            };
        };
    };
};
