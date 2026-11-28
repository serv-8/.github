# .github

The organisation profile repository for [serv-8](https://github.com/serv-8).

GitHub renders `profile/README.md` on the organisation's landing page. That file
is the first thing anyone arriving from a repository sees, so it carries the
positioning statement, the eleven services grouped by plane, the autonomy ladder,
and the invariants that make the vertical's automation auditable.

## What is here

| Path | Purpose |
|---|---|
| `profile/README.md` | The organisation page |
| `.github/workflows/ci.yml` | The shared group CI lane |
| `.github/dependabot.yml` | Weekly action-version updates |

This repository carries no buildable code. The CI lane validates the profile and
the workflow files rather than compiling anything; `make -n help` is one of the
checks it runs, which is why a `Makefile` exists here at all.

## Local checks

```bash
make check    # profile present, workflow and licence files present
make links    # every relative link in the profile resolves
```

## Licence

Apache-2.0. See `LICENSE` and `NOTICE`.
