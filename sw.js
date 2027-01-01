const CACHE = "estudo-turbo-v224";
/* Abertura leve: instalar/atualizar nao baixa mais ~20 MB (dados +
   indice) de uma vez; o resto entra no cache conforme o uso. */
const APP_SHELL = [
  "./",
  "./index.html",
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
  /* Indice de questoes: rede primeiro. Cache velho dele ja mostrou
     banco de 88 mil quando o completo era 150.243. */
  if (url.pathname.indexOf("qb-indice-") >= 0) {
    event.respondWith(
      fetch(req).then(res => {
        if (res && res.ok) { const copy = res.clone(); caches.open(CACHE).then(c => c.put(req, copy)); }
        return res;
      }).catch(() => caches.match(req, {ignoreSearch:true}))
    );
    return;
  }
  /* v216: pagina principal rede primeiro (com cache de reserva offline),
     para a versao nova chegar no aparelho sem ficar presa no cache. */
  if (req.mode === "navigate" || url.pathname.endsWith("/index.html") || url.pathname.endsWith("/")) {
    event.respondWith(
      fetch(req).then(res => {
        if (res && res.ok) { const copy = res.clone(); caches.open(CACHE).then(c => c.put("./index.html", copy)); }
        return res;
      }).catch(() => caches.match("./index.html", {ignoreSearch:true}))
    );
    return;
  }
  /* Demais arquivos: cache primeiro, rede em segundo plano. */
  event.respondWith(
    caches.match(req, {ignoreSearch: req.mode === "navigate"}).then(cached => {
      const rede = fetch(req).then(res => {
        if (res && res.ok) {
          const copy = res.clone();
          caches.open(CACHE).then(cache => cache.put(req, copy));
        }
        return res;
      }).catch(() => cached || caches.match("./index.html"));
      return cached || rede;
    })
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
