# PhoneBlock 2.0.3
  - Homepage: [https://phoneblock.net/](https://phoneblock.net/)
  - Manpage: [https://github.com/haumacher/phoneblock/tree/master/phoneblock-dongle](https://github.com/haumacher/phoneblock/tree/master/phoneblock-dongle)
  - Changelog: [https://github.com/haumacher/phoneblock/releases](https://github.com/haumacher/phoneblock/releases)
  - Repository: [https://github.com/haumacher/phoneblock](https://github.com/haumacher/phoneblock)
  - Package: [master/make/pkgs/phoneblock/](https://github.com/Freetz-NG/freetz-ng/tree/master/make/pkgs/phoneblock/)
  - Steward: ???

PhoneBlock answers spam calls on the FRITZ!Box itself. It registers with the box as an IP phone, checks every caller against the community blocklist of [phoneblock.net](https://phoneblock.net/) and answers the spam calls. No extra hardware is needed.

### Requirements

-   A device based on Alder, GRX5 (except the 5530), Maple or Miami with kernel 4.9 or later. PhoneBlock needs network namespaces and the kernel module `veth` of AVM. The package is hidden on other devices.
-   OpenSSL 1.1 or later
-   An account at [phoneblock.net](https://phoneblock.net/)

### Setup

1.  Open the page *PhoneBlock* in the Freetz web interface and start the service. For a start at boot set the start type to *Automatic*.
2.  Follow the link *Open PhoneBlock*. By default the web interface is on port 94 of the LAN address of the box.
3.  In PhoneBlock choose *Set up telephony* and *Fritz!Box*. The address of the box is already filled in. PhoneBlock creates its IP phone in FRITZ!OS by itself. The box may ask for a confirmation by button or phone.
4.  Sign in to phoneblock.net in PhoneBlock. Once steps 3 and 4 are done, the setup is saved to the flash automatically.

The page in the Freetz web interface then shows PhoneBlock as registered and its token as valid. *Registration from the internet* can stay turned off for the IP phone.

### Settings

-   **Port and allowed networks:** Only the LAN subnet of the box can open the web interface of PhoneBlock. Further networks, such as a VPN, can be added in CIDR notation, one per line.
-   **Data directory:** Blocklists, announcements, call list and recordings are kept in RAM by default and the call list is lost when the box restarts. To keep them, enter a directory on USB storage. It needs at least 20 MB plus the space for recordings.
-   **Space for recordings:** When it is full, the oldest recordings are deleted. Recordings are off by default in PhoneBlock.

-   **Settings of PhoneBlock:** After the initial setup, changes made in PhoneBlock itself stay in RAM until *Apply* is clicked on the PhoneBlock page in the Freetz web interface. The page shows if something is not saved yet. With *Save changes made in PhoneBlock automatically* they are saved shortly after each change.

### USB storage

The service does not wait for USB storage at boot. If the data directory is missing, PhoneBlock uses RAM until its next start. To start it together with the storage, use *external*:

1.  Enable *External processing* in menuconfig.
2.  In the Freetz web interface set the directory for external to a directory on the USB storage and enter `phoneblock` at *Manage these self defined services*.

PhoneBlock then starts when the storage is mounted and stops before it is removed. The result is shown in `/var/log/external.log`. Waiting for the time synchronisation is not needed for PhoneBlock.

### How it works

With *registration from the internet* turned off, voipd only answers SIP clients whose packets arrive through the bridge `lan`. So PhoneBlock runs in its own network namespace:

-   **Namespace:** connected to the bridge `lan` by veth, with only the link-local address 169.254.82.2. PhoneBlock shows this address in its web interface. It is not visible in the LAN and needs no DHCP or NAT.
-   **Outbound:** HTTPS only, through a separate tinyproxy on port 3129. The regular tinyproxy service is not affected.
-   **Inbound:** tcpsvd forwards the configured port to the web interface for the allowed networks.

PhoneBlock can therefore only register with the box itself, not directly with a SIP provider.

### Troubleshooting

-   **The status shows only a part:** If access protection is enabled in PhoneBlock, log in there once with *Stay signed in*.
-   **The call list is gone after a restart:** Set a data directory. If it is missing, not writable or too small at start, PhoneBlock uses RAM.
-   **Detailed log:** Enable it in the Freetz web interface and restart the service. It is written to `/var/log/phoneblock.log` and contains the phone numbers of callers.
