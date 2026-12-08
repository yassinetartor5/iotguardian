# Réseau du boîtier — M1

Ce dossier reçoit les configurations de M1 : point d'accès (hostapd), DHCP et DNS (dnsmasq),
NAT et compteurs nftables, VPN WireGuard, et le programme de l'ESP32.

Ce qui est convenu avec l'API (M3) :

- La table nftables `inet iotguardian` (`deploy/nftables/iotguardian.nft`) est chargée
  **en plus** des règles de M1, par un `include` dans `/etc/nftables.conf`. Elle contient
  l'ensemble `isolated` rempli par l'API, et bloque le port 8000 et SSH depuis le Wi-Fi des objets.
- Si l'interface du point d'accès ne s'appelle pas `wlan0`, changer `IOT_IF` dans ce fichier.
- L'API isole un appareil en appelant `iotg-fw isolate <mac>` ; test manuel sur le Pi :
  `sudo docker exec iotguardian-api iotg-fw list`.
- Le VPN doit laisser joindre le port 8000 du boîtier depuis le réseau du VPN.
