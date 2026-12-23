// Edge Function: visitas-notificar
// Esvazia a fila cj_notif_fila e envia push (Web Push) para os telemóveis subscritos.
// Chaves VAPID e segredo ficam na tabela cj_notif_config (sem acesso para anon).
import { createClient } from "npm:@supabase/supabase-js@2";
import webpush from "npm:web-push@3.6.7";

Deno.serve(async (req) => {
  const db = createClient(Deno.env.get("SUPABASE_URL")!, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!);
  const { data: cfgRows } = await db.from("cj_notif_config").select("chave,valor");
  const cfg: Record<string, string> = Object.fromEntries((cfgRows || []).map((r: any) => [r.chave, r.valor]));
  if (!cfg.segredo || req.headers.get("x-segredo") !== cfg.segredo) return new Response("no", { status: 401 });
  webpush.setVapidDetails("mailto:crmsgomes@gmail.com", cfg.vapid_public, cfg.vapid_private);

  const { data: fila } = await db.from("cj_notif_fila").select("*").is("enviada_em", null).lt("tentativas", 3).order("id").limit(100);
  let enviados = 0, falhas = 0, removidos = 0;
  for (const n of fila || []) {
    const { data: subs } = await db.from("cj_visitas_push").select("*").in("quem", n.quem);
    const alvo = (subs || []).filter((s: any) => (s.prefs || {})[n.categoria] !== false);
    const payload = JSON.stringify({ title: n.titulo, body: n.corpo, url: n.url, tag: n.categoria + ":" + n.id });
    for (const s of alvo) {
      try {
        await webpush.sendNotification({ endpoint: s.endpoint, keys: { p256dh: s.p256dh, auth: s.auth } }, payload, { TTL: 86400 });
        enviados++;
      } catch (e: any) {
        if (e.statusCode === 404 || e.statusCode === 410) { await db.from("cj_visitas_push").delete().eq("id", s.id); removidos++; }
        else falhas++;
      }
    }
    await db.from("cj_notif_fila").update({
      enviada_em: new Date().toISOString(), tentativas: (n.tentativas || 0) + 1,
      resultado: `${alvo.length} dest.`,
    }).eq("id", n.id);
  }
  return new Response(JSON.stringify({ fila: (fila || []).length, enviados, falhas, removidos }), { headers: { "content-type": "application/json" } });
});
