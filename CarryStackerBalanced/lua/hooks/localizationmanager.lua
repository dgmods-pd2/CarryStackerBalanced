local key = ModPath .. "\t" .. RequiredScript
if _G[key] then return else _G[key] = true end

local CSB_SKILL_NOTES = {
	menu_transporter_beta_desc_sc = {
		pt = "\n\n#{skill_color}#[CarryStacker]##\nBÁSICO: +0.25 de capacidade de bolsas.\nÁS: +0.25 adicional (+0.50 total). Sinergia: +0.50 com CTV (+ À Prova de Balas Ás) ou +1.25 com ICTV (+ Homem de Ferro Ás).",
		en = "\n\n#{skill_color}#[CarryStacker]##\nBASIC: +0.25 bag carry capacity.\nACE: +0.25 additional (+0.50 total). Synergy: +0.50 with CTV (+ Bulletproof Aced) or +1.25 with ICTV (+ Iron Man Aced)."
	},
	menu_juggernaut_beta_desc_sc = {
		pt = "\n\n#{skill_color}#[CarryStacker]##\nBÁSICO: +0.25 de capacidade de bolsas.\nÁS: +0.25 adicional (+0.50 total). Sinergia: +1.25 usando ICTV (+0.75 do colete) com Transportador Ás.",
		en = "\n\n#{skill_color}#[CarryStacker]##\nBASIC: +0.25 bag carry capacity.\nACE: +0.25 additional (+0.50 total). Synergy: +1.25 with ICTV (+0.75 armor bonus) and Transporter Aced."
	},
	menu_iron_man_desc_sc = {
		pt = "\n\n#{skill_color}#[CarryStacker]##\nBÁSICO: +0.25 de capacidade de bolsas.\nÁS: +0.50 adicional (+0.75 total), ou +0.75 adicional (+1.00 total) usando CTV (+0.25 do colete) com Transportador Ás.",
		en = "\n\n#{skill_color}#[CarryStacker]##\nBASIC: +0.25 bag carry capacity.\nACE: +0.50 additional (+0.75 total), or +0.75 additional (+1.00 total) with CTV (+0.25 armor bonus) and Transporter Aced."
	},
	menu_transporter_beta_desc = {
		pt = "\n\n[CarryStacker]\nBásico: +0.25 de capacidade de bolsas. Ás: +0.25 adicional (+0.50 total) + sinergia com CTV/ICTV.",
		en = "\n\n[CarryStacker]\nBasic: +0.25 bag carry capacity. Ace: +0.25 additional (+0.50 total) + CTV/ICTV synergy."
	},
	menu_juggernaut_beta_desc = {
		pt = "\n\n[CarryStacker]\nBásico: +0.25 de capacidade de bolsas. Ás: +0.25 adicional (+0.50 total) + sinergia com ICTV (+1.25).",
		en = "\n\n[CarryStacker]\nBasic: +0.25 bag carry capacity. Ace: +0.25 additional (+0.50 total) + ICTV synergy (+1.25)."
	},
	menu_iron_man_desc = {
		pt = "\n\n[CarryStacker]\nBásico: +0.25 de capacidade de bolsas. Ás: +0.50 adicional (+0.75 total), ou +0.75 adicional com CTV + Transportador Ás.",
		en = "\n\n[CarryStacker]\nBasic: +0.25 bag carry capacity. Ace: +0.50 additional (+0.75 total), or +0.75 additional with CTV + Transporter Aced."
	}
}

local csb_original_localization_text = LocalizationManager.text
function LocalizationManager:text(string_id, macros)
	local result = csb_original_localization_text(self, string_id, macros)
	local note = string_id and CSB_SKILL_NOTES[string_id]
	if note and type(result) == "string" then
		local is_pt = result:find("BÁSICO:", 1, true) ~= nil
			or (SystemInfo and SystemInfo:language():key() == Idstring("portuguese"):key())
		return result .. (is_pt and note.pt or note.en)
	end
	return result
end
