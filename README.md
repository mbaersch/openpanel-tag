# OpenPanel (unofficial) – GTM Tag Template

An **unofficial** Google Tag Manager tag template for [OpenPanel](https://openpanel.dev/), the open-source
analytics platform. It replaces Custom HTML snippets:

- **Initialization** – loads OpenPanel with optional consent check, automatic tracking options and session
  replay settings
- **Events to dataLayer** – one dataLayer event per OpenPanel track event, without properties
- **Actions** – identify, global properties, groups, screen views, events, profile counters and revenue via
  the [OpenPanel JavaScript SDK](https://openpanel.dev/docs/sdks/script)

Companion for server-side GTM: [OpenPanel (unofficial) – Server-side](https://github.com/mbaersch/openpanel-tag-server).
Tracks events with visitor IP address and user agent, enriches profiles or sends confirmed orders from the
server, also without any browser tracking.

Works with OpenPanel Cloud and self-hosted instances. This template is not affiliated with or supported by
OpenPanel.

[![Template Status](https://img.shields.io/badge/Community%20Template%20Gallery%20Status-published-green)](https://tagmanager.google.com/gallery/#/owners/mbaersch/templates/openpanel-tag) ![Repo Size](https://img.shields.io/github/repo-size/mbaersch/openpanel-tag) ![License](https://img.shields.io/github/license/mbaersch/openpanel-tag)

## Setup

1. Import `template.tpl` in GTM under *Templates → Tag Templates → New → ⋮ → Import*.
2. Create an **init tag**: check *Initialize OpenPanel*, enter client ID from project settings and fire it
   on *Initialization – All Pages* (or *All Pages*). Remove any Custom HTML tag that loads OpenPanel.
3. Create **action tags** as needed, e.g. track event on form submit or identify after login.

Init and actions can be combined in one tag. Firing an init tag again is safe: OpenPanel is loaded only once
per page.

## Initialization

| Field | OpenPanel option |
|---|---|
| Client ID | `clientId` |
| API URL | `apiUrl` – only for self-hosted instances |
| Script URL | URL of `op1.js`, default `https://openpanel.dev/op1.js` |
| Track screen views / hash changes | `trackScreenViews`, `trackHashChanges` |
| Track outgoing links | `trackOutgoingLinks` (event `link_out`) |
| Track `data-track` clicks | `trackAttributes` |
| Debug | `debug` |
| Session replay | `sessionReplay` (`enabled`, `sampleRate`, `maskAllInputs`, `maskAllText`, `unmaskTextSelector`, `blockSelector`, `ignoreSelector`) |

### Self-hosted OpenPanel

Set *API URL* to your instance, e.g. `https://analytics.example.com/api`. Events are sent by OpenPanel's
script, so no template permission is needed for that host.

`op1.js` can still be loaded from `openpanel.dev`. To serve it from your own domain (e.g. through a proxy
against ad blockers), enter it as *Script URL* **and** add the URL to permission *Injects scripts* of the
template (*Templates → OpenPanel (unofficial) → Permissions*). Without that permission entry the tag fails.
OpenPanel loads its session replay recorder `op1-replay.js` from the same location as `op1.js`.

### Consent

OpenPanel works without cookies, but loading the script already transfers the visitor's IP address. The
template therefore loads OpenPanel **only with consent**:

| Consent check | Behavior |
|---|---|
| None | OpenPanel is loaded. Use triggers or GTM's built-in consent checks to control the tag. |
| Google Consent Mode | Reads selected consent type (default `analytics_storage`). If consent is granted later on same page, a consent listener loads OpenPanel. |
| Manual | A value such as a variable: `true`, `1`, `"true"`, `"granted"` or `"yes"` count as granted. Fire the tag again after a consent decision to apply it. |

OpenPanel has no API to stop tracking. If consent is revoked on a page where OpenPanel is loaded or loading,
the template drops every further payload (events, profile updates, replay data) via OpenPanel's `filter`
option and also sets internal flag `openpanel.options.disabled` as a fallback. Actions of this template
that fire while consent is revoked are dropped, not buffered. If consent is granted again on same page,
payloads queued in the meantime are discarded (`openpanel.queue`) and tracking resumes with
`ready()`. Both fields are internal to OpenPanel's SDK and not documented; a SDK change could break this
part. Can be switched off.

## Events to dataLayer

When enabled, each OpenPanel track event – including automatic `screen_view`, `link_out` and `data-track`
clicks – pushes:

```js
{event: 'openpanel_track', openpanel_event: 'screen_view'}
```

Event properties are not pushed, profile data (`identify`) never. The event name can be changed. Do not use
this event to fire a *Track event* action of this template: that creates a loop.

## Actions

Actions run in this order, independent of their order in the tag:

| # | Action | OpenPanel API |
|---|---|---|
| 1 | Identify | `op('identify', {profileId, firstName, lastName, email, avatar, properties})` |
| 2 | Set global properties | `op('setGlobalProperties', {...})` – added to all following events on the page |
| 3 | Create / update group | `op('upsertGroup', {id, type, name, properties})` |
| 4 | Assign groups | `op('setGroups', [...])` |
| 5 | Screen view | `op('screenView', path, properties)` – OpenPanel ignores a path equal to last tracked one |
| 6 | Track event | `op('track', name, properties)` |
| 7 | Increment / decrement | `op('increment' / 'decrement', {profileId, property, value})` |
| 8 | Revenue | `op('revenue', cents, properties)`, `pendingRevenue`, `flushRevenue`, `clearRevenue` – see [Revenue](#revenue) |
| 9 | Clear profile | `op('clear')` – e.g. on logout |

Property values from variables keep their type (number, boolean, object).

### Revenue

OpenPanel only accepts revenue as an integer number of cents. Enter *Amount* in currency units: the template
accepts `42.42`, `42,42`, `1.234,56`, `1,234.56` or a number from a variable, multiplies by 100 and rounds
(`42,42` is sent as `4242`). With both separators, the last one is the decimal separator; a separator that
occurs more than once is a thousands separator (`1.234.567`). A single separator is always read as decimal:
`1.234` means 1.234, not 1234. Check *Amount is already in cents* if the value already is in cents.

Revenue from the browser is rejected by OpenPanel (`401 Revenue tracking is not allowed without a client
secret`) unless frontend revenue tracking is enabled in the OpenPanel project settings. Pending revenue is
stored by OpenPanel in `sessionStorage` until it is sent or discarded.

OpenPanel methods only work after `op1.js` has loaded. The template buffers all actions and passes them on
once it has loaded – no tag sequencing needed. After loading it calls `op.<method>(...)`: `window.op` is a
Proxy without `apply()`, which GTM's `callInWindow` cannot call directly. If OpenPanel was loaded in another way, the template detects
it and calls `op()` directly; consent handling and dataLayer events then do not apply.

Not covered: `ai()` (server-side AI observability), `clientSecret` (never use in a browser) and the
deprecated `waitForProfile` option. Device and session ID (`getDeviceId()`, `getSessionId()`) need a
variable template.

## Debugging

All steps are written to the browser console in GTM preview mode, prefixed with `[OpenPanel tag]`. Invalid
input (e.g. identify without profile ID, revenue without numeric amount) makes the tag report *Failed* in Tag
Assistant. Option *Debug* enables OpenPanel's own console output.

## Permissions

| Permission | Scope |
|---|---|
| Injects scripts | `https://openpanel.dev/op1.js` |
| Accesses global variables | `dataLayer` (read/write/execute), `op` (read/write), `op.<method>` for every supported method (execute), `openpanel.ready` (read), `openpanel.options.disabled` and `openpanel.queue` (write) |
| Accesses consent state | read only, standard consent types |
| Accesses template storage | loading state, consent state and buffered calls per page |
| Logs to console | debug mode only |

## Development

The tests in the `___TESTS___` section of `template.tpl` run in the GTM template editor (*Tests → Run
tests*). For quick local checks of the template logic there is a Node runner with a minimal emulation of
the sandbox APIs:

```bash
node res/run-tests.js            # VERBOSE=1 also prints the logToConsole output
```

It does not replace the test run in GTM: the real sandbox, permissions and API behavior are only checked
there.

## License

[Apache License 2.0](LICENSE)
