# Mirivue GNOME

[← Accueil Mirivue](README.md) · [Sources et documentation technique](https://github.com/denamiel/Mirivue-gnome) · [Mirivue KDE](KDE.md)

Édition destinée à GNOME, basée sur GTK4, libadwaita et GIO/GVfs. Elle ne dépend pas de KDE ni de Qt. La navigation à deux panneaux, les aperçus et les opérations s'appuient sur les technologies natives GNOME.

## Choisir votre système

- [Fedora 44 / 45 x86_64](#fedora)
- [Arch Linux / CachyOS x86_64](#arch-linux-et-cachyos)
- [Debian 13, Ubuntu 24.04 / 26.04](#debian-13-et-ubuntu)

## Fedora

### Première installation

Activez le [dépôt COPR stable commun](https://copr.fedorainfracloud.org/coprs/pdenams/applications/) (dépôt communautaire, distinct des dépôts officiels Fedora). Vérifiez la [clé et les instructions de migration](FEDORA.md).

```bash
sudo dnf5 copr enable pdenams/applications
sudo dnf5 install mirivue-gnome
```

Lancez Mirivue GNOME depuis le menu des applications ou avec `mirivue-gnome`.

### Mise à jour

Si vous utilisiez le [dépôt historique](https://copr.fedorainfracloud.org/coprs/pdenams/mirivue-gnome/), suivez le [guide Fedora](FEDORA.md) pour activer le dépôt commun. Gardez pour l'instant le dépôt historique et votre éventuel dépôt testing individuel activés. Aucune migration automatique de votre configuration n'est effectuée.

```bash
sudo dnf upgrade --refresh mirivue-gnome
```

Les mises à jour sont incluses dans les mises à jour DNF habituelles. Pour un essai volontaire des préversions, un [COPR testing distinct](https://copr.fedorainfracloud.org/coprs/pdenams/Mirivue-gnome-testing/) est disponible selon les versions Fedora effectivement construites ; ne l'activez pas pour une installation stable.

## Arch Linux et CachyOS

Le [dépôt Pacman Mirivue](https://github.com/denamiel/mirivue-arch) fournit les deux éditions séparément.

1. Effectuez une seule fois la [configuration du dépôt signé](ARCH.md) : vérification de la clé, ajout du dépôt.
2. Installez l'édition GNOME :

```bash
sudo pacman -Syu mirivue-gnome
```

Les mises à jour suivantes passent par `sudo pacman -Syu`.

## Debian 13 et Ubuntu

Le paquet natif `.deb` est testé dans des sessions GNOME Wayland sur Debian 13, Ubuntu 24.04 et Ubuntu 26.04. L'architecture du paquet est `all` ; cela ne signifie pas que toutes les architectures matérielles et toutes les variantes ont été testées.

1. Ouvrez les [publications GitHub](https://github.com/denamiel/Mirivue-gnome/releases) et choisissez la dernière version stable (sans l'indication Pre-release).
2. Téléchargez le fichier `mirivue-gnome_…_all.deb` et le fichier `SHA256SUMS` de la même publication. Par exemple, [version stable 1.0.8](https://github.com/denamiel/Mirivue-gnome/releases/tag/v1.0.8) du 29 décembre 2026 : `mirivue-gnome_1.0.8-1_all.deb`.
3. Dans un terminal ouvert dans le dossier contenant ces fichiers, vérifiez l'intégrité (le résultat doit indiquer OK) :

```bash
sha256sum --check --ignore-missing SHA256SUMS
```

4. Installez le paquet, ici pour la 1.0.8 :

```bash
sudo apt install ./mirivue-gnome_1.0.8-1_all.deb
```

Utilisez le nom exact du fichier pour une version ultérieure. Les mises à jour suivent la même procédure ; ce canal n'est pas un dépôt APT automatique.

## Ancienne installation manuelle

Si vous utilisiez un ancien installateur `.run`, un lanceur utilisateur peut masquer celui du nouveau paquet. La [procédure de transition documentée](https://github.com/denamiel/Mirivue-gnome#installation-native) détecte et sauvegarde uniquement le lanceur reconnu, sans modifier les préférences.

## En cas de problème

Vérifiez la version, la distribution et les étapes de reproduction. [Documentation complète et support](https://github.com/denamiel/Mirivue-gnome#readme). Les versions maintenues intègrent des protections sur les déplacements et remplacements ; une sauvegarde reste recommandée pour les fichiers importants.
