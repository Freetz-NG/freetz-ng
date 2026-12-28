# AVM-Recovery: FTP-Traffic unter Linux und Windows mitschneiden

Bei einer AVM-Recovery kommuniziert das Recovery-Programm während der Wiederherstellung mit dem Bootloader der FRITZ!Box. Der Bootloader stellt dafür einen kleinen FTP-Server bereit (ADAM2 beziehungsweise EVA). Ein Paketmitschnitt hilft dabei, Verbindungsaufbau, FTP-Kommandos, Datenübertragungen und Abbrüche zu untersuchen.

Diese Anleitung beschreibt, wie der Netzwerkverkehr auf dem Rechner aufgezeichnet wird, auf dem das AVM-Recovery-Programm läuft. Sie ist für die Fehlersuche an eigenen Geräten und im eigenen Netzwerk gedacht.

### Vorbereitung

1. FRITZ!Box und Rechner möglichst direkt per LAN-Kabel verbinden. WLAN während des Versuchs deaktivieren, damit eindeutig die richtige Netzwerkschnittstelle verwendet wird.
2. Das Recovery-Programm noch **nicht** starten.
3. Die verwendete Ethernet-Schnittstelle identifizieren (unter Linux beispielsweise mit `ip -br link`, unter Windows anhand des Namens in den Netzwerkverbindungen beziehungsweise in Wireshark).
4. Ausreichend freien Speicherplatz für die Capture-Datei sicherstellen.
5. Den Mitschnitt **vor** dem Einschalten beziehungsweise Neustarten der FRITZ!Box und vor dem Start des Recovery-Vorgangs beginnen. So werden auch frühe ARP-, DHCP- und Bootloader-Pakete erfasst.

Am zuverlässigsten ist zunächst ein Mitschnitt **ohne Capture-Filter**. Die Bootloader-IP kann vom üblichen LAN-IP-Bereich abweichen; außerdem sind ARP- und DHCP-Pakete wichtig. Ein Filter nur auf TCP-Port 21 kann relevante Datenverbindungen übersehen. Der Bootloader-FTP-Zugang und seine Rolle bei Recovery sind im [ADAM2/EVA-Artikel](adam2.md) und in [Flash-Partitionen von außen mit FTP sichern](save_mtd_2.md) beschrieben.

### Linux

Benötigt wird `tcpdump` (unter Debian/Ubuntu beispielsweise aus dem Paket `tcpdump`). Die Aufzeichnung benötigt normalerweise Root-Rechte.

1. Verfügbare Schnittstellen anzeigen:

   ```sh
   ip -br link
   sudo tcpdump -D
   ```

2. Die Ethernet-Schnittstelle auswählen, an der die FRITZ!Box angeschlossen ist (im Beispiel `enp3s0`). Mitschnitt starten:

   ```sh
   sudo tcpdump -i enp3s0 -s 0 -nn -U -w avm-recovery.pcap
   ```

   Bedeutung der Optionen:
   - `-i enp3s0`: ausgewählte Netzwerkschnittstelle
   - `-s 0`: vollständige Pakete statt abgeschnittener Snapshots erfassen
   - `-nn`: keine Namens- oder Portauflösung; erleichtert die spätere Analyse
   - `-U`: Pakete möglichst unmittelbar in die Datei schreiben
   - `-w`: Rohmitschnitt in einer Datei speichern

3. Jetzt die FRITZ!Box neu starten beziehungsweise einschalten und unmittelbar danach das AVM-Recovery-Programm ausführen. Den Vorgang bis zum Fehler oder bis zum erfolgreichen Abschluss laufen lassen.
4. Den Mitschnitt mit **Strg+C** beenden. Die Datei `avm-recovery.pcap` kann anschließend auf demselben oder einem anderen Rechner mit Wireshark geöffnet werden.

Falls `tcpdump` nicht installiert ist, kann Wireshark unter Linux ebenfalls direkt auf der passenden Schnittstelle mitschneiden. Dabei gelten dieselben Hinweise zur Auswahl der Schnittstelle und zum Startzeitpunkt.

### Windows

