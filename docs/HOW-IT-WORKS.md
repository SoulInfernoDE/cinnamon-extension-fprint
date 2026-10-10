# How it works

***English** · [Deutsch](HOW-IT-WORKS.de.md)*

## On for every user

Which extensions run is a per-user setting, `org.cinnamon enabled-extensions`,
so installing the files alone put the slider and the dialog's colours on one
account only: the one that had switched the extension on by hand. The install
therefore also ships a GSettings override,
`90_cinnamon-extension-fprint.gschema.override`, which makes this extension the
*default* of that list - empty as Cinnamon and Linux Mint ship it - and
recompiles the schema database. Overrides are how distributions set their own
defaults; Mint's sit in the same directory.

A default only applies where a user has not set the key. Anyone who has already
enabled or disabled extensions keeps exactly their own list and adds this one
in System Settings. A running Cinnamon keeps the defaults it started with, so
other users get the extension at their next login.

## Extending the dialog at runtime

Cinnamon's authentication dialog is JavaScript inside the Cinnamon process:
`AuthenticationDialog` in `/usr/share/cinnamon/js/ui/polkitAuthenticationAgent.js`.
Editing that file would work until the next Cinnamon update. The extension
instead replaces five of the dialog's methods when it is switched on, and puts
the originals back when it is switched off:

| Method | What the extension adds |
| --- | --- |
| `performAuthentication` | resets its own state for each new attempt |
| `_onSessionShowInfo` | classifies the reader's message, translates and colours it |
| `_onSessionShowError` | the same for error messages |
| `_onSessionRequest` | a password prompt: the glow goes out, the button returns |
| `_onSessionCompleted` | a success is shown green for 1.5 s before the dialog closes |

