# Notificações push (Visitas)
- `migracao_1_base.sql` – tabelas, categorias (extensíveis), gatilhos de NC/equipamentos/visitas/bloqueios, RPCs da app.
- `visitas-notificar.ts` – Edge Function que envia a fila (Web Push). Lê chaves VAPID e segredo de `cj_notif_config`.
- Jobs pg_cron: `visitas_notif_enviar` (cada minuto), `visitas_notif_diario` (08:00 Lisboa), `visitas_notif_sistema` (hora a hora).
- Nova categoria de NC: inserir em `cj_notif_categorias` e chamar `cj_notif_enfileirar(cat, título, corpo, destinatários[], dedupe)` no gatilho respetivo.
- As chaves não estão neste repositório (inserir `vapid_public`, `vapid_private`, `segredo` em `cj_notif_config`).

## Organização (lojas por GOP)
- Tabela `cj_lojas_gop` é a fonte única; a app lê-a no login e quando volta a abrir.
- RPC `cj_organizacao_guardar(pin, regiao, mapa)`: só dentro da região da CROP; guarda histórico em `cj_organizacao_log`. PINs da CROP em `cj_notif_config.crop_pins` (provisório até os PINs passarem para a base de dados).

## GOPs e PINs no servidor (v23)
- Tabela `cj_gops` (PIN com hash bcrypt, falhas, bloqueio). Login por `cj_login`; 3 falhas bloqueiam o GOP até a CROP desbloquear (`cj_gop_desbloquear`); CROP: 5 falhas = 15 min.
- `cj_gop_criar` (gera PIN), `cj_gop_novo_pin`, `cj_pin_alterar`, `cj_organizacao_guardar2`.
- Os PINs iniciais NÃO estão neste repositório.
