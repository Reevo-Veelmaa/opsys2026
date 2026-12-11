# Praktikum 11 — arvutivõrgud

Reevo Veelmaa. Matrikli C16425 järgi **X = 25**.

## 11-1. Aadressid

| Masin ja liides | IP-aadress | Võrguaadress | Võrgumask | Leviaadress |
|---|---|---|---|---|
| ruuter1 eth0 (DHCP) | 10.0.25.3 | 10.0.25.0 | 255.255.255.0 (/24) | 10.0.25.255 |
| ruuter1 eth1 | 192.168.25.1 | 192.168.25.0 | 255.255.255.0 (/24) | 192.168.25.255 |
| ruuter2 eth0 | 192.168.25.2 | 192.168.25.0 | 255.255.255.0 (/24) | 192.168.25.255 |
| ruuter2 eth1 | 192.168.26.65 | 192.168.26.64 | 255.255.255.192 (/26) | 192.168.26.127 |
| klient eth0 | 192.168.26.66 | 192.168.26.64 | 255.255.255.192 (/26) | 192.168.26.127 |

/26 võrgus on 64 aadressi, millest hostidele sobivad .65–.126. Ruuterite vahel ja kliendi pool on eraldi Host-only võrgud, mille DHCP on välja lülitatud.

![Ruuter 1: ip addr](pildid/praktikum11/Veelmaa-ruuter1-ip.png)
![Ruuter 2: ip addr](pildid/praktikum11/Veelmaa-ruuter2-ip.png)
![Klient: ip addr](pildid/praktikum11/Veelmaa-klient-ip.png)

## 11-2. Ühendused enne marsruutimist

| Katse | Tulemus |
|---|---|
| ruuter1 → 192.168.25.2 | 2 vastust, 0% kadu |
| ruuter1 → 8.8.8.8 | 2 vastust, 0% kadu |
| ruuter2 → 192.168.26.66 | 2 vastust, 0% kadu |
| ruuter2 → 8.8.8.8 | `Network is unreachable` |

Ruuter 2 tunneb esialgu ainult otse ühendatud alamvõrke. Aadress 8.8.8.8 ei kuulu neisse ning vaikelüüsi pole veel määratud, seega puudub paketi saatmiseks marsruut.

![Ruuter 1 pingid](pildid/praktikum11/11-2-ruuter1.png)
![Ruuter 2 pingid](pildid/praktikum11/11-2-ruuter2.png)

## 11-3. Marsruutimine ja NAT

```bash
# ruuter1
sudo ip route add 192.168.26.64/26 via 192.168.25.2
sudo sysctl -w net.ipv4.ip_forward=1
sudo iptables -t nat -I POSTROUTING -o eth0 -j MASQUERADE

# ruuter2
sudo ip route add default via 192.168.25.1
sudo sysctl -w net.ipv4.ip_forward=1

# klient
sudo ip route add default via 192.168.26.65
```

Enne NAT-i jäid väljaminevate pakettide lähteaadressideks sisevõrgu 192.168.* aadressid, mille juurde välisvõrgul puudus tagasitee. MASQUERADE asendab need ruuter 1 välisliidese aadressiga ja seob saabuvad vastused õige sisevõrgu ühendusega. Pärast muudatust sai klient 8.8.8.8-lt mõlemale pingile vastuse.

## 11-4. DNS ja teekond

Kliendi DNS-serverid: `1.1.1.1` ja `8.8.8.8`.

```bash
mtr -r -w -c 10 www.neti.ee
```

Esimesed hüpped on 192.168.26.65 ja 192.168.25.1. Vahepealsed kaks hüpet ei vasta MTR-i päringutele (`???`), kuid sihtkoht 185.154.221.53 ehk `53-221-154-185.eestimeedia.ee` vastas kõigile kümnele päringule.

![MTR: kümme päringut](pildid/praktikum11/11-4-mtr.png)
![VirtualBoxi akna nimi](pildid/praktikum11/11-4-aken.jpg)

[Praktikumi juhend](https://courses.cs.ut.ee/2026/os/fall/Main/Praktikum11)
