# machin-date

A **`date(1)`-style timestamp formatter** written in **[machin](https://github.com/javimosch/machin)** (MFL): prints the current time — or any Unix timestamp — in a strftime format. Single native binary, links only libc.

Part of [**awesome-machin**](https://github.com/javimosch/awesome-machin) — the machin ecosystem.

## Why it exists (dogfooding)

machin could *decompose* a timestamp (`time_fields`) but had no way to *render* one — no weekday/month names, no zone offset, no locale-aware formatting. Building a `date` clone drove **`time_format`** into machin:

```machin
time_format(unix, "%Y-%m-%d %H:%M:%S")   // -> "2026-06-23 00:00:00"
time_format(unix, "%A, %d %B %Y %z")     // -> "Tuesday, 23 June 2026 +0000"
```

It's a thin wrapper over `strftime(3)`, so it gives you the pieces `time_fields` can't: weekday/month names (`%A`/`%B`), the zone name and offset (`%Z`/`%z`), `%F`, `%T`, and the rest.

## Build

Needs the [machin](https://github.com/javimosch/machin) compiler with `time_format` (v0.29.0+) on `PATH` and a C compiler.

```bash
./build.sh                          # → ./machin-date
MACHIN=~/ai/machin/machin ./build.sh
```

## Use

```bash
machin-date                       # 2026-06-23 00:00:00
machin-date +%Y-%m-%dT%H:%M:%S    # custom strftime (leading +, like coreutils)
machin-date -r 1782172800 +%F     # format a specific Unix timestamp
machin-date -I                    # ISO 8601 date  (%Y-%m-%d)
machin-date -R                    # RFC 2822-ish   (%a, %d %b %Y %H:%M:%S %z)
TZ=UTC machin-date -R             # force UTC
```

```
$ TZ=UTC machin-date -R -r 1782172800
Tue, 23 Jun 2026 00:00:00 +0000      # byte-for-byte identical to GNU `date`
```

- `-r <unix>` formats that Unix timestamp instead of now.
- `+<fmt>` is any `strftime(3)` pattern.
- The zone follows `$TZ` (set `TZ=UTC` for UTC).

## Layout

```
machin-date/
├── date.src      # the formatter (MFL)
├── build.sh      # encode → compile to native
└── README.md
```
