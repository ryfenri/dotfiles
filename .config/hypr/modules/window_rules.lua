local powersaver = require("utils.variables").powersaver

local browserOpacity = "0.925 0.95"
local musicClientsOpacity = "0.925 0.95"
local gamePlatformsOpacity = "0.90 0.90"


if powersaver then
	hl.window_rule({ name = "powersaver-opaque", match = { class = ".*" }, opaque = true })
end

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

-- Terminals
hl.window_rule({ match = { class = "kitty" }, opacity = "0.90 0.90" })
hl.window_rule({ match = { class = "foot" }, opacity = "0.80 0.80" })
hl.window_rule({ match = { class = "com.mitchellh.ghostty" }, opacity = "0.80 0.80" })
hl.window_rule({ match = { class = "org.wezfurlong.wezterm" }, opacity = "0.80 0.80" })

-- Browsers
hl.window_rule({ match = { class = "firefox" }, opacity = browserOpacity })
hl.window_rule({ match = { class = "zen" }, opacity = browserOpacity })
hl.window_rule({ match = { class = "helium" }, opacity = browserOpacity })
hl.window_rule({ match = { class = "vivaldi-stable" }, opacity = browserOpacity })
hl.window_rule({ 
	match = { class = "vivaldi-stable", title = "^Vivaldi Settings:.*" },
	opacity = browserOpacity,
	center = true,
	float = true,
	size = { 1100, 800 },
})
hl.window_rule({ match = { class = "Chromium" }, opacity = "0.90 0.90" })

-- Chat clients
hl.window_rule({ match = { class = "vesktop" }, opacity = "0.90 0.90" })
hl.window_rule({ match = { class = "discord" }, opacity = "0.90 0.90" })

-- Game launchers
hl.window_rule({ match = { class = "moe.launcher.sleepy-launcher" }, opacity = "0.90 0.90" })
hl.window_rule({ match = { class = "moe.launcher.an-anime-game-launcher" }, opacity = "0.90 0.90" })
hl.window_rule({ match = { class = "moe.launcher.the-honkers-railway-launcher" }, opacity = "0.90 0.90" })

-- Editors / launchers
hl.window_rule({ match = { class = "Code" }, opacity = "0.90 0.90" })
hl.window_rule({ match = { class = "Rofi" }, opacity = "0.80 0.80" })
hl.window_rule({ match = { class = "md.obsidian.Obsidian" }, opacity = "0.88 0.88"})
hl.window_rule({ match = { class = "md.obsidian.Obsidian", title = "^Settings.*" }, opacity = "0.95 0.95", center = true, float = true })

-- Music clients
hl.window_rule({ match = { class = "meiro" }, opacity = musicClientsOpacity })
hl.window_rule({ match = { class = "Spotify" }, opacity = musicClientsOpacity })
hl.window_rule({ match = { class = "liner" }, opacity = musicClientsOpacity })
hl.window_rule({ match = { class = "com.mastermindzh.tidal-hifi" }, opacity = musicClientsOpacity })
hl.window_rule({ match = { class = "spotube" }, opacity = musicClientsOpacity })

-- Game platforms
hl.window_rule({ match = { class = "steam" }, opacity = gamePlatformsOpacity })
hl.window_rule({ match = { class = "lutris" }, opacity = gamePlatformsOpacity })

-- File managers
hl.window_rule({
	match = { class = "org.kde.dolphin" },
	opacity = "0.80 0.80",
	center = true,
	float = true,
	size = { 1000, 800 },
})
hl.window_rule({
	match = { class = "org.gnome.Nautilus" },
	opacity = "0.80 0.80",
	center = true,
	float = true,
	size = { 1000, 800 },
})
hl.window_rule({
	match = { class = "dev.noctalia.luciole" },
	opacity = "0.90 0.90",
	center = true,
	float = true,
	size = { 1000, 800 },
})
hl.window_rule({
	match = { class = "thunar" },
	opacity = "0.80 0.80",
	center = true,
	float = true,
	size = { 800, 600 },
})
hl.window_rule({
	match = { class = "kitty", title = "^Yazi:.*" },
	size = { 1450, 900 },
	center = true,
	float = true,
})

-- Misc

hl.window_rule({
	match = { class = "dev.noctalia.Noctalia" },
	opacity = "0.90 0.90",
	center = true,
	float = true
})

hl.window_rule({
	match = { class = "hyprland-share-picker" },
	opacity = "0.90 0.90",
	center = true,
	float = true
})

--
hl.window_rule({
	match = { class = "seanime-denshi" },
	opacity = "0.90 0.90",
	workspace = "4 silent"
})

hl.window_rule({
	match = { class = "xdg-desktop-portal-gtk" },
	opacity = "0.80 0.80",
	center = true,
	float = true,
	size = { 1000, 800 },
})
hl.window_rule({
	match = { class = "pavucontrol-qt" },
	opacity = "0.80 0.80",
	center = true,
	float = true,
})
hl.window_rule({ match = { class = "nwg-look" }, opacity = "0.80 0.80" })
hl.window_rule({
	match = { class = "qt5ct" },
	opacity = "0.80 0.80",
	center = true,
	float = true,
})
hl.window_rule({
	match = { class = "qt6ct" },
	opacity = "0.80 0.80",
	center = true,
	float = true,
})
hl.window_rule({
	match = { class = "kvantummanager" },
	opacity = "0.80 0.80",
	center = true,
	float = true,
})
hl.window_rule({
	match = { class = "blueman-manager" },
	opacity = "0.80 0.80",
	center = true,
	float = true,
})

-- Title-based popups
hl.window_rule({
	match = { title = "Updates" },
	size = { 450, 300 },
	persistent_size = true,
	center = true,
	float = true,
})
hl.window_rule({
	match = { title = "Anime" },
	size = { 400, 450 },
	persistent_size = true,
	center = true,
	float = true,
})
hl.window_rule({
	match = { title = "Clipboard History" },
	size = { 700, 750 },
	persistent_size = true,
	dim_around = true,
	center = true,
	float = true,
})
hl.window_rule({
	match = { title = "Wallpaper Selection" },
	size = { 1200, 500 },
	persistent_size = true,
	dim_around = true,
	center = true,
	float = true,
})
hl.window_rule({
	match = { title = "Opencode" },
	size = { 1150, 700 },
	center = true,
	float = true,
})


hl.window_rule({
	match = { class = "com.nousresearch.hermes" },
	size = { 1450, 900 },
	center = true,
	float = true,
})
-- Force mpv fullscreen
hl.window_rule({ match = { class = "mpv" }, fullscreen = true })

--
-- Workspaces
--

hl.workspace_rule({
	workspace = "1",
	layout = "scrolling",
})

hl.workspace_rule({
	workspace = "2",
	layout = "master",
})

--
-- Layer rules
-- hl.layer_rule({ match = { namespace = "gtk-layer-shell" }, blur = true })
-- hl.layer_rule({ match = { namespace = "gtk-layer-shell" }, ignore_alpha = true })
