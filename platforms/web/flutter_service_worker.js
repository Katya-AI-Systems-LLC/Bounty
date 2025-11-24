'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"version.json": "402a89c9717ab774dd2447c21daa03ad",
"index.html": "e2a0c0e3c0c0c0c0c0c0c0c0c0c0c0c0",
"/": "e2a0c0e3c0c0c0c0c0c0c0c0c0c0c0c0",
"main.dart.js": "c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0",
"flutter.js": "f85e6fb742c14a09e000aec7de8e9985",
"favicon.png": "5d2f3ba00f7c3a9a9aa847347f2798f2",
"icons/Icon-192.png": "ac9a411a1cccccccccccccccccccccccc",
"icons/Icon-512.png": "cccccccccccccccccccccccccccccccc",
"manifest.json": "c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0"};

// The application framework files.
const APPLICATION_FRAMEWORK_FILES = ["main.dart.js",
"flutter.js"];

self.addEventListener('activate', function (event) {
  event.waitUntil(deleteTempCache());
});

self.addEventListener('install', function (event) {
  self.skipWaiting();
  event.waitUntil(
    caches.open(CACHE_NAME)
      .then((cache) => {
        return cache.addAll(
          Object.keys(RESOURCES).map((key) => {
            return new Request(key, {'cache': 'reload'});
          })
        );
      })
  );
});

self.addEventListener('fetch', function (event) {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#')) {
    key = '/';
  }
  if (RESOURCES[key]) {
    event.respondWith(caches.open(CACHE_NAME)
      .then((cache) =>  {
        return cache.match(event.request).then((response) => {
          if (response) {
            return response;
          }
          return fetch(event.request).then((response) => {
            cache.put(event.request, response.clone());
            return response;
          });
        })
      })
    );
  }
});

function deleteTempCache() {
  return caches.delete(TEMP);
}

