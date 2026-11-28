if not _G.CarryStackerBalanced then
	dofile(ModPath .. "lua/core.lua")
end

local CSB = _G.CarryStackerBalanced

local orig_get_max_walk_speed = PlayerCarry._get_max_walk_speed
function PlayerCarry:_get_max_walk_speed(...)
	local speed = orig_get_max_walk_speed(self, ...)
	return speed * CSB:get_speed_multiplier()
end
