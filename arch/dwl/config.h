/* Taken from https://github.com/djpohly/dwl/issues/466 */
#define COLOR(hex)    { ((hex >> 24) & 0xFF) / 255.0f, \
                        ((hex >> 16) & 0xFF) / 255.0f, \
                        ((hex >> 8) & 0xFF) / 255.0f, \
                        (hex & 0xFF) / 255.0f }

/* appearance */
static const int sloppyfocus               = 1;  /* focus follows mouse */
static const int bypass_surface_visibility = 0;  /* 1 means idle inhibitors will disable idle tracking even if it's surface isn't visible */
static const int smartgaps                 = 1;  /* 1 means no outer gap when there is only one window */
static int gaps                            = 1;  /* 1 means gaps between windows are added */
static const unsigned int gappx            = 2;  /* gap pixel between windows */
static const unsigned int borderpx         = 1;  /* border pixel of windows */
static const unsigned int snap             = 32; /* snap pixel */
static const float rootcolor[]             = COLOR(0x020305ff);
static const float bordercolor[]           = COLOR(0x0d101aff);
static const float focuscolor[]            = COLOR(0xFD837Cff);
static const float urgentcolor[]           = COLOR(0xDC5B5Bff);
static const float fullscreen_bg[]         = {0.008f, 0.012f, 0.020f, 1.0f};

/* tagging - TAGCOUNT must be no greater than 31 */
#define TAGCOUNT (9)

/* logging */
static int log_level = WLR_ERROR;

static const Rule rules[] = {
	/* app_id                     title       tags mask     isfloating   monitor */
	{ "kitty-float",              NULL,       0,            1,           -1 },
	{ "alacritty-float",          NULL,       0,            1,           -1 },
	{ "foot-float",               NULL,       0,            1,           -1 },
	{ "xdg-desktop-portal-gtk",   NULL,       0,            1,           -1 },
	{ "org.pulseaudio.pavucontrol", NULL,     0,            1,           -1 },
	{ "nm-connection-editor",     NULL,       0,            1,           -1 },
	{ "xfce-polkit",              NULL,       0,            1,           -1 },
	{ "yad",                      NULL,       0,            1,           -1 },
	{ "viewnior",                 NULL,       0,            1,           -1 },
};

/* layout(s) */
static const Layout layouts[] = {
	/* symbol     arrange function */
	{ "[]=",      tile },
	{ "><>",      NULL },    /* floating */
	{ "[M]",      monocle },
};

/* monitors */
static const MonitorRule monrules[] = {
	/* name        mfact  nmaster scale layout       rotate/reflect                x    y */
	{ NULL,        0.55f, 1,      1,    &layouts[0], WL_OUTPUT_TRANSFORM_NORMAL,   -1,  -1 },
};

/* keyboard (matches hyprland.lua) */
static const struct xkb_rule_names xkb_rules = {
	.options = "caps:swapescape",
};

static const int repeat_rate = 25;
static const int repeat_delay = 600;

/* Trackpad (matches hyprland.lua) */
static const int tap_to_click = 1;
static const int tap_and_drag = 1;
static const int drag_lock = 0;
static const int natural_scrolling = 1;
static const int disable_while_typing = 1;
static const int left_handed = 0;
static const int middle_button_emulation = 0;
static const enum libinput_config_scroll_method scroll_method = LIBINPUT_CONFIG_SCROLL_2FG;
static const enum libinput_config_click_method click_method = LIBINPUT_CONFIG_CLICK_METHOD_BUTTON_AREAS;
static const uint32_t send_events_mode = LIBINPUT_CONFIG_SEND_EVENTS_ENABLED;
static const enum libinput_config_accel_profile accel_profile = LIBINPUT_CONFIG_ACCEL_PROFILE_ADAPTIVE;
static const double accel_speed = 0.5;
static const enum libinput_config_tap_button_map button_map = LIBINPUT_CONFIG_TAP_MAP_LRM;

/* Super key */
#define MODKEY WLR_MODIFIER_LOGO

#define TAGKEYS(KEY,TAG) \
	{ MODKEY,                    KEY,            view,            {.ui = 1 << TAG} }, \
	{ MODKEY|WLR_MODIFIER_CTRL,  KEY,            toggleview,      {.ui = 1 << TAG} }, \
	{ MODKEY|WLR_MODIFIER_SHIFT, KEY,            tag,             {.ui = 1 << TAG} }, \
	{ MODKEY|WLR_MODIFIER_CTRL|WLR_MODIFIER_SHIFT,KEY,toggletag,  {.ui = 1 << TAG} }

