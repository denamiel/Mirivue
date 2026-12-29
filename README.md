# Mirivue

**Un gestionnaire de fichiers et de médias à deux panneaux, pensé pour Linux.**

Mirivue complète les outils du bureau : navigation simultanée, recherche, aperçus d'images, de documents, d'audio et de vidéo, informations multimédias. Deux éditions indépendantes privilégient les composants natifs de leur environnement.

## Choisir son édition

| KDE Plasma | GNOME |
| :--- | :--- |
| <img src="https://raw.githubusercontent.com/denamiel/Mirivue-kde/main/mirivue/icons/mirivue.svg" alt="Mirivue KDE" width="64"> | <img src="https://raw.githubusercontent.com/denamiel/Mirivue-gnome/main/icons/hicolor/scalable/apps/org.pdenams.Mirivue.Gtk4.svg" alt="Mirivue GNOME" width="64"> |
| **Mirivue KDE** — Qt, KDE et KIO | **Mirivue GNOME** — GTK4, libadwaita et GIO |
| [**Installer Mirivue KDE →**](KDE.md) | [**Installer Mirivue GNOME →**](GNOME.md) |
| [Code source et documentation](https://github.com/denamiel/Mirivue-kde) | [Code source et documentation](https://github.com/denamiel/Mirivue-gnome) |

## Distributions prises en charge

| Distribution | KDE | GNOME |
| --- | --- | --- |
| Fedora 44 / 45 (x86_64) | [COPR](KDE.md#fedora) | [COPR](GNOME.md#fedora) |
| Arch Linux / CachyOS (x86_64) | [Pacman signé](KDE.md#arch-linux-et-cachyos) | [Pacman signé](GNOME.md#arch-linux-et-cachyos) |
| Kubuntu 26.04 (64 bits) | [Paquet .deb](KDE.md#kubuntu-2604) | — |
| Debian 13 / Ubuntu 24.04 et 26.04 | Non qualifié sur ces versions en tant qu'édition KDE générique ; utiliser Kubuntu 26.04 | [Paquet .deb](GNOME.md#debian-13-et-ubuntu) |

Les guides détaillent les distributions qualifiées, le choix du canal stable, les mises à jour et les liens vers les paquets. Les deux éditions peuvent coexister ; leurs réglages restent indépendants. Elles ne remplacent pas automatiquement le gestionnaire de fichiers par défaut.

**Pour une installation normale, privilégiez les versions stables.** Les versions testing servent à expérimenter des évolutions ; elles ne sont pas recommandées par défaut. Les disponibilités dépendent des publications effectives.

## Assistance et autres projets

- [Signaler un problème KDE](https://github.com/denamiel/Mirivue-kde/issues) ou [GNOME](https://github.com/denamiel/Mirivue-gnome/issues). Indiquez la version, la distribution et les étapes pour reproduire le problème, sans données personnelles.
- [Dépôt Pacman commun](https://github.com/denamiel/mirivue-arch) : distribution signée pour Arch et CachyOS.
- [Mirivue Météo](https://github.com/denamiel/Mirivue-Meteo) : projet distinct, widget météo pour KDE Plasma et Windows 11.

Les sources et licences GPL-3.0-or-later, y compris les notices des composants tiers, sont disponibles dans les dépôts des deux éditions. Ce portail est documentaire : il ne contient ni nouveau paquet ni moteur de transfert.

## English

Mirivue is a dual-pane file and media manager for Linux. Choose the [KDE edition](KDE.md) or [GNOME edition](GNOME.md) for installation on supported distributions. Each edition has its own source repository and release channel.
