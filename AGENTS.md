# AGENTS.md

Personal CTO / Software Architect & AI engineering services site (`https://sergey.agiledesignlab.com`).

- **Hosting & deploy:** GitHub Pages auto-builds Jekyll on push using `_config.yml` (`jekyll-theme-primer`) and `CNAME`.
- **DNS:** Managed in **Cloudflare** (`agiledesignlab.com` → GitHub Pages for the `sergey` subdomain).
- **Analytics & SEO/GEO:** See `_includes/head-custom.html` (`Person` JSON-LD schema + PostHog snippet sharing the `agiledigitalworker.com` project, UTM injection on `mailto:` links, scroll milestones, and `/?no_track` self-exclusion).
- **Page content:** `index.md` (strictly **personal/founder voice** — keep separate from company-voice `agiledigitalworker.com`).
- **Strategy & pricing source of truth:** See `C:\Work\Projects\DigitalWorker\Docs\Sales\` (`services-strategy.md`, `decisions-justification.md`, `Sales-Logs/channel-state.md`, `Sales-Logs/sales-journal.md`).
