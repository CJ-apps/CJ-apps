// Service worker da app de Visitas: só recebe notificações push (não guarda nada em cache).
self.addEventListener('install', e => self.skipWaiting());
self.addEventListener('activate', e => e.waitUntil(self.clients.claim()));
self.addEventListener('push', function (event) {
  let d = { title: 'CoreJoint · Visitas', body: '' };
  try { d = event.data.json(); } catch (e) {}
  event.waitUntil(self.registration.showNotification(d.title || 'CoreJoint · Visitas', {
    body: d.body || '', icon: 'icon-192-visitas.png', badge: 'icon-192-visitas.png',
    tag: d.tag || undefined, data: { url: d.url || './CoreJoint_Visitas.html' }
  }));
});
self.addEventListener('notificationclick', function (event) {
  event.notification.close();
  const url = new URL((event.notification.data && event.notification.data.url) || './CoreJoint_Visitas.html', self.registration.scope).href;
  event.waitUntil(clients.matchAll({ type: 'window', includeUncontrolled: true }).then(list => {
    for (const c of list) { if ('focus' in c) return c.focus(); }
    return clients.openWindow(url);
  }));
});
