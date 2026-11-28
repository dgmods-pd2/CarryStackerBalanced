# Changelog — CarryStackerBalanced [DG Fork]

## [2.0.0] - 2026-11-28
### Refatorado
- **Base migrada para `enragedpixel/Carry-Stacker-Reloaded` (v1.10.4):** Substituído o núcleo experimental pelo código validado do *Carry Stacker Reloaded* (incluindo `CarryInteractionExt:can_select`, `IntimitateInteractionExt:_interact_blocked`, `antianticheat.lua` e `PlayerManager:drop_carry`).
- **Regra balanceada por Skills e Armadura preservada (`lua/bltcs_methods.lua`):**
  - Base: `1.0` | Transporter: `+0.25` Basic / `+0.25` Aced | Iron Man: `+0.25` Basic / `+0.25` Aced | Armaduras: Flak `+0.15`, CTV `+0.25`, ICTV `+0.75`.
  - Combo completo (`Transporter Aced + Iron Man Aced + ICTV`): `4.00` (permite 2 ouros ou 2 motores).
  - Suporte também a pilhas de loot (`BaseInteractionExt:_interact_blocked` em `lua/hooks/interactionext.lua`).

## [1.0.6] - 2026-11-28
### Corrigido
- **Detecção de `player == nil` e prioridade de carregamento (`lua/interactionext.lua`, `mod.txt`):**
  - Quando o motor chama `_interact_blocked(nil)`, agora trata corretamente como jogador local e também verifica `self._tweak_data.carry_id ~= nil` além de `blocked_hint == "carry_block"`.
  - Prioridade alterada para `-5` para carregar depois de `VanillaHUD Plus`, `Keepers` e `Restoration Mod`.

## [1.0.5] - 2026-11-28
### Corrigido
- **Segurança no swap da pilha (`lua/playermanager.lua`):** `clear_carry` agora protege a troca com `pcall` (impedindo que `_internal_swap` fique travado em `true` após qualquer erro) e evita forçar estado `'carry'` se o jogador estiver caído/preso.

## [1.0.4] - 2026-11-28
### Corrigido
- **Interação bloqueada ao carregar bolsa (`lua/interactionext.lua`):** `BaseInteractionExt` / `UseInteractionExt` (usados por pilhas de dinheiro, ouro, joias, cocaína, etc.) checavam `managers.player:is_carrying()` diretamente em `_interact_blocked` em vez de `can_carry()`. Adicionado hook em `lib/units/interactions/interactionext` para liberar a interação respeitando o limite de peso/capacidade do `CarryStackerBalanced`.

## [1.0.3] - 2026-11-28
### Balanceado
- **Sinergia Combo Completo (`Transporter Aced + Iron Man Aced + ICTV`):** Atinge capacidade `4.00`, permitindo carregar **2 ouros (`2.50`)** ou **2 motores (`3.50`/`4.00`)**.
- Builds parciais continuam limitadas (`Transporter Aced + CTV = 1.75`, `Iron Man Aced + ICTV` sem Transporter `= 2.25`), sem liberar 2 ouros/motores.

## [1.0.2] - 2026-11-27
### Balanceado
- **Iron Man dividido em Basic e Aced (`lua/core.lua`):** Agora concede `+0.10` no Basic (`player_unpierceable_armor`) e `+0.15` no Aced (`player_armor_full_damage_absorb`), exigindo o Aced para atingir `1.75` com ICTV (1 pesada + 1 leve).

## [1.0.1] - 2026-11-27
### Balanceado
- **Redução dos bônus de capacidade (`lua/core.lua`):**
  - **Transporter:** `+0.25` Basic / `+0.25` Aced (total `+0.50`).
  - **Iron Man:** `+0.25`.
  - **Armaduras:** Flak `+0.15`, CTV `+0.25`, ICTV `+0.50` (teto máximo `2.25` com combo completo — impede carregar 2 ouros ao mesmo tempo).
- **Penalidade de velocidade:** Aumentada de `-12%` para `-15%` por bolsa extra (mínimo `50%`).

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
