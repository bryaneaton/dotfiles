local function rule(spec)
	hl.window_rule(spec)
end

hl.layer_rule({ match = { namespace = "^omasnap$" }, no_anim = true, animation = "none" })

-- Noctalia animates its own surfaces; Hyprland layer animations on top cause glitches
local noctalia_layers = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$"
hl.layer_rule({ name = "noctalia-no-anim", match = { namespace = noctalia_layers }, no_anim = true })
hl.layer_rule({
	name = "noctalia-blur",
	match = { namespace = noctalia_layers },
	ignore_alpha = 0.5,
	blur = true,
	blur_popups = true,
})
rule({
	name = "noctalia-settings",
	match = { class = "^dev\\.noctalia\\.Noctalia$" },
	float = true,
	size = "monitor_w*0.4 monitor_h*0.85",
})

-- from Omarchy: apps can't maximize themselves out of the tiling layout
rule({ name = "suppress-maximize", match = { class = ".*" }, suppress_event = "maximize" })
-- from Omarchy: fixes XWayland drag-and-drop ghost windows stealing focus
rule({
	name = "xwayland-drag-fix",
	match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
	no_focus = true,
})
-- from Omarchy: hide Chrome's "... is sharing your screen" bar
rule({ name = "hide-sharing-bar", match = { title = ".*is sharing.*" }, workspace = "special silent" })