Empfohlen wird [Wireshark](https://www.wireshark.org/download.html) mit dem mitgelieferten Capture-Treiber **Npcap**. Ohne einen geeigneten Capture-Treiber kann Wireshark unter Windows keine Pakete von der Netzwerkkarte erfassen.

**Grafische Oberfläche**

1. Wireshark installieren. Bei der Installation Npcap mit installieren; falls nötig, die Installation des Treibers bestätigen.
2. Wireshark starten. Für die Paketerfassung können Administratorrechte erforderlich sein.
3. Auf der Startseite die Ethernet-Schnittstelle auswählen, an der die FRITZ!Box angeschlossen ist. Die Paket-Zähler helfen dabei, die aktive Schnittstelle zu erkennen.
4. Zunächst **keinen Capture-Filter** eintragen und die Aufzeichnung starten.
5. FRITZ!Box einschalten beziehungsweise neu starten und das AVM-Recovery-Programm ausführen.
6. Nach dem Fehler oder dem erfolgreichen Abschluss die Aufzeichnung mit dem roten Stop-Symbol beenden.
7. Über **Datei → Speichern unter** den Mitschnitt als `.pcapng` speichern.

**Kommandozeile mit dumpcap (optional)**

Wiresharks Kommandozeilenwerkzeug `dumpcap` kann denselben Mitschnitt erstellen. Eine Eingabeaufforderung mit den nötigen Rechten öffnen und zunächst die verfügbaren Schnittstellen anzeigen:

```powershell
dumpcap -D
```

Anschließend die Nummer der richtigen Ethernet-Schnittstelle einsetzen (Beispiel: `4`):

```powershell
dumpcap -i 4 -s 0 -w avm-recovery.pcapng
```

Recovery wie oben starten und die Aufzeichnung anschließend mit **Strg+C** beenden. Die Optionen und die Schnittstellenauswahl sind in der [dumpcap-Dokumentation](https://www.wireshark.org/docs/man-pages/dumpcap.html) beschrieben.

### Auswertung in Wireshark

Die gespeicherte Datei in Wireshark öffnen. Für die erste Sichtung eignen sich folgende **Display-Filter** (nicht mit Capture-Filtern verwechseln):

- `ip.addr == 192.168.178.1`: IP-Verkehr zur oder von der Box, wenn diese tatsächlich diese Adresse verwendet.
- `tcp.port == 21`: FTP-Kontrollverbindung auf dem üblichen FTP-Port.
- `ftp`: von Wireshark als FTP erkannte Kontrollpakete.
- `arp`: ARP-Auflösung, beispielsweise wenn die Bootloader-IP gesucht wird.
- `bootp`: DHCP-/BOOTP-Verkehr, sofern vorhanden.

Die IP-Adresse `192.168.178.1` ist nur ein Beispiel. Die Boot-IP kann je nach Modell und Konfiguration abweichen. Wenn sie unbekannt ist, zunächst ohne IP-Filter nach ARP- und DHCP-Verkehr sowie nach Verbindungen des Rechners suchen.

Mit einem Rechtsklick auf ein Paket der FTP-Verbindung kann über **Follow → TCP Stream** der zusammengehörige TCP-Datenstrom angezeigt werden. Die FTP-Kommandos befinden sich im Kontrollkanal; übertragene Daten können in separaten TCP-Verbindungen laufen. Deshalb ist ein Filter ausschließlich auf `tcp.port == 21` für einen vollständigen Mitschnitt ungeeignet.

Wireshark unterscheidet Capture-Filter (vor Beginn der Aufzeichnung, libpcap-Syntax) von Display-Filtern (nachträglich in der Paketliste). Siehe dazu die [Wireshark-Dokumentation zu Capture-Filtern](https://wiki.wireshark.org/captureFilters).

### Typische Probleme

- **Keine Pakete sichtbar:** Prüfen, ob wirklich die Ethernet-Schnittstelle mit der FRITZ!Box ausgewählt wurde. Bei mehreren Adaptern (VPN, WLAN, virtuelle Maschinen) ist leicht die falsche Schnittstelle aktiv.
- **FTP-Verbindung fehlt:** Mitschnitt vor dem Recovery-Start beginnen. Der Bootloader ist nur während bestimmter Phasen erreichbar; gegebenenfalls FRITZ!Box erneut starten und den Mitschnitt wiederholen.
- **Nur FTP-Kommandos, keine Nutzdaten:** Nicht ausschließlich Port 21 mitschneiden. FTP verwendet einen Kontrollkanal und separate Datenverbindungen.
- **Pakete fehlen bei einem zweiten Rechner im Netzwerk:** Ein gewöhnlicher Switch leitet Unicast-Verkehr nicht automatisch an andere Ports weiter. Den Mitschnitt auf dem Recovery-PC selbst durchführen oder einen geeigneten Netzwerk-TAP beziehungsweise Switch-Port-Mirror verwenden.
- **Wireshark zeigt keine Windows-Schnittstelle:** Npcap-Installation und Treiberstatus prüfen. Wireshark benötigt einen vom Betriebssystem und Npcap unterstützten Netzwerkadapter.

### Sicherheit und Datenschutz

FTP über ADAM2/EVA ist unverschlüsselt. Ein Mitschnitt kann daher Zugangsdaten, FTP-Kommandos und übertragene Firmware- oder Flash-Daten enthalten. Capture-Dateien entsprechend vertraulich behandeln, nicht ungeprüft öffentlich hochladen und vor einer Weitergabe sensible Inhalte prüfen beziehungsweise entfernen.

Nur den eigenen Datenverkehr beziehungsweise Netzwerke mitschneiden, für die eine ausdrückliche Berechtigung besteht.

### Quellen und weiterführende Informationen

- [Freetz-NG: ADAM2-Bootloader](adam2.md) – Einordnung von ADAM2/EVA und FTP-Recovery.
- [Freetz-NG: Flash-Partitionen von außen mit FTP sichern](save_mtd_2.md) – vorhandene Hinweise zum FTP-Zugriff auf den Bootloader.
- [Wireshark User's Guide: Capturing with tcpdump](https://www.wireshark.org/docs/wsug_html/index) – vollständige Paketaufzeichnung mit `tcpdump`.
- [Wireshark: Capture Filters](https://wiki.wireshark.org/captureFilters) – Syntax und Unterschied zwischen Capture- und Display-Filtern.
- [Wireshark: dumpcap](https://www.wireshark.org/docs/man-pages/dumpcap.html) – Kommandozeilenoptionen und Schnittstellenauswahl.
- [Wireshark FAQ: Capturing packets on Windows](https://www.wireshark.org/download/docs/faq.html) – Npcap und Windows-Schnittstellen.
- [Npcap Reference Guide](https://npcap.com/guide/) – Windows-Paketerfassung und Treiber.

<small>Hinweis: Diese Anleitung wurde mithilfe künstlicher Intelligenz (KI) erstellt.</small>
