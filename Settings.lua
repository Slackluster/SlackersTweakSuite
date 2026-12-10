-----------------------------------------
-- Slacker's Tweak Suite: Settings.lua --
-----------------------------------------

local appName, app = ...
local L = app.locales

-------------
-- ON LOAD --
-------------

app.Event:Register("ADDON_LOADED", function(addOnName, containsBindings)
	if addOnName ~= appName then return end

	app.Settings.seen = app.Settings.seen or {}

	app:CreateSettings()
end)

------------
-- SHARED --
------------

local sharedSettings = {}

app.Event:Register("PLAYER_LOGIN", function()
	if not app.Retail or not TransmogLootHelper_Settings then return end

	for _, variable in ipairs(sharedSettings) do
		if TransmogLootHelper_Settings[variable] ~= nil then
			app.Settings[variable] = TransmogLootHelper_Settings[variable]
		end
	end
end)

--------------
-- SETTINGS --
--------------

function app:OpenSettings()
	if InCombatLockdown() then
		app:Print(ERR_AFFECTING_COMBAT .. ".")
	else
		Settings.OpenToCategory(app.SettingsCategory:GetID())
	end
end

function app:CreateSettings()
	-- Helper functions
	app.LinkCopiedFrame = CreateFrame("Frame", nil, UIParent, "BackdropTemplate")
	app.LinkCopiedFrame:SetPoint("CENTER")
	app.LinkCopiedFrame:SetFrameStrata("TOOLTIP")
	app.LinkCopiedFrame:SetHeight(1)
	app.LinkCopiedFrame:SetWidth(1)
	app.LinkCopiedFrame:Hide()

	local text = app.LinkCopiedFrame:CreateFontString(nil, "ARTWORK", "GameFontNormal")
	text:SetPoint("CENTER", app.LinkCopiedFrame, "CENTER")
	text:SetPoint("TOP", app.LinkCopiedFrame, "TOP")
	text:SetJustifyH("CENTER")
	text:SetText(app.IconReady .. " " .. L.LINK_COPIED)

	app.LinkCopiedFrame.animation = app.LinkCopiedFrame:CreateAnimationGroup()
	local fadeOut = app.LinkCopiedFrame.animation:CreateAnimation("Alpha")
	fadeOut:SetFromAlpha(1)
	fadeOut:SetToAlpha(0)
	fadeOut:SetDuration(1)
	fadeOut:SetStartDelay(1)
	fadeOut:SetSmoothing("IN_OUT")
	app.LinkCopiedFrame.animation:SetToFinalAlpha(true)
	app.LinkCopiedFrame.animation:SetScript("OnFinished", function()
		app.LinkCopiedFrame:Hide()
	end)

	StaticPopupDialogs["SLACKERSTWEAKSUITE_URL"] = {
		text = L.CTRL_C_COPY,
		button1 = CLOSE,
		whileDead = true,
		hasEditBox = true,
		editBoxWidth = 240,
		OnShow = function(dialog, data)
			dialog:ClearAllPoints()
			dialog:SetPoint("CENTER", UIParent)

			local editBox = dialog.GetEditBox and dialog:GetEditBox() or dialog.editBox
			editBox:SetText(data)
			editBox:SetAutoFocus(true)
			editBox:HighlightText()
			editBox:SetScript("OnEditFocusLost", function()
				editBox:SetFocus()
			end)
			editBox:SetScript("OnEscapePressed", function()
				dialog:Hide()
			end)
			editBox:SetScript("OnTextChanged", function()
				editBox:SetText(data)
				editBox:HighlightText()
			end)
			editBox:SetScript("OnKeyUp", function(self, key)
				if (IsControlKeyDown() and (key == "C" or key == "X")) then
					dialog:Hide()
					app.LinkCopiedFrame:Show()
					app.LinkCopiedFrame:SetAlpha(1)
					app.LinkCopiedFrame.animation:Play()
				end
			end)
		end,
		OnHide = function(dialog)
			local editBox = dialog.GetEditBox and dialog:GetEditBox() or dialog.editBox
			editBox:SetScript("OnEditFocusLost", nil)
			editBox:SetScript("OnEscapePressed", nil)
			editBox:SetScript("OnTextChanged", nil)
			editBox:SetScript("OnKeyUp", nil)
			editBox:SetText("")
		end,
	}

	SlackersTweakSuite_SettingsTextMixin = {}
	function SlackersTweakSuite_SettingsTextMixin:Init(initializer)
		local data = initializer:GetData()
		self.LeftText:SetTextToFit(data.leftText)
		self.MiddleText:SetTextToFit(data.middleText)
		self.RightText:SetTextToFit(data.rightText)

		SettingsPanel.Container.SettingsList.Header.Title:SetText(CreateSimpleTextureMarkup(app.Icon, 16, 16) .. " " .. app.NameLong)
	end

	SlackersTweakSuite_SettingsExpandMixin = CreateFromMixins(SettingsExpandableSectionMixin)

	function SlackersTweakSuite_SettingsExpandMixin:Init(initializer)
		SettingsExpandableSectionMixin.Init(self, initializer)
		self.data = initializer.data
	end

	function SlackersTweakSuite_SettingsExpandMixin:OnExpandedChanged(expanded)
		SettingsInbound.RepairDisplay()
	end

	function SlackersTweakSuite_SettingsExpandMixin:CalculateHeight()
		return 24
	end

	function SlackersTweakSuite_SettingsExpandMixin:OnExpandedChanged(expanded)
		self:EvaluateVisibility(expanded)
		SettingsInbound.RepairDisplay()
	end

	function SlackersTweakSuite_SettingsExpandMixin:EvaluateVisibility(expanded)
		if expanded then
			self.Button.Right:SetAtlas("Options_ListExpand_Right_Expanded", TextureKitConstants.UseAtlasSize)
		else
			self.Button.Right:SetAtlas("Options_ListExpand_Right", TextureKitConstants.UseAtlasSize)
		end
	end

	local category, layout

	local function addNewTag(initializer, variable)
		initializer.data.newTagID = appName
		app.NewFeatures = app.NewFeatures or {}
		table.insert(app.NewFeatures, variable)
	end

	local function showNewTag(self) -- Thank you, R41Z0R!
		if self.data and self.data.newTagID and self.data.newTagID == appName then
			self.NewFeature:SetShown(true)
		end
	end
	hooksecurefunc(SettingsCheckboxControlMixin, "Init", showNewTag)
	hooksecurefunc(SettingsDropdownControlMixin, "Init", showNewTag)
	hooksecurefunc(SettingsCheckboxDropdownControlMixin, "Init", showNewTag)

	hooksecurefunc(SettingsPanel, "DisplayCategory", function(self, category)
		if category == app.SettingsCategory and app.NewFeatures then
			for _, feature in ipairs(app.NewFeatures) do
				app.Settings.seen[feature] = true
			end
		end
	end)

	local function showNewCategoryTag(self)
		if app.NewFeatures then
			local unseenNew = false
			for _, feature in ipairs(app.NewFeatures) do
				if not app.Settings.seen[feature] then
					unseenNew = true
					break
				end
			end

			if unseenNew then
				local data = self:GetData()
				if data and data.data and data.data.category and data.data.category.ID == app.SettingsCategory:GetID() then
					self.NewFeature:SetShown(true)
				end
			end
		end
	end
	hooksecurefunc(SettingsCategoryListButtonMixin, "Init", showNewCategoryTag)

	local function button(name, buttonName, description, func)
		layout:AddInitializer(CreateSettingsButtonInitializer(name, buttonName, func, description, true))
	end

	local function checkbox(variable, name, description, default, callback, parentSetting, parentCheckbox, isNew)
		local setting = Settings.RegisterAddOnSetting(category, appName .. "_" .. variable, variable, app.Settings, type(default), name, default)
		local checkbox = Settings.CreateCheckbox(category, setting, description)

		if parentSetting and parentCheckbox then
			checkbox:SetParentInitializer(parentCheckbox, function() return parentSetting:GetValue() end)
		end
		if callback then
			setting:SetValueChangedCallback(callback)
		end

		if isNew then addNewTag(checkbox, variable) end

		return setting, checkbox
	end

	local function checkboxDropdown(cbVariable, cbName, description, cbDefaultValue, ddVariable, ddDefaultValue, options, callback, isNew)
		local cbSetting = Settings.RegisterAddOnSetting(category, appName .. "_" .. cbVariable, cbVariable, app.Settings, type(cbDefaultValue), cbName, cbDefaultValue)
		local ddSetting = Settings.RegisterAddOnSetting(category, appName .. "_" .. ddVariable, ddVariable, app.Settings, type(ddDefaultValue), "", ddDefaultValue)
		local function GetOptions()
			local container = Settings.CreateControlTextContainer()
			for _, option in ipairs(options) do
				container:Add(option.value, option.name, option.description)
			end
			return container:GetData()
		end

		local initializer = CreateSettingsCheckboxDropdownInitializer(cbSetting, cbName, description, ddSetting, GetOptions, "")
		layout:AddInitializer(initializer)

		if callback then
			cbSetting:SetValueChangedCallback(callback)
			ddSetting:SetValueChangedCallback(callback)
		end

		if isNew then addNewTag(initializer, cbVariable) end
	end

	local function dropdown(variable, name, description, default, options, callback, isNew)
		local setting = Settings.RegisterAddOnSetting(category, appName .. "_" .. variable, variable, app.Settings, type(default), name, default)
		local function GetOptions()
			local container = Settings.CreateControlTextContainer()
			for _, option in ipairs(options) do
				container:Add(option.value, option.name, option.description)
			end
			return container:GetData()
		end

		local initializer = Settings.CreateDropdown(category, setting, GetOptions, description)

		if callback then
			setting:SetValueChangedCallback(callback)
		end

		if isNew then addNewTag(initializer, variable) end
	end

	local function expandableHeader(name)
		local initializer = CreateFromMixins(SettingsExpandableSectionInitializer)
		local data = { name = name, expanded = false }

		initializer:Init("SlackersTweakSuite_SettingsExpandTemplate", data)
		initializer.GetExtent = ScrollBoxFactoryInitializerMixin.GetExtent

		layout:AddInitializer(initializer)

		return initializer, function()
			return initializer.data.expanded
		end
	end

	local function header(name)
		layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(name))
	end

	local function keybind(name, isExpanded)
		local action = name
		local bindingIndex = C_KeyBindings.GetBindingIndex(action)
		local initializer = CreateKeybindingEntryInitializer(bindingIndex, true)
		local keybind = layout:AddInitializer(initializer)
		if isExpanded ~= nil then keybind:AddShownPredicate(isExpanded) end
	end

	local function text(leftText, middleText, rightText, customExtent, isExpanded)
		local data = { leftText = leftText, middleText = middleText, rightText = rightText }
		local text = layout:AddInitializer(Settings.CreateElementInitializer("SlackersTweakSuite_SettingsText", data))
		function text:GetExtent()
			if customExtent then return customExtent end
			return 28 + select(2, string.gsub(data.leftText, "\n", "")) * 12
		end
		if isExpanded ~= nil then text:AddShownPredicate(isExpanded) end
	end

	local function sync(variable)
		table.insert(sharedSettings, variable)
		return function()
			if TransmogLootHelper_Settings then
				TransmogLootHelper_Settings[variable] = app.Settings[variable]
			end
		end
	end

	-- Settings
	category, layout = Settings.RegisterVerticalLayoutCategory(app.Name)
	Settings.RegisterAddOnCategory(category)
	app.SettingsCategory = category

	text(L.VERSION .. " |cffFFFFFF" .. app.Version, nil, nil, 14)
	text(L.SUPPORT_TEXTLONG1 .. "\n" .. L.SUPPORT_TEXTLONG2)
	button(L.SUPPORT, L.BUY_ME_A_COFFEE, L.THANK_YOU, function() StaticPopup_Show("SLACKERSTWEAKSUITE_URL", nil, nil, "https://buymeacoffee.com/Slackluster") end)
	button(L.FEEDBACK_AND_HELP, L.DISCORD, L.JOIN_DISCORD_SERVER, function() StaticPopup_Show("SLACKERSTWEAKSUITE_URL", nil, nil, "https://discord.gg/hGvF59hstx") end)

	local _, isExpanded = expandableHeader(L.KEYBINDINGS_AND_SLASH_COMMANDS)
	local leftText = { "|cffFFFFFF" ..
		"/sts" }
	local middleText = {
		L.OPEN_SETTINGS }
	leftText = table.concat(leftText, "\n\n")
	middleText = table.concat(middleText, "\n\n")
	text(leftText, middleText, nil, nil, isExpanded)

	header(L.GENERAL)
	local parentSetting, parentCheckbox = checkbox("cursorGuide", L.CURSOR_GUIDE, L.CURSOR_GUIDE_DESC, false, function() app:SetCursorGuideVisibility() end)
	checkbox("cursorGuideCombat", L.CURSOR_GUIDE_COMBAT, L.CURSOR_GUIDE_COMBAT_DESC, true, function() app:SetCursorGuideVisibility() end, parentSetting, parentCheckbox)
	checkbox("skipSeenCinematics", L.SKIP_SEEN_CINEMATICS, L.SKIP_SEEN_CINEMATICS_DESC, false)
	checkbox("moveCastTimer", L.MOVE_CAST_TIMER, L.MOVE_CAST_TIMER_DESC .. "\n\n|cffFF0000" .. L.REQUIRES_RELOAD, false, function() app:MoveCastTimer() end, nil, nil, true)
	checkbox("hideMicroMenu", L.HIDE_MICRO_MENU, L.HIDE_MICRO_MENU_DESC, false, function() app:HideMicroMenu() end, nil, nil, true)

	header(L.INVENTORY)
	checkbox("disableAlwaysCompare", L.DISABLE_ALWAYS_COMPARE, L.DISABLE_ALWAYS_COMPARE_DESC, true, function() app:ToggleAlwaysCompare() end)
	if app.Retail then
	checkbox("showTokenPrice", L.SHOW_TOKEN_PRICE, L.SHOW_TOKEN_PRICE_DESC, true)
	end
	checkbox("backpackCount", L.SPLIT_BAG_COUNT, L.SPLIT_BAG_COUNT_DESC, true, function() app:SplitBackpackCount() end)

	header(L.LOOT)
	if app.Retail then
	local parentSetting, parentCheckbox = checkbox("instantCatalyst", L.INSTANT_CATALYST, L.INSTANT_CATALYST_DESC, true, sync("instantCatalyst"))
	checkbox("instantCatalystTooltip", L.SHOW_TOOLTIP, L.SHOW_TOOLTIP_SETTING_DESC, true, sync("instantCatalystTooltip"), parentSetting, parentCheckbox)
	local parentSetting, parentCheckbox = checkbox("instantVault", L.INSTANT_VAULT, L.INSTANT_VAULT_DESC, true, sync("instantVault"))
	checkbox("instantVaultTooltip", L.SHOW_TOOLTIP, L.SHOW_TOOLTIP_SETTING_DESC, true, sync("instantVaultTooltip"), parentSetting, parentCheckbox)
	checkbox("hideGroupRolls", L.HIDE_LOOT_ROLL_WINDOW, string.format(L.HIDE_LOOT_ROLL_WINDOW_DESC, "|cff00CCFF/loot|r"), false, sync("hideGroupRolls"))
	end
	checkbox("editModeLootRolls", L.LEM_LOOT_ROLLS, L.LEM_LOOT_ROLLS_DESC .. "\n\n|cffFF0000" .. L.REQUIRES_RELOAD, false, nil, nil, nil, true)
	checkbox("extendedMerchant", L.EXTENDED_MERCHANT_FRAME, L.EXTENDED_MERCHANT_FRAME_DESC .. "\n\n|cffFF0000" .. L.REQUIRES_RELOAD, false, nil, nil, nil, true)
	if app.Retail then
	checkbox("vendorAll", L.DISABLE_MERCHANT_FILTER, L.DISABLE_MERCHANT_FILTER_DESC, true, sync("vendorAll"))
	end
	checkbox("disableMerchantCompare", L.DISABLE_MERCHANT_COMPARE, L.DISABLE_MERCHANT_COMPARE_DESC1 .. "\n" .. L.DISABLE_MERCHANT_COMPARE_DESC2 .. "\n\n|cffFF0000" .. L.REQUIRES_RELOAD, true)

	header(L.WORLD)
	if app.Retail then
	checkbox("candySit", L.HALLOWSEND_NOTRICK, L.HALLOWSEND_NOTRICK_DESC, true)
	end
	if app.Forever then
		checkbox("questSparkles", L.QUEST_SPARKLES, L.QUEST_SPARKLES_DESC1 .. "\n\n|cffFF0000" .. L.QUEST_SPARKLES_DESC2, false, function() app:QuestSparkles(true) end, nil, nil, true)
		checkbox("minimapTarget", L.MINIMAP_TARGET, L.MINIMAP_TARGET_DESC, true, function() app:MinimapTarget(app.Settings.minimapTarget) end, nil, nil, true)
	end

	if app.Retail then
	header(L.SOUND)
	checkbox("queueSound", L.PLAY_QUEUE_SOUND, L.PLAY_QUEUE_SOUND_DESC, false)
	checkbox("readyCheckSound", L.PLAY_READYCHECK_SOUND, L.PLAY_READYCHECK_SOUND_DESC, false)
	checkbox("countdownSound", L.PLAY_COUNTDOWN_SOUND, L.PLAY_COUNTDOWN_SOUND_DESC, false)
	end

	header(L.ADDONS)
	if app.Retail then
	checkbox("handyNotes", L.DISABLE_HANDYNOTES_ALTRMB, L.DISABLE_HANDYNOTES_ALTRMB_DESC .. "\n\n|cffFF0000" .. L.REQUIRES_RELOAD, true)
	end
	checkbox("ahPriceTooltip", L.AH_PRICE_TOOLTIP, L.AH_PRICE_TOOLTIP_DESC1 .. "\n" .. L.AH_PRICE_TOOLTIP_DESC2, true, function() app:HideOribosMessage() end)
end