rule({ name = "windowrule-1", match = { class = "^org.kde.polkit-kde-authentication-agent-1$" }, float = true })
rule({ name = "windowrule-2", match = { title = "^Auto-Configuration Wizard$" }, float = true })
rule({ name = "windowrule-3", match = { title = "^Confirm to replace files$" }, float = true })
rule({ name = "windowrule-4", match = { title = "^Firewall Configuration$" }, float = true })
rule({ name = "windowrule-5", match = { class = "^file_progress$" }, float = true })
rule({ name = "windowrule-6", match = { title = "^File Operation Progress$" }, float = true })
rule({ name = "windowrule-7", match = { class = "^org.kde.kdeconnect.app$" }, float = true })
rule({ name = "windowrule-8", match = { class = "^confirm$" }, float = true })
rule({ name = "windowrule-9", match = { class = "^dialog$" }, float = true })
rule({ name = "windowrule-10", match = { class = "^download$" }, float = true })
rule({ name = "windowrule-11", match = { class = "^notification$" }, float = true })
rule({ name = "windowrule-12", match = { class = "^error$" }, float = true })
rule({ name = "windowrule-13", match = { class = "^splash$" }, float = true })
rule({ name = "windowrule-14", match = { class = "^confirmreset$" }, float = true })
rule({ name = "windowrule-15", match = { title = "^Open File$" }, float = true })
rule({ name = "windowrule-16", match = { title = "^branchdialog$" }, float = true })
rule({ name = "windowrule-17", match = { class = "^Lxappearance$" }, float = true })
rule({ name = "windowrule-18", match = { class = "^viewnior$" }, float = true })
rule({ name = "windowrule-19", match = { class = "^Viewnior$" }, float = true })
rule({ name = "windowrule-20", match = { class = "^pavucontrol-qt$" }, float = true })
rule({ name = "windowrule-21", match = { class = "^pavucontrol$" }, float = true })
rule({ name = "windowrule-22", match = { class = "^file-roller$" }, float = true })
rule({ name = "windowrule-23", match = { class = "^jetbrains-idea$" }, center = true })
-- JetBrains floating popups shouldn't steal focus; Toolbox is exempt (RE2 has no lookahead, so override it after)
rule({ name = "jetbrains-popup-nofocus", match = { class = "^jetbrains-.*$", float = true }, no_initial_focus = true })
rule({ name = "jetbrains-toolbox-focus", match = { class = "^jetbrains-toolbox$" }, no_initial_focus = false })
rule({ name = "windowrule-25", match = { title = "^Sign in$" }, size = "600 400" })
rule({ name = "windowrule-26", match = { title = "^wlogout$" }, float = true, fullscreen = true })
rule({ name = "windowrule-27", match = { class = "^tofi$" }, stay_focused = true })
rule({ name = "windowrule-28", match = { class = "^tofi-drun$" }, stay_focused = true })
rule({ name = "windowrule-29", match = { class = "^mpv$" }, idle_inhibit = "focus" })
rule({ name = "windowrule-30", match = { class = "^firefox$" }, idle_inhibit = "fullscreen" })
rule({ name = "windowrule-31", match = { class = "^firefox-developer-edition$" }, idle_inhibit = "fullscreen" })
rule({ name = "windowrule-32", match = { title = "^(Media viewer)$" }, float = true })
rule({ name = "windowrule-33", match = { title = "^(Volume Control)$" }, float = true, size = "600 400" })
rule({ name = "windowrule-34", match = { title = "^(Picture-in-Picture)$" }, float = true })
rule({ name = "windowrule-35", match = { class = "^(note)$" }, float = true })
rule({ name = "windowrule-36", match = { title = "🚀$" }, opaque = true })
rule({ name = "windowrule-37", match = { class = "^Google-chrome$" }, opaque = true })
rule({ name = "windowrule-38", match = { class = "^(Brave-browser.*)$" }, opaque = true })
rule({ name = "windowrule-40", match = { class = "^rider$" }, opaque = true, workspace = "3" })
rule({ name = "windowrule-41", match = { class = "^zed$" }, opaque = true })
rule({ name = "windowrule-42", match = { class = "^discord$" }, opaque = true, workspace = "8" })
rule({ name = "windowrule-43", match = { class = "^Gimp-2.10$" }, opaque = true, workspace = "7" })
rule({ name = "windowrule-44", match = { class = "^vlc$" }, opaque = true, workspace = "5" })
rule({ name = "windowrule-45", match = { class = "^Code$" }, opaque = true, workspace = "8" })
rule({ name = "windowrule-46", match = { class = "^(libreoffice.*)$" }, opaque = true })
rule({
	name = "windowrule-47",
	match = { title = "^(Open File)$", class = "^(brave)$" },
	float = true,
	size = "900 600",
	center = true,
})
rule({ name = "windowrule-48", match = { title = "cava$" }, opacity = "1.0 1.0 1.0", tile = true })
rule({ name = "windowrule-49", match = { title = "^(.*)cava(.*)$" }, opacity = "1.0 override" })
-- Let HOI4 manage fullscreen to avoid a compositor/game resolution mismatch.
rule({
	name = "hoi4",
	match = { class = "^(hoi4(\\.exe)?|steam_app_394360)$" },
	monitor = "DP-2",
	workspace = "10",
	no_anim = true,
	no_blur = true,
	opaque = true,
	idle_inhibit = "focus",
})
rule({
	name = "windowrule-51",
	match = { class = "^steam_app_\\d+$", initial_class = "negative:^steam_app_394360$" },
	fullscreen = true,
	monitor = "DP-2",
	workspace = "10",
})
rule({ name = "windowrule-52", match = { class = "^thunar$" }, workspace = "5" })
rule({ name = "windowrule-53", match = { class = "^Cursor$" }, workspace = "5" })
rule({ name = "windowrule-54", match = { class = "^Spotify$" }, workspace = "6" })
rule({ name = "windowrule-55", match = { class = "^cava$" }, workspace = "6" })
rule({ name = "zoom-workspace", match = { class = "^(zoom|Zoom|us\\.zoom\\.Zoom)$" }, workspace = "3" })
rule({ name = "windowrule-58", match = { class = "^([Tt]hunderbird)$" }, workspace = "1" })
rule({ name = "windowrule-59", match = { class = "^(eu.betterbird.Betterbird)$" }, workspace = "1" })
rule({ name = "windowrule-60", match = { class = "^(org.gnome.Evolution)$" }, workspace = "1" })
rule({ name = "windowrule-61", match = { class = "^(com.obsproject.Studio)$" }, workspace = "4" })
rule({ name = "windowrule-62", match = { class = "^([Ss]team)$" }, workspace = "8" })
rule({ name = "windowrule-63", match = { class = "^([Ll]utris)$" }, workspace = "8" })
rule({ name = "windowrule-64", match = { class = "^([Ww]ebCord|[Vv]esktop)$" }, workspace = "8" })
rule({ name = "windowrule-65", match = { class = "^([Ff]erdium)$" }, workspace = "7" })
rule({ name = "windowrule-66", match = { class = "^([Ww]hatsapp-for-linux)$" }, workspace = "7" })
rule({ name = "windowrule-67", match = { class = "^(teams-for-linux)$" }, workspace = "1" })
rule({ name = "windowrule-68", match = { class = "^([Ss]ignal)$" }, workspace = "7" })
rule({ name = "windowrule-69", match = { class = "^jetbrains-pycharm-ce$" }, opaque = true, workspace = "4" })
rule({ name = "windowrule-70", match = { class = "^(jetbrains-studio)$" }, workspace = "7" })
rule({ name = "windowrule-71", match = { class = "^([Ss]lack)$" }, workspace = "3" })
rule({ name = "outlook-pwa", match = { class = "^(chrome-eoficlgicibekocmfdomjbfnjmehnhcd-Default)$" }, workspace = "3" })
rule({ name = "tmog-workspace", match = { class = "^com\\.tmog\\.taskmanager$" }, workspace = "5", fullscreen = false })
rule({
	name = "windowrule-72",
	match = { class = "^(xwaylandvideobridge)$" },
	opacity = "0.0 override",
	no_anim = true,
	no_initial_focus = true,
	max_size = "1 1",
	no_blur = true,
	no_focus = true,
})

