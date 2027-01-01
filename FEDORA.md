# Mirivue — dépôt Fedora commun / Common Fedora repository

[← Accueil / Home](README.md) · [COPR pdenams/applications](https://copr.fedorainfracloud.org/coprs/pdenams/applications/)

## Français

Le dépôt commun regroupe progressivement les éditions stables de Mirivue. La première étape est disponible pour Fedora 44 et 45 x86_64 : Mirivue KDE 1.3.0 (révision du paquet 4) et Mirivue GNOME 1.0.8 (révision 3). Les RPM signés, la migration depuis les anciens dépôts et le retour arrière ont été testés sur les deux versions de Fedora. Les anciennes sources restent accessibles et les futures publications seront transférées progressivement.

### Préparer une nouvelle installation ou une migration

Vérifiez les éditions et les dépôts actifs (il est normal qu'une seule édition soit installée) :

```bash
rpm -q mirivue-kde mirivue-gnome
dnf5 repo list --enabled
```

Activez le dépôt commun sans désactiver les anciens :

```bash
sudo dnf5 copr enable pdenams/applications
dnf5 repo list --enabled | grep -F 'pdenams:applications'
```

Si DNF demande d'importer la clé du dépôt, comparez son empreinte complète :

```text
881B 7055 10BF 8155 B409 11D1 F1CE FF4A 9A3A 3796
```

N'acceptez pas une clé différente et ne désactivez pas la vérification des signatures.

### Nouvelle installation

Choisissez seulement l'édition que vous souhaitez installer :

```bash
sudo dnf5 install mirivue-kde
# ou / or
sudo dnf5 install mirivue-gnome
```

### Installation existante

Mettez à jour uniquement l'édition installée :

```bash
sudo dnf5 upgrade --refresh mirivue-kde
# ou, si GNOME est installé
sudo dnf5 upgrade --refresh mirivue-gnome
```

Vérifiez l'origine et la version réellement installées :

```bash
dnf5 repoquery --installed --queryformat '%{name}|%{evr}|%{from_repo}\n' mirivue-kde mirivue-gnome
```

L'origine attendue après la migration stable est `copr:copr.fedorainfracloud.org:pdenams:applications`. Une préversion plus récente provenant d'un dépôt testing peut être conservée volontairement. Ne forcez pas de changement de version et gardez les dépôts historiques activés pour l'instant. Vos fichiers et réglages ne sont pas modifiés par l'activation du dépôt.

Les dépôts testing individuels restent distincts : [KDE](https://copr.fedorainfracloud.org/coprs/pdenams/Mirivue-kde-testing/) et [GNOME](https://copr.fedorainfracloud.org/coprs/pdenams/Mirivue-gnome-testing/). Ne pas activer le dépôt commun testing avant qualification.

En cas de problème, conservez vos dépôts existants et signalez le problème dans les [discussions](https://github.com/denamiel/Mirivue/discussions). Ne désactivez pas les signatures.

## English

The common stable repository temporarily coexists with the existing repositories. The signed packages and upgrade/rollback have been tested on Fedora 44 and 45 x86_64: Mirivue KDE 1.3.0 (RPM release 4) and GNOME 1.0.8 (release 3).

Enable with `sudo dnf5 copr enable pdenams/applications`. Verify the full signing-key fingerprint shown above. Install the desired edition using `sudo dnf5 install mirivue-kde` or `sudo dnf5 install mirivue-gnome`. Existing users can upgrade only their installed edition using the commands above. Keep old repositories and existing individual testing choices enabled during the progressive migration. Do not activate the common testing repository yet. Do not force a downgrade or disable signature verification.

Future releases will transition progressively. The existing stable repositories remain available. Your configurations and files are preserved. For help, use [GitHub Discussions](https://github.com/denamiel/Mirivue/discussions).
