# Praktikum 8 – RAID ja varundamine

Reevo Veelmaa

## 8-1. RAID 1 Windowsis

Kaks 1 GB ketast moodustavad NTFS-peegli `K:` nimega `Veelmaa`. Fail `reevo.txt` sisaldab teksti „Operatsioonisüsteemid 2026 oluline fail“.

![Terve Windowsi RAID 1](pildid/praktikum8/windows-raid-terve.png)

Pärast ühe ketta eemaldamist tuli allesjäänud draiv taasaktiveerida. Ilmus „The plex is missing“ teade; pärast värskendamist oli liiasus nurjunud, kuid fail kettal `K:` oli endiselt loetav.

![Puuduv ketas ja allesjäänud fail](pildid/praktikum8/windows-raid-rike.png)

Puuduva ketta asemele lisati uus 1 GB ketas. Peegel taastati ning olek muutus taas Healthy; faili sisu jäi alles.

## 8-2. RAID 1 Ubuntus

Kahe 1,5 GB ketta RAID-partitsioonidest loodi `/dev/md0`, ext4-failisüsteemiga ja haakepunktiga `/mnt/raid1_ketas`. Pärast taaskäivitust haakus massiiv automaatselt. Ühe ketta eemaldamisel oli olek `[U_]`, kuid fail säilis ja jäi loetavaks. Emergency mode ei käivitunud.

Asendusketas lisati käsuga `sudo mdadm --add /dev/md0 /dev/sde1`. Pärast sünkroonimist ja uut taaskäivitust oli olek `[UU]`, massiiv haakus ning fail säilis.

![Taastatud Ubuntu RAID 1](pildid/praktikum8/ubuntu-raid-taastatud.png)

Kontrolliks kasutati `lsblk -e 7`, `cat /proc/mdstat` ja `cat /mnt/raid1_ketas/reevo.txt`. Võti `-e 7` peidab loetelust loop-seadmed.

## 8-3. Nextcloud Windowsis

Windowsis loodud `UT/OS/Operatsioonisüsteemid_2026/nextcloud_test_reevo.txt` sünkrooniti TÜ Nextcloudi. Failis on minu nimi ja TÜ e-posti aadress. Jagasin faili Alo Peetsiga vaatamisõigusega.

![Nextcloudi fail ja jagamine](pildid/praktikum8/nextcloud-veeb-kaust.png)

## 8-4. Nextcloud Ubuntus

Ubuntu klient sünkroonib ainult serveri kausta UT/OS/Operatsioonisüsteemid_2026 kohalikku kausta /home/reevo/nextcloud. Fail jõudis Windowsist pilve kaudu Ubuntusse; nimi ja meiliaadress on alles.

![Faili sisu ja omadused Ubuntus](pildid/praktikum8/nextcloud-ubuntu.png)

## 8-5. OneDrive

Seadistasin Windowsis OneDrive'i TÜ kontoga. Kaust „OneDrive – Tartu Ülikool“ on sünkroonitud ning klient näitab olekut „Varundatud ja sünkroonitud“. Pilvefailid laaditakse alla vajadusel.

![Aktiivne TÜ OneDrive'i sünkroonimine](pildid/praktikum8/onedrive-konto.png)

RAID 1 aitab ühe ketta rikke korral tööd jätkata. See ei asenda varukoopiat: faili kustutamine kandub kohe mõlemale kettale. Ka pilvesünkroonimise puhul on taastamiseks olulised versiooniajalugu ja prügikast.

[Praktikumi juhend](https://courses.cs.ut.ee/2026/os/fall/Main/Praktikum8)



