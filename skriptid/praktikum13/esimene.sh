#!/bin/bash
read -r -p "Nimi: " nimi
read -r -p "Eriala: " eriala
read -r -p "Matriklinumber: " matrikkel
printf 'Nimi: %s\nEriala: %s\nMatriklinumber: %s\n' "$nimi" "$eriala" "$matrikkel"
