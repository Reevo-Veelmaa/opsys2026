# Praktikum 13 — Linuxi skriptid

Reevo Veelmaa

## 13-1–13-3. Andmete küsimine

```bash
#!/bin/bash
read -r -p "Nimi: " nimi
read -r -p "Eriala: " eriala
read -r -p "Matriklinumber: " matrikkel
printf 'Nimi: %s\nEriala: %s\nMatriklinumber: %s\n' "$nimi" "$eriala" "$matrikkel"
```

## 13-4. Faililaiendite muutmine

```bash
#!/bin/bash
if [ "$#" -ne 2 ] || [ -z "$1" ] || [ -z "$2" ]; then
    echo "Kasutus: $0 vana_laiend uus_laiend" >&2
    exit 1
fi
vana=${1#.}
uus=${2#.}
for fail in ./*."$vana"; do
    [ -f "$fail" ] || continue
    siht=${fail%.*}.$uus
    if [ -e "$siht" ]; then
        echo "Jatan vahele: $siht on juba olemas" >&2
    else
        mv -- "$fail" "$siht"
    fi
done
```

## 13-5. Protsesside leidmine

```bash
#!/bin/bash
if [ "$#" -ne 1 ]; then
    echo "Kasutus: $0 protsessi_nimi" >&2
    exit 1
fi
ps -A -o pid=,comm= | while read -r pid nimi; do
    if [ "$nimi" = "$1" ]; then
        printf '%s %s\n' "$pid" "$nimi"
    fi
done
```

## 13-6. Astendamine

```bash
#!/bin/bash
aste() {
    local alus=$1 astendaja=$2 tulemus=1
    while [ "$astendaja" -gt 0 ]; do
        tulemus=$((tulemus * alus))
        astendaja=$((astendaja - 1))
    done
    echo "$tulemus"
}
echo "9^5 = $(aste 9 5)"
```

![Skriptide käivitamine ja ShellCheck](pildid/praktikum13/13-3-6.png)

## 13-7. AI lahendus

ChatGPT koostas astendamise funktsiooni korrutamise ja tsükliga.

![Küsimus ja ChatGPT vastus](pildid/praktikum13/13-7-ai.png)

## 13-8. Vigase varundusskripti parandamine

ShellCheck leidis vead SC3010 (topeltnurksulud POSIX sh-s), SC2086 (jutumärgid puuduvad) ja SC2115 (ohtlik kustutamise tee). Parandatud skript lubab ainult praeguse kausta otsest alamkausta, kontrollib sümbollinki ning töötab tühikutega nimedega.

![Parandatud kood ja edukas test](pildid/praktikum13/13-8.png)

## 13-9. Kohalik mudel

Kasutasin Ollama mudelit qwen2.5-coder:1.5b. Muutsin mudeli pakutud päise #!/bin/bash kujule #!/bin/sh, sest ülesanne küsis POSIX skripti. Tühikuga kaustas leiti kaks faili, puuduv kaust andis veateate ja ShellCheck jäi tühjaks. Skript loendab tavalisi faile ka alamkaustadest.

![Ollama küsimus ja vastus](pildid/praktikum13/13-9-mudel.png)
![Skripti test](pildid/praktikum13/13-9-test.png)

[Skriptifailid](skriptid/praktikum13/) · [Praktikumi juhend](https://courses.cs.ut.ee/2026/os/fall/Main/Praktikum13)
