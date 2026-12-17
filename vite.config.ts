import react from '@vitejs/plugin-react'
import { defineConfig, loadEnv } from 'vite'
import { VitePWA } from 'vite-plugin-pwa'

function audioCaching(mode: string) {
  const { VITE_SUPABASE_URL } = loadEnv(mode, '.', 'VITE_')
  if (!VITE_SUPABASE_URL) return []
  const origin = new URL(VITE_SUPABASE_URL).origin.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')
  return [{
    urlPattern: new RegExp(`^${origin}/storage/v1/object/public/audio/[a-z0-9-]+\\.mp3$`),
    handler: 'CacheFirst' as const,
    options: {
      cacheName: 'faisca-audio',
      rangeRequests: true,
      cacheableResponse: { statuses: [200] },
      expiration: { maxEntries: 30 },
    },
  }]
}

export default defineConfig(({ mode }) => ({
  // Fixed port: Supabase only sends Google sign-ins back to allowlisted URLs.
  server: { port: 5173, strictPort: true },
  preview: { port: 4173, strictPort: true },
  plugins: [
    react(),
    VitePWA({
      injectRegister: false,
      registerType: 'autoUpdate',
      manifest: {
        id: '/',
        name: 'Faísca',
        short_name: 'Faísca',
        description: 'Ideias de livros, pensadores e curiosidades do dia a dia.',
        display: 'standalone',
        orientation: 'portrait',
        background_color: '#15120F',
        theme_color: '#15120F',
        start_url: '/',
        scope: '/',
        lang: 'pt-BR',
        shortcuts: [
          { name: 'Abrir o feed', url: '/feed', icons: [{ src: '/icons/faisca-192.png', sizes: '192x192' }] },
          { name: 'Abrir a biblioteca', url: '/biblioteca', icons: [{ src: '/icons/faisca-192.png', sizes: '192x192' }] },
        ],
        icons: [
          { src: '/icons/faisca-192.png', sizes: '192x192', type: 'image/png', purpose: 'any' },
          { src: '/icons/faisca-512.png', sizes: '512x512', type: 'image/png', purpose: 'any' },
          { src: '/icons/faisca-maskable-512.png', sizes: '512x512', type: 'image/png', purpose: 'maskable' },
        ],
      },
      workbox: {
        globPatterns: ['**/*.{js,css,html,svg,woff2,json}', 'icons/*.png'],
        navigateFallback: 'index.html',
        cleanupOutdatedCaches: true,
        // Card images (public/cards) stay out of the precache; keep the ones already seen for offline reading.
        runtimeCaching: [{
          urlPattern: ({ url, sameOrigin }) => sameOrigin && url.pathname.startsWith('/cards/'),
          handler: 'CacheFirst',
          options: {
            cacheName: 'faisca-card-images',
            expiration: { maxEntries: 300, maxAgeSeconds: 60 * 60 * 24 * 60 },
            cacheableResponse: { statuses: [0, 200] },
          },
        }, ...audioCaching(mode)],
        // The app registers the worker itself and prompts after activation.
        clientsClaim: true,
        skipWaiting: true,
      },
    }),
  ],
}))
