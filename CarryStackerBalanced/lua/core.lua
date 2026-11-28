if _G.CarryStackerBalanced then
	return
end

_G.CarryStackerBalanced = {
	stack = {},
	WEIGHTS = {
		light = 0.5,
		coke_light = 0.5,
		medium = 0.75,
		heavy = 1.25,
		very_heavy = 1.75,
		mega_heavy = 2.0,
		being = 1.0
	},
	ARMOR_BONUS = {
		level_5 = 0.15, -- Flak Jacket
		level_6 = 0.25, -- CTV
		level_7 = 0.75  -- ICTV
	}
}

local CSB = _G.CarryStackerBalanced

function CSB:get_bag_weight(carry_id)
	local carry_td = carry_id and tweak_data and tweak_data.carry and tweak_data.carry[carry_id]
	local bag_type = carry_td and carry_td.type
	return (bag_type and self.WEIGHTS[bag_type]) or 1.0
end

function CSB:get_current_weight()
	local total = 0
	local pm = managers.player
	if pm and pm:is_carrying() then
		local data = pm:get_my_carry_data()
		if data and data.carry_id then
			total = total + self:get_bag_weight(data.carry_id)
		end
	end
	for _, item in ipairs(self.stack) do
		total = total + (item.weight or self:get_bag_weight(item.carry_id))
	end
	return total
end

function CSB:get_max_capacity()
	local cap = 1.0
	local pm = managers.player
	if not pm then
		return cap
	end

	local has_transporter_basic = pm:has_category_upgrade("player", "armor_carry_bonus") or pm:has_category_upgrade("carry", "interact_speed_multiplier")
	local has_transporter_aced = pm:has_category_upgrade("carry", "movement_penalty_nullifier") or pm:has_category_upgrade("carry", "throw_distance_multiplier")
	local has_iron_basic = pm:has_category_upgrade("player", "unpierceable_armor")
	local has_iron_aced = pm:has_category_upgrade("player", "armor_full_damage_absorb")

	-- Transporter (pack_mule in Restoration Mod / vanilla)
	if has_transporter_basic then
		cap = cap + 0.25
	end
	if has_transporter_aced then
		cap = cap + 0.25
	end

	-- Iron Man (Restoration Mod: Basic = unpierceable_armor, Aced = armor_full_damage_absorb)
	if has_iron_basic then
		cap = cap + 0.25
	end
	if has_iron_aced then
		cap = cap + 0.25
	end

	-- Heavy Armor equipped (CTV / ICTV / Flak)
	local armor_id = managers.blackmarket and managers.blackmarket:equipped_armor()
	if armor_id and self.ARMOR_BONUS[armor_id] then
		cap = cap + self.ARMOR_BONUS[armor_id]
	end

	-- Full Tank Combo (Transporter Aced + Iron Man Aced + ICTV): allows 2 gold / 2 engines (4.00)
	if has_transporter_aced and has_iron_aced and armor_id == "level_7" then
		cap = cap + 1.25
	end

	return cap
end

function CSB:get_total_bag_count()
	local pm = managers.player
	local active = (pm and pm:is_carrying()) and 1 or 0
	return active + #self.stack
end

function CSB:can_carry(carry_id)
	local pm = managers.player
	if not pm or not pm:is_carrying() then
		return true
	end
	local w = self:get_bag_weight(carry_id)
	local cur = self:get_current_weight()
	local max_cap = self:get_max_capacity()
	return (cur + w) <= (max_cap + 0.001)
end

function CSB:get_speed_multiplier()
	local extra = #self.stack
	if extra <= 0 then
		return 1.0
	end
	return math.max(0.50, 1.0 - (extra * 0.15))
end

function CSB:reset()
	self.stack = {}
end