hl.workspace_rule({ workspace = "10", no_border = true, no_rounding = true })
hl.workspace_rule({ workspace = "6", persistent = true })
hl.workspace_rule({ workspace = "8", persistent = true })

rule({
	name = "zoom-settings",
	match = {
		class = "^(zoom|Zoom|us\\.zoom\\.Zoom)$",
		title = "^(Settings|Zoom Workplace - Settings)$",
	},
	float = true,
	center = true,
	size = "1000 700",
})

rule({
	name = "zoom-main",
	match = {
		class = "^(zoom|Zoom|us\\.zoom\\.Zoom)$",
		title = "^Zoom Workplace - (Free|Licensed) account$",
	},
	tile = true,
	opaque = true,
})

-- Every Zoom window (main, meeting, dialogs) maps with the title "Zoom Workplace"
-- and only gets its real title later. Static effects (float/size/center) are
-- only applied at map time, so float on open and fix the layout on retitle.
rule({
	name = "zoom-initial",
	match = {
		class = "^(zoom|Zoom|us\\.zoom\\.Zoom)$",
		initial_title = "^Zoom Workplace$",
	},
	float = true,
	center = true,
})

local function is_zoom(w)
	return w and (w.class == "zoom" or w.class == "Zoom" or w.class == "us.zoom.Zoom")
end

hl.on("window.title", function(w)
	if not is_zoom(w) or w.initial_title ~= "Zoom Workplace" then
		return
	end
	local t = w.title
	if t:match("^Zoom Workplace %- %a+ account$") then
		if w.floating then
			hl.dispatch(hl.dsp.window.float({ action = "unset", window = w }))
		end
		local ws = w.workspace
		if not (ws and ws.id == 3) then
			hl.dispatch(hl.dsp.window.move({ window = w, workspace = 3, follow = false }))
		end
	elseif t == "Zoom Meeting" or t == "Zoom Webinar" or t == "Meeting" then
		if w.floating then
			hl.dispatch(hl.dsp.window.resize({ x = 1280, y = 720, window = w }))
			hl.dispatch(hl.dsp.window.center({ window = w }))
		end
	end
end)

-- Zoom's join/reminder popup maps with the meeting's name as its title, so no
-- static rule can match it, and it comes up too small (content cut off).
-- Zoom's own windows map as "Zoom Workplace" or a fixed internal name; anything
-- else floating from Zoom is treated as a meeting popup and given a usable size.
-- Zoom may resize the popup after it maps, so re-check a few times after opening.
local ZOOM_POPUP_MIN = { x = 800, y = 600 }

local zoom_fixed_titles = {
	["Zoom Workplace"] = true,
	["Meeting"] = true,
	["Settings"] = true,
	["zoom_linux_float_video_window"] = true,
	["zoom_linux_float_video_window_as_toolbar"] = true,
	["as_toolbar"] = true,
	["Zoom - Free Account"] = true,
	["Zoom - Licensed Account"] = true,
}

local function is_zoom_meeting_popup(w)
	if not is_zoom(w) or not w.floating then
		return false
	end
	local t = w.initial_title or ""
	return t ~= "" and not zoom_fixed_titles[t] and not t:match("^Zoom")
end

local function fix_zoom_popup(w)
	if not is_zoom_meeting_popup(w) then
		return
	end
	local width = w.size.x or w.size[1]
	local height = w.size.y or w.size[2]
	if width >= ZOOM_POPUP_MIN.x and height >= ZOOM_POPUP_MIN.y then
		return
	end
	hl.dispatch(hl.dsp.window.resize({
		x = math.max(width, ZOOM_POPUP_MIN.x),
		y = math.max(height, ZOOM_POPUP_MIN.y),
		window = w,
	}))
	hl.dispatch(hl.dsp.window.center({ window = w }))
end

hl.on("window.open", function(w)
	if not is_zoom_meeting_popup(w) then
		return
	end
	fix_zoom_popup(w)
	local address = "address:" .. w.address
	for _, delay in ipairs({ 250, 1000 }) do
		hl.timer(function()
			fix_zoom_popup(hl.get_window(address))
		end, { timeout = delay, type = "oneshot" })
	end
end)

hl.on("window.title", fix_zoom_popup)

