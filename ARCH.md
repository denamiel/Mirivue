# Configurer le dépôt Pacman Mirivue

[← Accueil Mirivue](README.md) · [KDE](KDE.md) · [GNOME](GNOME.md)

Pour **Arch Linux et CachyOS x86_64**. Un seul dépôt distribue les deux éditions et leurs mises à jour. La procédure ci-dessous reprend le [guide du dépôt signé](https://github.com/denamiel/mirivue-arch#installation-sur-arch--cachyos-x86_64). Si le dépôt est déjà installé, n'ajoutez pas une seconde section `[mirivue]`.

1. Téléchargez la clé publique et affichez son empreinte :

```bash
curl -fL https://github.com/denamiel/mirivue-arch/releases/download/repository/mirivue-key.asc -o /tmp/mirivue-key.asc
gpg --show-keys --fingerprint /tmp/mirivue-key.asc
```

2. Comparez l'empreinte complète avec celle confirmée par le propriétaire :

```text
F22D CDD1 DF8D 9947 3E00 B8A3 7795 95DA 37BF E3E0
```

Ne considérez pas une empreinte téléchargée avec la clé comme preuve indépendante d'identité. En cas de différence, n'accordez pas la confiance et vérifiez auprès du mainteneur.

3. Si elle correspond :

```bash
sudo pacman-key --add /tmp/mirivue-key.asc
sudo pacman-key --lsign-key F22DCDD1DF8D99473E00B8A3779595DA37BFE3E0
```

4. Ajoutez cette section à la fin de `/etc/pacman.conf`, sans retirer les dépôts existants :

```ini
[mirivue]
SigLevel = Required DatabaseRequired
Server = https://github.com/denamiel/mirivue-arch/releases/download/repository
```

Vous pouvez ouvrir le fichier avec `sudoedit /etc/pacman.conf` et sauvegarder normalement.

5. Installez votre édition avec une mise à jour complète :

```bash
sudo pacman -Syu mirivue-kde
# Ou :
sudo pacman -Syu mirivue-gnome
```

Pour les deux éditions : `sudo pacman -Syu mirivue-kde mirivue-gnome`.

Les mises à jour suivantes utilisent `sudo pacman -Syu`. En cas de conflit, vérifiez la provenance du paquet existant ; ne désactivez pas la vérification des signatures et n'utilisez pas `--overwrite` pour contourner le problème. Aucun compte GitHub ni clé privée nécessaire. [Catalogue et documentation du dépôt](https://github.com/denamiel/mirivue-arch).
