return {
	editorMenu = {
		type = "bool",
		name = "Configs in Editor",
		tooltips = { long = "Adjust the configs directly in the editor in the same menu format", short = "Show this menu in the editor" },
		default = false
	},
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
