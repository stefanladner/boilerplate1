# copilot-instructions.md
> Purpose: Provide consistent coding guidance for GitHub Copilot / Copilot Chat in this repository.

## Tech stack
- Craft CMS: 5.x
- PHP: >= 8.3 (use strict typing)
- Templates: Twig
- Frontend: jQuery + Bootstrap
- Styles: SCSS

## General principles
- Prefer **clarity over cleverness**.
- Keep **business logic out of Twig**. Twig is for rendering, not computation.
- Follow Craft conventions (services, modules, console commands, migrations).
- Keep changes **backwards-compatible within Craft 5** unless explicitly requested.

## PHP rules (>= 8.3)
- Always use:
    - `<?php declare(strict_types=1);`
    - Typed properties + return types
    - `match` where it improves readability
- Prefer dependency injection / service classes over static helpers.
- Use Craft/Yii services (`Craft::$app->...`) responsibly; avoid global state when possible.
- Validate and sanitize all user input.
- Use exceptions intentionally (don’t swallow errors silently).
- Logging: use `Craft::info|warning|error()` with meaningful messages.

## Craft CMS 5 conventions
- Prefer:
    - **Modules / Services** for business logic
    - **Migrations** for schema changes
    - **Project config** for config-driven changes
- Controllers:
    - Thin controllers: validate request, call service, return response.
    - Use `requirePostRequest()` / `requireAcceptsJson()` where applicable.
- Element queries:
    - Use element queries efficiently; avoid N+1 query patterns.
    - Use eager-loading when rendering lists that access relations.

## Twig rules
- Twig templates must:
    - Avoid heavy logic (no complex loops-as-business-rules)
    - Prefer including partials and macros for reuse
    - Keep templates readable and consistently formatted
- Use `|e` (escape) by default; only `|raw` when output is trusted and explicitly intended.
- Prefer `craft.app.request` / `craft.app.user` only for simple presentation needs.
- Put complex formatting in:
    - Twig macros, or
    - PHP helpers/services if it’s real logic.

## Frontend rules (jQuery + Bootstrap)
- Use jQuery for DOM manipulation and events.
- Avoid global variables; wrap code in an IIFE or module-like pattern.
- Bind events using delegation for dynamically added elements:
    - `$(document).on('click', '[data-action="..."]', handler)`
- Bootstrap:
    - Use Bootstrap utilities and components instead of custom JS where possible.
    - Prefer Bootstrap’s data attributes for simple component behavior.

## SCSS rules
- Prefer Bootstrap variables and mixins; avoid duplicating what Bootstrap already provides.
- Use a consistent structure:
    - `settings/` (variables)
    - `tools/` (mixins/functions)
    - `base/` (reset/typography)
    - `components/`
    - `utilities/`
- Keep selectors shallow; avoid excessive nesting (max ~3 levels).
- Use BEM-like naming where custom components are needed.
- Prefer CSS variables for runtime theming; SCSS vars for build-time.

## Security & data handling
- Assume all request data is untrusted.
- CSRF protection on forms and POST requests.
- Never output user-provided HTML with `|raw` unless sanitized.
- When building endpoints:
    - Validate permissions (Craft permissions / user capability checks)
    - Return proper HTTP codes and JSON shapes
    - Avoid leaking sensitive info in error messages

## Performance
- Cache where it helps:
    - Template caching / fragment caching for expensive blocks
- Optimize element queries:
    - Limit fields, use eager-loading, avoid nested queries inside loops
- Avoid excessive DB calls in templates.

## Accessibility
- Follow WCAG-friendly patterns:
    - Proper labels, focus states, keyboard navigation
    - Bootstrap components should remain accessible after customization
- Ensure interactive elements are real buttons/links (not divs).

## Style & formatting
- Keep code consistent and formatted.
- Prefer small, testable functions with clear naming.
- Comments explain **why**, not what.

## When generating code, Copilot should:
- Produce production-ready code (not pseudo-code).
- Use the existing stack (no React/Vue unless asked).
- Prefer Craft-native APIs and patterns.
- Provide minimal but sufficient error handling.
- Include brief inline comments only where necessary.

## Don’ts
- Don’t add heavy logic into Twig templates.
- Don’t introduce new frameworks or build systems unless requested.
- Don’t use deprecated Craft APIs.
- Don’t use `|raw` casually.