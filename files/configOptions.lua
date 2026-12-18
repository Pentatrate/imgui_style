return {
	tooltips = {
		type = "combo",
		name = "Tooltips",
		tooltips = { short = "Tooltip length when hovering" },
		values = { "long", "short", "none" },
		valueTooltips = {
			{ long = "When hovering over menu options, display a detailed tooltip", short = "Display detailed tooltip" },
			{ short = "Shorten tooltip" }
		},
		default = "long"
	},
	imguiStyles = {
		type = "hidden",
		name = "[internal] imguiStyles",
		default = {},
		off = {}
	},
	currentImguiStyle = {
		type = "hidden",
		name = "[internal] currentImguiStyle",
		default = "default",
		off = "default"
	}
}
