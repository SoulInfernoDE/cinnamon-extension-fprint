<h1 align="center">cinnamon-extension-fprint</h1>

<p align="center">
  <img src="docs/logo.svg" width="128" alt="Logo von cinnamon-extension-fprint">
</p>

<p align="center">
  <i><a href="README.md">English</a> · <b>Deutsch</b></i>
</p>

Fingerabdruck-Farben für Cinnamons Legitimierungsdialog – den, den `pkexec`,
Software-Installationen und alles andere zeigen, was polkit um Erlaubnis fragt.

Eine Cinnamon-Erweiterung aus der Familie von
[greeter-fprint](https://github.com/SoulInfernoDE/greeter-fprint). Inoffiziell:
nicht mit Linux Mint verbunden und weder von Linux Mint unterstützt noch
empfohlen.

![Cinnamons Legitimierungsdialog mit der Erweiterung: Titel und Meldung leuchten
gelb und das Mint-Logo atmet, solange der Leser wartet, rot bei einem abgelehnten
Finger, grün bei Erfolg; bei der Passwortabfrage ist der Knopf „Authentifizieren“
zurück](docs/states.de.gif)

Cinnamons eigener Dialog mit der Erweiterung, gerendert im laufenden Cinnamon:
Gescriptet ist nur die Reihenfolge der Zustände, jeder hält so lange, wie der Code
es vorgibt. Wie sie entsteht:
[`docs/HOW-IT-WORKS.de.md`](docs/HOW-IT-WORKS.de.md#die-vorschau-rendern).

## Warum

Der normale Dialog zeigt die Meldungen des Lesers als schlichten Text, auf
Englisch, und gibt kein Zeichen, ob ein Finger angenommen oder abgelehnt wurde.
Diese Erweiterung gibt ihm die Zustände des greeter-fprint-Anmeldebildschirms:

| | |
| --- | --- |
| **Gelb** | der Leser wartet |
| **Rot** | Finger nicht erkannt – hält 1,5 s |
| **Grün** | angenommen – der Dialog schließt nach 1,5 s |
| **Kein Leuchten** | der Leser hat aufgegeben; gib dein Passwort ein |

Der Titel leuchtet in der Farbe des Zustands, und die Meldung des Lesers nimmt
diese Farbe an und ist übersetzt: Deutsch ist vollständig, andere Sprachen
fallen auf Englisch zurück. Solange der Leser zuständig ist, zeigt der Knopf
„Authentifizieren“ – der vor einer Passwortabfrage nichts zu senden hat –
stattdessen das Mint-Logo, leuchtend und atmend wie das, das Tux am
Anmeldebildschirm hält; bei der Passwortabfrage wird er wieder zum Knopf.

Außerdem ergänzt sie im Lautstärke-Applet der Leiste, direkt unter dem
Lautstärkeregler, einen Regler **Fingerabdruck-Töne**: wie laut die
Fingerabdruck-Töne von greeter-fprint am Anmeldebildschirm, im
Sperrbildschirm, im Terminal und in Legitimierungsdialogen sind. Beim Loslassen erklingt eine Probe in der neuen
Lautstärke. Dieselbe Einstellung hat eine eigene Seite unter
**Systemeinstellungen → Fingerabdruck-Töne**, bei Hardware neben „Klang“.

![Der Lautstärkeregler des Applets mit dem Fingerabdruck-Regler darunter und die
Seite „Fingerabdruck-Töne“ der Systemeinstellungen, beide gemeinsam von 100 % auf
30 %](docs/volume.de.gif)

## Voraussetzungen

- Cinnamon 6.x
- [greeter-fprint](https://github.com/SoulInfernoDE/greeter-fprint) installiert –
  die Meldungen kommen aus seinem Übersetzungskatalog; ohne ihn erscheinen sie
  auf Englisch. Seine Töne für die Sitzung spielen auch bei diesem Dialog, und
  es installiert die Einstellung, die der Lautstärkeregler ändert; ohne es gibt
  es keinen Regler.

## Installation

```bash
git clone https://github.com/SoulInfernoDE/cinnamon-extension-fprint.git
cd cinnamon-extension-fprint
meson setup build --prefix=/usr
ninja -C build
sudo ninja -C build install
```

Das ist alles, für jeden Benutzer des Rechners: Die Erweiterung ist ab Werk
eingeschaltet, und jeder Benutzer bekommt sie bei seiner nächsten Anmeldung.
Welche Erweiterungen laufen, speichert Cinnamon pro Benutzer; die Installation
ändert deshalb die *Voreinstellung* – wer seine Erweiterungen schon selbst
gewählt hat, bleibt davon unberührt und schaltet sie unter **Systemeinstellungen
→ Erweiterungen** als „Fingerabdruck im Legitimierungsdialog“ ein. Die Seite
„Fingerabdruck-Töne“ ist in jedem Fall für alle da.

Ohne root: `greeter-fprint-polkit@soulinferno/` nach
`~/.local/share/cinnamon/extensions/` kopieren; nur ihr Name in der Liste der
Erweiterungen bleibt dann englisch, und die Seite in den Systemeinstellungen
fehlt – cinnamon-settings sucht nur in seinem eigenen Verzeichnis.

## Wie es funktioniert

| | |
| --- | --- |
| [`docs/HOW-IT-WORKS.de.md`](docs/HOW-IT-WORKS.de.md) | wie der Dialog erweitert wird, warum das Rot stehen bleibt und warum nichts hier das Ergebnis einer Anmeldung ändern kann |

Auch auf Englisch verfügbar; der Link steht oben.

## Verwandt

- [greeter-fprint](https://github.com/SoulInfernoDE/greeter-fprint) – dieselben
  Zustände am LightDM-Anmeldebildschirm, und Fingerabdruck-Töne für die Sitzung
- [screensaver-fprint](https://github.com/SoulInfernoDE/screensaver-fprint) –
  dasselbe für den Cinnamon-Sperrbildschirm

## Für Linux Mint

Alles in diesem Repository darf Linux Mint frei verwenden, anpassen und neu
lizenzieren – ohne zu fragen und ohne Namensnennung.

## Lizenz

GPL-3 – siehe [COPYING](COPYING). Das Linux-Mint-Logo liegt nicht in diesem
Repository: Die Erweiterung zeigt das installierte Symbol des Systems und, wo es
fehlt, ein allgemeines Fingerabdruck-Symbol.
