# Changelog — CarryStackerBalanced [DG Fork]

## [1.0.0] - 2026-11-27
### Adicionado
- **Empilhamento de Bolsas Balanceado (`lua/core.lua`, `lua/playermanager.lua`):**
  - Capacidade base: `1.0` (1 bolsa de qualquer peso, igual ao vanilla).
  - **Transporter (`pack_mule`):** `+0.5` no Basic e `+0.5` no Aced.
  - **Armadura Pesada + Juggernaut:** Flak Jacket (`+0.25`), CTV (`+0.50`), ICTV (`+1.00`).
  - **Iron Man (`player_unpierceable_armor`):** `+0.50` extra.
  - Pesos por categoria: `light = 0.5`, `medium = 0.75`, `heavy = 1.25`, `very_heavy = 1.75`, `being = 1.0`.
- **Penalidade Real de Velocidade (`lua/playercarry.lua`):** Cada bolsa extra na pilha aplica `-12%` de velocidade de movimento (mínimo `55%`).
- **Indicador no HUD (`lua/hudtemp.lua`):** Exibe `(x2)`, `(x3)` no nome da bolsa no HUD sem conflitar com o VanillaHUD Plus.
- **Legendas integradas ao Restoration Mod (`lua/localizationmanager.lua`):** Anexa a descrição do bônus direto nas skills do Restoration Mod.
- **Auto-Updater SuperBLT:** Configurado em `dgmods-pd2/CarryStackerBalanced`.
