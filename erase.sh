#!/bin/bash
pdf_files=()
input=$(zenity --entry --title="Nazwy plikow" --text="Podaj nazwy plikow")
IFS=' ' read -r -a pdf_files <<< "$input"

x=$(zenity --entry --title="Wspolrzedna x" --text="Podaj wspolrzedna x")
y=$(zenity --entry --title="Wspolrzedna y" --text="Podaj wspolrzedna y")
w=$(zenity --entry --title="Szerokosc" --text="Podaj szerokosc")
h=$(zenity --entry --title="Wysokosc" --text="Podaj wysokosc")
page=$(zenity --entry --title="Strona" --text="Podaj strone")
process_pdf() {
    local pdf="$1"
    local x="$2"
    local y="$3"
    local w="$4"
    local h="$5"
    local page="$6"

    info=$(pdfinfo "$pdf" | grep "Page size")
    page_width=$(echo "$info" | awk '{print int($3)}')
    page_height=$(echo "$info" | awk '{print int($5)}')

    convert -size ${page_width}x${page_height} xc:white \
        -fill white -draw "rectangle $x,$y $((x + w)),$((y + h))" \
	 -background white -alpha remove -alpha off erase_overlay.png
    convert erase_overlay.png erase_overlay.pdf

    pdftk "$pdf" cat $page output target.pdf

    pdftk target.pdf stamp erase_overlay.pdf output target_cleaned.pdf

    if [ "$page" -gt 1 ]; then
        pdftk "$pdf" cat 1-$(($page - 1)) output before.pdf
    fi

    total_pages=$(pdfinfo "$pdf" | grep "Pages" | awk '{print $2}')
    if [ "$page" -lt "$total_pages" ]; then
        pdftk "$pdf" cat $(($page + 1))-end output after.pdf
    fi

    temp_output="__temp_output.pdf"

    if [ -f before.pdf ] && [ -f after.pdf ]; then
        pdftk before.pdf target_cleaned.pdf after.pdf cat output "$temp_output"
    elif [ -f before.pdf ]; then
        pdftk before.pdf target_cleaned.pdf cat output "$temp_output"
    elif [ -f after.pdf ]; then
        pdftk target_cleaned.pdf after.pdf cat output "$temp_output"
    else
        mv target_cleaned.pdf "$temp_output"
    fi

    mv "$temp_output" "$pdf"

    rm -f erase_overlay.png erase_overlay.pdf target.pdf target_cleaned.pdf before.pdf after.pdf 2>/dev/null

}
export -f process_pdf

for pdf in "${pdf_files[@]}"; do
    process_pdf "$pdf" "$x" "$y" "$w" "$h" "$page"
done
