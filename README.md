> [!WARNING]
> **Kora Framework is in alpha and actively being developed.**
>
> This resource is a work in progress. Features may be incomplete or unstable,
> and APIs, configuration, and behavior may change. It is not ready for production use.
>
> **Help shape Kora:** try it out, share feedback, report bugs through this
> repository’s Issues, and contribute improvements through pull requests.

# kora_bossmenu

Native boss menu for the qbcore2 stack. It uses `kora_lib`, `kora_sql`, `kora_core`,
`kora_inventory`, `kora_multijob` and `kora_banking` (and `kora_target` for the world points); it has no ox_lib, oxmysql, community bridge,
or legacy QBCore dependency.

- The resource registers no chat commands. The boss menu opens at the configured kora_target points (visible to bosses of their active job or gang), through `exports.kora_bossmenu:openBossMenu(roleType?)`, or through the legacy `qb-bossmenu:client:OpenMenu` / `qb-gangmenu:client:OpenMenu` client events. Gang rosters are read from the
  persisted player records, have ranks but no pay, and use **Kick** to remove a member.
- Players apply at `apply` points (kora_target) or with `exports.kora_bossmenu:openApplication(job)`; the kora_lib input form is generated from that job's questions.
- `exports.kora_bossmenu:openBossMenu()` and `exports.kora_bossmenu:openApplication(job)`
  are available to attach the flows to another resource's interaction.

The resource ensures `kora_bossmenu_jobs` (declared in `server/schema.lua`) on start for applications and activity
only. Boss-menu tables never had a balance column on new installs. Job
society balances are owned by `kora_banking`; bonuses debit that account directly.
The legacy `addBusinessMoney`,
`removeBusinessMoney`, and `getBusinessBalance` exports remain as delegates to
kora_banking for existing business resources.

The resource also `provide`s `qb-management` for legacy callers. Server-only
exports `AddMoney`, `RemoveMoney`, `AddGangMoney`, `RemoveGangMoney` (return a
boolean) and `GetAccount`, `GetGangAccount` (return a number, `0` if unknown)
delegate to kora_banking for real job/gang names and are logged to the activity
trail. Client exports `AddBossMenuItem`, `RemoveBossMenuItem`, `AddGangMenuItem`
and `RemoveGangMenuItem` add extra actions to the overview page of the boss/gang
menu (only shown to the boss who already passed the server check). An action only
runs the client-local `TriggerEvent(item.params.event, item.params.args)`; items
with `isServer`/`isCommand`, headers, or no event are ignored, so nothing gains
server authority.

The management console uses kora_lib's AppShell for its overview, applicant
answers, employee cards, shared action forms, question management, and activity
timeline. kora_bossmenu still owns all data, permission checks, and mutations. The
stash action closes AppShell before handing focus to kora_inventory.

The old `web/` source and build are retained temporarily for parity review, but
they are no longer loaded by the resource manifest.

## Install

1. Install with the [Kora installer](https://github.com/KoraFiveM/kora-installer) or the [txAdmin recipe](https://github.com/KoraFiveM/txAdminRecipe), or copy this folder into your `resources` directory.
2. Make sure its dependencies start first: `kora_lib`, `kora_sql`, `kora_core`, `kora_inventory`, `kora_multijob`, `kora_banking`, `kora_target`.
3. Add `ensure kora_bossmenu` to your `server.cfg`. The `kora_bossmenu_jobs` table is created on first start.

## Configuration

Edit `shared.lua`:

- `Config.stash`: boss stash `slots` and `maxWeight`.
- `Config.maxQuestions` / `Config.maxLogs`: limits for application questions and the activity log.
- `Config.Menus`: the `job` and `gang` boss-menu points (coordinates) per job or gang name.
- `Config.defaultQuestions`: the application form a new job starts with.

Full documentation: see [docs/](docs/index.md).

Documentation: see `docs/` (start at `docs/index.md`).
