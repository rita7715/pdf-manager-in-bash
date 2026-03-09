#!/bin/bash
pdf_files=()
files=()
name=""
input=""
DIR=""
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
input=$(zenity --entry --title="Nazwy plikow" --text="Podaj nazwy plikow oddzielone spacjami:")
IFS=' ' read -r -a pdf_files <<< "$input"
name=$(zenity --entry --title="Plik docelowy" --text="Podaj nazwe pliku docelowego")
pdfunite "${pdf_files[@]}" "$name"
