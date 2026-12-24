# mission-link-eu

EU rebrand of [yamcs/yamcs](https://github.com/yamcs/yamcs), a mission control
framework for spacecraft and ground segments, built on the CCSDS and ECSS standards.

- Upstream licence: AGPL-3.0 (verified through the GitHub licence API on 2026-12-24)
- Our licence: AGPL-3.0, unchanged. This fork stays open and public.
- Author notices stay in `LICENSE` and in the source headers. We do not relicense.

## What is this for

A ground segment display and command stack for small satellite operators: telemetry
archive, limit checks, command history, one web console. It is the kind of system a
Kuwait or EU smallsat team runs in its first year.

## What we changed

1. `Dockerfile`: builds the server from this tree and runs it with a mounted data
   volume, so a demo instance starts with one command.
2. This notice.

AGPL-3.0 means any network service we run from a changed version must offer that
source. That is the deal and we keep it.

## Build and run

```bash
docker build -t mission-link-eu .
docker run --rm -p 8090:8090 -v yamcs-data:/data mission-link-eu
```
