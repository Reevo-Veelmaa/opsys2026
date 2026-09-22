# Praktikum 1 – virtualiseerimine ja Windowsi paigaldamine

**Autor:** Reevo Veelmaa

Praktikumis paigaldasin ja seadistasin VirtualBoxi virtuaalmasinas eestikeelse Windows 11 ning vajalikud programmid. Katsetasin jagatud kausta, lõikelaua jagamist ja snapshot’i abil faili taastamist ning aktiveerisin Windows 11 Pro Educationi TÜ KMS-serveri kaudu.

## Virtuaalmasina seadistus

| Parameeter | Väärtus |
| --- | --- |
| Virtuaalmasina nimi | OS-Veelmaa-W11 |
| Windowsi seadme nimi | Veelmaa-W11 |
| RAM | 4096 MB |
| Protsessorituumad | 4 |
| Virtuaalketas | VDI, 64 GB |
| Videomälu | 128 MB |
| Graafikakontroller | VBoxSVGA |
| EFI ja Secure Boot | Lubatud |
| USB-kontroller | xHCI |
| Jagatud kaustad | 1 |
| Windowsi väljaanne | Windows 11 Pro Education |
| Windowsi versioon | 25H2 |

![VirtualBoxi seadistus: nimi, mälu ja protsessorid](virtualbox-ylemine.png)

![VirtualBoxi seadistus: ketas, USB ja jagatud kaust](virtualbox-alumine.png)

## Guest Additions ja failide jagamine

Paigaldasin Guest Additionsi ning taaskäivitasin Windowsi. Virtuaalmasina kuva suuruse automaatne muutmine ja kahesuunaline teksti kopeerimine töötasid. Failide lohistamine ei töötanud. Seadistasin jagatud kausta OS-jagatud ning kontrollisin, et seal olev testdokument oli virtuaalmasinas nähtav.

## Snapshot’i katsetamine

Lõin töölauale faili vajalik.txt ja tegin enne selle kustutamist snapshot’i. Kustutasin faili ning taastasin virtuaalmasina snapshot’ist. Pärast taastamist oli fail töölaual uuesti olemas.

## Windowsi ja tarkvara seadistamine

Paigaldasin Windowsi värskendused; lõpuks näitas Windows Update „Teil on kõik ajakohane”. Viimasel värskenduste loendi kuvatõmmisel oli viis kirjet olekuga „Lõpule viidud”; kogu paigaldusseansi täpset värskenduste arvu ma eraldi ei fikseerinud.

Paigaldasin Firefoxi, SumatraPDF-i, LibreOffice’i, 7-Zipi, WinDirStati, Notepad++ ja PuTTY. Lubasin lõikelaua ajaloo, joondasin tegumiriba vasakule ja seadistasin kursori asukoha näitamise Ctrl-klahvi vajutamisel. Lisasin inglise (USA) klaviatuuri, lõin tavakasutaja Reevo-tava ja proovisin sellega sisse logida. Kinnitasin Firefoxi tegumiribale ning seadistasin ZoomIti Windowsiga käivituma.

![Windowsi seadme teave](windows-seade.png)

![Windows 11 Pro Educationi versioon](windows-versioon.png)

## Windowsi aktiveerimine

Aktiveerimisel ei saadud algul KMS-serveriga ühendust. Pärast TÜ VPN-ühenduse loomist määrasin administraatori käsureal serveri ning käivitasin aktiveerimise:

```cmd
slmgr /skms kmshost.domenis.ut.ee
slmgr /ato
```

Aktiveerimine õnnestus. Kontrollisin tulemust käsuga `slmgr -dlv`: väljaanne oli ProfessionalEducation ja litsentsi olek **Licensed**.

![Windowsi aktiveerimise tõend](windows-aktiveerimine.png)

## Juhend

[Tartu Ülikooli operatsioonisüsteemide aine esimene praktikum](https://courses.cs.ut.ee/2026/os/fall/Main/Praktikum1)
