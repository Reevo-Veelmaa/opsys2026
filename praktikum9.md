# Praktikum 9 – Teenused ja optimeerimine

Reevo Veelmaa

## 9-1. Keskkonnamuutuja PWD

Käivitasin kodukaustas `sudo su`. `PWD` väärtus jäi `/home/reevo`: kasutaja muutus root-kasutajaks, aga töökaust ei muutunud. `sudo su -` viib root-kasutaja kodukausta `/root`.

## 9-2. Aliased

Lisasin faili `~/.bashrc`:

```bash
alias aeg='date +"%d.%m.%Y %H:%M:%S"'
alias info_cpu='ps auxf | sort -nr -k 3 | head -10'
alias info_memory='free -m -l -t'
```

![Aliased ja kuupäev](pildid/praktikum9/9-2-aliased.png)

## 9-3. Tarkvara eemaldamine

Eemaldasin Transmissioni BitTorrenti kliendi, sest selles õppetöö virtuaalmasinas pole torrentite allalaadimist vaja. Paketid transmission-gtk, transmission-qt ja transmission-common vabastasid **9405 kB**. Kontrollkäsk ei väljastanud enam ühtegi paketti.

![Tarkvara eemaldamine](pildid/praktikum9/9-3-eemaldamine.png)

[Transmissioni kirjeldus](https://github.com/transmission/transmission)

## 9-4. PATH ja programmi käivitamine

Kaust praktikum9-tyhi oli tühi. Käsk putty.exe avas siiski PuTTY, sest selle asukoht C:\Program Files\PuTTY\ on süsteemi PATH-is.

![Tühi kaust ja PuTTY](pildid/praktikum9/9-4-path.png)

## 9-5. Otsimise järjekord

Käivitatakse esimesena PATH-is leitud fail. Minu Windowsis on süsteemi PATH-i kaustad enne kasutaja omi, seega sama nime korral valitakse süsteemi kaustas olev EXE. cmd.exe otsib enne PATH-i ka aktiivsest kaustast. Linuxis tuleb aktiivse kausta programmi tavaliselt käivitada kujul ./programm; see vähendab juhusliku samanimelise programmi käivitamise ohtu.

## 9-6. Windowsi teenus

Valisin **Volume Shadow Copy (VSS)**. Teenus aitab teha töötava süsteemi failidest ühtlase seisuga varukoopiaid. Minu VM-is oli olek Stopped ja käivitustüüp Manual. Pidevalt töötama see ei pea, kuid jätaksin käivitustüübiks Manual: Disabled võib takistada VSS-i kasutavaid varundus- ja taastetööriistu.

[Microsofti VSS-i kirjeldus](https://learn.microsoft.com/en-us/windows-server/storage/file-server/volume-shadow-copy-service)

## 9-7. AppX-paki eemaldamine

Eemaldasin Microsoft.BingWeather rakenduse, sest ilmateadet selles õppetöö VM-is ei vaja. Rakenduse failide maht oli 30 682 689 baiti (umbes 29,3 MiB). Pärast eemaldamist Get-AppxPackage seda enam ei leidnud.

![AppX-paki eemaldamine ja kontroll](pildid/praktikum9/9-7-appx.png)

## 9-8. Ubuntu uuendamine

Uuendasin Ubuntu 26.04.1 versioonile 26.10. Tavaline `do-release-upgrade` uut versiooni ei leidnud, seega vahetasin juhendi järgi APT allikates `resolute` koodnime `stonking` vastu ja kasutasin `apt full-upgrade`. Pärast taaskäivitust töötab kernel `7.3.0-10-generic`.

Paigaldasin Ubuntu hoidlast VirtualBoxi külalistööriistad 7.2.20. Akna suuruse muutmine ja lõikelauaga kopeerimine mõlemas suunas töötavad.

![Ubuntu 26.10 ja uus kernel](pildid/praktikum9/9-8-ubuntu2610.png)

[Praktikumi juhend](https://courses.cs.ut.ee/2026/os/fall/Main/Praktikum9)
