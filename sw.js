/* Service worker : fonctionnement hors-ligne (cache de l'application uniquement, aucune donnée personnelle)
   - La page (index.html) : réseau d'abord, pour avoir toujours la dernière version ; cache si hors-ligne.
   - Icônes, manifeste et voix (voice/*.mp3) : cache d'abord. */
const CACHE = 'sangle-v25';
const ASSETS = ['./', './index.html', './manifest.webmanifest', './icon.svg', './icon-192.png', './icon-512.png', './apple-touch-icon.png'];

self.addEventListener('install', e => {
  e.waitUntil(caches.open(CACHE).then(async c => {
    await Promise.all(ASSETS.map(a => c.add(new Request(a, { cache: 'reload' })).catch(() => null)));
    try {   // fichiers de la voix, pour que le guidage vocal marche hors-ligne
      const list = await (await fetch('./voice/list.json', { cache: 'reload' })).json();
      await Promise.all(list.map(h => c.add('./voice/' + h + '.mp3').catch(() => null)));
    } catch (err) { /* ignore */ }
  }).then(() => self.skipWaiting()));
});
self.addEventListener('activate', e => {
  e.waitUntil(caches.keys().then(keys => Promise.all(keys.filter(k => k !== CACHE).map(k => caches.delete(k)))).then(() => self.clients.claim()));
});
self.addEventListener('fetch', e => {
  const req = e.request;
  if (req.method !== 'GET' || new URL(req.url).origin !== self.location.origin) return;
  const isPage = req.mode === 'navigate' || /\/(index\.html)?$/.test(new URL(req.url).pathname);
  if (isPage) {
    e.respondWith(
      fetch(req, { cache: 'no-store' }).then(res => {
        if (res && res.ok) { const copy = res.clone(); caches.open(CACHE).then(c => c.put('./index.html', copy)); }
        return res;
      }).catch(() => caches.match('./index.html').then(r => r || caches.match('./')))
    );
    return;
  }
  e.respondWith(
    caches.match(req, { ignoreSearch: true }).then(hit => hit || fetch(req).then(res => {
      if (res && res.ok) { const copy = res.clone(); caches.open(CACHE).then(c => c.put(req, copy)); }
      return res;
    }).catch(() => Response.error()))
  );
});
