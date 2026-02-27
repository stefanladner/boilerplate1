<?php declare(strict_types=1);

use craft\helpers\App;

// Vite-Port aus .env lesen (Standard: 5173)
$vitePort = App::env('VITE_PORT') ?: '5173';
$primarySiteUrl = App::env('PRIMARY_SITE_URL');
$baseUrl = preg_replace('/:\d+/', '', $primarySiteUrl);

return [
    'useDevServer' => App::env('ENVIRONMENT') === 'dev' || App::env('CRAFT_ENVIRONMENT') === 'dev',
    'manifestPath' => '@webroot/dist/manifest.json',
    'devServerInternal' => "http://localhost:{$vitePort}/",
    'devServerPublic' => "{$baseUrl}:{$vitePort}",
    'serverPublic' => $primarySiteUrl . '/dist/',
    'checkDevServer' => true,
    // 'criticalPath' => '@webroot/dist/criticalcss',
    // 'criticalSuffix' =>'_critical.min.css',
];