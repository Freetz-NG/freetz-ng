# Neuigkeiten

### 2026-12-06
Es folgte auf die kaputten Uploads von Release-Firmware noch ein kaputter Upload der Sourcen für 7620 von AVM, diese Datei hat auf osp.avm.de 0 Bytes.<br>
Ob AVM auch beim Downloadserver den Speicher halbiert hat?<br>

  - Siehe [source-files-FRITZ.Box_7620-miami-08.51.tar.gz](https://osp.avm.de/fritzbox/fritzbox-7620/source-files-FRITZ.Box_7620-miami-08.51.tar.gz)<br>

### 2026-12-05
Bei AVM scheint nicht nur die Qualitätskontrolle "zu kurz zu kommen", sondern Firmwareupdates selbst auch - diese 3 .image-Dateien sind unvollständig und abgeschnitten.<br>
`tar tvf` meldet: `tar: Unerwartetes Dateiende im Archiv.` - `tar: Error is not recoverable: exiting now`<br>

Siehe<br>

   - [FRITZ.Powerline_1240_AX.275.08.51.image](https://download.avm.de/fritzpowerline/fritzpowerline-1240-ax/deutschland/fritz.os/FRITZ.Powerline_1240_AX.275.08.51.image) (md5:`b1b2febfde2325d9dd471091b32e0fe9`)
   - [FRITZ.Powerline_1240_AX.275.08.51.image](https://download.avm.de/fritzpowerline/fritzpowerline-1240-ax/other/fritz.os/FRITZ.Powerline_1240_AX.275.08.51.image) (md5:`b1b2febfde2325d9dd471091b32e0fe9`)
   - [FRITZ.Powerline_1260.249.08.51.image](https://download.avm.de/fritzpowerline/fritzpowerline-1260/deutschland/fritz.os/FRITZ.Powerline_1260.249.08.51.image) (md5:`0a0078fc893fab952aacf1caa08551ab`)
   - [FRITZ.Powerline_1260.249.08.51.image](https://download.avm.de/fritzpowerline/fritzpowerline-1260/other/fritz.os/FRITZ.Powerline_1260.249.08.51.image) (md5:`0a0078fc893fab952aacf1caa08551ab`)
   - [FRITZ.Powerline_1260E.157.08.51.image](https://download.avm.de/fritzpowerline/fritzpowerline-1260e/deutschland/fritz.os/FRITZ.Powerline_1260E.157.08.51.image) (md5:`4948b9ae847941e7cf6ede73992fdfaf`)
   - [FRITZ.Powerline_1260E.157.08.51.image](https://download.avm.de/fritzpowerline/fritzpowerline-1260e/other/fritz.os/FRITZ.Powerline_1260E.157.08.51.image) (md5:`f17abe7b040e16d2cecdfa1bdc69b0dc`)

### 2026-11-29
Nochmal der Hinweis: Das Standardloginverfahren wurde zum webbasierten `new-login` geändert.<br>
Die Passwortverschlüsselung vom alten und neuen Verfahren ist nicht kompatibel.
Daher ist nach einem Update das Passwort entweder `freetz` oder falls verfügbar
das AVM-Gerätepasswort vom Boden des Gerätes.<br>
Es kann auch schon vor dem Updaten von Freetz ein eigenes Passwort gesetzt werden.<br>

Siehe<br>

   - [b0a475a7](https://github.com/Freetz-NG/freetz-ng/commit/b0a475a7799ec9529523ed2d2440c1b13622a008)<br>
   - [Passwort setzen](https://freetz-ng.github.io/freetz-ng/make/mod/#passwort-zurucksetzen)<br>

### 2026-11-21
In der letzten Zeit hat es Sicherheitsverbesserungen rund um das Freetz-Webinterface gegeben.
Es wurden `modcgi` und `haserl` gepatch und ein CSRF-Schutz eingebaut.
Außerdem gab es viele Korrekturen rund um `new-login`, ein webbasiertes Loginverfahren mit SID und Timeout.
Dieses Loginverfahren ist nun das Standardloginverfahren und kann wenn nötig wieder im Freetz-Webif deaktiviert werden.
Falls `new-login` noch nie konfiguriert wurde ist das Standardpasswort bei alten Geräten `freetz`,
bei neueren Geräten mit `webgui_pass` ist es das auf den Boden der Fritzbox gedruckte AVM-Passwort!<br>
Außerdem wurde das Package [Stunnel](make/stunnel) überarbeitet, es ermöglicht den Zugriff auf der Freetz-Webif via HTTPS.
In der Standardkonfiguration nutzt es der HTTPS-Zertifikat welches im Fritzos hinterlegt ist,
also entweder ein selbst generiertes oder hochgeladenes.
Auf das Freetz-Webif kann nach dem Starten von Stunnel über Port `:4433` statt wie bisher `:81` zugegriffen werden: `https://fritz.box:4433/`

Siehe<br>

   - [Passwort zurücksetzen](https://freetz-ng.github.io/freetz-ng/make/mod/#passwort-zurucksetzen)<br>
   - [Standardloginverfahren ändern](https://freetz-ng.github.io/freetz-ng/make/mod/#standardloginverfahren-andern)<br>

### 2026-11-13
Eine Firmware kann als "Reproducible build" (`FREETZ_REPRODUCIBLE`) gebaut werden, dh bei<br>
gleichem GIT-Stand und gleicher .config soll immer ein identisches .image erzeugt werden.<br>
Falls Fehler bei aktivierter Option auftreten ist die Ursache vermutlich, dass squashfs<br>
ohne Backport gebaut wurde.<br>
Abhilfe entsprechend des ausgewählten Gerätes:<br>

   - `make squashfs2-host-recompile`
   - `make squashfs3-host-recompile` 
   - `make squashfs4-be-host-recompile`
   - `make squashfs4-le-host-recompile`

### 2026-11-11
Der Start von `make` wurde beschleunigt. So wird zum Beispiel `make menuconfig` schneller<br>
angezeigt und `make olddefconfig` benötigt bei mir nur noch 1,5 statt 9 Sekunden.

Siehe<br>

   - [9c017e00](https://github.com/Freetz-NG/freetz-ng/commit/9c017e0085457bec5dc27f0b397a1e6b753be38a)<br>
   - [d5bd114b](https://github.com/Freetz-NG/freetz-ng/commit/d5bd114bc436e4abb5e4a98a171f083b9a413f94)<br>
   - [de15e2f3](https://github.com/Freetz-NG/freetz-ng/commit/de15e2f3b6e35519d129ecf6cb79dc6b67d4cc25)<br>

### 2026-10-26
Höhere Preise, dafür halber RAM und halber Flash. Bis zu 7 Fritzboxen betroffen.

  - Siehe [Router-FAQ.de: Hat FRITZ! den Speicher (der FRITZ!Box 5690 Pro) halbiert?](https://www.router-faq.de/?id=newsuinfo&newsuinfo=202610_fb5690prospeicher)<br>

### 2026-10-25
Das menuconfig von kconfig nutzt jetzt das neue Theme `dark`, vorher war es `bluetitle`.<br>
Es stehen 5 Themes zur Auswahl: `menuconfig` - `Toolchain options` - `Theme for menuconfig`<br>

  - Siehe [28a3e561](https://github.com/Freetz-NG/freetz-ng/commit/28a3e5611371dbfbb361db7f51e9410a87529d4c)<br>

### 2026-10-20
Es gibt jetzt keine host-tools mehr die ausschliesslich 32-Bit unterstützen. Somit kann alles auch unter aarch64 genutzt werden.<br>
Siehe<br>

   - [a609823d](https://github.com/Freetz-NG/freetz-ng/commit/a609823d9cade184862e15fa4a18fb721ce0b8a9)<br>
   - [ee4d76a7](https://github.com/Freetz-NG/freetz-ng/commit/ee4d76a790142f424f4a0b79967877e20adcf422)<br>

### 2026-10-18
Im menuconfig können bereits manche Fritzos 8.5x ausgwählt werden. Diese sind NICHT GETESTET.<br>
Außerdem passen viele Patches noch nicht und brechen ab. Workaround: Problem beheben oder Patch deselektieren!<br>

### 2026-09-29
AVM hat die Recovery für 1700, 2700 und 5690xgs gepimpt.
Diese unterstützen nun U-Boot und recovern via IPv6.<br>
Sie wurden mit [Slint](https://slint.dev/) erstellt welches auf Rust setzt...
In VMs gibt es Probleme durch die schicke 3D-Grafik.<br>

### 2026-09-25
Es wurde ein neuer [Tag](https://github.com/Freetz-NG/freetz-ng/tags) `ng26090` erstellt.<br>
Ein Tag sollte wie in der [README](https://github.com/Freetz-NG/freetz-ng#or-clone-a-single-tag) beschrieben mit git ausgecheckt werden.<br>

  - Siehe [ng26090](https://github.com/Freetz-NG/freetz-ng/releases/tag/ng26090)<br>

### 2026-08-26
Riesen Update bei AVM.<br>
Es war scheinbar kein Fehler dass vor 2 Wochen eine via AVM-Juis ausgelieferte URL zu einem Firmware-Image als http**S**-URL ausgeliefert wurde.
Heute kamen 2 weitere dazu! Es sind somit schon insgesammt 3!

   - [855246b7](https://github.com/Freetz-NG/freetz-ng/commit/855246b7458c28207a6f8d034a32687222e413f6)<br>
   - [644e6a28](https://github.com/Freetz-NG/freetz-ng/commit/644e6a28a529a1a77843b5754e46002f3ff949d7)<br>
   - [Links von AVM-Juis](https://freetz-ng.github.io/freetz-ng/juis/)<br>

### 2026-08-01

AVM hat die Paketbeschleunigung scheinbar noch immer nicht richtig im Griff.
Es mehren sich die Hinweise dass die Internetverbindung von der Fritzbox wieder sinnfrei gedrosselt wird.
Auslöser ist wie gehabt AVM's legendäre Hardwarebeschleunigung aka PacketAccelerator aka AVM-PA.<br>
Dieser hat schon mit Fritzos 5 und einer 7390 vor 13 Jahren beim Abheben eines Telefonhörers am ISDN-Telefon die Bandbreit massiv beschnitten.
Außerdem wurde mit jedem Tag längerer Laufzeit die Bandbreite mehr und mehr verringert.
Freetz stellte den Spuk über Kernelpatches ab.<br>
Dieses Kunstwerk ist auch die Ursache dafür dass seitdem eine Fritzbox nur von 1 Gerät gleichzeitig auf der externen IPv4 angepingt werden kann.
Bei 2 gleichzeitigen Anfragen hat jedes Gerät ~50% Verlust, usw.<br>
Zum Testen kann der PA bis zum nächsten Reboot mit einem beherzten `echo disable > /proc/net/avm_pa/control` deaktiviert werden, oder über die überflüssig umständlich zu erreichende "Support" Seite im GUI.

Siehe<br>

   - [Freetz: PA & 7390 5.52, 2013](https://github.com/Freetz-NG/freetz-ng/commit/ffafdd91269c625f47b65d3fd968a469c4b49ab7)<br>
   - [IPPF: Unerklärliches Bandbreitenproblem](https://www.ip-phone-forum.de/threads/326676/)<br>
   - [Heise: Hersteller bestätigt Fehler in FritzOS 8.20 ](https://heise.de/-11173525 )<br>
   - [Reddit: FRITZ!Box 7690 seit 8.20 wlan Geschwindigkeit wird nach 1 Tag gedrosselt ](https://www.reddit.com/r/fritzbox/comments/1quwe5p/fritzbox_7690_seit_820_wlan_geschwindigkeit_wird/)<br>
   - [AVM 7510 8.26 Changelog: **Behoben** In besonderen Konstellationen konnte über DSL-Verbindungen nur ein Internetdurchsatz von bis zu 10 MBit/s erreicht werden](https://download.avm.de/fritzbox/fritzbox-7510/deutschland/fritz.os/info_de.txt)<br>
   - [AVM 7583 8.26 Changelog: **Behoben** Übertragungsrate zum Internet an bestimmten Anschlüssen beeinträchtigt.](https://download.avm.de/fritzbox/fritzbox-7583/deutschland/fritz.os/info_de.txt)<br>
   - [AVM 7620 8.26 Changelog: **Verbesserung** Datendurchsatz im Upload bei Internetzugriff via WAN-Anschluss optimiert](https://download.avm.de/fritzbox/fritzbox-7620/deutschland/fritz.os/info_de.txt)<br>

### 2026-06-22
Die Updateprüfung Juis benötigt mindestens für Geräte ab HWR277 zusätzlich eine Authorization mit einem Bearer-Token - ansonsten bleibt alles gleich.
Ohne Token bekommt man eine gültige Antwort aber es wird kein Update gefunden!<br>
Dieser Token kann von `dca.avm.de` abgerufen werden.
Dazu wird mTLS verwendet bei dem man sich mit einem `avm_dev_cert` authorisieren muss.
Es ist in einer `avmzertifikate` .tar-Datei im `/proc` zu finden.
Es ist für jede Fritzbox individuell und enthält unter anderem die `HWRevision` und `MACA`,
also um welche Fritzbox es sich handelt sowie die einzigartige MAC-Adresse der Fritzbox.
Es ist von `AVM Device Production CA` signiert die wiederum von `AVM Device Manufacturer CA`signiert ist.
Die `AVM Device Production CA` ist nicht immer die gleiche, vermutlich je HWR eine.<br>
In der Juis-Anfrage muss die `Serial` diese 'MACA' sein und die `HW` diese 'HWRevision', ansonsten gibt es auch nie positive Antworten.<br>
Man kann also mit Juis nur noch Updates für die eigenen Fritzboxen (HWRevision) finden.<br>
Durch die eindeutige identifizierbarkeit der Anfrage mittels MAC-Adresse (MACA) öffnen sich AVM und dem Staat ganz fantastisch Möglichkeiten.
So kann zum Beispiel einem einzelnen Gerät gezielt eine ganz persönlich "optimierte" Firmwareversionen verpasst werden.<br>
<br>
Im Freetz-Webif unter `System` nutzt die "Prüfung der Firmwareversion" diesen Mechanismus
wenn im `menuconfig` die Option `Add juis_bearer` ausgewählt wurde, die unter anderem OpenSSL benötigt.<br>
Das `juis_bearer` Script kann auf der Fritzbox dazu genutzt werden das `avmzertifikate` Zertifikat zu exportieren
und auf dem Computer mit `tools/juis_bearer` zu importieren.<br>
<br>
Vielen Dank an [@LizenzFass78851](https://github.com/LizenzFass78851) für die Hilfe dabei!<br>

  - Siehe [Discussions](https://github.com/orgs/Freetz-NG/discussions/1415)<br>

### 2026-02-26
Es wurde ein neuer [Tag](https://github.com/Freetz-NG/freetz-ng/tags) `ng26020` erstellt.<br>
Ein Tag sollte wie in der [README](https://github.com/Freetz-NG/freetz-ng#or-clone-a-single-tag) beschrieben mit git ausgecheckt werden.<br>

  - Siehe [ng26020](https://github.com/Freetz-NG/freetz-ng/releases/tag/ng26020)<br>

### 2026-02-25
Die Updateprüfung Juis liefert für Geräte ab HWR277 keine Ergebnisse mehr. Vermutlich hat AVM etwas<br>
an der Abfrage verändert. Jemand mit so einem Gerät müsste diese Abfrage mit tcpdump mitschneiden!<br>

  - Siehe [Discussions](https://github.com/orgs/Freetz-NG/discussions/1415)<br>

### 2026-02-24
Die Architektur "armeb" funktioniert und wurde mit verschiedenen Cable 63xx Fritzboxen getestet.<br>
Von der 6340 fehlt noch eine Firmware mit Fritzos 6, zum Beispiel 115.06.04, 115.06.05 oder 115.06.31.<br>

### 2026-01-24
Kurzer Überblick über den aktuellen Stand von Freetz-NG:<br>

  - FritzOS 8.2 funktioniert soweit, es sind aber noch nicht alle Remove-Patches getestet (die die ich selbst nicht verwende).
  - Es gibt momentan recht viel Pull-Requests für die teilweise noch einiges an Nacharbeit nötig ist. Dazu habe ich wenig bis keine Zeit.
  - Die neue Architektur "armeb" für Cable 63xx Fritzboxen wurde hinzugefügt, bootet aber aus unbekanntem Grund noch nicht auf Hardware.
    Bei diesen alten Fritzboxen wird die uClibc von AVM noch wegen kleinem Flashspeicher von Freetz ersetzt.
  - Die neue Architektur "aarch64" für momentan nur 5690xgs wurde hinzugefügt, aber mangels Hardware nicht getestet und es gibt noch keine Sourcen von AVM.

### 2025-11-22
Die Fritzbox 5690xgs ist die erste mit einm 64-Bit `aarch64 (le)` Linux-Kernel. Da es sich um einen ARM-Prozessor handelt<br>
können keine 32-Bit Dateien mehr ausgeführt werden.<br>
Grundsätlich kann man aarch64 mit Freetz-NG compilieren, mangels [Sourcen von AVM](mailto:fritzbox_info@avm.de) fehlen noch Configs und evtl Patches.<br>
Ausserdem sind für Libraries wegen dem Pfad `lib64` noch Anpassungen notwendig, manches wird ganz inkompatibel sein.<br>

### 2025-11-21
Warnung vor Ubuntu 25.10! Dieses wechselte von GNU-Coreutils zu uutils-Coreutils.<br>
Der Vorteil für Canonical ist der Wechsel der Lizenz von GNU zu MIT. Auserdem sind die uutils-Coreutils mit fancy Rust programmiert und haben einen zeitgemässen
Code-Of-Conduct. Das war's dann auch schon mit den Vorteilen.<br>
Die Nachteile sind Sicherheitslücken zB in sudo die das Passwort offenlegt. Oder dass keine unbeaufsichtigten Sicherheitsupdates anderer Komponenten mehr
eingespielt werden, da uutils-Coreutils die Checksumme ganz individuell (falsch) berechnet. "Unschön" ist auch dass uutils-Coreutils alle Parameter
akzeptiert die es in GNU-Coreutils gibt - die noch nicht implementiert sind werden stillschweigend ohne Fehlermeldung ignoriert, zB bei sort.
Immerhin ist uutils-Coreutils laut Release-Notes schon ganze 85,80% kompatibel zu GNU-Coreutils! Da ist es schon fast ein Vorteil dass uutils-Coreutils bis zu
17x langsamer als die GNU-Coreutils sind, man kann sich in der Zeit Gedanken über eine bessere Linux-Distribution (vielleicht Fedora?) machen.
Es gibt weitere witzige Fehler in date, cp, mv, base64, du, sort, tail, ls, md5sum, dd, sudo die man beim schmökern in den über 400 offenen Issues auf Github
findet.<br>
Falls man schon Ubuntu 25.10 benutzt hilft ein nachhaltiges `sudo apt-get remove --allow-remove-essential coreutils-from-uutils`<br>
Siehe<br>

   - [https://github.com/advisories/GHSA-c978-wq47-pvvw](https://github.com/advisories/GHSA-c978-wq47-pvvw)
   - [https://www.phoronix.com/news/sudo-rs-security-ubuntu-25.10](https://www.phoronix.com/news/sudo-rs-security-ubuntu-25.10)
   - [https://www.reddit.com/r/linux/comments/1ov5q57/sudors_affected_by_multiple_security/](https://www.reddit.com/r/linux/comments/1ov5q57/sudors_affected_by_multiple_security/)
   - [https://www.reddit.com/r/linux/comments/1oetmbo/ubuntu_2510_unattended_upgrades_broken_due_to/](https://www.reddit.com/r/linux/comments/1oetmbo/ubuntu_2510_unattended_upgrades_broken_due_to/)
   - [https://github.com/uutils/coreutils/issues/8573](https://github.com/uutils/coreutils/issues/8573)
   - [https://github.com/uutils/coreutils/releases](https://github.com/uutils/coreutils/releases)
   - [https://askubuntu.com/questions/1309213/du-reports-wrong-folder-size](https://askubuntu.com/questions/1309213/du-reports-wrong-folder-size)
   - [https://askubuntu.com/questions/1557259/sort-command-ignores-locale-rules-for-capitalization-accentuation-and-special](https://askubuntu.com/questions/1557259/sort-command-ignores-locale-rules-for-capitalization-accentuation-and-special)
   - [https://bugs.launchpad.net/ubuntu/+source/makeself/+bug/2125535](https://bugs.launchpad.net/ubuntu/+source/makeself/+bug/2125535)
   - [https://www.phoronix.com/news/Ubuntu-Rust-Coreutils-Perf](https://www.phoronix.com/news/Ubuntu-Rust-Coreutils-Perf)
   - [https://github.com/uutils/coreutils/pull/8750](https://github.com/uutils/coreutils/pull/8750)
   - [https://github.com/VirtualBox/virtualbox/issues/226](https://github.com/VirtualBox/virtualbox/issues/226)
   - [https://www.webpronews.com/ubuntu-25-10-tests-rust-coreutils-checksum-errors-and-performance-challenges/](https://www.webpronews.com/ubuntu-25-10-tests-rust-coreutils-checksum-errors-and-performance-challenges/)
   - [https://www.phoronix.com/news/Ubuntu-25.10-Coreutils-Makeself](https://www.phoronix.com/news/Ubuntu-25.10-Coreutils-Makeself)

### 2025-09-30
Es wurde ein neuer [Tag](https://github.com/Freetz-NG/freetz-ng/tags) `ng25090` erstellt.<br>
Ein Tag sollte wie in der [README](https://github.com/Freetz-NG/freetz-ng#or-clone-a-single-tag) beschrieben mit git ausgecheckt werden.<br>

  - Siehe [ng25090](https://github.com/Freetz-NG/freetz-ng/releases/tag/ng25090)<br>

### 2025-09-11
*Trommelwirbel* Die Kernel-.config aus dem 7530ax 8.20 Quellcodekonglomerat scheint zu 100% die wirklich<br>
von AVM genutzte zu sein! Durch autofix bzw oldconfig werden keine neuen oder unbekannten Optionen erkannt.<br>
Zu den ganzen Kernel der 8.10-Labor fehlen nach wie vor die Sourcen von AVM.<br>
UPDATE: Auch die Sourcen der 1700 und 2700 bringen die wahrscheinlich genutzte Kernel-.config mit!<br>
Siehe<br>

   - [Sourcecode von AVM anfordern](https://github.com/orgs/Freetz-NG/discussions/134)<br>
   - [osp.avm.de/](https://osp.avm.de)<br>
   - [freetz-ng.github.io/freetz-ng/osp/](https://freetz-ng.github.io/freetz-ng/osp/)<br>

### 2025-08-07
Neue "Sicherheitsinfos zu Updates" auf avm.de wurden heute veröffentlicht.<br>
Sie tragen das "Veröffentlichungsdatum" "31.01.2024", "16.09.2024" und "09.01.2025".<br>

  - Siehe [AVM Sicherheitsinfos zu Updates](https://avm.de/service/sicherheitsinfos-zu-updates/)<br>

### 2025-08-06
AVM ist "on the fritz"<br>
Es werden keine "AVM FRITZ!Box"en mehr verkauft sondern "FRITZ! FRITZ!Box", "FRITZ! FRITZ!Smart",<br>
"FRITZ! FRITZ!Repeater", "FRITZ! FRITZ!Powerline" und "FRITZ! FRITZ!Fon"s.<br>

  - Siehe [AVM Impressum](https://avm.de/impressum/)<br>

### 2025-07-31
Für "Labor"-Firmware wird die `.zip`-Datei nicht mehr automatisch heruntergeladen. Diese Datei muss manuell<br>
heruntergeladen und die `.image`-Datei in das Verzeichnis `dl/fw/` gespeichert werden.<br>
Ob Labors in Zukunft überhaupt noch unterstützt werden ist fraglich, da es von AVM fast nie GPL-Quellcode gibt.<br>
Siehe<br>

   - [Sourcecode von AVM anfordern](https://github.com/orgs/Freetz-NG/discussions/134)<br>
   - [ad863721](https://github.com/Freetz-NG/freetz-ng/commit/ad86372180ace8e6f8a3864d11831bb5ec9b859f)<br>
   - [b0712c52](https://github.com/Freetz-NG/freetz-ng/commit/b0712c522dd99b11c5be5078de83bef8ff932beb)<br>

### 2025-04-21
Warnung vor GCC 15! Damit kann momentan nicht alles funktionierend compiliert werden.<br>
Obwohl diese Version noch nicht veröffentlich wurde ist sie in `Fedora 42` bereits Standard.<br>
Siehe<br>

  - [GCC 15 Release Series](https://gcc.gnu.org/gcc-15/changes.html)<br>
  - [Fedora 42 GNU Toolchain](https://fedoraproject.org/wiki/Changes/GNUToolchainF42)<br>

### 2025-03-06
Es wurde ein neuer [Tag](https://github.com/Freetz-NG/freetz-ng/tags) `ng25030` erstellt.<br>
Ein Tag sollte wie in der [README](https://github.com/Freetz-NG/freetz-ng#or-clone-a-single-tag) beschrieben mit git ausgecheckt werden.<br>

  - Siehe [ng25030](https://github.com/Freetz-NG/freetz-ng/releases/tag/ng25030)<br>

### 2025-02-28
Das Deutsches Telekom wird das Fernmeldegeheimnis ignorieren und anlasslos in allen SMS herumschnüffeln.<br>
Kein Treppenwitz, ab 1. April ~~1984~~ 2025 geht es los! Das Deutsches Telekom wird ein sogenanntes "SMS-Firewall" ohne<br>
Zustimmung zwangsaktivieren. Dies bedeutet daß SMS nur noch zugestellt werden wenn Absender, Inhalt, Uhrzeit etc<br>
dem Deutsches Telekom gefallen und keinen "Verdacht" erwecken. Die exakten Kriteren für "Verdacht" sind aktuell etwas<br>
schwammig formuliert.<br>
Das Deutsches Telekom führt dazu selbst aus daß es nichts "gewährleisten" und "nur das Risiko verringern" könne, trotzdem<br>
aber schnüffeln werde. Auch legt das Deutsches Telekom besonderen Wert darauf daß ein "SMS-Firewall" nicht nur eine<br>
"technische Spielerei" sei, sondern durch schnüffeln die "Privatsphäre wahrt", also "unverzichtbar". Weiter führt das Deutsches<br>
Telekom aus, daß Nachrichten mitgelesen werden um "vertrauenswürdige" Kommunikation zu gewährleisten. ;-)<br>
Falls das alles nicht hilft, schnüffelt das Deutsches Telekom wegen der "Integrität der Netze oder Telekommunikationsanlagen",<br>
irgend ein Grund zum schnüffeln wird schon passen.<br>
Beamtentypischer Zirkelschluss: Diesem Gebaren darf nicht widersprochen werden, da ein Widerspruch von dem Deutsches<br>
Telekom nicht vorgesehen ist. Wer mit dieser Bevormundung nicht einverstanden ist, muss somit wohl in ein besseres<br>
Mobilfunknetz wechseln.<br>
Das Deutsches Telekom konnte in der Vergangenheit im Schnüffeln bereits Erfahrung sammeln, zum Beispiel beim Durchleuchten<br>
von 140.000 Mitarbeitern sowie deren Familienmitgliedern - wohlgemerkt lediglich zu "Testzwecken".<br>
Siehe<br>

   - [www.gesetze-im-internet.de: Grundgesetz Artikel 10](https://www.gesetze-im-internet.de/gg/art_10.html)
   - [www.telekom.de: Informationsseite zur SMS-Sicherheit](https://www.telekom.de/hilfe/sms-sicherheit)
   - [www.telekom.de: Leistungsbeschreibung Mobilfunk](https://www.telekom.de/agb#/agbid/2787)
   - [www.telekom.de: Leistungsbeschreibung Mobilfunk Version 2 vom 17. bzw 18.2.2025: Stand 03.01.2025](https://www.telekom.de/agb/downloads/53982.pdf)
   - [www.sueddeutsche.de: Schnüffeln ohne Halt](https://www.sueddeutsche.de/wirtschaft/deutsche-telekom-schnueffeln-ohne-halt-1.502406)
   - [www.berliner-zeitung.de: Neuer Spitzelskandal bei der Telekom](https://www.berliner-zeitung.de/archiv/staatskonzern-schnueffelt-140-000-daten-von-mitarbeitern-aus-bahn-bestaetigt-weitere-ueberpruefung-datenschutzbeauftragter-schaar-warnt-vor-firmenselbstjustiz-neuer-spitzelskandal-bei-der-telekom-li.1265688)

### 2025-01-23
Mit dem Package [AVM-rules](https://freetz-ng.github.io/freetz-ng/make/#avm-rules) können IPv4-Ports der Fritzbox aus dem Internet geöffnet werden.<br>
Es wird Fritzos ab 7.5x unterstützt. Älteres Fritzos das `pcplisten` enthält sollte auch<br>
funktionieren, wurden aber bislang nicht getestet.<br>

  - Siehe [9ea054e0](https://github.com/Freetz-NG/freetz-ng/commit/9ea054e0e8877dd53083db7c738847e37b0895f4)<br>

### 2024-09-30
Jan Oetjen ist seit heute CEO von AVM. Er kennt sich unter anderem mit bei Kunden äusserst<br>
beliebten Abomodellen für Software, E-Mails und Hotelreisen aus.<br>

  - Siehe [Deskmodder.de - Führungswechsel bei AVM](https://www.deskmodder.de/blog/2024/09/27/fuehrungswechsel-bei-avm-jan-oetjen-uebernimmt-ceo-posten/)<br>

### 2024-09-18
Diese Woche wurden die internen Namen viele Geräte geändert um die ganzen Wifi 5/6/7 Modelle,<br>
B-Typen, XGS/PRO und andere Variationen besser handhaben zu können. Daher sollte nach einem<br>
Update des Checkouts sichergestellt werden dass noch das gewünschte Gerät ausgewählt ist.<br>

### 2024-08-01
Es wurde ein neuer [Tag](https://github.com/Freetz-NG/freetz-ng/tags) `ng24080` erstellt.<br>
Ein Tag sollte wie in der [README](https://github.com/Freetz-NG/freetz-ng#or-clone-a-single-tag) beschrieben mit git ausgecheckt werden.<br>

  - Siehe [ng24080](https://github.com/Freetz-NG/freetz-ng/releases/tag/ng24080)<br>

### 2024-07-10
AVM wird zum 1. September 2024 ins Ausland verkauft.<br>
Dies wurde durch die Bundeswettbewerbsbehörde (Schweiz) bekannt.<br>
Die AVM-Geschäftsführer bleiben über Spree 24 Beteiligung GmbH (Deutschland) beteiligt.<br>
AVM wird an Rucio Investment S.à r.l. (Luxemburg) verkauft.<br>
Rucio gehört Imker Capital Partners (England).<br>
Hinter Imker steckt der "[..] Investor Rolly van Rappard von CVC".<br>
CVC Capital Partners (Luxemburg) ist aus der Formel-1 hinlänglich bekannt.<br>
AVM gibt selbst an von Imker und nicht von Rucio gekauft zu werden.<br>
<br>
Was mit den 890 Feierabendhabenden (oder arbeitet bei AVM um 19h noch jemand?) in Berlin<br>
wird teilt AVM nicht mit, aber dass "eine verstärkte Internationalisierung" angestrebt wird.<br>
<br>
Siehe<br>

   - [bwb.gv.at - Zusammenschlussanmeldung Rucio Investment S.à r.l.; AVM Computersysteme Vertriebs GmbH](https://www.bwb.gv.at/zusammenschluesse/2024/6684#09)
   - [computerbase.de - Fritz!Box-Hersteller: Imker Capital kauft AVM, Gründer behalten kleinen Anteil](https://www.computerbase.de/2024-07/fritz-box-hersteller-luxemburger-investmentgesellschaft-will-avm-kaufen/)
   - [golem.de - AVM von Investmentfirma gekauft](https://www.golem.de/news/fritzbox-avm-von-investmentfirma-gekauft-2407-186892.htm)
   - [deskmodder.de - Offiziell: FRITZ!Box-Hersteller AVM findet Investor für Nachfolge](https://www.deskmodder.de/blog/2024/07/10/offiziell-fritzbox-hersteller-avm-findet-investor-fuer-nachfolge/)
   - [financefwd.com - Der neue Investor hinter SAP Fioneer](https://financefwd.com/de/sap-fioneer-dediq/)
   - [motorsport-total.com - CVC: 370 Prozent Gewinn mit der Formel 1](https://www.motorsport-total.com/formel-1/news/cvc-370-prozent-gewinn-mit-der-formel-1-12092014)
   - [avm.de - FRITZ!Box-Hersteller AVM regelt Nachfolge](https://avm.de/unternehmen/presse/presseinformationen/2024/07/fritzbox-hersteller-avm-regelt-nachfolge/)

### 2024-07-02
AVM muss wegen Preistreiberei zum Schaden seiner eigenen Kunden knapp 16 Millionen Euro Geldbußen zahlen.<br>
Andreas Mundt, Präsident des Bundeskartellamtes:<br>
"Wir werfen AVM vor, über Jahre hinweg die freie Preisbildung beim Vertrieb seiner Produkte an Endverbraucher eingeschränkt<br>
zu haben. Durch Abstimmungen mit Elektronikfachhändlern über Anhebungen von Endverbraucherpreisen wurde darauf<br>
hingewirkt, den Preiswettbewerb gegenüber den Endverbrauchern einzuschränken. Das Bundeskartellamt sendet mit den<br>
verhängten Bußgeldern ein klares Signal, dass Verstöße gegen das Verbot der Preisbindung nicht toleriert werden." <br>

  - Siehe [Pressemitteilung 02_07_2024_AVM des Bundeskartellamtes](https://www.bundeskartellamt.de/SharedDocs/Meldung/DE/Pressemitteilungen/2024/02_07_2024_AVM.html?nn=52004)<br>

### 2024-04-01
Es wurde ein neuer [Tag](https://github.com/Freetz-NG/freetz-ng/tags) `ng24040` erstellt.<br>
Die automatisch angebotene und nicht deaktivierbare `.zip`-Datei darf auf keinen Fall verwendet werden, da<br>
darin keine Dateiberechtigungen enthalten sind! In der `.tar.gz` fehlt mindestens die Versionsinformation.<br>
Stattdessen sollte ein Tag wie in der [README](https://github.com/Freetz-NG/freetz-ng#or-clone-a-single-tag) beschrieben mit git ausgecheckt werden.<br>

  - Siehe [ng24040](https://github.com/Freetz-NG/freetz-ng/releases/tag/ng24040)<br>

### 2024-03-18
UPDATE: Der Tag wurde wegen [CVE-2024-3094](https://nvd.nist.gov/vuln/detail/CVE-2024-3094) gelöscht.<br>
Es wurde ein neuer [Tag](https://github.com/Freetz-NG/freetz-ng/tags) `ng24030` erstellt.<br>
Die automatisch angebotene und nicht deaktivierbare `.zip`-Datei darf auf keinen Fall verwendet werden, da<br>
darin keine Dateiberechtigungen enthalten sind! In der `.tar.gz` fehlt mindestens die Versionsinformation.<br>
Stattdessen sollte ein Tag wie in der [README](https://github.com/Freetz-NG/freetz-ng#or-clone-a-single-tag) beschrieben mit git ausgecheckt werden.<br>

  - Siehe [ng24030](https://github.com/Freetz-NG/freetz-ng/releases/tag/ng24030)<br>

### 2024-01-30
Freetz-NG gibt es nun seit 5 Jahren!<br>

  - Siehe [eaf06dbb](https://github.com/Freetz-NG/freetz-ng/commit/eaf06dbb153d8ee2eabeedb827f1c8d80e409744)<br>

### 2023-11-03
Es wurde ein neuer [Tag](https://github.com/Freetz-NG/freetz-ng/tags) `ng23110` erstellt.<br>
Die automatisch angebotene und nicht deaktivierbare `.zip`-Datei darf auf keinen Fall verwendet werden, da<br>
darin keine Dateiberechtigungen enthalten sind! In der `.tar.gz` fehlt mindestens die Versionsinformation.<br>
Stattdessen sollte ein Tag wie in der [README](https://github.com/Freetz-NG/freetz-ng#or-clone-a-single-tag) beschrieben mit git ausgecheckt werden.<br>

  - Siehe [ng23110](https://github.com/Freetz-NG/freetz-ng/releases/tag/ng23110)<br>

### 2023-09-10
Der Aufruf der `fwmod_custom` Scriptes hat sich geändert, es wird jetzt aus dem Basisverzeichnis des Checkouts<br>
heraus aufgerufen. Möglicherweise müssen in bestehenden Scripten die Verzeichnisse mit `build/modified/`<br>
erweitert werden, falls nicht die Variable `$FILESYSTEM_MOD_DIR` genuztzt wurde.<br>

  - Siehe [18fe85ca](https://github.com/Freetz-NG/freetz-ng/commit/18fe85caa26194899ed1a5c7baaadc95aa83f1df)<br>

### 2023-08-20
Es wurde ein neuer [Tag](https://github.com/Freetz-NG/freetz-ng/tags) `ng23080` erstellt.<br>
Die automatisch angebotene und nicht deaktivierbare `.zip`-Datei darf auf keinen Fall verwendet werden, da<br>
darin keine Dateiberechtigungen enthalten sind! In der `.tar.gz` fehlt mindestens die Versionsinformation.<br>
Stattdessen sollte ein Tag wie in der [README](https://github.com/Freetz-NG/freetz-ng#or-clone-a-single-tag) beschrieben mit git ausgecheckt werden.<br>

  - Siehe [ng23080](https://github.com/Freetz-NG/freetz-ng/releases/tag/ng23080)<br>

### 2023-07-04
Für Kernelmodule gibt es die neue ".ko-on"-Option im menuconfig. Diese sorgt dafür dass im Kernel automatisch<br>
Module aus Freetz heraus ausgewählt werden. Da nicht alle möglichen Kombinationen geprüft wurden kann es zu<br>
Warnungen wegen unbekannte Symbole oder gar Compilierfehlern kommen. Dann sollte `FREETZ_MODULES_KOON`<br>
deaktiviert werden und die Module manuell wie vorher im `kernel-menuconfig` konfiguriert werden.<br>

  - Siehe [0196e188](https://github.com/Freetz-NG/freetz-ng/commit/0196e18884a7c48b8e0c79b60ad0eb6da4985d48)<br>

### 2023-06-09
Diese Woche hat AVM für die ersten Geräte Fritzos 7.56 freigegeben, nachdem aufgefallen ist dass lediglich 1<br>
der 2 neuen Features nutzbar war. Die neuen 7.56 Sourcecodekonglomerate gibt es auch schon und für 7590 ac<br>
und 7590 ax welche die gloreiche Tradition des 7.55 Konglomerates fortsetzen und wiederum eine falsche<br>
Kernelkonfiguration für eine alte Kernelversion enthalten. Die 3 Verzeichnise der Kernelsourcen sind zu 100%<br>
identisch und nach wie vor unbrauchbar.<br>
Immerhin gibt es bei der 7530 keine unauflösbare Symbole mehr.<br>

### 2023-06-04
Diese Woche hat AVM für die ersten beiden Geräte Fritzos 7.55 freigegeben und nur je 1 Tag später die<br>
dazugehörigen Sourcecodekonglomerate veröffentlicht. Die schier unglaubliche Geschwindigkeit die AVM<br>
hier erreichte hat natürlich einen hohen Preis, beide Konglomerate gehören qualitativ zu den schlechtesten.<br>
"Normalerweise" passt nur die Kernelkonfiguration nicht zum Kernelsourcecode, hier allerdings:<br>

  - `source-files-FRITZ.Box_7590-grx5-07.55.tar.gz`: Mit Fritzos 7.55 wird eine neuere Kernelversion<br>
    als in 7.50 verwendet, im Konglomerat ist aber noch die Konfiguration für die alte Version enthalten.<br>
  - `source-files-FRITZ.Box_7530-cortexa9-07.55.tar.gz`: Immerhin passt die Kernelversion, vermutlich<br>
    weil sich diese nicht geändert hat. Allerdings gibt es nicht auflösbare Symbole, die Quellen passen also<br>
    nicht zur Firmware. Die alten 7.50 Quellen passen mutmasslich besser.<br>

Oder kurz: Unbrauchbarer Mist.<br>
Wenn es genügend Beschwerden an fritzbox_info@avm.de gibt, wird es vielleicht ein Updategeben. Allerdings<br>
nur wenn es bis dahin keine "Labor" gibt, bei diesen missachtet AVM bis auf wenige Ausnahmen die GPL.<br>

### 2023-06-01
Für neuere Fritzos Versionen bei denen keine Libraries mehr ersetzt werden, wird nun ausschliesslich gcc 13<br>
verwendet. Auf meinem 1 Testgerät mit den Packages und Libraries die ich verwende gab es hierbei keine<br>
Probleme. Es ist aber zu erwarten dass das eine oder andere noch angepasst werden muss. Optimalerweise<br>
macht dies jeder für die eigenen Software selbst. Ansonste ist der letzte [Tag](https://github.com/Freetz-NG/freetz-ng/tags) anzuraten.<br>

  - Siehe [0973c182](https://github.com/Freetz-NG/freetz-ng/commit/0973c1821106adb3d182513851fdb2b74fb05c7f)<br>

### 2023-05-28
Es wurde ein neuer [Tag](https://github.com/Freetz-NG/freetz-ng/tags) `ng23050` erstellt.<br>
Die automatisch angebotene und nicht deaktivierbare `.zip`-Datei darf auf keinen Fall verwendet werden, da<br>
darin keine Dateiberechtigungen enthalten sind! In der `.tar.gz` fehlt mindestens die Versionsinformation.<br>
Stattdessen sollte ein Tag wie in der [README](https://github.com/Freetz-NG/freetz-ng#or-clone-a-single-tag) beschrieben mit git ausgecheckt werden.<br>

  - Siehe [ng23050](https://github.com/Freetz-NG/freetz-ng/releases/tag/ng23050)<br>

### 2023-03-19
Es gibt ab sofort keine Issues-Sektion mehr, die Diskussionen inklusive beliebter Wishlist bleiben geöffnet.<br>
Offenbar besteht der Anspruch dass irgend jemand Probleme für andere behebt sobald ein Issue erstellt wurde.<br>
So eine Person existiert bei Freetz-NG nicht! Damit niemand traurig sein muss wurden die Issues deaktiviert<br>
bis sich jemand findet der dies übernehmen möchte.<br>
Daher ist das neue Vorgehen ab jetzt:<br>

  - Jemand findet ein schlimmes Problem<br>
  - Dieser sucht die Ursache dafür<br>
  - Und behebt das Problem<br>
  - Ein Pull-Request wird erstellt<br>

Wem dies nicht gefällt darf das Problem gern für sich behalten.<br>

### 2023-03-18
Es wurde ein neuer [Tag](https://github.com/Freetz-NG/freetz-ng/tags) `ng23030` erstellt.<br>
Die automatisch angebotene und nicht deaktivierbare `.zip`-Datei darf auf keinen Fall verwendet werden, da<br>
darin keine Dateiberechtigungen enthalten sind! In der `.tar.gz` fehlt mindestens die Versionsinformation.<br>
Stattdessen sollte ein Tag wie in der [README](https://github.com/Freetz-NG/freetz-ng#or-clone-a-single-tag) beschrieben mit git ausgecheckt werden.<br>

  - Siehe [ng23030](https://github.com/Freetz-NG/freetz-ng/releases/tag/ng23030)<br>

### 2023-01-31
Im `menuconfig` gibt es jetzt die neue Option `FREETZ_ANCIENT_SYSTEM` für die Liebhaber antiker Linuxsystme<br>
wie Ubuntu 14. Durch diese Option werden Dinge deaktivert die mit Sicherheit nicht funktionieren werden. Es<br>
gibt dennoch keine Funktionsgarantie füe diese veralteten Systeme.<br>

  - Siehe [d5e0121d](https://github.com/Freetz-NG/freetz-ng/commit/d5e0121d94c7835e44fb9c83f8f1dc291f6a6bb7)<br>

### 2023-01-26
Es werden die 3 neue Buildsysteme Meson, Ninja und Cmake unterstützt.<br>

   - Meson<br>
     Beispiele:
     [cairo](../make/libs/cairo/cairo.mk) /
     [glib2](../make/libs/glib2/glib2.mk) /
     [pango](../make/libs/pango/pango.mk)<br>
     Siehe [801e7cf7](https://github.com/Freetz-NG/freetz-ng/commit/801e7cf71c630e8ea06d13cefbb96dc2fcff183c)<br>
 
   - Ninja<br>
     Beispiele:
     [cmake](../make/host-tools/cmake-host/cmake-host.mk)<br>
     Siehe [947cfa8c](https://github.com/Freetz-NG/freetz-ng/commit/947cfa8cadb0b5f0794e0e8fe8c48ef450e882b2)<br>

   - Cmake<br>
     Beispiele:
     [getdns](../make/pkgs/getdns/getdns.mk) /
     [openjp2](../make/libs/openjp2/openjp2.mk) /
     [libdeflate](../make/libs/libdeflate/libdeflate.mk) /
     [transmission](../make/pkgs/transmission/transmission.mk)<br>
     Siehe [d8450e6a](https://github.com/Freetz-NG/freetz-ng/commit/d8450e6a234f666a1b1dbd638b7aefd2c75f6085)<br>

### 2023-01-14
Mit `tools/prerequisites` können alle nötigen Packages für das laufende Linux angezeigt und installiert werden.<br>
Es werden die Packages verwendet die auch unter [PREREQUISITES](https://freetz-ng.github.io/freetz-ng/prerequisites) zu sehen sind<br>

  - Siehe [182abe40](https://github.com/Freetz-NG/freetz-ng/commit/182abe4084a7e4ca511596702740726f147f20e1)<br>

### 2023-01-06
Der Hauptmirror läuft aktuell nicht. Wenn er nochmal rennt wird es wieder gehen.<br>
UPDATE: Vorübergehend eine Alternative gefunden.<br>

### 2022-12-14
Frohe Weihnachten und guten Rutsch.<br>

### 2022-12-11
AVM hat wie gewohnt Fritzos optimiert und den multid noch viel mehr verbessert. Eines seiner neuen Features<br>
ist ein Crash wenn Port 53/udp belegt ist. So kann durch die Sicherheitsoptimierungen kein anderer DNS-Server<br>
mehr auf dem Standardport betrieben werden.<br>
Falls man darauf nicht verzichten möchte bietet sich eine Alternative wie Openwrt an.<br>
UPDATE: libmultid funktioniert nun auch mit separate-uclibc.<br>

### 2022-11-01
Die precompiled Hosttool werden nun nicht mehr mit Ubuntu 18 x64 sondern sondern mit Ubuntu 20 x64 erstellt.<br>
Daher werden diese auf sehr alten Systemen nicht mehr funktionieren.<br>
Alternativen:<br>

  - Die Tools selbst bauen<br>
  - Ein Docker Image verwenden<br>
  - Das Betriebsystem aktualisieren<br><br>

  - Siehe [061da8a1](https://github.com/Freetz-NG/freetz-ng/commit/061da8a11a4ae593a98dd48d53fc2a3f0108b17a)<br>

### 2022-10-16
Es wurde ein neuer [Tag](https://github.com/Freetz-NG/freetz-ng/tags) `ng22100` erstellt.<br>
Die automatisch angebotene und nicht deaktivierbare `.zip`-Datei darf auf keinen Fall verwendet werden, da<br>
darin keine Dateiberechtigungen enthalten sind! In der `.tar.gz` fehlt mindestens die Versionsinformation.<br>
Stattdessen sollte ein Tag wie in der [README](https://github.com/Freetz-NG/freetz-ng#or-clone-a-single-tag) beschrieben mit git ausgecheckt werden.<br>

  - Siehe [ng22100](https://github.com/Freetz-NG/freetz-ng/releases/tag/ng22100)<br>

### 2022-08-24
Es gibt keine vorcompilierte Toolchains mehr. Ich bin das ständige herumgemäkel der vielen Profis leid.<br>
Dadurch verlängert sich der Buildvorgang je nach Prozessor um rund 30 Minuten.<br>

  - Siehe [3dd4b81f](https://github.com/Freetz-NG/freetz-ng/commit/3dd4b81f82c8d2936f2367884b1d950edc0702cc)
    und [90315913](https://github.com/Freetz-NG/freetz-ng/commit/9031591369efd5d63d3dc3c2dd47d72d7ea2423c)<br>

### 2022-07-08
Es wurde ein neuer [Tag](https://github.com/Freetz-NG/freetz-ng/tags) `ng22070` erstellt.<br>
Die automatisch angebotene und nicht deaktivierbare `.zip`-Datei darf auf keinen Fall verwendet werden, da<br>
darin keine Dateiberechtigungen enthalten sind! In der `.tar.gz` fehlt mindestens die Versionsinformation.<br>
Stattdessen sollte ein Tag wie in der [README](https://github.com/Freetz-NG/freetz-ng#or-clone-a-single-tag) beschrieben mit git ausgecheckt werden.<br>

  - Siehe [ng22070](https://github.com/Freetz-NG/freetz-ng/releases/tag/ng22070)<br>

### 2022-07-03
Der SVN-Server auf Boxmatrix kann nicht mehr aktualisiert und sollte daher nicht mehr verwendet werden.<br>
Zurückzuführen ist diese Deaktivierung auf Patches über die sich Hippi ärgerte, ohne die `fitimg` in Freetz<br>
allerdings nicht nutzbar gewesen wäre. Auf seinen Wunsch wurde sein Perl-Script aus Freetz entfernt und<br>
mit Standard-Tools aus [Device Tree Compiler](https://git.kernel.org/pub/scm/utils/dtc/dtc.git) und [U-Boot](https://github.com/u-boot/u-boot) sowie PeterPawns [fit_tools](https://github.com/PeterPawn/YourFritz/tree/main/fit_tools) und [fitdump](https://github.com/PeterPawn/dtc/tree/fitdump) ersetzt.<br>
Vorteile diese Umstellung sind unter anderem dass nicht mehr jedes einzelne neue Gerät aufwändig in das<br>
Script hineingebastelt werden muss und die Tools auch auf der Fritzbox selbst zur schnellen Anzeige der<br>
inaktiven Partition nutzbar sind.<br>

  - Siehe
    [extrem schlimmer Patch](https://github.com/Freetz-NG/freetz-ng/blob/b1d2002905bdf5641651de0e245b80b2d48f74e7/tools/make/fitimg-host/patches/100-show_help_no_args.patch) /
    [noch schlimmerer Patch](https://github.com/Freetz-NG/freetz-ng/blob/b1d2002905bdf5641651de0e245b80b2d48f74e7/tools/make/fitimg-host/patches/200-fix_unlzma_path.patch)
    <br>

### 2022-06-02
Zum Auschecken und wärend des Buildvorgangs ist keine `umask 0022` mehr notwendig, die Berechtigungen<br>
werden angepasst falls es notwendig ist. Dies wird nach jedem `update`/`pull` des Checkouts geprüft.<br>

  - Siehe [6b8dc635](https://github.com/Freetz-NG/freetz-ng/commit/6b8dc6359781248dc73b65757f22d6083401ceec)<br>

### 2022-05-28
Der Kernel wird nun nicht mehr direkt aus den AVM-Sourcen gebaut sondern mit einem Download von<br>
kernel.org und anschliessend gepatcht. Dies erspart das ständige Warten auf AVM bis Sourcen verfügbar<br>
sind, ausserdem werden für Laborversionen nur sporadisch Sourcen veröffentlich, für Inhaus überhaupt<br>
nicht. Für eine solche Firmware stehen keine Kernelmodule zur Verfügung.<br>
Dies kann mit den Inhaus 7.39 dieser Geräte getestet werden:<br>

  - 4.4.271  - 3000 + 7530 + 6850-4G + 6850-5G<br>
  - 4.4.271  - 2400<br>
  - 4.9.218  - 7590(ac) + 7590ax<br>
  - 4.19.183 - 7530ax<br><br>

  - Siehe [4d29c10d](https://github.com/Freetz-NG/freetz-ng/commit/4d29c10d54154be99b61cf7dc95acf751d3b4303)<br>

### 2022-05-27
Die precompiled dl-Tooolchains und dl-Hosttool werden nun nicht mehr mit Ubuntu 14 x64 erstellt sondern<br>
sondern mit Ubuntu 18 x64. Der Aufwand für die Wartung dieses 8 Jahre alten Linuxes ist zu gross. Daher<br>
werden diese auf sehr alten Systemen nicht mehr funktionieren da dort zB die glibc zu alt ist. Von Debian 9<br>
wurde dies bereits gemeldet.<br>
Alternativen:<br>

  - Die Toolchains selbst bauen, dazu im menuconfig keinen "APTguru" sondern höchstens "Experte" auswählen<br>
  - Ein Docker Image verwenden, auf [Docker-Hub](https://hub.docker.com/search?q=freetz) gibt es eine recht grosse Auswahl<br>
  - Endlich mal das Betriebsystem aktualisieren<br><br>

  - Siehe [8e6c52a3](https://github.com/Freetz-NG/freetz-ng/commit/8e6c52a39c8e61a869b73d0d8ad20f1a1ef3e623)<br>

### 2022-05-24
Da es für MD5 und SHA1 günstige Kollisionsangriffe gib gelten diese als unsicher und Freetz nutzt deshalb<br>
jetzt für alle Downloads SHA256-Hashes. Wem fehlende oder alte Hashes auffallen möge diese korrigieren.<br>

  - Siehe [2b11ebd6](https://github.com/Freetz-NG/freetz-ng/commit/2b11ebd6abf8720d3097406347e7c7e46f18f377)<br>

### 2022-04-17
Es wurde ein neuer [Tag](https://github.com/Freetz-NG/freetz-ng/tags) `ng22040` erstellt.<br>
Die automatisch angebotene und nicht deaktivierbare `.zip`-Datei darf auf keinen Fall verwendet werden, da<br>
darin keine Dateiberechtigungen enthalten sind! In der `.tar.gz` fehlt mindestens die Versionsinformation.<br>
Stattdessen sollte ein Tag wie in der [README](https://github.com/Freetz-NG/freetz-ng#or-clone-a-single-tag) beschrieben mit git ausgecheckt werden.<br>

  - Siehe [ng22040](https://github.com/Freetz-NG/freetz-ng/releases/tag/ng22040)<br>

### 2021-12-10
Mal wieder fehlerhafter Sourcecode von AVM<br>
Beim von AVM neu veröffentlichten Quellcodepaket der [5530-07.29](http://osp.avm.de/fritzbox/fritzbox-5530-fiber/source-files-FRITZ.Box_5530-prxI-07.29.tar.gz) passt wieder der Quellcode des Kernels<br>
nicht zur .config des Kernels. Falls jemand Lust hat bei AVM nachzufragen: [fritzbox_info@avm.de](fritzbox_info@avm.de).<br>
Es gibt im Quellcode die Symbole `CONFIG_AVM_PA_SCH_TACK` und `CONFIG_PHY_ID0_JZ_66791_PANIC`, in<br>
der .config dagegen nicht. Wie diese korrekt gesetzt werden muss gewürfelt werden. Für "SCH_TACK" könnte<br>
`m` die korrekte Option sein, vielleicht. "JZ-66791"? Nach dem Lesen von [FritzBox 7590 hängt im BootLoop](https://www.ip-phone-forum.de/threads/311499/)<br>
lasse ich die Option lieber auf `n` da sie wohl die Fritzbox unbrauchbar machen könnte.<br>
Zum "Glück" können Kernel der (bei AVM) neuesten Kernelversion 4 eh nicht ersetzt, sondern nur Module<br>
hinzugefügt oder ersetzt werden. Weitere bedauerliche Einzelfälle bei denen auch "SCH_TACK" unklar ist:

  - 1200_07.27<br>
  - 7530_07.25<br>
  - 1750_07.27<br>
  - 5491_07.27<br>
  - 7490_07.27<br><br>

  - Siehe [94930632](https://github.com/Freetz-NG/freetz-ng/commit/9493063213ca68c42126b78347a8fab23e5cd4a2)<br>
  - Siehe [2688d20d](https://github.com/Freetz-NG/freetz-ng/commit/2688d20d65be847eef80fb98b593902b69ef8334)<br>

### 2021-12-02
Die aktuelle Updaterunde bei AVM ist ~~vermutlich~~ **offenbar noch nicht** abgeschlossen.<br>
Ob es sich bei den `PSQ19P2NL4` Updates wirklich um Sicherheitsupdates handelt werden wir spätestens in<br>
ein paar Jahren erfahren, vielleicht auch gar nicht. ~~Auf Kompatibilitätsupdates deutet hin dass die 6850 und<br>
6890 noch bei `PSQ19P2NL3` stecken, aber kürzlich heimliche Updates ohne Versionsänderung erhielten.~~ Zu<br>
den Updates gibt es diesbezüglich keine Stellungsnahme von AVM sondern nur diesen nebulösen Textblock<br>
```Mit jedem neuen FRITZ!OS-Update aktualisiert AVM auch die Sicherheitsfunktionen```<br>
```und empfiehlt daher grundsätzlich für alle Geräte, das Update durchzuführen.```<br>
Wer lieber Offenheit bei Updates hat könnte (falls kompatibel) zu OpenWrt wechseln.<br>

  - Siehe
    [AVM: Sicherheitsinfos zu Updates](https://avm.de/service/sicherheitsinfos-zu-updates/),
    [AVM: info_de.txt](https://ftp.avm.de/fritzbox/fritzbox-7490/deutschland/fritz.os/info_de.txt),
    [IPPF: Sicherheitslücke bei AVM ?!](https://www.ip-phone-forum.de/threads/311646/),
    [OpenWrt: AVM](https://openwrt.org/toh/hwdata/avm/start),
    [Discussion: Stammzertifikatsupdate](https://github.com/Freetz-NG/freetz-ng/discussions/424)

### 2021-11-29
AVM bastelt am Format der GPL Sourcen herum.<br>
Bis Fritzos 07.27 der 7490 befanden sich die Kernelsourcen noch in einer eigenen `GPL/GPL-kernel.tar.gz`<br>
Datei. Bei 07.29 sind direkt alle Datein in der bereitgestellten `.tar`. Das bedeutet für deren Nutzung wieder<br>
unnötigen Mehraufwand. Noch nicht einmal das Namensschema der Sourcedateien ist bei AVM konsistent.<br>
Ein Diff zu den unmodifizierten Kernelquellen gibt es nach wie vor nicht bei AVM.<br>

  - Siehe [osp.avm.de/fritzbox/fritzbox-7490/](https://osp.avm.de/fritzbox/fritzbox-7490/)<br>

### 2021-10-15
AVM hat neue uralte Sicherheitsverbesserungen veröffentlicht:

  - FRITZ!OS 7.25: von AVM angegebenes Veröffentlichungsdatum 25.02.2021
  - FRITZ!OS 7.27: von AVM angegebenes Veröffentlichungsdatum 11.05.2021
  - FRITZ!OS 7.01: von AVM angegebenes Veröffentlichungsdatum 12.09.2018
  - FRITZ!OS 7.00: vom 22.11.2018 auf den 24.07.2018 umdatiert<br>
    
Auf die heimlichen Aktualisierung ohne Versionsveränderung von
[6820v3](https://github.com/Freetz-NG/freetz-ng/commit/9f4927aed8359f77b4cf9560c6dbafb521ee6573),
[6850](https://github.com/Freetz-NG/freetz-ng/commit/112dbe190fc2ceff9f160d2b4e9e0595b95ad842) und
[6890](https://github.com/Freetz-NG/freetz-ng/commit/cc5370ea83bee479a0f820b3365cf43d2ee0580f)
wird nicht eingegangen.<br>

  - Siehe
    [AVM Sicherheitsinfos zu Updates](https://avm.de/service/sicherheitsinfos-zu-updates/),
    [WayBack Machine 21.03.2021](http://web.archive.org/web/20210321215134/https://avm.de/service/sicherheitsinfos-zu-updates/) &
    [WayBack Machine 14.10.2021](http://web.archive.org/web/20211014172420/https://avm.de/service/sicherheitsinfos-zu-updates/)<br>

### 2021-09-22
Es wurde ein neuer [Tag](https://github.com/Freetz-NG/freetz-ng/tags) `ng21090` erstellt.<br>
Die automatisch angebotene und nicht deaktivierbare `.zip`-Datei darf auf keinen Fall verwendet werden, da<br>
darin keine Dateiberechtigungen enthalten sind! In der `.tar.gz` fehlt mindestens die Versionsinformation.<br>
Stattdessen sollte ein Tag wie in der [README](https://github.com/Freetz-NG/freetz-ng#or-clone-a-single-tag) beschrieben mit git ausgecheckt werden.<br>

  - Siehe [ng21090](https://github.com/Freetz-NG/freetz-ng/releases/tag/ng21090)<br>

### 2021-05-05
Die libc und `SEPARATE_AVM_UCLIBC`<br>
Bis zu Fritzos 7.0x hat AVM uClibc-ng 1.0.14 oder ältere uClibc verwendet. Beginnend mit 7.1x wurden dann<br>
neuere und teilweise verschiedene Versionen von uClibc-ng, musl oder glibc genutzt. Freetz nutzt weiterhin<br>
ausschliesslich eine neuere Version von uClibc-ng. Diese wird von den AVM-Binaries nicht gefunden und bei<br>
den Freetz-Binaries wird der Pfad nach `/usr/lib/freetz/` fest vorgegeben.<br>
Falls man nur mit Freetz erstellte Binaries nutzen möchte, muss die libc Library auch kopiert werden! Der<br>
Pfad kann gegebenenfalls mit `FREETZ_RPATH` angepasst werden.<br>

### 2021-04-10
Neue Linux-Benutzer werden jetzt mit IDs ab 900 angelegt. Dadurch werden sie nicht mehr von AVM gelöscht.<br>

  - Siehe [8d2700ef](https://github.com/Freetz-NG/freetz-ng/commit/8d2700ef40fc5ccee7a1dd03c55b11430b13b0c4)<br>

### 2021-03-04
Es wurde ein neuer [Tag](https://github.com/Freetz-NG/freetz-ng/tags) `ng21030` erstellt.<br>
Die automatisch angebotene und nicht deaktivierbare `.zip`-Datei darf auf keinen Fall verwendet werden, da<br>
darin keine Dateiberechtigungen enthalten sind! In der `.tar.gz` fehlt mindestens die Versionsinformation.<br>
Stattdessen sollte ein Tag wie in der [README](https://github.com/Freetz-NG/freetz-ng#or-clone-a-single-tag) beschrieben mit git ausgecheckt werden.<br>

  - Siehe [ng21030](https://github.com/Freetz-NG/freetz-ng/releases/tag/ng21030)<br>

### 2021-03-02
Vorcompilierte Tools und Toolchains sowie ccache sind nun komplett deaktiviert.<br>
Es scheint wohl doch sehr kompliziert zu sein `apt-get` zu bedienen.<br>
Die 30 Minuten die ein Imagebau nun mehr benötig hat man zur freien Verfügung.<br>

  - Siehe [d6c35401](https://github.com/Freetz-NG/freetz-ng/commit/d6c35401204f899f11478ef316b0a003faef9ab9)<br>

### 2021-03-01
[Akute Angriffswelle auf Fritzbox-Nutzer, jetzt handeln!](https://heise.de/-5068111) berichtet Heise. Laut [AVM](https://avm.de/service/aktuelle-sicherheitshinweise/) ist das ganz normal und macht nichts.<br>
Dies mag stimmen, solange in den closed-source Teilen die aus dem Internet erreichbar sind kein Bug entdeckt wird,<br>
das kommt aber auch schon mal vor: [Hack gegen AVM-Router: Fritzbox-Lücke offengelegt, Millionen Router in Gefahr](https://heise.de/-2136784)<br>
Das eigentliche Problem liegt aber darin dass ein Hersteller einen DynDNS-Dienst anbietet ("myfritz") und sich so leicht<br>
viele seiner Geräte finden lassen. Die kyrptischen Namen die hierbei vergeben werden verursachen ausschliesslich Probleme<br>
beim Merken, irgendeinen Vorteil haben sie nicht. Denn jedes ausgestelle HTTPS Zertifikat ist öffentlich einsehbar, zb im<br>
[Transparenzreport von Google](https://transparencyreport.google.com/). Dieser listet aktuell [etwa 100.000 Zertifikate für Hostnamen](https://transparencyreport.google.com/https/certificates?cert_search=include_subdomains:true;domain:myfritz.net;issuer_uid:6637846985631092092) unter `myfritz.net` auf.<br>
Was kann man tun?

  - Auf keinen Fall Standardports (HTTPS: 443) verwenden
  - Am besten einen anderen Dyndns-Anbieter nutzen
  - Optimalerweise keine Dienste der Fritzbox ins Internet freigeben

### 2021-02-27
Alternativ zu [fakeroot](http://freshmeat.sourceforge.net/projects/fakeroot) kann [pseudo](https://www.yoctoproject.org/software-item/pseudo/) zur Imageerstellung ausgewählt werden.<br>

  - Siehe [74ad5acd](https://github.com/Freetz-NG/freetz-ng/commit/74ad5acd02bd31e83dc249563345a9f8f6c602fe)<br>

### 2021-02-17
Zu den `Download-Toolchains` gibt es jetzt die `Download-Host-Tools`. Dies spart etwas Zeit beim Imagebau. Auf einem<br>
64-Bit Linux muss die 32-Bit Version von `libz` installiert sein! Für Ubuntu: ```sudo apt-get install lib32z1-dev```<br>

  - Siehe [cc66c126](https://github.com/Freetz-NG/freetz-ng/commit/cc66c1264725c60edc8ca5bc7795c6243a9ab41e)<br>

### 2021-02-09
In den Makefiles von Packages können nun "Kommentare" angegeben werden aus denen Links im `docs/` Verzeichnis<br>
generiert werden. Aktuell möglich sind:<br>
```### WEBSITE:=http...```<br>
```### MANPAGE:=http...```<br>
```### CHANGES:=http...```<br>
```### CVSREPO:=http...```<br>
Beispiel: [dnsmasq.html](https://freetz-ng.github.io/freetz-ng/make/dnsmasq.html) - [dnsmasq.mk](https://github.com/Freetz-NG/freetz-ng/blob/master/make/dnsmasq/dnsmasq.mk)<br>

  - Siehe [551baf7b](https://github.com/Freetz-NG/freetz-ng/commit/551baf7bf9ed902be832fe69ed1bdf49c7b6e333)<br>

### 2021-02-05
Juis ist jetzt bei allen Geräten auch für stabile Firmwareversionen aktivierbar. Aus technischen Gründen ist dies nur für die<br>
jeweils neueste Firmwarereihe wie zB `07.2x` möglich.<br>

  - Siehe [c12795f5](https://github.com/Freetz-NG/freetz-ng/commit/c12795f57d8ba7cb139da6c75fec0940483ff0c6)<br>

### 2021-01-31
Für Labor und Inhaus können im menuconfig durch Aktivieren der Option `Detect the latest firmware version`<br>
automatisch mittels PeterPawns juis_check.sh von AVMs JUIS die aktuellste Firmwareversionen abgerufen werden.<br>

  - Siehe [39f7254b](https://github.com/Freetz-NG/freetz-ng/commit/39f7254bbe83c5edb62a1163c948603a521d13d1)<br>

### 2021-01-28
Ein alter Kompatibilitätseintrag wurde entfernt. Falls die .config noch nicht aktualisiert wurde kann<br>
dies so erzwungen werden: `sed '/FEATURE_CROND_DIR/d' -i .config ; make olddefconfig`<br>

  - Siehe [8441999c](https://github.com/Freetz-NG/freetz-ng/commit/8441999c177216cbeb54eefa711e867905a6864c)<br>

### 2021-01-27
Es wurde ein neuer [Tag](https://github.com/Freetz-NG/freetz-ng/tags) `ng21010` erstellt.<br>
Die automatisch angebotene und nicht deaktivierbare `.zip`-Datei darf auf keinen Fall verwendet werden, da<br>
darin keine Dateiberechtigungen enthalten sind! In der `.tar.gz` fehlt mindestens die Versionsinformation.<br>
Stattdessen sollte ein Tag wie in der [README](https://github.com/Freetz-NG/freetz-ng#or-clone-a-single-tag) beschrieben mit git ausgecheckt werden.<br>

  - Siehe [ng21010](https://github.com/Freetz-NG/freetz-ng/releases/tag/ng21010)<br>

### 2021-01-01
Auf GitHub gibt es einen neuen [Discussions](https://github.com/Freetz-NG/freetz-ng/discussions)-Bereich für
jedes Projekt. Im Gegensatz zu den [Issues](https://github.com/Freetz-NG/freetz-ng/issues) stellt dies keinen<br>
Bugtrack sondern mehr etwas in Richtung eines Forums dar. Wohin es sich entwickelt wird sich mit der Zeit zeigen.<br>
Hoffentlich wird es mehr als 1 Person geben die dort Fragen beantwortet!<br>
Wer seine Mitmenschen mit täglichen Wasserstandmeldungen über die mehr/weniger/gleichen Megabait seines Indaneds<br>
nach dem Laden der 100. Inhaus belästigen möchte ist dort allerdings falsch. Dafür gibt es ein Forum auf den Seychellen<br>
mit zensurfreudigen möchtegern Sittenwächtern. Solch einen Mist ist dort gerne gesehen und zuhauf zu finden.<br>

  - Siehe [DISCUSSIONS](https://github.com/Freetz-NG/freetz-ng/discussions)<br>

### 2020-12-18
Es gibt nun den ersten [Tag](https://github.com/Freetz-NG/freetz-ng/tags) `ng20120`. Weitere git-Tags sind vor "grösseren" Änderungen geplant. Der Name setzt<br>
sich aus `ng`+`JJahr`+`MMonat`+`Unterversion` zusammen. Die Unterversion sollte meist eine `0` sein.<br>
Die automatisch angebotene und nicht deaktivierbare `.zip`-Datei darf auf keinen Fall verwendet werden, da<br>
darin keine Dateiberechtigungen enthalten sind! In der `.tar.gz` fehlt mindestens die Versionsinformation.<br>
Stattdessen sollte ein Tag wie in der [README](https://github.com/Freetz-NG/freetz-ng#or-clone-a-single-tag) beschrieben mit git ausgecheckt werden.<br>

  - Siehe [ng20120](https://github.com/Freetz-NG/freetz-ng/releases/tag/ng20120)<br>

### 2020-12-05
Die rc.mod (also Freetz selbst) wird nun asynchron gestartet. Dadurch kann der Bootvorgang nicht mehr<br>
blockiert oder der AVM-Watchdog auslöset werden.<br>

  - Siehe [28ebac1a](https://github.com/Freetz-NG/freetz-ng/commit/28ebac1a84cda2ff1d014de428e8b60856ff55b0)<br>

### 2020-11-18
Die rc.custom wird nun asynchron ausgeführt und kann den Startvorgang nicht mehr blockieren.<br>

  - Siehe [680b9ef6](https://github.com/Freetz-NG/freetz-ng/commit/680b9ef65c47a1eb4cbdcc18b0f9e9ff4799ba9e)<br>

### 2020-11-02
Wegen Änderungen von Dateinamen durch die neuere Version von Ncurses kann es zu Problemen bei<br>
```make``` kommen. Ein ```make distclean``` sollte helfen.<br>

  - Siehe [825600d4](https://github.com/Freetz-NG/freetz-ng/commit/825600d4c37e5784eeb650fc997447ffe882cb72)<br>
  - Siehe [3a1864a2](https://github.com/Freetz-NG/freetz-ng/commit/3a1864a225479cd30305d9dc33369e7980ab2157)<br>

### 2020-10-13
Für Patches von Packages kann Patchlevel 0-9 genutzt werden. Autofix erstellt immer Patches mit Level 0.<br>

  - Siehe [050b65e7](https://github.com/Freetz-NG/freetz-ng/commit/050b65e721f81885ddcbc35878a6dc51128a3806)<br>

### 2020-09-26
Mit dem Script ```tools/image2inmemory``` können inmemory-Dateien von Images für "nand"-Geräte erstellt werden.<br>

  - Siehe [a8ec702e](https://github.com/Freetz-NG/freetz-ng/commit/a8ec702e382705d29a9dee02b28e693358c5cae5)<br>

### 2020-08-17
Es können keine inmemory-Dateien mehr direkt mit ```make``` erstellt werden.<br>

  - Siehe [d2bd1d25](https://github.com/Freetz-NG/freetz-ng/commit/d2bd1d25a66534dcea5db6f009f26c5ca238ef62)<br>

### 2020-07-20
Es kann zu einer ungültigen Kombination aus ```squashfs4``` Binary und Aufrufparametern in der ```fwmod```<br>
kommen. Um dies zu verhindern: ```make squashfs4-le-dirclean ; make squashfs4-be-dirclean```<br>

  - Siehe [86c23d96](https://github.com/Freetz-NG/freetz-ng/commit/86c23d96d76585825fa81b5cb29105e9d2ad6654)<br>
  - Siehe [e311bb12](https://github.com/Freetz-NG/freetz-ng/commit/e311bb1257ee180c90579b3947f9200f11d62a1f)<br>
  - Siehe [761e1923](https://github.com/Freetz-NG/freetz-ng/commit/761e1923f9d410b639c1535278f188c698b3653a)<br>

### 2020-07-18
Mit dem Branch ```kernel49``` können Kernelmodule für die neuesten FritzOS von 7590/7580/6890/7583VDSL<br>
gebaut werden.<br>
UPDATE: Die Änderungen des Branches befindet sich mittlerweile im ```master```.<br>

### 2020-07-11
Aktueller Status der 7590 mit FritzOS 7.20<br>

  - ~~Bei nicht eingehängten Datenträgern den Patch ```Remove UMTS``` nicht auswählen.~~<br>
  - ~~Bei durch den Watchdog ausgelöste Reboots ("Bootloop") den Patch ```Disable AVM watchdog``` auswählen.~~<br>
  - ~~Es können noch keine Kernelmodule gebaut werden, Sourcen von AVM gibt es bereits.~~<br>
  - Für OpenVPN usw wird vermutlich ```yf_patchkernel``` weiterhin benötigt.<br>

### 2020-07-08
In den letzten Tagen gab es einige Änderungen an der Busybox. So wurde die experimentelle Version<br>
1.32 hinzugefügt und kann nach Auswähl im menuconfig getestet werden. Ausserdem wurden viel Optionen<br>
aktiviert die in der Busybox von AVM bereits aktviert sind. Diese werden grösstenteils nicht von<br>
AVM genutzt, in machen Fällen werden dadurch aber Probleme verursacht wie keine LTE-Funktionalität<br>
mit der 6890.<br>

  - Meistens wurden neue Applets zusätzlich aktiviert<br>
  - Die meisten Änderungen betreffen FritzOS ab 7.0<br>

Ich hab bislang keine Probleme festgestellt...<br>

### 2020-07-06
Eigener Kernel und Module für aktuelle FritzOS<br>
Für die 7590 (und ähnliche GRX5) gibt es nach wie vor keinen replace-kernel, da noch niemand das neue<br>
Format des Bootloaders analysiert und für Freetz angepasst hat. ~~Module für den Kernel sind für viele<br>
aktuelle FritzOS auch nicht verfügbar. Dadurch sind Dinge wie Wireguard, OpenVPN, zusätzliche Dateisysteme<br>
usw deaktiviert. Ursache hierfür ist dass das Tool ```avm_kernel_config``` bzw ```yourfritz-akc-host``` noch nicht<br>
angepasste wurde. Dies wurde ursprünglich von PeterPawn entwickelt und von er13 erweitert.<br>
Leider fühlt sich mittlerweile niemand mehr dafür zuständig. Freiwillige vor!~~<br>

### 2020-07-02
Nun verhindert eine unspezifische höhere Macht die Herausgabe von Sourcecode.<br>
Dass die 7369 weder offiziell EOS/EOL ist, noch das Dateidatum der letzt Firmware älter als 3 Jahre ist, konnte<br>
AVM nicht abstreiten. Der Sourcecode wird dennoch nicht herausgegeben, weil es schlicht "nicht möglich" ist.<br>
<br>
AVM schrieb dazu auf eine Anfrage per Mail:<br>
```...```<br>
```Sie haben vollkommen recht, die 7369 taucht nicht in der EOS-Liste auf, warum das so ist,```<br>
```ist mir nicht bekannt. Sie ist bereits seit 2016 EOS. Das letzte Update gab es den mir vorliegen```<br>
```Informationen nach 06/2016.```<br>
```Aber ganz davon abgesehen, würde es keine entscheidende Rolle spielen, ob jetzt drei Jahre```<br>
```überschritten sind oder nicht, wenn wir Ihnen den Quellcode bereit stellen könnten, würden wir```<br>
```es tun. Nun habe ich aber intern die Information bekommen, dass es nicht möglich ist. Etwas```<br>
```anderes kann ich Ihnen dazu leider nicht sagen.```<br>
```...```<br>
<br>
Dann macht es halt möglich!!1<br>
Hiervon unabhängig erfuhr AVM [vs. Cybits](https://www.heise.de/newsticker/meldung/AVM-vs-Cybits-Gericht-staerkt-GPL-1389738.html) bereits leidlich, dass die [Bedingungen der GPL nicht optional](https://gpl-violations.org/news/20110620-avm-cybits/) sind.<br>

### 2020-06-30
Für den 546E wurden von AVM pünktlich zum erreichen des EOS (End of Support) erstmalig Sourcen veröffentlicht!

### 2020-06-12
AVM verweigert die Herausgabe von Sourcecode aufgrund "Verjährung".<br>
Dies betrifft die 7369 für die aktuell es nur ein [unvollständiges Quellpaket](https://web.archive.org/web/20200701201542/http://osp.avm.de/fritzbox/fritzbox-7369/) dem [wichtige Dateien fehlen](https://www.ip-phone-forum.de/threads/306749) gibt.<br>
<br>
AVM schrieb dazu auf eine Anfrage per Mail:<br>
```...```<br>
```Leider sieht es so aus, als könnten wir Ihnen in dieser Angelegenheit keine Lösung anbieten.```<br>
```Intern wurde nämlich nochmal drauf gesehen und festgestellt, dass das vermutlich auch weiterhin```<br>
```ein Problem werden wird zu kompilieren. Ausserdem haben die Kollegen festgestellt und bitten```<br>
```um Verständnis, dass GPL drei Jahre nach Produkteinstellung seine Wirkung verliert.```<br>
```Leider kann ich Ihnen daher keine weiteren Fragen zum Quellpaket der seit 2016 nicht mehr im```<br>
```Verkauf befindlichen 7369 beantworten. Ich wünsche Ihnen dennoch viel Erfolg mit Ihrem Projekt!```<br>
```...```<br>
<br>
Tatsache dagegen ist, dass die neueste Firmware '119.06.32' vom [11.10.2017](http://web.archive.org/web/20200701223436/https://download.avm.de/fritzbox/fritzbox-7369/other/fritz.os/) stammt und KEINE 3 Jahre alt ist!<br>
Desweiteren ist die 7369 [weder als EOM noch als EOS](https://web.archive.org/web/20200624140752/https://avm.de/service/ende-des-produktsupports-und-der-produktweiterentwicklung/fritzbox/) gelistet.<br>
Also bitte AVM: Nachbessern!<br>

### 2020-05-12
~~Wer kann Freetz-NG einen Mirror-Server zur Verfügung stellen?<br>
Zugriff: Download via http, am besten https<br>
Speicherplatz: Maximal 10GB notwendig<br>
Traffic: Unbekannt, am besten unbegrenzt<br>
Upload: Entweder mittels FTP oder GIT vom [dl-mirror](https://github.com/Freetz-NG/dl-mirror)<br>
Kontakt: Hier ein Issue öffnen oder PM im Forum~~<br>

### 2020-05-05
Mit ```LIBCTEST``` gekennzeichnete Geräte und/oder Firmware ist EXPERIMENTAL!<br>
Es können zB Problemen mit der Benutzerverwaltung in ```/etc/passwd``` auftreten.<br>
In diesem Fall lädt ```modusers load``` die Freetz-Konfiguration wieder.<br>
Es gibt 4 neue Geräte: 6591 6660 7581 7582<br>
Und 10 Laborversionen: 1200 1750 2400 3000 6490 6590 6591 7490 7530 7590<br>

  - Siehe [6607e747](https://github.com/Freetz-NG/freetz-ng/commit/6607e747bf9214db24a417aafd8a962f360d8ffc)<br>

### 2020-05-04
BusyBox 1.31 ist nun die Standardversion.<br>
Diese Version ist für Firmware mit Kernel 2.6 nicht verfügbar.<br>

  - Siehe [8ebedc0c](https://github.com/Freetz-NG/freetz-ng/commit/8ebedc0c292f23889b487cbcedc074c791253944)<br>

### 2020-04-17
Patch [multiple fax pages](patches/README.md#patch-faxpages) hinzugefügt.<br>
Mit diesem Patch können mehrere Seiten in einem Fax verschickt werden.<br>

  - Siehe [44ab5583](https://github.com/Freetz-NG/freetz-ng/commit/44ab55837827ac991284708ed34fafa2b8e84783)<br>

### 2020-03-09
Auf der Hauptseite des Webinterfaces werden nun zusätzlich der ```Temporäre```<br>
```Speicher``` und die ```Konfigurationspartition``` (falls verfügbar) angezeigt.<br>
Dies kann im Webinterface unter ```Freetz > Weboberfläche``` konfiguriert werden.<br>

  - Siehe [76b57af6](https://github.com/Freetz-NG/freetz-ng/commit/76b57af63447928e84b5fe11adc0e1e5c854bad8)<br>

### 2020-03-05
Neuer Branch [libctest](https://github.com/Freetz-NG/freetz-ng/tree/libctest).<br>
In diesem Branch können verschieden Geräte und Firmware getestet werden, die diese<br>
libc nutzen: uclibc 1.0.30, uclibc 1.0.31, glib 2.23, glibc 2.28 und musl libc 1.1.24<br>
Bekannte Probleme in der [README](https://github.com/Freetz-NG/freetz-ng/blob/libctest/README.md) beachten!<br>

  - Siehe [4b64a268](https://github.com/Freetz-NG/freetz-ng/commit/4b64a268c688875dacf0c9089ff89299277d6b55)<br>

### 2020-03-03
Patch [web menu secure message](patches/README.md#patch-secure) hinzugefügt.<br>
Der Patch entfernt dein Hinweis auf der Hauptseite bei unsicheren Einstellungen.<br>
Dies betrifft aktuell ```IP-Phone von Aussen``` und ```2-Faktor deaktiviert```.<br>

  - Siehe [a7a60102](https://github.com/Freetz-NG/freetz-ng/commit/a7a60102d4a6fbb2739f9c5d09d9ab87bb1615c6)<br>

### 2020-02-02
Der neue Link ```/ftp``` zeigt immer auf das Verzeichnis ```/var/media/ftp/```.<br>

  - Siehe [dfeeec6d](https://github.com/Freetz-NG/freetz-ng/commit/dfeeec6d00066b5877c71a8d7ecabc9b3586e863)<br>

### 2020-01-31
Standard GID der ```users``` zu ```80``` geändert.<br>
Dies sollte keine Auswirkungen auf bestehende Konfigurationen haben.<br>
Die vorherige GID ```1``` wird von AVM für ```watchdog``` verwendet.<br>

  - Siehe [78a39a9d](https://github.com/Freetz-NG/freetz-ng/commit/78a39a9d9067ccf79c19e44c54a9b7a890d155cd)<br>

### 2020-01-30
Freetz-NG hat Geburtstag!<br>
Ein erfolgreiches Jahr unter dem Motto: Mehr Features - weniger Bugs.<br>

  - Siehe [eaf06dbb](https://github.com/Freetz-NG/freetz-ng/commit/eaf06dbb153d8ee2eabeedb827f1c8d80e409744)<br>

### 2020-01-19
Compilierfehler beim Kernel für 7490 etc.<br>
Dies kann durch einen nicht angewendeten Patch auftreten.<br>
Zum beheben reicht ```make kernel-dirclean``` aus.<br>

  - Siehe [4421b48d](https://github.com/Freetz-NG/freetz-ng/commit/4421b48d92022fa9e15d50edd3384dbe6089111b)<br>
  - Siehe [66c33a0a](https://github.com/Freetz-NG/freetz-ng/commit/66c33a0a9e2c945a9ff70a7f527819402b6073e7)<br>
  - Siehe [fcf48be8](https://github.com/Freetz-NG/freetz-ng/commit/fcf48be8ff4385f5bfb264b96ee61c3d903d28ef)<br>

### 2019-12-11
FRITZ!Box 6591 Cable Support.<br>
Images für dieses Gerät können nun gebaut werden, sind aber noch nicht lauffähig.<br>
Den aktuellen Status kann man [FIRMWARES](FIRMWARES.md#not-supported-devices) entnehmen.<br>

  - Siehe [2c56b535](https://github.com/Freetz-NG/freetz-ng/commit/2c56b5354f0e2aa06d87ab7c6aedd70b639be08e)<br>

### 2019-11-06
Das Trac auf boxmatrix funktioniert aktuell nicht richtig.<br>
Bitte stattdessen [GitHub](https://github.com/Freetz-NG/freetz-ng/issues) verwenden.<br>

### 2019-11-03
In [./docs](./) liegt nun die gesammte Dokumentation und das alte Wiki.<br>
Darauf kann über die [README.md](README.md) oder [https://freetz-ng.github.io/](https://freetz-ng.github.io/) zugegriffen werden.<br>
Nach einem Checkout sind die docs nun auch offline lesbar und passen immer zum aktuellen Revisionsstand.<br>

### 2019-11-01
Package [AVM-portfw](make/avm-portfw.md) hinzugefügt.<br>
Damit können Ports auf die Fritzbox selbst freigegeben werden.<br>
Falls vorher [AVM-rules (deprecated)](make/avm-rules.md) verwendet wurde, sollten in diesem zuerst die Freigaben gelöscht werden!<br>
Ein Port kann nur mit einem Package freigegeben werden.<br>

  - Siehe [e1b77975](https://github.com/Freetz-NG/freetz-ng/commit/e1b77975a25a939ca935ce324b3d90f27d3013ba)<br>

### 2019-10-27
BusyBox auf Version 1.31.1 aktualisiert.<br>
Falls diese genutzt werden soll, muss sie ausgewählt werden - auch wenn vorher bereits die 1.30.0 genutzt wurde!<br>

  - Siehe [6f93fa14](https://github.com/Freetz-NG/freetz-ng/commit/6f93fa14d35e709c09467b4fd450575094beeeb2)<br>

### 2019-10-06
Patch [udevmount](patches/README.md#patch-udevmount) hinzugefügt.<br>
Dies ist der Nachfolger von [FREETZMOUNT](patches/README.md#patch-freetzmount) und unterstützt udev.<br>

  - Siehe [0b6eefe0](https://github.com/Freetz-NG/freetz-ng/commit/0b6eefe0091040bf0bf51245bc08446656f21a12)<br>

### 2019-09-20
Busybox Version 1.31.0 hinzugefügt.<br>
Falls diese verwendet werden soll, muss sie im ```menuconfig``` ausgewählt werden.<br>
Nicht verfügbar für Geräte mit altem 2.6 Kernel.<br>

  - Siehe [27b492b7](https://github.com/Freetz-NG/freetz-ng/commit/27b492b7c2471de6e8013fe5bed35508076e37d7)<br>

### 2019-09-17
Package [Dehydrated](make/dehydrated.md) (ursprünglich LetsEncrypt) hinzugefügt.<br>
Dieses kann zusammen mit Lightpd HTTPS-Zertifikate generieren und verwenden.<br>

  - Siehe [084f67df](https://github.com/Freetz-NG/freetz-ng/commit/084f67df21b53a34cfddb9a12ccd84cf850e61b9)<br>
  - Siehe [1386ec4b](https://github.com/Freetz-NG/freetz-ng/commit/1386ec4bdf9d3ace1d92410218e2a949c73aa85d)<br>

### 2019-09-16
Package [minisatip](make/minisatip.md) hinzugefügt.<br>
Dies kann die DVB-c Tuner von AVM Geräten als normales SAT>IP bereitstellen.<br>

  - Siehe [8f8a081e](https://github.com/Freetz-NG/freetz-ng/commit/8f8a081e32a2e8c936558ea0247eaf7b99312c8b)<br>

### 2019-09-12
Package [Addhole](make/addhole.md) hinzugefügt.<br>
Dieses lädt Hostlisten herunter und blockiert sie mit Dnsmasq.<br>

  - Siehe [d1b88097](https://github.com/Freetz-NG/freetz-ng/commit/d1b8809796f3dfecae95c3c76f3fdf921a72cd32)<br>

### 2019-09-06
Patch [start-wlan-if-on-boot](patches/README.md#patch-start-wlan-if-on-boot) hinzugefügt.<br>
Workaround für Probleme mit Wlan und DHCP auf VR9 Geräten wie 7490.<br>

  - Siehe [9f1eec67](https://github.com/Freetz-NG/freetz-ng/commit/9f1eec67f7cad2824fb4306020964aed9e8c00fe)<br>

### 2019-08-25
```tools/push_firmware```: Alle Parameters sind nun optional.<br>

  - Siehe [f5433ffc](https://github.com/Freetz-NG/freetz-ng/commit/f5433ffc7ad3ab453382ba377c0206ef350d4a26)<br>

### 2019-08-13
Patch [add-telnetd](patches/README.md#add-telnetd) hinzugefügt.<br>
Dies betrifft nur neuere Geräte und ist standardmässig deaktiviert.<br>

  - Siehe [3a818412](https://github.com/Freetz-NG/freetz-ng/commit/3a8184127e24c266d28413eb4633a25ddd079252)<br>

### 2019-08-13
Patch [remove-telnetd](patches/README.md#remove-telnetd) hinzugefügt.<br>
Dies betrifft nur ältere Geräte und ist standardmässig aktiviert.<br>

  - Siehe [4e05ae21](https://github.com/Freetz-NG/freetz-ng/commit/4e05ae21279a6cff2a914c60904290a8674ecfff)<br>

### 2019-08-03
Freetz-Webui: Das Sicherheitslevel ist nun standardmässig '0', kann im menuconfig geändert werden.<br>

  - Siehe [a2f55ca4](https://github.com/Freetz-NG/freetz-ng/commit/a2f55ca4bb5ef2e1f66e2800fb1cd08a05c19004)<br>

### 2019-07-31
Addons: Es können nun ```./addon/*.pkg``` zum aktivieren von Addons verwendet werden.<br>

  - Siehe [3dda6456](https://github.com/Freetz-NG/freetz-ng/commit/3dda64565e9f58f35c310455fbc2e61a4b095ddc)<br>

### 2019-06-22
Package [LCD4linux](make/lcd4linux.md) hinzugefügt.<br>
Damit kann ein USB-Display angesteuert werden.<br>

  - Siehe [a59ff246](https://github.com/Freetz-NG/freetz-ng/commit/a59ff246fc55a1c438723a404bf73afda8a6e7a1)<br>

### 2019-06-12
    Patch [add-swapoptions](patches/README.md#add-swapoptions) hinzugefügt.<br>
    Die Swap-Optionen sind nun optional und standardmässig deaktiviert.<br>
    Siehe [fcca7109](https://github.com/Freetz-NG/freetz-ng/commit/fcca7109eaae438d88e519bd63232d8e203b3d64)<br>

### 2019-05-09
Patch [drop-noexec](patches/README.md#drop-noexec-external) hinzugefügt.<br>
Wenn auf dem USB Speicher Dateien ausgeführt werden sollen (external), muss dieser ausgewählt werden.<br>

  - Siehe [dcbd4885](https://github.com/Freetz-NG/freetz-ng/commit/dcbd4885dea3ee8ef7a15a54ecd852ce913a0492)<br>
  - Siehe [8f331457](https://github.com/Freetz-NG/freetz-ng/commit/8f3314576395b855356a7515ce86e4ceb13414a9)<br>

### 2019-04-15
Das Downloadverzeichnis ```./dl``` ist nun ein Link.<br>
Dieser verweiset auf ```~/.freetz-dl``` wodurch mehrere Checkouts sich das gleiche Verzeichis teilen.<br>
Wem dies nicht gefällt kann den Link durch ein Verzeichnis ersetzen.<br>

  - Siehe [0c7fafc8](https://github.com/Freetz-NG/freetz-ng/commit/0c7fafc8ee4b980c89aece585a196b38cff579c6)<br>

### 2019-04-02
Package [ProxyChains-NG](make/proxychains-ng.md) hinzugefügt.<br>
Damit kann jedes Programm einen Proxy verwenden.<br>

  - Siehe [d8f65059](https://github.com/Freetz-NG/freetz-ng/commit/d8f65059f28ff8f22332efb73059e6ae7d21f04c)<br>

### 2019-03-12
Änderung bei der Signierung von Images.<br>
Der private Schlüssel wird in ```./.signature``` abgelegt. Dies ist ein Link auf ```~/.freetz-signature```.<br>
Damit nutzt jeder Checkout den gleichen Schlüssel und benötigt das gleiche Passwort.<br>
Wem dies nicht gefällt kann den Link durch ein Verzeichnis ersetzen.<br>

  - Siehe [c3437a4e](https://github.com/Freetz-NG/freetz-ng/commit/c3437a4eb47bcefa209aefa67d77b9de606c4676)<br>

### 2019-03-08
Signaturprüfung von AVM-Images beim _Entpacken_.<br>
Bislang wurde die Firmware nach dem _Download_ mittel MD5 geprüft.<br>
Dies hatte den Nachteil dass eine Dateien die manuell nach dl/fw/ kopiert wurden nicht geprüft wurden.<br>
Man kann die Signatur auch manuell mit ```fwmod -v $key $img``` prüfen.<br>
Hinweis: Die allerersten AVM Geräte nutzten noch keine Signatur und werden weiterhin via MD5 geprüft.<br>

  - Siehe [be2994f7](https://github.com/Freetz-NG/freetz-ng/commit/be2994f7e61c3168617905e665462569d9110b71)<br>

### 2019-02-04
Package [CA-bundle](make/ca-bundle.md) (ursprünglich CAbundle) hinzugefügt.<br>
Damit können wget, curl usw HTTPS-Zertifikate prüfen.<br>

  - Siehe [3b38f82c](https://github.com/Freetz-NG/freetz-ng/commit/3b38f82c7b5beebe35696c7c3de9aad1d8296e8d)<br>

### 2019-02-19
Freetz-Webui: Option "Downgrade" des Firmware-Updates repariert.<br>
Nach einem Downgrade sollte man die Einstellungen zurücksetzen oder ein Backup einspielen.<br>

  - Siehe [f300b9a7](https://github.com/Freetz-NG/freetz-ng/commit/f300b9a71754d98a56e6794770269cb63142fc60)<br>

### 2019-02-04
Patch [modify-dsl-dettings](patches/MODIFY_DSL_SETTINGS.md) hinzugefügt.<br>
Mit diesem Patch wird die DSL Störsicherheit um 4 Performance-Stufen erweitert.<br>

  - Siehe [09aae63e](https://github.com/Freetz-NG/freetz-ng/commit/09aae63ee888ea4d3cbe38d0ef9990a73e04bf31)<br>
  - Siehe [262d8a9e](https://github.com/Freetz-NG/freetz-ng/commit/262d8a9ee9dc8c05dda60974b93ce531c91194f2)<br>

### 2019-02-04
Patch [modify-counter](patches/MODIFY_COUNTER.md) hinzugefügt.<br>
Mit diesem Patch wird der Online-Zähler von AVM verändert, es werden Gigabyte und Tage angezeigt.<br>

  - Siehe [e6d16b75](https://github.com/Freetz-NG/freetz-ng/commit/e6d16b75436fdb8322434b5e380ae5e05d9ec604)<br>
  - Siehe [262d8a9e](https://github.com/Freetz-NG/freetz-ng/commit/262d8a9ee9dc8c05dda60974b93ce531c91194f2)<br>

### 2019-02-01
Freetz-Webui: Hostname im Seitentitel.<br>
Es wird der Hostname ohne Domain angezeigt, falls er verändert wurde.<br>
Diesen kann man in der ar7.cfg mit Domain oder im AVM-Webui unter "Fritz!Box-Name" setzen.<br>

  - Siehe [f97f6679](https://github.com/Freetz-NG/freetz-ng/commit/f97f66795b1a4de2e67ec8f92d646c820674ff1b)<br>
  - Siehe [9bf028d7](https://github.com/Freetz-NG/freetz-ng/commit/9bf028d7425c18fabe689b3ae27658718169c892)<br>

### 2019-02-01
Skin [cuma](themes/skin.md#cuma) (dark) hinzugefügt.<br>

  - Siehe [bebcd72a](https://github.com/Freetz-NG/freetz-ng/commit/bebcd72a13140e137d56374035081b18de2a9567)<br>

