# PKI Migration Planner | Community Edition v2.1.6

A free, open-source, browser-based planning toolkit for enterprise PKI migrations. This is a planning aid, **not** an automated CA migration tool, vulnerability scanner or certification of readiness.

## Features

- PKI migration dashboard and five planning scenarios.
- Certificate and dependency inventory.
- Rule-based AD CS template CSV analysis.
- Phased migration checklist, risks and evidence tracking.
- Optional read-only Microsoft AD CS PowerShell collector.
- Local JSON import/export and downloadable HTML reports.
- Six languages: English, Spanish, French, German, Simplified Chinese and Arabic (RTL).

## Quick start

1. Download all application files into the same folder.
2. Open `index.html` in a modern browser, or serve the files from a static HTTPS host.
3. Use the assessment, inventory and migration planning sections.
4. Export JSON to preserve your work; refresh or closing the tab clears unsaved changes.

For template CSV input, see `TEMPLATE_IMPORT_GUIDE.md`. For the optional AD CS collector, see `COLLECTOR_GUIDE.md`.

## Privacy and security

Project data is processed in browser memory. The application has no backend, analytics, automatic storage or third-party runtime dependencies. It does not use `localStorage`, `sessionStorage` or network APIs to send project data. Exported files are saved only when requested.

Never enter private keys, credentials or sensitive production information into public repositories. Treat imported files as untrusted. A compromised website, browser or device could still expose information. Static hosting providers may log ordinary HTTP requests and IP addresses.

When hosting online, use HTTPS and configure the supplied `_headers` file (where supported), including a restrictive Content Security Policy. Verify the deployed response headers and network activity before public launch.

## Scope and limitations

- The modernization score is a subjective planning heuristic, not a validated security risk score.
- Moving an existing Microsoft AD CS CA to another server differs from replacing it with a new CA and trust hierarchy.
- Microsoft Cloud PKI for Intune is not a universal replacement for every AD CS authentication or enrollment use case.
- Validate CRL/OCSP, CDP/AIA, NTAuth, certificate profiles, HSM recovery, application trust and rollback in a test environment.
- The collector is read-only and requires validation on an authorized Windows AD CS system.
- The template analysis does not establish ESC vulnerability status or prove target-platform compatibility.

## Official Microsoft documentation

- [Microsoft Learn: Migrate a Certification Authority](https://learn.microsoft.com/es-es/windows-server/identity/ad-cs/migrate-certification-authority?tabs=server-manager)
- [Microsoft Learn: Configure Microsoft Cloud PKI](https://learn.microsoft.com/en-us/intune/cloud-pki/configure-ca)

## Disclaimer

PKI Migration Planner is an independent open-source planning tool. It is not affiliated with, sponsored by or endorsed by Microsoft. It does not execute PKI migrations.

## License

MIT. See `LICENSE`.