local master_IntimitateInteractionExt_interact_blocked = IntimitateInteractionExt._interact_blocked
local master_CarryInteractionExt_interact_blocked = CarryInteractionExt._interact_blocked
local master_CarryInteractionExt_can_select = CarryInteractionExt.can_select
local master_BaseInteractionExt_interact_blocked = BaseInteractionExt._interact_blocked

local function is_local_player(unit)
	local local_player = managers.player and managers.player:player_unit()
	return not alive(unit) or not alive(local_player) or unit == local_player
end

function BaseInteractionExt:_interact_blocked(player)
	if not is_local_player(player) then
		return master_BaseInteractionExt_interact_blocked(self, player)
	end
	if BLT_CarryStacker:GetModState() ~= BLT_CarryStacker.STATES.DISABLED and self._tweak_data and (self._tweak_data.blocked_hint == "carry_block" or self._tweak_data.carry_id ~= nil) then
		local cid = self._tweak_data.carry_id or (alive(self._unit) and self._unit:carry_data() and self._unit:carry_data():carry_id())
		return not managers.player:can_carry(cid)
	end
	return master_BaseInteractionExt_interact_blocked(self, player)
end

function IntimitateInteractionExt:_interact_blocked(player)
	if not is_local_player(player) then
		return master_IntimitateInteractionExt_interact_blocked(self, player)
	end
	local logger = BLT_CarryStacker.Log
	logger("Called IntimitateInteractionExt:_interact_blocked")
	if BLT_CarryStacker:GetModState() == BLT_CarryStacker.STATES.DISABLED then
		return  BLT_CarryStacker.DoMasterFunction(false, 
			master_IntimitateInteractionExt_interact_blocked, self, player)
	end

	if self.tweak_data == "corpse_dispose" then
		logger("The interaction is corpse_dispose")
		if managers.player:chk_body_bags_depleted() then
			logger("The player is out of body bags. The " ..
				"interaction is blocked")
			return true, nil, "body_bag_limit_reached"
		end
		logger("Checking whether the player can carry the body")
		local result = not managers.player:can_carry("person")
		logger("The interaction is blocked: " .. tostring(result))
		return result
	end
	logger("The interaction is not corpse_dispose. Using " ..
		"master function")
	local result = master_IntimitateInteractionExt_interact_blocked(self, player)
	logger("The master's function result is " .. tostring(result))
	return result
end

function CarryInteractionExt:_interact_blocked(player)
	if not is_local_player(player) then
		return master_CarryInteractionExt_interact_blocked(self, player)
	end
	local logger = BLT_CarryStacker.Log
	logger("Called CarryInteractionExt:_interact_blocked")
	if BLT_CarryStacker:GetModState() == BLT_CarryStacker.STATES.DISABLED then
		return  BLT_CarryStacker.DoMasterFunction(false, 
			master_CarryInteractionExt_interact_blocked, self, player)
	end

	logger("Checking whether the player can carry the bag")
	local result = not managers.player:can_carry(self._unit:carry_data():carry_id())
	logger("The interacion is blocked: " .. tostring(result))
	return result
end

function CarryInteractionExt:can_select(player)
	if not is_local_player(player) then
		return master_CarryInteractionExt_can_select(self, player)
	end
	local logger = BLT_CarryStacker.RLog
	logger("Request to check whether the player can select a bag")
	if BLT_CarryStacker:GetModState() ~= BLT_CarryStacker.STATES.ENABLED then
		return  BLT_CarryStacker.DoMasterFunction(true, 
			master_CarryInteractionExt_can_select, self, player)
	end

	logger("Calling super's can select")
	local result = CarryInteractionExt.super.can_select(self, player)
		and managers.player:can_carry(self._unit:carry_data():carry_id(),
			logger)
	logger("The super's can_select result is: " .. tostring(result))
	return result
end
