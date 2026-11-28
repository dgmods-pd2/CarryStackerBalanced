if not _G.CarryStackerBalanced then
	dofile(ModPath .. "lua/core.lua")
end

local CSB = _G.CarryStackerBalanced

local function csb_check_carry_blocked(self, player, orig_fn)
	if player == managers.player:player_unit() and self._tweak_data and self._tweak_data.blocked_hint == "carry_block" then
		local cid = self._tweak_data.carry_id or (alive(self._unit) and self._unit:carry_data() and self._unit:carry_data():carry_id())
		return not CSB:can_carry(cid)
	end
	return orig_fn(self, player)
end

local orig_base_interact_blocked = BaseInteractionExt._interact_blocked
function BaseInteractionExt:_interact_blocked(player)
	return csb_check_carry_blocked(self, player, orig_base_interact_blocked)
end

if UseInteractionExt and UseInteractionExt._interact_blocked and UseInteractionExt._interact_blocked ~= BaseInteractionExt._interact_blocked then
	local orig_use_interact_blocked = UseInteractionExt._interact_blocked
	function UseInteractionExt:_interact_blocked(player)
		return csb_check_carry_blocked(self, player, orig_use_interact_blocked)
	end
end

local orig_carry_interact_blocked = CarryInteractionExt._interact_blocked
function CarryInteractionExt:_interact_blocked(player)
	if player == managers.player:player_unit() then
		local cid = alive(self._unit) and self._unit:carry_data() and self._unit:carry_data():carry_id()
		return not CSB:can_carry(cid)
	end
	return orig_carry_interact_blocked(self, player)
end
