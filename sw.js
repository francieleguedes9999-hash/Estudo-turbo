const CACHE = "estudo-turbo-v134";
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
