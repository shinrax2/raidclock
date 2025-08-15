Hooks:PostHook(HUDManager, "setup", "RaidClock_Setup", function(self)
	local hud_script = managers.hud:script(PlayerBase.INGAME_HUD_FULLSCREEN)
	local panel = hud_script and hud_script.panel
	if alive(panel) and not self._raidclock then
		self._raidclock = RaidClock:new(panel)
	end
end)

Hooks:PostHook(HUDManager, "update", "RaidClock_Update", function(self, t, dt)
	self._raidclock:update(t, dt)
end)