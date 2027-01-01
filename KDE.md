# Mirivue KDE

[← Accueil Mirivue](README.md) · [Sources et documentation technique](https://github.com/denamiel/Mirivue-kde) · [Mirivue GNOME](GNOME.md)

Édition destinée à KDE Plasma, s'appuyant sur Qt, KDE et les services KIO. Les deux panneaux, les aperçus multimédias et la recherche s'intègrent à l'environnement KDE. Version stable : **[1.3.0](https://github.com/denamiel/Mirivue-kde/releases/tag/v1.3.0)**.

## Choisir votre système

- [Fedora 44 / 45 x86_64](#fedora)
- [Arch Linux / CachyOS x86_64](#arch-linux-et-cachyos)
- [Kubuntu 26.04 amd64](#kubuntu-2604)

## Fedora

### Première installation

Activez le [dépôt COPR stable commun](https://copr.fedorainfracloud.org/coprs/pdenams/applications/) (dépôt communautaire, distinct des dépôts officiels Fedora). Vérifiez la [clé et les instructions de migration](FEDORA.md).

```bash
sudo dnf5 copr enable pdenams/applications
sudo dnf5 install mirivue-kde
```

Lancez Mirivue KDE depuis le menu des applications ou avec `mirivue-kde`.

### Mise à jour

Si vous utilisiez le [dépôt historique](https://copr.fedorainfracloud.org/coprs/pdenams/Mirivue-kde/), suivez le [guide Fedora](FEDORA.md) pour activer le dépôt commun. Gardez pour l'instant le dépôt historique et votre éventuel dépôt testing individuel activés. Aucune migration automatique de votre configuration n'est effectuée.

```bash
sudo dnf upgrade --refresh mirivue-kde
```

Les mises à jour sont incluses dans les mises à jour DNF habituelles. Pour un essai volontaire des préversions, il existe un [COPR testing distinct](https://copr.fedorainfracloud.org/coprs/pdenams/Mirivue-kde-testing/) ; ne l'activez pas pour une installation stable.

## Arch Linux et CachyOS

Le [dépôt Pacman Mirivue](https://github.com/denamiel/mirivue-arch) est commun aux deux éditions, avec deux paquets indépendants.

1. Effectuez une seule fois la [configuration du dépôt signé](ARCH.md) : vérification de la clé, ajout du dépôt.
2. Installez l'édition KDE :

```bash
sudo pacman -Syu mirivue-kde
```

Les mises à jour suivantes passent par `sudo pacman -Syu`.

## Kubuntu 26.04

Le paquet natif Debian est qualifié pour **Kubuntu 26.04, amd64**. Il exige KIO 6.21 ou plus récent ; Debian 13 fournit une version trop ancienne. Ne forcez pas l'installation sur un système non qualifié.

1. Ouvrez la [liste des publications](https://github.com/denamiel/Mirivue-kde/releases) et choisissez la dernière publication stable **kubuntu-26.04-deb**, en évitant les anciennes versions.
2. Téléchargez le fichier `mirivue-kde_…_amd64.deb` et le fichier `SHA256SUMS` de la même publication. La [publication stable 1.3.0](https://github.com/denamiel/Mirivue-kde/releases/tag/kubuntu-26.04-deb-v1.3.0-1) propose le paquet `mirivue-kde_1.3.0-1_amd64.deb`.
3. Ouvrez un terminal dans le dossier contenant ces deux fichiers. Vérifiez le fichier (le résultat doit indiquer OK) :

```bash
sha256sum --check --ignore-missing SHA256SUMS
```

4. Installez ce paquet, par exemple pour 1.3.0 :

```bash
sudo apt install ./mirivue-kde_1.3.0-1_amd64.deb
```

Pour une version ultérieure, utilisez le nom exact du fichier téléchargé. Lancez Mirivue KDE dans le menu. Pour mettre à jour, téléchargez le nouveau paquet stable et vérifiez-le de la même manière : il n'existe pas de dépôt APT automatique pour cette édition.

## Sécurité des opérations de fichiers

Les copies et déplacements utilisent KIO. Les versions actuelles intègrent des protections provisoires contre certaines pertes de données lors du remplacement et du déplacement entre volumes. La source est conservée lorsque le déplacement doit être remplacé par une copie explicite. Vérifiez les fichiers copiés avant toute suppression manuelle. Voir [portée et limites des protections KIO](https://github.com/denamiel/Mirivue-kde/blob/main/docs/audit-kio-integrity.md).

## En cas de problème

Vérifiez la version et la distribution, ne forcez pas une installation incompatible et n'abaissez pas la vérification des signatures. [Documentation complète et liens de support](https://github.com/denamiel/Mirivue-kde#readme).
