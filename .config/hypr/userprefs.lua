---@diagnostic disable-next-line: undefined-global
-- // █▀▄▀█ █▀█ █▄░█ █ ▀█▀ █▀█ █▀█
-- // █░▀░█ █▄█ █░▀█ █ ░█░ █▄█ █▀▄

hl.monitor({
	output = "DP-2",
	mode = "2560x1440@165",
	position = "0x0",
	scale = 1.25,
	bitdepth = 10,
	supports_hdr = 1,
	supports_wide_color = 1,
	cm = "hdr",
	sdrbrightness = 1.2,
	sdrsaturation = 0.98,
	sdr_max_luminance = 150, -- 默认 80，提高到 150~250 更接近日常亮度
	sdr_min_luminance = 0.005, -- 默认 0.2；OLED 可试 0 或 0.005 避免灰黑
})

-- // █░░ ▄▀█ █▄█ █▀█ █░█ ▀█▀ █▀
-- // █▄▄ █▀█ ░█░ █▄█ █▄█ ░█░ ▄█
hl.config({
	general = {
		layout = "scrolling",
	},
	scrolling = {
		column_width = 0.5,
		fullscreen_on_one_column = true,
		direction = "right",
		focus_fit_method = 1,
		follow_focus = true,
		explicit_column_widths = "0.5, 1.0",
	},
	decoration = {
		screen_shader = "",
		active_opacity = 1.0,
		inactive_opacity = 1.0,
		dim_inactive = false,
		blur = {
			special = true,
		},
	},
})

-- // ▄▀█ █▄░█ █ █▀▄▀█ ▄▀█ ▀█▀ █ █▀█ █▄░█
-- // █▀█ █░▀█ █ █░▀░█ █▀█ ░█░ █ █▄█ █░▀█
hl.curve("myepiccurve", { type = "bezier", points = { { 0.5, 0.9 }, { 0.1, 1.1 } } })

-- ENV
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("HYPRCURSOR_SIZE", "24")
