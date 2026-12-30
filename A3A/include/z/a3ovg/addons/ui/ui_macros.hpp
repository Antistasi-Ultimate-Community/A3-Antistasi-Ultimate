#ifndef __HAS_A3OVG_UI_MACROS_HPP__
#define __HAS_A3OVG_UI_MACROS_HPP__

// Forward declarations
#ifndef __A3OVG_IS_3DEN__
    #define FORWARD(x) class x
#else
    #define FORWARD(x) import x
#endif // __A3OVG_IS_3DEN__

#define UI_DIALOG_POS_X -0.5
#define UI_DIALOG_POS_Y -0.25
#define UI_FONT_SIZE_NORMAL (UI_GRID_H * 0.8)
#define UI_FONT_SIZE_LARGE (UI_GRID_H * 1.2)
#define UI_FULL_WIDTH 2
#define UI_FULL_HEIGHT 1.5
#define UI_GRID_W (0.025 * safeZoneW)
#define UI_GRID_H (0.025 * safeZoneH)
#define UI_LINE_HEIGHT (safeZoneH * 0.03)
#define UI_PADDING_X (8 * pixelW)
#define UI_PADDING_Y (8 * pixelH)
#define UI_TAB_BUTTONS_MAX 6
#define UI_TABHOSTCTL_WIDTH (UI_FULL_WIDTH - 3 * UI_PADDING_X - 8 * UI_GRID_W)
#define UI_TABHOSTCTL_HEIGHT (UI_FULL_HEIGHT - 3 * UI_LINE_HEIGHT - UI_GRID_H - 3 * UI_PADDING_Y)

#define FONT_NAME_DEFAULT "PuristaMedium"
#define FONT_DEFAULT font = FONT_NAME_DEFAULT
#define FONT_NAME_DEFAULT_BOLD "PuristaSemibold"
#define FONT_DEFAULT_BOLD font = FONT_NAME_DEFAULT_BOLD

// Color macros to get colors from profileNamespace
#define PRGB(name,alpha) {\
    QUOTE(profileNamespace getVariable QQUOTE(DOUBLES(name,R))), \
    QUOTE(profileNamespace getVariable QQUOTE(DOUBLES(name,G))), \
    QUOTE(profileNamespace getVariable QQUOTE(DOUBLES(name,B))), \
    alpha \
}
#define PRGBA(name) PRGB(name,QUOTE(profileNamespace getVariable QQUOTE(DOUBLES(name,A))))

#endif // __HAS_A3OVG_UI_MACROS_HPP__
