<?php
/**
 * General Configuration
 *
 * All of your system's general configuration settings go in here. You can see a
 * list of the available settings in vendor/craftcms/cms/src/config/GeneralConfig.php.
 *
 * @see \craft\config\GeneralConfig
 */

use craft\config\GeneralConfig;
use craft\helpers\App;


return GeneralConfig::create()
    ->isSystemLive(App::env('IS_SYSTEM_LIVE') ?? true)
    ->devMode(App::env('DEV_MODE') ?? false)
    ->allowAdminChanges(App::env('ALLOW_ADMIN_CHANGES') ?? false)
    ->disallowRobots(App::env('DISALLOW_ROBOTS') ?? false)
    ->cpTrigger(App::env('CP_TRIGGER') ?? 'admin')
    ->allowUpdates(App::env('ALLOW_UPDATES') ?? true)
    ->timezone(App::env('TIMEZONE') ?? 'Europe/Zurich')
    ->errorTemplatePrefix('_exceptions/')
    ->enableGql(0)
    ->convertFilenamesToAscii(1)
    ->limitAutoSlugsToAscii(1)
    ->autoLoginAfterAccountActivation(1)
    ->omitScriptNameInUrls(1)
    ->preloadSingles(1)
    ->preventUserEnumeration(1)
    ->defaultImageQuality(100)
    ->defaultWeekStartDay(1)
    ->transformGifs(false)
    ->generateTransformsBeforePageLoad(false)
    ->maxUploadFileSize('100M')
    ->enableTemplateCaching(false)
    ->aliases([
        '@web' => App::env('SITE_URL'),
        '@webroot' => App::env('WEB_ROOT'),
    ])
;
