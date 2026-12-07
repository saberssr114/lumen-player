import { resolve } from 'node:path'
import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

// Browser-only preview of the renderer. The renderer detects that the Electron
// bridge is missing and uses a fully interactive mock Spotify player, which is
// handy for design QA and for taking screenshots. `npm run preview:web`
export default defineConfig({
  root: resolve(__dirname, 'src/renderer'),
  base: './',
  resolve: {
    alias: {
      '@shared': resolve(__dirname, 'src/shared'),
      '@renderer': resolve(__dirname, 'src/renderer/src')
    }
  },
  plugins: [react()],
  server: {
    port: 5182,
    strictPort: true
  }
})
