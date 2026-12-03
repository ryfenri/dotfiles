local home = os.getenv("HOME")
local state = home .. "/.config/hypr/state.json"

local function read_file(command, mode)
	local handle = io.popen(command)
	if not handle then return false end

	local output = handle:read(mode or "a")
	handle:close()

	return output
end

local function read_state(expression)
	local output = read_file(string.format("jq -r '%s' '%s' 2>/dev/null", expression, state), "l")
	return output == "true"
end

local function apply_noctalia_bar_style(is_powersaver, blur_bars, bar_radius)
	local output = read_file("noctalia msg config-get bar.order")
	if not output then return false end

	local opacity = (is_powersaver or not blur_bars) and "1" or "0.72"

	local commands = {}

	for bar in output:gmatch("'([^']+)'") do
		commands[#commands + 1] = "noctalia msg config-set bar." .. bar .. ".background_opacity " .. opacity
		commands[#commands + 1] = "noctalia msg config-set bar." .. bar .. ".radius " .. bar_radius
	end

	os.execute(table.concat(commands, " & ") .. " &")
end

local blur_bars = read_state(".blurBars")
local is_powersaver = read_state(".powersaverMode")
local bar_radius = read_state(".barRadius") and 32 or 0

apply_noctalia_bar_style(is_powersaver, blur_bars, bar_radius)

return {
	powersaver = is_powersaver,
	rounding_borders = read_state(".roundingBorder") and 18 or 0
}
