if not utilitools then imgui.Text("Utilitools is disabled") return end
local configHelpers = utilitools.configHelpers
if configHelpers.setMod(mod) then return end

configHelpers.input("tooltips")
configHelpers.input("editorMenu")
imgui.Separator()
configHelpers.presets.menuButtons()
imgui.Separator()
configHelpers.presets.updateOptions()
imgui.Separator()
if imgui.Button("Style Manager##imguiStyle") then
	local imguiStyleManager = utilitools.files.imgui_style.imguiStyle
	utilitools.prompts.custom({
		title = "Style Manager", message = "Choose an action.",
		buttonsTable = {
			{ "Apply style", function() utilitools.prompts.custom({
				title = "Style Manager > Apply", message = "Choose style",
				func = function()
					for _, v in ipairs(imguiStyleManager.allSavedStyles) do
						if imgui.Button(v .. "##imguiStyleChooseStyle") then
							imguiStyleManager.applyStyle(v)
						end
					end
				end
			}) end },
			{ "New Style", function() utilitools.prompts.custom({
				title = "Style Manager > New", message = "Choose creation method",
				buttonsTable = {
					{ "Save current style", function()
						imguiStyleManager.promptStyleName(imguiStyleManager.saveStyle)
					end },
					{ "Import from clipboard", function()
						utilitools.prompts.custom({
							title = "Style Manager > Import",
							message = "Choose import format",
							buttonsTable = {
								{ "Imgui Style Format", function() utilitools.try(mod, function()
									local jsonData = json.decode(love.system.getClipboardText())
									if ({ [""] = true, default = true, ["from old format"] = true })[jsonData.name] then
										jsonData = "default"
									end
									if mod.config.imguiStyles[jsonData.name] ~= nil then
										imguiStyleManager.promptStyleName(function(styleName)
											jsonData.name = styleName
											mod.config.imguiStyles[jsonData.name] = jsonData
											modlog(mod, "Imported Imgui Style format " .. tostring(jsonData.name))
										end)
									else
										mod.config.imguiStyles[jsonData.name] = jsonData
										modlog(mod, "Imported Imgui Style format " .. tostring(jsonData.name))
									end
								end) end },
								{ "ImGui Colors Format", imguiStyleManager.promptStyleName(imguiStyleManager.imguiColorsFormat) }
							}
						})
					end }
				}
			}) end },
			{ "Remove style", function() utilitools.prompts.custom({
				title = "Style Manager > Remove", message = "Choose style",
				func = function()
					for _, v in ipairs(imguiStyleManager.allSavedStyles) do
						if v ~= "default" and imgui.Button(v .. "##imguiStyleChooseStyle") then
							imguiStyleManager.removeStyle(v)
						end
					end
				end
			}) end },
			{ "Rename style", function() utilitools.prompts.custom({
				title = "Style Manager > Rename", message = "Choose style",
				func = function()
					for _, v in ipairs(imguiStyleManager.allSavedStyles) do
						if v ~= "default" and imgui.Button(v .. "##imguiStyleChooseStyle") then
							imguiStyleManager.promptStyleName(function(styleName)
								mod.config.imguiStyles[styleName] = mod.config.imguiStyles[v]
								mod.config.imguiStyles[v] = nil
								mod.config.imguiStyles[styleName].name = styleName

								if v == mod.config.currentImguiStyle then mod.config.currentImguiStyle = styleName end
								imguiStyleManager.updateAllSavedStyles()
							end)
						end
					end
				end
			}) end },
			{ "Export style", function() utilitools.prompts.custom({
				title = "Style Manager > Export", message = "Choose style",
				func = function()
					for _, v in ipairs(imguiStyleManager.allSavedStyles) do
						if v ~= "default" and imgui.Button(v .. "##imguiStyleChooseStyle") then
							utilitools.string.toClipboard(json.encode(mod.config.imguiStyles[v], function(a, b) return a < b end))
						end
					end
				end
			}) end }
		}
	})
end
configHelpers.treeNode("Style Editor", function() imgui.ShowStyleEditor(imgui.GetStyle()) end)
