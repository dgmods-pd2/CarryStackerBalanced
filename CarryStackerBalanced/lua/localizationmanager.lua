Hooks:PostHook(LocalizationManager, "init", "CSB_AppendSkillDescriptions", function(self)
	local additions = {
		menu_transporter_beta_desc_sc = "\n\n[Carry Stacker] +0.25 de capacidade no Basic e +0.25 no Aced. Combo completo com Iron Man Aced + ICTV libera 2 ouros ou 2 motores.",
		menu_juggernaut_beta_desc_sc = "\n\n[Carry Stacker] Armaduras pesadas aumentam a carga (Flak +0.15 / CTV +0.25 / ICTV +0.75).",
		menu_iron_man_desc_sc = "\n\n[Carry Stacker] +0.25 no Basic e +0.25 no Aced. Combo completo com Transporter Aced + ICTV libera 2 ouros ou 2 motores.",
		menu_iron_man_beta_desc_sc = "\n\n[Carry Stacker] +0.25 no Basic e +0.25 no Aced. Combo completo com Transporter Aced + ICTV libera 2 ouros ou 2 motores."
	}
	for id, extra in pairs(additions) do
		local existing = self._custom_localizations and self._custom_localizations[id]
		if type(existing) == "string" and not existing:find("Carry Stacker", 1, true) then
			self:add_localized_strings({ [id] = existing .. extra })
		end
	end
end)
