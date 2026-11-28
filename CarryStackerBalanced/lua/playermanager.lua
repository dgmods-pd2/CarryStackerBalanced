if not _G.CarryStackerBalanced then
	dofile(ModPath .. "lua/core.lua")
end

local CSB = _G.CarryStackerBalanced
local _internal_swap = false

local orig_can_carry = PlayerManager.can_carry
function PlayerManager:can_carry(carry_id)
	if self:is_carrying() then
		return CSB:can_carry(carry_id)
	end
	return orig_can_carry(self, carry_id)
end

local orig_set_carry = PlayerManager.set_carry
function PlayerManager:set_carry(carry_id, carry_multiplier, dye_initiated, has_dye_pack, dye_value_multiplier, position)
	if not _internal_swap and self:is_carrying() then
		local prev = self:get_my_carry_data()
		if prev and prev.carry_id then
			table.insert(CSB.stack, {
				carry_id = prev.carry_id,
				carry_multiplier = prev.carry_multiplier or 1,
				dye_initiated = prev.dye_initiated,
				has_dye_pack = prev.has_dye_pack,
				dye_value_multiplier = prev.dye_value_multiplier,
				weight = CSB:get_bag_weight(prev.carry_id)
			})
		end
	end

	local res = orig_set_carry(self, carry_id, carry_multiplier, dye_initiated, has_dye_pack, dye_value_multiplier, position)

	if managers.hud and managers.hud.csb_update_stack_label then
		managers.hud:csb_update_stack_label()
	end
	return res
end

local orig_clear_carry = PlayerManager.clear_carry
function PlayerManager:clear_carry(...)
	local res = orig_clear_carry(self, ...)

	if not _internal_swap and #CSB.stack > 0 then
		local player = self:player_unit()
		local mov = alive(player) and player:movement()
		local st = mov and mov.current_state_name and mov:current_state_name()
		if st ~= "bleed_out" and st ~= "fatal" and st ~= "arrested" and st ~= "incapacitated" then
			local next_bag = table.remove(CSB.stack)
			if next_bag and next_bag.carry_id then
				_internal_swap = true
				local ok = pcall(
					self.set_carry,
					self,
					next_bag.carry_id,
					next_bag.carry_multiplier,
					next_bag.dye_initiated,
					next_bag.has_dye_pack,
					next_bag.dye_value_multiplier
				)
				_internal_swap = false
				if not ok then
					CSB:reset()
				end
			end
		end
	elseif managers.hud and managers.hud.csb_update_stack_label then
		managers.hud:csb_update_stack_label()
	end

	return res
end

if Hooks then
	Hooks:Add("GameSetupPreExit", "CSB_ClearStackOnExit", function()
		CSB:reset()
	end)
end
