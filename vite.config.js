import { defineConfig } from 'vite';
import sass from 'sass';
import ViteRestart from 'vite-plugin-restart';
import inject from "@rollup/plugin-inject";

export default ({ command }) => ({
    base: command === 'serve' ? '' : '/dist/',
    publicDir: 'src/public',
    build: {
        outDir: 'web/dist/',
        emptyOutDir: true,
        sourcemap: true,
        manifest: 'manifest.json',
        minify: 'esbuild',
        rollupOptions: {
            input: {
                index: './src/index.js',
            },
            output: {
                dir: 'web/dist/',
            }
        },
    },
    server: {
        fs: {
          strict: false
        },
        host: host,
        origin: process.env.VITE_ORIGIN || `http://localhost:${port}`,
        port: port,
        strictPort: false,
        cors: true,
		headers: {
			"Access-Control-Allow-Origin": "*",
		},
		allowedHosts: true
    },
    plugins: [
        inject({   // => that should be first under plugins array
            $: 'jquery',
            jQuery: 'jquery',
        }),
        ViteRestart({
            reload: [
                'templates/**/*'
            ]
        }),
    ]
});