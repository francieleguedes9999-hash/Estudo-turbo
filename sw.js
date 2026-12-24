const CACHE = "estudo-turbo-v165";
const APP_SHELL = [
  "./",
  "./index.html",
  "./editais-facil.js",
  "./editais-novos.js",
  "./enem-questoes.js",
  "./militar-questoes.js",
  "./textos-base.js",
  "./materias-corrigidas.js",
  "./videoaulas.js",
  "./provas-completas-1.js",
"./provas-completas-2.js",
"./provas-completas-3.js",
"./provas-completas-4.js",
"./provas-completas-5.js",
"./provas-completas-6.js",
  "./provas-completas.js",
  "./qb-indice-1.js",
  "./qb-indice-2.js",
  "./qb-indice-3.js",
  "./qb-indice-4.js",
  "./qb-indice-5.js",
  "./qb-indice-6.js",
  "./manifest.webmanifest",
  "./icon-192.png",
  "./icon-512.png"
];

self.addEventListener("install", event => {
  event.waitUntil(caches.open(CACHE).then(cache => cache.addAll(APP_SHELL)).then(() => self.skipWaiting()));
});

self.addEventListener("activate", event => {
  event.waitUntil(
    caches.keys().then(keys => Promise.all(keys.filter(k => k !== CACHE).map(k => caches.delete(k))))
      .then(() => self.clients.claim())
  );
});

self.addEventListener("fetch", event => {
  const req = event.request;
  if (req.method !== "GET") return;
  const url = new URL(req.url);
  if (url.origin !== self.location.origin) return;
  event.respondWith(
    fetch(req).then(res => {
      if (res && res.ok) {
        const copy = res.clone();
        caches.open(CACHE).then(cache => cache.put(req, copy));
      }
      return res;
    }).catch(() => caches.match(req).then(cached => cached || caches.match("./index.html")))
  );
});

// Alerta de estudar: toque na notificacao abre o app.
self.addEventListener("notificationclick", event => {
  event.notification.close();
  const url = (event.notification.data && event.notification.data.url) || "./";
  event.waitUntil(
    clients.matchAll({ type: "window", includeUncontrolled: true }).then(list => {
      for (const c of list) { if ("focus" in c) return c.focus(); }
      return clients.openWindow(url);
    })
  );
});

// Push (app fechado): mostra a figurinha do tema + a mensagem quando vierem no aviso.
self.addEventListener("push", event => {
  let d = {};
  try { d = event.data ? event.data.json() : {}; } catch (e) { d = { body: event.data ? event.data.text() : "" }; }
  const figurinha = d.figurinha || d.image || d.icon || null;
  const titulo = d.titulo || d.title || "📚 Hora de estudar!";
  const opts = {
    body: d.corpo || d.body || d.mensagem || "Um tópico já conta! 💪",
    tag: "streak-reminder",
    icon: figurinha || "icon-192.png",
    badge: "icon-192.png",
    renotify: true,
    vibrate: [120, 60, 120],
    data: { url: d.url || "./" },
    actions: [{ action: "estudar", title: "📚 Estudar agora" }]
  };
  if (figurinha) opts.image = figurinha;
  event.waitUntil(self.registration.showNotification(titulo, opts));
});
