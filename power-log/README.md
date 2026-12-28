# Power Log

A page on your own web hosting that answers two questions from anywhere: is the power on at the office now, and when was it out before?

A computer beside the UPS reads it with [NUT, Network UPS Tools](https://networkupstools.org/), and reports to the page once a minute. The page keeps the log and draws the last 30 days, one line for each day. When the reports stop, it says that too, and since when.

- **Two PHP files** on the hosting, PHP 8.1 or later. No database, nothing to install, and no JavaScript on the page.
- **One shell script** on the computer, started by cron. It needs `curl` and NUT's `upsc`.
- **A cut that takes the internet away as well is not lost.** The script keeps the times and sends them when the connection is back.
- **Arabic, English and French**, right to left where it belongs, on phones too. The log downloads as CSV.

The guide with pictures: [in English](https://arabyhost.com/en/guides/power-outage-log-nut/), [بالعربية](https://arabyhost.com/guides/power-outage-log-nut/).

## On the hosting

1. Make a folder in your site, for example `public_html/power`, and put `power/index.php` and `power/config.php` into it. [cpanel-deploy](https://github.com/arabyhost/cpanel-deploy) does it on every push with `source: power-log/power` and `target: public_html/power`. Keep your own `config.php` out of a public repository: it holds the secret.
2. Open `config.php` and write a long random text as `secret`, for example from `openssl rand -hex 24`. Set the name, the language and the time zone.
3. Open the folder's address in the browser. The page says that it waits for the first report.

The log is one file, `data/log.php`, made by the page. A browser that asks for it gets nothing.

Should not everybody who finds the address see when your office has no power? Write a word as `view` in `config.php`, and the page opens only at `…/power/?k=that-word`.

## On the computer

NUT must know your UPS first: `upsc office@localhost` prints a list of values. Then, as root:

```
install -m 755 computer/nut-power-log /usr/local/bin/
install -m 640 -g nut computer/power-log.conf /etc/nut/
```

Write the page's address, the secret and the name of the UPS into `/etc/nut/power-log.conf`, and send the first report:

```
sudo -u nut nut-power-log
```

It prints nothing when the page took the report. Then let cron do it every minute, in `/etc/cron.d/nut-power-log`:

```
* * * * * nut /usr/local/bin/nut-power-log 2>&1 | logger -t nut-power-log
```

On Fedora, Rocky and AlmaLinux the folder is `/etc/ups`; give the settings file as the first argument: `nut-power-log /etc/ups/power-log.conf`.

## What it cannot know

The script looks once a minute, so a cut of a few seconds between two looks is not recorded. When the computer itself goes off, because the battery is empty, the return of the power is recorded only when it runs again.

## Tests

`sudo python3 tests/e2e.py` installs everything beside a real NUT with its dummy UPS, takes the power away and gives it back, also while the web server is down, and reads the page each time. `tests/demo.php` fills a log with a made-up month.

MIT licence. Not part of NUT and not made by its team.