#define SHCMD(cmd) { .v = (const char*[]){ "/bin/sh", "-c", cmd, NULL } }

/* commands */
static const char *termcmd[] = { "/bin/sh", "-c", "$HOME/.config/hypr/scripts/kitty", NULL };
static const char *menucmd[] = { "/bin/sh", "-c", "$HOME/.config/hypr/scripts/rofi_launcher", NULL };

static const Key keys[] = {
	/* modifier                             key                        function          argument */
	/* Terminal & Apps */
	{ MODKEY,                               XKB_KEY_Return,            spawn,            {.v = termcmd} },
	{ MODKEY|WLR_MODIFIER_SHIFT,            XKB_KEY_Return,            spawn,            SHCMD("$HOME/.config/hypr/scripts/kitty -f") },
	{ MODKEY|WLR_MODIFIER_ALT,              XKB_KEY_Return,            spawn,            SHCMD("$HOME/.config/hypr/scripts/kitty -F") },
	{ MODKEY|WLR_MODIFIER_SHIFT,            XKB_KEY_f,                 spawn,            SHCMD("thunar") },
	{ MODKEY|WLR_MODIFIER_SHIFT,            XKB_KEY_e,                 spawn,            SHCMD("geany") },
	{ MODKEY|WLR_MODIFIER_SHIFT,            XKB_KEY_w,                 spawn,            SHCMD("firefox") },

	/* Rofi Launchers & Applets */
	{ MODKEY,                               XKB_KEY_d,                 spawn,            {.v = menucmd} },
	{ WLR_MODIFIER_ALT,                     XKB_KEY_F1,                spawn,            {.v = menucmd} },
	{ WLR_MODIFIER_ALT,                     XKB_KEY_F2,                spawn,            SHCMD("$HOME/.config/hypr/scripts/rofi_runner") },
	{ MODKEY,                               XKB_KEY_x,                 spawn,            SHCMD("$HOME/.config/hypr/scripts/rofi_powermenu") },
	{ MODKEY,                               XKB_KEY_r,                 spawn,            SHCMD("$HOME/.config/hypr/scripts/rofi_asroot") },
	{ MODKEY,                               XKB_KEY_b,                 spawn,            SHCMD("$HOME/.config/hypr/scripts/rofi_bluetooth") },
	{ MODKEY,                               XKB_KEY_n,                 spawn,            SHCMD("$HOME/.config/hypr/scripts/rofi_network") },
	{ MODKEY,                               XKB_KEY_m,                 spawn,            SHCMD("$HOME/.config/hypr/scripts/rofi_spotify") },
	{ MODKEY,                               XKB_KEY_v,                 spawn,            SHCMD("$HOME/.config/hypr/scripts/rofi_clipboard") },
	{ MODKEY,                               XKB_KEY_s,                 spawn,            SHCMD("$HOME/.config/hypr/scripts/rofi_screenshot") },
	{ MODKEY,                               XKB_KEY_p,                 spawn,            SHCMD("$HOME/.config/hypr/scripts/colorpicker") },
	{ MODKEY,                               XKB_KEY_Escape,            spawn,            SHCMD("pkill -SIGUSR1 waybar || waybar --config $HOME/.config/dwl/waybar-config.jsonc --style $HOME/.config/dwl/waybar-style.css &") },
	{ MODKEY|WLR_MODIFIER_SHIFT,            XKB_KEY_b,                 togglebar,        {0} },

	/* Lock */
	{ MODKEY,                               XKB_KEY_l,                 spawn,            SHCMD("hyprlock") },
	{ WLR_MODIFIER_CTRL|WLR_MODIFIER_ALT,   XKB_KEY_l,                 spawn,            SHCMD("hyprlock") },

	/* Window Management */
	{ MODKEY,                               XKB_KEY_q,                 killclient,       {0} },
	{ MODKEY,                               XKB_KEY_c,                 killclient,       {0} },
	{ MODKEY,                               XKB_KEY_space,             togglefloating,   {0} },
	{ MODKEY,                               XKB_KEY_f,                 togglefullscreen, {0} },
	{ MODKEY,                               XKB_KEY_z,                 zoom,             {0} },
	{ MODKEY,                               XKB_KEY_Tab,               view,             {0} },
	{ WLR_MODIFIER_ALT,                     XKB_KEY_Tab,               focusstack,       {.i = +1} },
	{ MODKEY|WLR_MODIFIER_SHIFT,            XKB_KEY_Tab,               focusstack,       {.i = -1} },
	{ MODKEY,                               XKB_KEY_j,                 focusstack,       {.i = +1} },
	{ MODKEY,                               XKB_KEY_k,                 focusstack,       {.i = -1} },
	{ MODKEY,                               XKB_KEY_Right,             focusstack,       {.i = +1} },
	{ MODKEY,                               XKB_KEY_Left,              focusstack,       {.i = -1} },
	{ MODKEY,                               XKB_KEY_Down,              focusstack,       {.i = +1} },
	{ MODKEY,                               XKB_KEY_Up,                focusstack,       {.i = -1} },
	{ MODKEY|WLR_MODIFIER_SHIFT,            XKB_KEY_Left,              zoom,             {0} },
	{ MODKEY|WLR_MODIFIER_SHIFT,            XKB_KEY_Right,             zoom,             {0} },
	{ MODKEY|WLR_MODIFIER_SHIFT,            XKB_KEY_Up,                zoom,             {0} },
	{ MODKEY|WLR_MODIFIER_SHIFT,            XKB_KEY_Down,              zoom,             {0} },
	{ MODKEY,                               XKB_KEY_i,                 incnmaster,       {.i = +1} },
	{ MODKEY|WLR_MODIFIER_SHIFT,            XKB_KEY_d,                 incnmaster,       {.i = -1} },
	{ MODKEY|WLR_MODIFIER_SHIFT,            XKB_KEY_h,                 setmfact,         {.f = -0.05f} },
	{ MODKEY|WLR_MODIFIER_SHIFT,            XKB_KEY_l,                 setmfact,         {.f = +0.05f} },
	{ MODKEY|WLR_MODIFIER_CTRL,             XKB_KEY_Left,              setmfact,         {.f = -0.05f} },
	{ MODKEY|WLR_MODIFIER_CTRL,             XKB_KEY_Right,             setmfact,         {.f = +0.05f} },

	/* Layouts & Gaps (Super+Shift+M for monocle; Super+M reserved for rofi_spotify) */
	{ MODKEY,                               XKB_KEY_t,                 setlayout,        {.v = &layouts[0]} },
	{ MODKEY,                               XKB_KEY_g,                 setlayout,        {.v = &layouts[1]} },
	{ MODKEY|WLR_MODIFIER_SHIFT,            XKB_KEY_m,                 setlayout,        {.v = &layouts[2]} },
	{ MODKEY|WLR_MODIFIER_SHIFT,            XKB_KEY_space,             setlayout,        {0} },
	{ MODKEY|WLR_MODIFIER_ALT,              XKB_KEY_g,                 togglegaps,       {0} },

	/* Tags & Monitors */
	TAGKEYS(                                XKB_KEY_1,                 0),
	TAGKEYS(                                XKB_KEY_2,                 1),
	TAGKEYS(                                XKB_KEY_3,                 2),
	TAGKEYS(                                XKB_KEY_4,                 3),
	TAGKEYS(                                XKB_KEY_5,                 4),
	TAGKEYS(                                XKB_KEY_6,                 5),
	TAGKEYS(                                XKB_KEY_7,                 6),
	TAGKEYS(                                XKB_KEY_8,                 7),
	TAGKEYS(                                XKB_KEY_9,                 8),
	{ MODKEY,                               XKB_KEY_0,                 view,             {.ui = ~0} },
	{ MODKEY|WLR_MODIFIER_SHIFT,            XKB_KEY_0,                 tag,              {.ui = ~0} },
	{ MODKEY,                               XKB_KEY_comma,             focusmon,         {.i = WLR_DIRECTION_LEFT} },
	{ MODKEY,                               XKB_KEY_period,            focusmon,         {.i = WLR_DIRECTION_RIGHT} },
	{ MODKEY|WLR_MODIFIER_SHIFT,            XKB_KEY_comma,             tagmon,           {.i = WLR_DIRECTION_LEFT} },
	{ MODKEY|WLR_MODIFIER_SHIFT,            XKB_KEY_period,            tagmon,           {.i = WLR_DIRECTION_RIGHT} },

	/* Hardware / Function Keys */
	{ 0,                                    XKB_KEY_XF86MonBrightnessUp,   spawn,        SHCMD("$HOME/.config/hypr/scripts/brightness --inc") },
	{ 0,                                    XKB_KEY_XF86MonBrightnessDown, spawn,        SHCMD("$HOME/.config/hypr/scripts/brightness --dec") },
	{ 0,                                    XKB_KEY_XF86AudioRaiseVolume,  spawn,        SHCMD("$HOME/.config/hypr/scripts/volume --inc") },
	{ 0,                                    XKB_KEY_XF86AudioLowerVolume,  spawn,        SHCMD("$HOME/.config/hypr/scripts/volume --dec") },
	{ 0,                                    XKB_KEY_XF86AudioMute,         spawn,        SHCMD("$HOME/.config/hypr/scripts/volume --toggle") },
	{ 0,                                    XKB_KEY_XF86AudioMicMute,      spawn,        SHCMD("$HOME/.config/hypr/scripts/volume --toggle-mic") },
	{ 0,                                    XKB_KEY_XF86AudioNext,         spawn,        SHCMD("mpc next") },
	{ 0,                                    XKB_KEY_XF86AudioPrev,         spawn,        SHCMD("mpc prev") },
	{ 0,                                    XKB_KEY_XF86AudioPlay,         spawn,        SHCMD("mpc toggle") },
	{ 0,                                    XKB_KEY_XF86AudioStop,         spawn,        SHCMD("mpc stop") },
	{ 0,                                    XKB_KEY_XF86Launch4,           spawn,        SHCMD("$HOME/.config/hypr/scripts/powerprofile --cycle") },
	{ 0,                                    XKB_KEY_XF86Launch3,           spawn,        SHCMD("$HOME/.config/hypr/scripts/powerprofile --cycle") },
	{ 0,                                    XKB_KEY_XF86Launch1,           spawn,        SHCMD("$HOME/.config/hypr/scripts/powerprofile --cycle") },
	{ MODKEY,                               XKB_KEY_F5,                    spawn,        SHCMD("$HOME/.config/hypr/scripts/powerprofile --cycle") },

	/* Screenshots */
	{ 0,                                    XKB_KEY_Print,             spawn,            SHCMD("$HOME/.config/hypr/scripts/screenshot --area") },
	{ WLR_MODIFIER_ALT,                     XKB_KEY_Print,             spawn,            SHCMD("$HOME/.config/hypr/scripts/screenshot --in5") },
	{ WLR_MODIFIER_SHIFT,                   XKB_KEY_Print,             spawn,            SHCMD("$HOME/.config/hypr/scripts/screenshot --in10") },
	{ WLR_MODIFIER_CTRL,                    XKB_KEY_Print,             spawn,            SHCMD("$HOME/.config/hypr/scripts/screenshot --area") },
	{ MODKEY,                               XKB_KEY_Print,             spawn,            SHCMD("$HOME/.config/hypr/scripts/screenshot --now") },

	/* Quit & VT Switch */
	{ MODKEY|WLR_MODIFIER_SHIFT,            XKB_KEY_q,                 quit,             {0} },
	{ WLR_MODIFIER_CTRL|WLR_MODIFIER_ALT,   XKB_KEY_Delete,            quit,             {0} },
	{ WLR_MODIFIER_CTRL|WLR_MODIFIER_ALT,   XKB_KEY_BackSpace,         quit,             {0} },
#define CHVT(n) { WLR_MODIFIER_CTRL|WLR_MODIFIER_ALT, XKB_KEY_F##n, chvt, {.ui = (n)} }
	CHVT(1), CHVT(2), CHVT(3), CHVT(4), CHVT(5), CHVT(6),
	CHVT(7), CHVT(8), CHVT(9), CHVT(10), CHVT(11), CHVT(12),
};

static const Button buttons[] = {
	{ MODKEY, BTN_LEFT,   moveresize,     {.ui = CurMove} },
	{ MODKEY, BTN_MIDDLE, togglefloating, {0} },
	{ MODKEY, BTN_RIGHT,  moveresize,     {.ui = CurResize} },
};

static const Axis axes[] = {
	{ MODKEY, AxisUp,   spawn, SHCMD("$HOME/.config/hypr/scripts/volume --inc") },
	{ MODKEY, AxisDown, spawn, SHCMD("$HOME/.config/hypr/scripts/volume --dec") },
};
