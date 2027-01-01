# Introduction
These files set up Qubes Split Browser with Firefox, following the [Grand Unified Browser instructions](https://forum.qubes-os.org/t/the-grand-unified-browser/15284).
Firefox runs in a disposable, and bookmarks and logins are kept in a separate qube with no network.

| Template | Qube | Purpose |
|---|---|---|
| `template-gub` | `bookmarks` | Stores bookmarks and logins, starts the browser. No network |
| `template-gub-dvm` | `dvm-gub` | Disposable template. Firefox runs in disposables based on it |

## Create the templates
Both are cloned from debian-13-xfce. Change `base` in `clone.sls` to use another Debian template.
If it isn't installed, it is downloaded first, which may take some time.
```
sudo qubesctl state.apply gub.clone
```

## Install packages and configuration
```
sudo qubesctl --skip-dom0 --targets=template-gub state.apply gub.install
sudo qubesctl --skip-dom0 --targets=template-gub-dvm state.apply gub.install_dvm
```
Both include `gub.repo`, which enables the qubes-contrib repository. If a caching proxy
is in use (`update_proxy:caching` in the pillar), repository definitions are changed to suit.

## Create the qubes
```
sudo qubesctl state.apply gub.create
```
Shut down both templates first. Then add Split Browser to the menu in the settings of `bookmarks`, on the
Applications tab, or run `split-browser` in a terminal there.

| Shortcut | Action |
|---|---|
| Ctrl-d | Bookmark the page |
| Alt-b | Open bookmarks |
| Ctrl-Shift-Enter | Log in to the page |
| Ctrl-Shift-s | Move downloads to another qube |
| Ctrl-Shift-u | Restart in a new disposable |

Bookmarks and logins are in `~/.local/share/split-browser/` in `bookmarks`. Back it up.

## How Firefox is configured
- Policies (`policies_minimal.json`) are installed in `template-gub-dvm`.
- Preferences (`firefox.cfg`) are installed in `template-gub` as `/etc/split-browser/prefs/50-user.js`.
  Split Browser sends them to the disposable at startup.

`extensions.txt` shows how to add the Bitwarden and KeePassXC extensions to the policies.

## Apply Firefox config and policy to other templates
For ordinary Firefox, without Split Browser. Do not apply this to `template-gub-dvm`: it stops Split Browser from working.
```
sudo qubesctl --skip-dom0 --targets=debian-13-firefox state.apply gub.add_firefox_configs
```
This installs three files in `/etc/firefox`, which work for both Debian and Fedora:

| File | Installed as | Purpose |
|---|---|---|
| `policies_minimal.json` | `policies/policies.json` | Policies: search engines, extensions |
| `firefox.cfg` | `firefox.cfg` | Preferences from arkenfox |
| `autoconfig.js` | `defaults/pref/autoconfig.js` | Tells Firefox to load `firefox.cfg` |

Search engines listed in `SearchEngines` -> `Remove` are hidden. Names must match
what Firefox shows, for example `Wikipedia (en)`.

To update the preferences, run this in the dev qube and commit the result:
```
./make-firefox-cfg.sh 144.0
```
To change a preference, add it to `overrides.js` before running the script, for example:
```
pref("privacy.sanitize.sanitizeOnShutdown", false);
```
Check the result in Firefox at `about:policies`.
