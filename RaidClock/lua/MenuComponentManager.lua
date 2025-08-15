RaidClockMenu = RaidClockMenu or class(BLTMenu)

function RaidClockMenu:Init(root)
    RaidClock:Load()

    self:Title({
        text = "raidclock_menu_title"
    })

    self:AutoBindNamedControlsBegin()

    self:Toggle({
        name = "show_seconds",
        text = "raidclock_menu_show_seconds",
        value = RaidClock.settings.show_seconds,
        callback = callback(self, self, "show_seconds"),
        auto_select_on_hover = true
    })

    self:Toggle({
        name = "use_ampm",
        text = "raidclock_menu_use_ampm",
        value = RaidClock.settings.use_ampm,
        callback = callback(self, self, "use_ampm"),
        auto_select_on_hover = true
    })

    self:Slider({
        name = "alpha",
        text = "raidclock_menu_alpha",
        value = RaidClock.settings.alpha,
        min = 0.3,
        max = 1,
        value_format = "%.1f",
        callback = callback(self, self, "alpha"),
        desc = "raidclock_menu_alpha_desc",
        auto_select_on_hover = true
    })

    self:Slider({
        name = "y_offset",
        text = "raidclock_menu_y_offset",
        value = RaidClock.settings.y_offset,
        min = 0,
        max = 1080,
        value_format = "%.0f",
        callback = callback(self, self, "y_offset"),
        desc = "raidclock_menu_y_offset_desc",
        auto_select_on_hover = true
    })

    self:Slider({
        name = "x_offset",
        text = "raidclock_menu_x_offset",
        value = RaidClock.settings.x_offset,
        min = 0,
        max = 1920,
        value_format = "%.0f",
        callback = callback(self, self, "x_offset"),
        desc = "raidclock_menu_x_offset_desc",
        auto_select_on_hover = true
    })

    self:AutoBindNamedControlsEnd()

end

function RaidClockMenu:Close()
    RaidClock:Save()
end

function RaidClockMenu:show_seconds(value)
    RaidClock.settings.show_seconds = value
    if managers.hud then
        managers.hud._raidclock.settings.show_seconds = value
        managers.hud._raidclock:_build_time_format()
    end
end

function RaidClockMenu:use_ampm(value)
    RaidClock.settings.use_ampm = value
    if managers.hud then
        managers.hud._raidclock.settings.use_ampm = value
        managers.hud._raidclock:_build_time_format()
    end
end

function RaidClockMenu:alpha(value)
    RaidClock.settings.alpha = value
    if managers.hud then
        managers.hud._raidclock.settings.alpha = value
        managers.hud._raidclock._panel:set_alpha(value)
    end
end

function RaidClockMenu:y_offset(value)
    RaidClock.settings.y_offset = value
    if managers.hud then
        managers.hud._raidclock.settings.y_offset = value
        managers.hud._raidclock:_position_text()
    end
end

function RaidClockMenu:x_offset(value)
    RaidClock.settings.x_offset = value
    if managers.hud then
        managers.hud._raidclock.settings.x_offset = value
        managers.hud._raidclock:_position_text()
    end
end

Hooks:Add("MenuComponentManagerInitialize", "RaidClock.MenuComponentManagerInitialize", function(self)
	RaidMenuHelper:CreateMenu({
		name = "RaidClock_options",
		name_id = "raidclock_menu_title",
		inject_list = "blt_options",
        icon = "comm_wheel_wait",
		class = RaidClockMenu
	})
end)