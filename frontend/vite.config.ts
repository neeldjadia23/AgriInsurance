import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

export default defineConfig({
  plugins: [react()],
  server: {
    port: 3000,
    proxy: {
      '/api/auth': {
        target: 'http://localhost:8001',
        changeOrigin: true,
      },
      '/api/dashboard': {
        target: 'http://localhost:8082',
        changeOrigin: true,
      },
      '/api/policies': {
        target: 'http://localhost:8082',
        changeOrigin: true,
      },
      '/api/filter-options': {
        target: 'http://localhost:8082',
        changeOrigin: true,
      },
      '/api/overview': {
        target: 'http://localhost:8082',
        changeOrigin: true,
      },
    },
  },
});