rule({
	name = "zoom-meeting",
	match = {
		class = "^(zoom|Zoom|us\\.zoom\\.Zoom)$",
		title = "^(Zoom Meeting|Zoom Webinar|Meeting)$",
	},
	float = true,
	center = true,
	size = "1280 720",
	min_size = "960 540",
	idle_inhibit = "focus",
	opaque = true,
})

rule({
	name = "zoom-floating-video",
	match = {
		class = "^(zoom|Zoom|us\\.zoom\\.Zoom)$",
		title = "^(zoom_linux_float_video_window|Zoom - Free Account|Zoom - Licensed Account)$",
	},
	float = true,
	pin = true,
	size = "480 270",
	move = { "100%-500", "100%-310" },
	idle_inhibit = "focus",
})

rule({
	name = "zoom-share-toolbar",
	match = {
		class = "^(zoom|Zoom|us\\.zoom\\.Zoom)$",
		title = "^(as_toolbar|zoom_linux_float_video_window_as_toolbar)$",
	},
	float = true,
	pin = true,
	no_initial_focus = true,
})

rule({
	name = "zoom-join-dialog",
	match = {
		class = "^(zoom|Zoom|us\\.zoom\\.Zoom)$",
		title = "^(Join Meeting|Enter meeting passcode|Choose ONE of the audio conference options)$",
	},
	float = true,
	center = true,
})

rule({
	name = "zoom-transient-dialogs",
	match = {
		class = "^(zoom|Zoom|us\\.zoom\\.Zoom)$",
		title = "^(Invite|Participants|Breakout Rooms|Reactions|Rename|Recording|Polls/Quizzes)$",
	},
	float = true,
	center = true,
	size = "900 650",
})

rule({
	name = "zoom-chat-popout",
	match = {
		class = "^(zoom|Zoom|us\\.zoom\\.Zoom)$",
		title = "^(Meeting Chat|Team Chat|Chat)$",
	},
	float = true,
	center = true,
	size = "900 700",
})

-- Workspace 3: Slack as the master on the left, Zoom stacked above Outlook on the right.
-- Windows can open in any order, so re-sort the tiles whenever one of them lands there.
hl.workspace_rule({ workspace = "3", layout = "master" })

local WS3_RANK = {
	slack = 1,
	Slack = 1,
	zoom = 2,
	Zoom = 2,
	["us.zoom.Zoom"] = 2,
	["chrome-eoficlgicibekocmfdomjbfnjmehnhcd-Default"] = 3,
}

local function xy(v)
	return v.x or v[1], v.y or v[2]
end

local function arrange_ws3()
	local ws = hl.get_workspace(3)
	if not ws or ws.tiled_layout ~= "master" then
		return
	end
	local tiles = {}
	for _, w in ipairs(hl.get_workspace_windows(3)) do
		if not w.floating and not w.hidden then
			tiles[#tiles + 1] = w
		end
	end
	if #tiles < 2 then
		return
	end
	table.sort(tiles, function(a, b)
		local ax, ay = xy(a.at)
		local bx, by = xy(b.at)
		if ax ~= bx then
			return ax < bx
		end
		return ay < by
	end)
	local desired = {}
	for i, w in ipairs(tiles) do
		desired[i] = { w = w, rank = WS3_RANK[w.class] or 99, pos = i }
	end
	table.sort(desired, function(a, b)
		if a.rank ~= b.rank then
			return a.rank < b.rank
		end
		return a.pos < b.pos
	end)

	local active = hl.get_active_window()
	local moved = false
	for i = 1, #tiles do
		local want = desired[i].w
		if tiles[i].address ~= want.address then
			hl.dispatch(hl.dsp.focus({ window = want }))
			hl.dispatch(hl.dsp.window.swap({ target = tiles[i] }))
			for j = i + 1, #tiles do
				if tiles[j].address == want.address then
					tiles[j] = tiles[i]
					break
				end
			end
			tiles[i] = want
			moved = true
		end
	end
	if moved and active then
		hl.dispatch(hl.dsp.focus({ window = active }))
	end
end

local ws3_timer
local function schedule_ws3()
	if ws3_timer then
		ws3_timer:set_enabled(false)
	end
	ws3_timer = hl.timer(arrange_ws3, { timeout = 300, type = "oneshot" })
end

hl.on("window.open", function(w)
	if w and WS3_RANK[w.class] then
		schedule_ws3()
	end
end)
hl.on("window.move_to_workspace", schedule_ws3)
hl.on("window.title", function(w)
	if is_zoom(w) and w.workspace and w.workspace.id == 3 then
		schedule_ws3()
	end
end)
