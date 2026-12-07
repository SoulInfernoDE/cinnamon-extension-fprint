<h1 align="center">cinnamon-extension-fprint</h1>

<p align="center">
  <img src="docs/logo.svg" width="128" alt="cinnamon-extension-fprint logo">
</p>

<p align="center">
  <i><b>English</b> · <a href="README.de.md">Deutsch</a></i>
</p>

Fingerprint colours for Cinnamon's authentication dialog — the one `pkexec`,
software installs and anything else that asks polkit for permission put on
screen.

A Cinnamon extension from the family of
[greeter-fprint](https://github.com/SoulInfernoDE/greeter-fprint). Unofficial:
not affiliated with, endorsed by, or supported by Linux Mint.

![Cinnamon's authentication dialog with the extension: title and message glow
yellow and the Mint logo breathes while the reader waits, red for a rejected
finger, green when accepted; at the password prompt the Authenticate button is
back](docs/states.gif)

Cinnamon's own dialog with the extension, rendered inside the running Cinnamon:
only the order of the states is scripted, each held for the duration the code
gives it. How it is made:
[`docs/HOW-IT-WORKS.md`](docs/HOW-IT-WORKS.md#rendering-the-preview).

## Why

The stock dialog shows the reader's messages as plain text, in English, and
gives no sign whether a finger was accepted or rejected. This extension gives it
the states of greeter-fprint's login screen:

| | |
| --- | --- |
| **Yellow** | the reader is waiting |
| **Red** | finger not recognised — holds for 1.5 s |
| **Green** | accepted — the dialog closes after 1.5 s |
| **No glow** | the reader gave up; type your password |

The title glows in the state's colour, and the reader's message takes that
colour and is translated: German is complete, other languages fall back to
English. While the reader is in charge, the "Authenticate" button - which has
nothing to send until a password is asked for - shows the Mint logo instead,
glowing and breathing like the one Tux holds on the login screen; it turns back
into the button at the password prompt.

It also adds a **Fingerprint sounds** slider to the sound applet on the panel,
right below the volume slider: how loud greeter-fprint's fingerprint sounds are
at the login screen, on the lock screen, in terminals and in authentication
dialogs. Letting go of it
plays a sample at the new level. The same setting has a page of its own in
**System Settings → Fingerprint sounds**, under Hardware next to Sound.

![The sound applet's volume slider with the fingerprint slider below it, and the
Fingerprint sounds page of System Settings, both moving together from 100 % down
to 30 %](docs/volume.gif)

## Requirements

- Cinnamon 6.x
- [greeter-fprint](https://github.com/SoulInfernoDE/greeter-fprint) installed —
  the messages come from its translation catalogue; without it they appear in
  English. Its session sounds also play for this dialog, and it installs the
  setting the sound slider changes; without it there is no slider.

## Install

```bash
git clone https://github.com/SoulInfernoDE/cinnamon-extension-fprint.git
cd cinnamon-extension-fprint
meson setup build --prefix=/usr
ninja -C build
sudo ninja -C build install
```

That is all, for every user of the machine: the extension is switched on by
default, and each user gets it at their next login. Which extensions run is a
per-user setting in Cinnamon, so the install changes its *default* - which
leaves alone anyone who has already chosen their extensions themselves. Those
users switch it on under **System Settings → Extensions**, as "Fingerprint
authentication dialog". The Fingerprint sounds page is there for everyone
either way.

Without root, copy `greeter-fprint-polkit@soulinferno/` to
`~/.local/share/cinnamon/extensions/`; only its name in the Extensions list
then stays English, and the System Settings page is missing - cinnamon-settings
only looks in its own directory.

## How it works

| | |
| --- | --- |
| [`docs/HOW-IT-WORKS.md`](docs/HOW-IT-WORKS.md) | how the dialog is extended, why the red holds, and why nothing here can change the outcome of an authentication |

Also available in German; the link sits at the top.

## Related

- [greeter-fprint](https://github.com/SoulInfernoDE/greeter-fprint) — the same
  states on the LightDM login screen, and fingerprint sounds for the session
- [screensaver-fprint](https://github.com/SoulInfernoDE/screensaver-fprint) —
  the same for the Cinnamon lock screen

## For Linux Mint

Everything in this repository may be used, adapted and relicensed by Linux Mint
freely, without asking and without attribution.

## License

GPL-3 — see [COPYING](COPYING). The Linux Mint logo is not in this repository:
the extension shows the system's installed icon, and a generic fingerprint icon
where that is missing.
