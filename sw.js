self.addEventListener('install', event => {
  console.log('✅ Service Worker installed');
});

self.addEventListener('fetch', event => {
  // يمكن إضافة التخزين لاحقًا
});