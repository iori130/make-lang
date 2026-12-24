const CACHE_NAME = 'make-idle-v1.3.0';
const urlsToCache = [
  './',
  './index.html',
  './manifest.json'
];

// インストール時にキャッシュを作成し、即座に待機状態を解除
self.addEventListener('install', event => {
  self.skipWaiting();
  event.waitUntil(
    caches.open(CACHE_NAME).then(cache => cache.addAll(urlsToCache))
  );
});

// 有効化時に古いバージョンのキャッシュ（v1.1.0 / v1.2.0 など）を自動削除
self.addEventListener('activate', event => {
  event.waitUntil(
    caches.keys()
      .then(cacheNames => Promise.all(
        cacheNames
          .filter(name => name !== CACHE_NAME)
          .map(name => caches.delete(name))
      ))
      .then(() => self.clients.claim())
  );
});

// ネットワーク優先（同一オリジンのみキャッシュ更新、オフライン時は確実にフォールバック）
self.addEventListener('fetch', event => {
  if (event.request.method !== 'GET') return;

  const url = new URL(event.request.url);
  // ブラウザ拡張機能や外部ドメインはキャッシュ対象外にする
  if (url.origin !== self.location.origin) return;

  // .exe などの大容量インストーラーはキャッシュしない（スマホの容量圧迫防止）
  if (url.pathname.endsWith('.exe')) return;

  event.respondWith(
    fetch(event.request)
      .then(response => {
        if (response && response.status === 200 && response.type === 'basic') {
          const clone = response.clone();
          event.waitUntil(
            caches.open(CACHE_NAME).then(cache => cache.put(event.request, clone))
          );
        }
        return response;
      })
      .catch(async () => {
        const cached = await caches.match(event.request);
        if (cached) return cached;
        // クエリ付きアクセス（/?source=pwa等）のオフライン時は index.html を返す
        if (event.request.mode === 'navigate') {
          return caches.match('./index.html');
        }
      })
  );
});
