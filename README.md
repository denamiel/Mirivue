# Mirivue

[🇫🇷 Français](#mirivue) · [🇬🇧 English](#english) · [💬 Discussions et avis / Feedback](https://github.com/denamiel/Mirivue/discussions)

**Un gestionnaire de fichiers et de médias à deux panneaux, pensé pour Linux.**

Mirivue complète les outils du bureau : navigation simultanée, recherche, aperçus d'images, de documents, d'audio et de vidéo, informations multimédias. Deux éditions indépendantes privilégient les composants natifs de leur environnement.

## Choisir son édition

| KDE Plasma | GNOME |
| :--- | :--- |
| <img src="https://raw.githubusercontent.com/denamiel/Mirivue-kde/main/mirivue/icons/mirivue.svg" alt="Mirivue KDE" width="64"> | <img src="https://raw.githubusercontent.com/denamiel/Mirivue-gnome/main/icons/hicolor/scalable/apps/org.pdenams.Mirivue.Gtk4.svg" alt="Mirivue GNOME" width="64"> |
| **Mirivue KDE [1.3.0](https://github.com/denamiel/Mirivue-kde/releases/tag/v1.3.0)** — Qt, KDE et KIO | **Mirivue GNOME** — GTK4, libadwaita et GIO |
| [**Installer Mirivue KDE →**](KDE.md) | [**Installer Mirivue GNOME →**](GNOME.md) |
| [Code source et documentation](https://github.com/denamiel/Mirivue-kde) | [Code source et documentation](https://github.com/denamiel/Mirivue-gnome) |

## Captures d’écran / Screenshots

### Mirivue KDE

| Clair / Light | Sombre / Dark |
| --- | --- |
| [![Mirivue KDE, thème clair](captures/kde-light.png)](captures/kde-light.png) | [![Mirivue KDE, thème sombre](captures/kde-dark.png)](captures/kde-dark.png) |

### Mirivue GNOME

| Clair / Light | Sombre / Dark |
| --- | --- |
| [![Mirivue GNOME, thème clair](captures/gnome-light.png)](captures/gnome-light.png) | [![Mirivue GNOME, thème sombre](captures/gnome-dark.png)](captures/gnome-dark.png) |

Captures réelles des éditions stables KDE 1.2.1 et GNOME 1.0.8 sur Fedora 45, avec des fichiers de démonstration. Cliquez sur les images pour les agrandir. / Actual screenshots of KDE 1.2.1 and GNOME 1.0.8 on Fedora 45, using demo files. Click to enlarge.

## Distributions prises en charge

| Distribution | KDE | GNOME |
| --- | --- | --- |
| Fedora 44 / 45 (x86_64) | [COPR](KDE.md#fedora) | [COPR](GNOME.md#fedora) |
| Arch Linux / CachyOS (x86_64) | [Pacman signé](KDE.md#arch-linux-et-cachyos) | [Pacman signé](GNOME.md#arch-linux-et-cachyos) |
| Kubuntu 26.04 (64 bits) | [Paquet .deb](KDE.md#kubuntu-2604) | — |
| Debian 13 / Ubuntu 24.04 et 26.04 | Non qualifié sur ces versions en tant qu'édition KDE générique ; utiliser Kubuntu 26.04 | [Paquet .deb](GNOME.md#debian-13-et-ubuntu) |

Les guides détaillent les distributions qualifiées, le choix du canal stable, les mises à jour et les liens vers les paquets. Les deux éditions peuvent coexister ; leurs réglages restent indépendants. Elles ne remplacent pas automatiquement le gestionnaire de fichiers par défaut.

**Pour une installation normale, privilégiez les versions stables.** Les versions testing servent à expérimenter des évolutions ; elles ne sont pas recommandées par défaut. Les disponibilités dépendent des publications effectives.

## Communauté, assistance et autres projets

- [**Discussions publiques : avis, questions et suggestions**](https://github.com/denamiel/Mirivue/discussions). Les retours en français et en anglais sont bienvenus. Vous pouvez aussi commenter le [message d'accueil épinglé](https://github.com/denamiel/Mirivue/discussions/1).
- [Signaler un problème KDE](https://github.com/denamiel/Mirivue-kde/issues) ou [GNOME](https://github.com/denamiel/Mirivue-gnome/issues). Indiquez la version, la distribution et les étapes pour reproduire le problème, sans données personnelles.
- [Dépôt Pacman commun](https://github.com/denamiel/mirivue-arch) : distribution signée pour Arch et CachyOS.
- [Mirivue Météo](https://github.com/denamiel/Mirivue-Meteo) : projet distinct, widget météo pour KDE Plasma et Windows 11.

Les sources et licences GPL-3.0-or-later, y compris les notices des composants tiers, sont disponibles dans les dépôts des deux éditions. Ce portail est documentaire : il ne contient ni nouveau paquet ni moteur de transfert.

## English

**A free, open-source dual-pane file and media manager for Linux.**

Mirivue is designed to complement the desktop's native tools: browse two locations at once, use tabs, search recursively, preview images, PDFs, audio and video, and display multimedia information in file lists. It is built in two independent editions, each using its desktop's native technologies.

| KDE Plasma | GNOME |
| --- | --- |
| Qt, KDE and KIO — [stable 1.3.0](https://github.com/denamiel/Mirivue-kde/releases/tag/v1.3.0) | GTK4, libadwaita and GIO |
| [Installation guide](KDE.md) | [Installation guide](GNOME.md) |
| [Source and releases](https://github.com/denamiel/Mirivue-kde) | [Source and releases](https://github.com/denamiel/Mirivue-gnome) |

### Supported distributions

| Distribution | KDE edition | GNOME edition |
| --- | --- | --- |
| Fedora 44 / 45 (x86_64) | [COPR](KDE.md#fedora) | [COPR](GNOME.md#fedora) |
| Arch Linux / CachyOS (x86_64) | [Signed Pacman repository](KDE.md#arch-linux-et-cachyos) | [Signed Pacman repository](GNOME.md#arch-linux-et-cachyos) |
| Kubuntu 26.04 (64-bit) | [Deb package](KDE.md#kubuntu-2604) | — |
| Debian 13 / Ubuntu 24.04 and 26.04 | Not qualified as a generic KDE edition; use Kubuntu 26.04 | [Deb package](GNOME.md#debian-13-et-ubuntu) |

Use stable releases for everyday work. Test packages are for experiments. Package availability depends on successful publication; read the installation guide for your distribution. The editions can coexist without automatically replacing your default file manager. Media playback depends on installed codecs. Both editions are GPL-3.0-or-later; individual third-party component notices are in the source repositories.

### Join the community

- [**GitHub Discussions**](https://github.com/denamiel/Mirivue/discussions): share your feedback, ask questions and suggest improvements in English or French.
- Report reproducible bugs in the [KDE issue tracker](https://github.com/denamiel/Mirivue-kde/issues) or [GNOME issue tracker](https://github.com/denamiel/Mirivue-gnome/issues). Include your distro, version and reproduction steps; omit personal information.
- [Mirivue Météo](https://github.com/denamiel/Mirivue-Meteo) is a separate desktop weather widget.