The sound applet gets a slider as well; see [below](#the-sound-slider).

Every replaced method calls the original, and every addition is guarded. This
is an authentication dialog: a colour that fails to change is cosmetic, a dialog
that throws is not. Errors are logged to `~/.xsession-errors`, prefixed with
`greeter-fprint-polkit:`, and the dialog carries on as if the extension were not
there.

## Nothing here decides anything

Whether authentication succeeds is settled by PAM and polkit before any of this
runs. The extension only changes how and when the result is *shown*. When
`_onSessionCompleted` reports success, authorisation is already granted; the
extension shows the green and calls the original 1.5 s later. If the dialog is
dismissed in the meantime, the original notices that it has already finished
and does nothing.

## The red holds

`pam_fprintd` sends "Failed to match fingerprint" and, in the same breath, the
next "Place your finger on the reader". Shown as they come, the red would never
be seen. So a waiting message that arrives during the red is held back until
the 1.5 s are over, and only then handed to the original method, unchanged.

## Messages

PAM messages carry no marker saying where they came from, so the reader's are
recognised by their text. polkit's helper delivers them in English; German
patterns are recognised too, in case a translated fprintd sends them. What is
shown comes from greeter-fprint's translation catalogue, with English as the
base and fallback. The classifier is the same one greeter-fprint and
screensaver-fprint use, in its third language.

After a password prompt the reader has already given up, so a success then says
"Password accepted" rather than "Fingerprint recognised".

## What stays as it is

The line under the title — "Authentication is needed to run … as the super
user" — comes from polkit, already translated or not and with the program's
path already filled in. There is no clean way to translate it afterwards, so
the extension leaves it alone.

## The logo in the button

While the reader is in charge, the "Authenticate" button has nothing to do. It
only ever sends the password entry's text - `_onEntryActivate()` returns at once
when that is empty - and the dialog creates it unreactive until something is
typed. So its label is swapped for the Mint logo, and its button face made
transparent: a framed logo would look like something to press.

The button itself stays where it is. The dialog refers to it throughout, and
removing it would be a change to the dialog; swapping its content is not. At a
password prompt the button gets its original label back - the very object
Cinnamon created, kept aside while the logo was showing - and each new attempt
starts from the button until the reader's first message arrives.

The logo breathes while the reader waits - 0.09 rad every 40 ms, the login
screen's own rhythm - and holds a steady red or green otherwise. The glow is a
radial gradient on a disc behind the icon, the state's colour at the centre
fading to nothing at the edge - the light the login screen draws behind the
logo. A background is always painted; a box-shadow on a disc without one was
not, which is why the first attempt showed no glow and so nothing to breathe.

The icon is loaded by path, the way greeter-fprint loads it:
`/usr/share/icons/hicolor/scalable/apps/linuxmint-logo-badge-symbolic.svg`, as
a `Gio.FileIcon`, which stays tintable because the file is a `-symbolic.svg`.
Looked up by name, Cinnamon's `St.Icon` settled on the fallback even though GTK
finds the logo, and it has no fallback property of its own. Where the file is
missing, `auth-fingerprint-symbolic` takes its place. Nothing of Linux Mint's is
shipped.

## The sound slider

`soundSlider.js` adds a **Fingerprint sounds** slider to Cinnamon's sound
applet, right below its volume slider. It reads and writes
`io.github.soulinfernode.fprint-sounds volume`, the setting greeter-fprint
installs and its session sounds, its login screen and screensaver-fprint's lock
screen play at.
Changes made elsewhere - another panel's applet, dconf - move it too.

The applet is extended like the dialog: `_showFixedElements()` builds its menu,
so it is wrapped on the applet's prototype, and every menu it builds gets the
slider - instances created later included. Instances already running get theirs
directly, and `disable()` removes both. If the panel's applets are not up yet
when the extension starts, it looks again every 2 s, up to 15 times.

Letting go of the slider plays the success sound at the new level, with the
same media role and conversion the real sounds use, so what you hear is what a
prompt will sound like. Scrolling ends a "drag" at every step, so the sample
waits until the value has been still for 250 ms.

GLib reads the compiled schema database once, when a process starts, and
Cinnamon runs for the whole session: a schema installed after login is
invisible to it until Cinnamon restarts. So when the default source does not
know the schema, the installed database is read afresh - the slider appears
right after installing, without a restart. The setting still goes through the
ordinary dconf backend, shared with every other process.

Without greeter-fprint's schema installed there is nothing to set, and no
slider appears; the dialog's colours work regardless.

## The settings page

`cs_fprint_sounds.py` adds **Fingerprint sounds** to System Settings, under
Hardware next to Sound: the same volume, with a "Test sound" button. Open it
directly with `cinnamon-settings fprint_sounds`.

cinnamon-settings loads every `cs_*.py` in its modules directory, so the page is
a file of its own there - nothing of Cinnamon's is changed, and a Cinnamon
update does not remove it, because a package only replaces its own files. It is
a page of its own rather than a row on the Sound page on purpose: the Sound page
is `cs_sound.py`, and `cinnamon-settings sound` - what the applet's "Sound
Settings" opens - imports no other module, so a row there would have meant
replacing Cinnamon's file. Without greeter-fprint's schema the page does not
appear.

## Colours

Taken from greeter-fprint's fingerprint panel, so the dialog, the login screen
and the lock screen match: yellow `#ffcc1a`, red `#e63836`, green `#3db857`. The
title keeps its white text and gains a glow, like the selected name on the login
screen; the message takes the colour itself, like the message under Tux.

## Rendering the preview

`docs/states.gif` and `docs/states.de.gif` are rendered inside the running
Cinnamon, not filmed off the screen. `tools/render-preview.js` creates a real
`AuthenticationDialog` - Cinnamon's own class, with the extension patching it -
that belongs to no authentication, calls on it the methods pam_fprintd's
messages reach, in the order of greeter-fprint's animation, and captures each
state with Cinnamon's own screenshot function.

```bash
python3 tools/cinnamon-eval.py tools/render-preview.js __OUT__ /tmp/preview/de __LANG__ de
python3 tools/cinnamon-eval.py tools/render-preview.js __OUT__ /tmp/preview/en __LANG__ en
python3 tools/make-preview-gif.py /tmp/preview
```

Each run shows the dialog for about eight seconds. For English it sets
`LC_MESSAGES` to `C` for those seconds and restores it afterwards: changing
`LANGUAGE` alone is not picked up, because gettext caches translations until
`setlocale()` is called. `tools/cinnamon-eval.py` passes the code as a real
D-Bus string, because `gdbus call` reads an argument starting with "(" as
GVariant text and hands on a mangled one.

The captures are whole-monitor screenshots, so they also contain whatever was
behind the dialog. `make-preview-gif.py` makes everything outside the dialog's
rounded outline transparent: nothing from the screen reaches the README, and
the animation sits cleanly on light and dark pages alike.

The volume preview, `docs/volume.gif` and `docs/volume.de.gif`, is captured from
the running desktop instead, because it shows two things side by side that no
single window contains:

```bash
python3 tools/capture-volume.py /tmp/volume
python3 tools/make-volume-gif.py /tmp/volume
```

`capture-volume.py` sets the real fingerprint volume to each value in turn, so
that both controls move together, and restores the original at the end. It
opens the settings page once per language and the applet's menu once per value,
and captures both with Cinnamon's screenshot function. The applet's sliders
carry no text, so one set serves both languages. The menu is opened once before
the first capture: on its first open it had not settled, and its rows came out
11 px lower than on every later open.
