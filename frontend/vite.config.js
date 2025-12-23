import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react-swc'
import basicSsl from '@vitejs/plugin-basic-ssl'

export default defineConfig({
  plugins: [
    react(),
    basicSsl() // ✅ HTTPS for camera
  ],
  server: {
    host: true,
    port: 5173,
    https: true,

    // ✅ PROXY FIX (HTTPS frontend → HTTP backend)
    proxy: {
      "/api": {
        target: "http://192.168.84.55:5000",
        changeOrigin: true,
        secure: false,
      },
    },
  },
  ssr: {
    optimizeDeps: {
      include: ['dayjs'],
    },
  },
  build: {
    commonjsOptions: {
      esmExternals: true,
    },
  },
})