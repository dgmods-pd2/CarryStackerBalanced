if not _G.CarryStackerBalanced then
	dofile(ModPath .. "lua/core.lua")
end

local CSB = _G.CarryStackerBalanced

Hooks:PostHook(HUDTemp, "show_carry_bag", "CSB_ShowCarryStackCount", function(self, carry_id, value)
	local bag_panel = self._temp_panel and self._temp_panel:child("bag_panel")
	local bag_text = bag_panel and bag_panel:child("bag_text")
	if alive(bag_text) then
		local count = CSB:get_total_bag_count()
		if count > 1 then
			local cur_txt = bag_text:text()
			if not cur_txt:match("%(x%d+%)") then
				bag_text:set_text(string.format("%s (x%d)", cur_txt, count))
			end
		end
	end
end)

if HUDManager then
	function HUDManager:csb_update_stack_label()
		local temp = self._hud_temp
		if temp and temp._temp_panel then
			local pm = managers.player
			local data = pm and pm:get_my_carry_data()
			if data and data.carry_id then
				local bag_panel = temp._temp_panel:child("bag_panel")
				local bag_text = bag_panel and bag_panel:child("bag_text")
				if alive(bag_text) then
					local carry_td = tweak_data.carry and tweak_data.carry[data.carry_id]
					local base_name = carry_td and managers.localization:text(carry_td.name_id) or ""
					local count = CSB:get_total_bag_count()
					if count > 1 then
						bag_text:set_text(string.format("%s (x%d)", utf8.to_upper(base_name), count))
					else
						bag_text:set_text(utf8.to_upper(base_name))
					end
				end
			end
		end
	end
end
