_G.RaidClock = _G.RaidClock or class()
RaidClock.path = ModPath
RaidClock.data_path = SavePath .. "RaidClock.json"
RaidClock.default_settings = {
    show_seconds = true,
    alpha = 1,
    use_ampm = false,
    y_offset = 0,
    x_offset = 0,
}
RaidClock.settings = clone(RaidClock.default_settings)

function RaidClock:init(panel)
    self:Load()

    self:_build_time_format()
    self.pos ={
        x = panel:right(),
        y = panel:top()
    }
    self._panel = panel:panel({
		layer = 100,
		w = 100,
		h = 20,
        alpha = self.settings.alpha
	})
    self._label = self._panel:text({
        text = "meow",
        font = Utils.GetFontBySize("din_compressed_outlined", 22),
        color = Color.white
    })
    self:_position_text()
end

function RaidClock:update(t, dt)
    self._label:set_text(tostring(os.date(self._time_format)))
end

function RaidClock:Load()
    local file = io.open(self.data_path, "r")
	if file then
		local options = json.decode(file:read("*all"))
		for key, ops in pairs(options) do
			self.settings[key] = ops
		end
		file:close()
	end
end

function RaidClock:Save()
    local file = io.open(self.data_path, "w+")
	if file then
		file:write(json.encode(self.settings))
		file:close()
	end
end

function RaidClock:_build_time_format()
    local s = ""
    if self.settings.use_ampm then
        s = s .. "%I:%M"
    else
        s = s .. "%H:%M"
    end
    if self.settings.show_seconds then
        s = s .. ":%S"
    end
    if self.settings.use_ampm then
        s = s .. " %p"
    end
    self._time_format = s
end

function RaidClock:_position_text()
    self._panel:set_center(self.pos.x - 40 - self.settings.x_offset, self.pos.y + 15 + self.settings.y_offset)
end
