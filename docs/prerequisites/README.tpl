# Installation der benötigten Pakete

Es gibt folgende Möglichkeiten die benötigten Pakete (prerequisites) zu installieren:

  - Mit dem Befehl `tools/prerequisites` können die Pakete automatisch installiert werden.
  - Den Code auf dieser Seite per Copy and Paste auf der Konsole auszuführen, zB in PuTTY per Rechtsclick.

### Getestete Distributionen
  - [Fedora](#fedora)
  - [Debian](#debian)
  - [Devuan](#devuan)
  - [LMDE](#lmde)
  - [Ubuntu](#ubuntu)
  - [Mint](#mint)
  - [Kali](#kali)
  - [Arch](#arch)
  - sonst keine

### Problematische Distributionen
  - Alle AArch64/ARM64 (yf-akcarea-host bitness)
  - Gentoo
  - NixOS
  - Ubuntu ab 25.10 (uutils-coreutils clone)
  - WSL/WSL2

### Alle anderen Distributionen
... sind ungetestet und können funktionieren oder auch nicht. Dies hängt stark von den Fähigkeiten des Bedieners ab.

### Distribution ermitteln
Wenn man vergessen hat welche Linux Version installiert ist kann dies so prüfen:

  - Linux Distribution:
```
$ hostnamectl status
  Operating System: Fedora 33 (Thirty Three)
    Kernel: Linux 5.10.15-200.fc33.x86_64
```

  - Ubuntu/Debian Version:
```
$ lsb_release -d
Description:    Ubuntu 14.04.6 LTS
```

  - Maschinen Typ: `i686` bei 32-Bit x86 und `x86_64` bei 64-Bit x86:
```
$ uname -m
aarch64
```

### Fedora

  - System aktualisieren:
```
sudo dnf -y update && sudo systemctl daemon-reload
```

  - Fedora 45 64-Bit:
```
sudo dnf -y install %%Fedora-45%%
```

  - Fedora 42/43/44 64-Bit:
```
sudo dnf -y install %%Fedora-42%%
```

  - Fedora 41 64-Bit:
```
sudo dnf -y install %%Fedora-41%%
```

  - Fedora 40 64-Bit:
```
sudo dnf -y install %%Fedora-40%%
```

  - Fedora 37/38/39 64-Bit:
```
sudo dnf -y install %%Fedora-37%%
```

  - Fedora 36 64-Bit:
```
sudo dnf -y install %%Fedora-36%%
```

  - Fedora 35 64-Bit:
```
sudo dnf -y install %%Fedora-35%%
```

  - Fedora 33/34 64-Bit:
```
sudo dnf -y install %%Fedora-33%%
```

  - Falls auf dem folgenden System ein 64-Bit Linux installiert ist wird zusätzlich benötigt:
```
sudo yum -y install ncurses-devel.i686 glibc-devel.i686 libgcc.i686
```

  - Fedora ~20 32-Bit:
```
sudo yum -y install %%Fedora-20%%
```

### Debian

  - System aktualisieren:
```
sudo apt -y update
sudo apt -y upgrade
sudo apt -y dist-upgrade
```

  - Debian 13/14 64-Bit:
```
sudo apt -y install %%Debian-13%%
```

  - Debian 12 64-Bit:
```
sudo apt -y install %%Debian-12%%
```

  - Debian 11 64-Bit:
```
sudo apt -y install %%Debian-11%%
```


### Devuan
Devuan wurde schon erfolgreich zum Bauen benutzt. Einfach die Pakete installieren, die für Debian vorgeschlagen werden.


### LMDE
LMDE (Linux Mint Debian Edition) wurde schon erfolgreich zum Bauen benutzt. Einfach die Pakete installieren, die für Debian vorgeschlagen werden.


### Ubuntu

  - Deutsche Tastaturbelegung:<br>
Siehe [ubuntu.com: LocaleConf](https://help.ubuntu.com/community/LocaleConf)
```
sudo apt-get -y install console-data && sudo locale-gen de_DE && sudo dpkg-reconfigure console-data && exit
```

  - 32-Bit (Multiarch) aktivieren:<br>
Siehe [debian.org: Multiarch HOWTO](https://wiki.debian.org/Multiarch/HOWTO) und [heise.de: Pakete für mehrere CPU-Architekturen in Linux installieren](http://heise.de/-2056403)
```
# dpkg --print-foreign-architectures
sudo dpkg --add-architecture i386
sudo apt-get -y update
```

  - System aktualisieren:
```
sudo apt-get -y update
sudo apt-get -y upgrade
sudo apt-get -y dist-upgrade
```

  - uutil-Coreutils Problem ab Ubuntu 25.10:<br>
Canonical Ltd. hat die GNU-Coreutils (GPL) durch uutil-Coreutils (MIT+Rust+Code-of-Conduct) ersetzt, was viele Probleme, unter anderem mit `pseudo-host` verursacht.
Siehe [Carefully But Purposefully Oxidising Ubuntu](https://discourse.ubuntu.com/t/carefully-but-purposefully-oxidising-ubuntu/56995) und
[Der Wechsel von Ubuntu 25.10 zu Rust Coreutils verursacht bei einigen ausführbaren Dateien erhebliche Probleme](https://www.reddit.com/r/linux/comments/1nr1bas/ubuntu_2510s_move_to_rust_coreutils_is_causing/?tl=de).<br>
Die Fehlermeldung lautet `couldn't allocate absolute path for 'null'`.<br>
Grundsätzlich ist von uutil-Coreutils abzuraten da diese unausgereift und vielfältige [Fehler in allen möglichen tools](https://freetz-ng.github.io/freetz-ng/NEWS/#2025-11-21) wie date, cp, mv, base64, du, sort, tail, ls, md5sum, dd, sudo usw usf aso aufweisen.<br>
Workaround: Deinstallation von uutil-Coreutils und gleichzeitige Installation von GNU-Coreutils mittels
```
sudo apt-get remove --allow-remove-essential coreutils-from-uutils
```

  - Ubuntu 26/27 64-Bit:
```
sudo apt-get -y install %%Ubuntu-26%%
```

  - Ubuntu 23/24/25 64-Bit:
```
sudo apt-get -y install %%Ubuntu-23%%
```

  - Ubuntu 22 64-Bit:
```
sudo apt-get -y install %%Ubuntu-22%%
```

  - Ubuntu 20/21 64-Bit:
```
sudo apt-get -y install %%Ubuntu-20%%
# sqlite-32bit lässt sich mit apt nicht installieren, aber mit apt-get schon. Siehe auch:
# https://developpaper.com/ubuntu-solves-the-problem-of-libsqlite3-0-dependency-recommended/
sudo apt -y install libzstd-dev:i386 sqlite3:i386
```

  - Ubuntu 18/19 64-Bit:
```
sudo apt-get -y install %%Ubuntu-18%%
```

  - Ubuntu 15/16/17 64-Bit:
```
sudo apt-get -y install %%Ubuntu-15%%
```

  - Ubuntu 14 64-Bit:
```
sudo apt-get -y install %%Ubuntu-14%%
```
Zusätzlich muss manuell installiert werden:
```
cmake min v3.4.3  https://ftp.osuosl.org/pub/blfs/conglomeration/cmake/cmake-3.4.3.tar.gz
cpio min v2.12    https://ftp.gnu.org/gnu/cpio/cpio-2.12.tar.bz2
make min v3.82    https://ftp.gnu.org/gnu/make/make-3.82.tar.bz2
libzstd min v0    https://github.com/facebook/zstd/releases/download/v1.4.9/zstd-1.4.9.tar.gz
```
Und ausserdem falls ccache gebaut werden soll:
```
cmake min v3.10   https://ftp.osuosl.org/pub/blfs/conglomeration/cmake/cmake-3.10.3.tar.gz
gmp min v4.2      https://ftp.gnu.org/gnu/gmp/gmp-4.2.4.tar.bz2
mpfr min v2.4     https://ftp.gnu.org/gnu/mpfr/mpfr-2.4.2.tar.xz
mpc min v0.8      https://gcc.gnu.org/pub/gcc/infrastructure/mpc-0.8.1.tar.gz
gcc min v6        https://ftp.gnu.org/gnu/gcc/gcc-6.5.0/gcc-6.5.0.tar.xz
# export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:/usr/local/lib:/usr/local/lib64:/usr/local/lib32"
```

  - Falls auf den folgenden Systemen ein 64-Bit Linux installiert ist wird zusätzlich benötigt:
```
sudo apt-get -y install libc6-dev-i386 lib32ncurses5-dev gcc-multilib lib32stdc++6
```

  - Ubuntu 15 32-Bit / Debian 8: Zusätzlich zu Ubuntu 13/14 32-Bit wird benötigt:
```
sudo apt-get -y install libtool-bin
```

  - Ubuntu 13/14 32-Bit:
```
sudo apt-get -y install %%Ubuntu-13%%
```

  - Ubuntu 10/11/12 32-Bit:
```
sudo apt-get -y install %%Ubuntu-10%%
```

  - Ubuntu 9.04 32-Bit (kein automake 1.8, "ecj" statt "ecj-bootstrap"):
```
sudo apt-get -y install %%Ubuntu-09%%
```

### Mint
Mint wurde schon erfolgreich zum Bauen benutzt. Einfach die Pakete installieren, die für Ubuntu vorgeschlagen werden.

### Kali
Kali rolling wurde schon erfolgreich zum Bauen benutzt. Einfach die Pakete installieren, die für Ubuntu vorgeschlagen werden.
Das meiste wird bei Kali sowieso schon dabei installiert sein.

### Arch
Unter Arch wurde das Metapackage [freetz-ng-tools](https://aur.archlinux.org/packages/freetz-ng-tools-git)<sup>AUR</sup> erfolgreich zum Bauen benutzt.

