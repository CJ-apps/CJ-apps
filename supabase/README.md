# Notificações push (Visitas)
- `migracao_1_base.sql` – tabelas, categorias (extensíveis), gatilhos de NC/equipamentos/visitas/bloqueios, RPCs da app.
- `visitas-notificar.ts` – Edge Function que envia a fila (Web Push). Lê chaves VAPID e segredo de `cj_notif_config`.
- Jobs pg_cron: `visitas_notif_enviar` (cada minuto), `visitas_notif_diario` (08:00 Lisboa), `visitas_notif_sistema` (hora a hora).
- Nova categoria de NC: inserir em `cj_notif_categorias` e chamar `cj_notif_enfileirar(cat, título, corpo, destinatários[], dedupe)` no gatilho respetivo.
- As chaves não estão neste repositório (inserir `vapid_public`, `vapid_private`, `segredo` em `cj_notif_config`).
