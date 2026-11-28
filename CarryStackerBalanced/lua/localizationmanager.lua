Hooks:PostHook(LocalizationManager, "init", "CSB_AppendSkillDescriptions", function(self)
	local additions = {
		menu_transporter_beta_desc_sc = "\n\n[Carry Stacker] +0.5 de capacidade de carga no Basic e +0.5 no Aced (permite carregar multiplas bolsas leves/medias).",
		menu_juggernaut_beta_desc_sc = "\n\n[Carry Stacker] Usar armaduras pesadas (Flak/CTV/ICTV) aumenta sua capacidade de carregar multiplas bolsas.",
		menu_iron_man_desc_sc = "\n\n[Carry Stacker] +0.5 de capacidade extra para carregar multiplas bolsas com builds de armadura.",
		menu_iron_man_beta_desc_sc = "\n\n[Carry Stacker] +0.5 de capacidade extra para carregar multiplas bolsas com builds de armadura."
	}
	for id, extra in pairs(additions) do
		local existing = self._custom_localizations and self._custom_localizations[id]
		if type(existing) == "string" and not existing:find("Carry Stacker", 1, true) then
			self:add_localized_strings({ [id] = existing .. extra })
		end
	end
end)
