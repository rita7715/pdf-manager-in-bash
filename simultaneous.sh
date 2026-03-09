#!/bin/bash
pdf_files=()
input=$(zenity --entry --title="Nazwy plikow" --text="Podaj nazwy plikow")
IFS=' ' read -r -a pdf_files <<< "$input"
text_to_add=$(zenity --entry --title="Tekst" --text="Podaj tekst")
x_position=$(zenity --entry --title="Wspolrzedna x" --text="Podaj wsporzedna x tekstu")
y_position=$(zenity --entry --title="Wspolrzedna y" --text="Podaj wsporzedna y tekstu")
target_page=$(zenity --entry --title="Strona" --text="Podaj strone")

for pdf in "${pdf_files[@]}"; do

    page_info=$(pdfinfo "$pdf" 2>/dev/null | grep "Page size")
    page_width=$(echo "$page_info" | awk '{print int($3)}')
    page_height=$(echo "$page_info" | awk '{print int($5)}')


    total_pages=$(pdfinfo "$pdf" 2>/dev/null | awk '/^Pages:/ {print $2}')

    image_file="overlay_image.png"
    overlay_pdf="overlay_image.pdf"

    convert -size ${page_width}x${page_height} canvas:none \
        -fill black -gravity NorthWest -pointsize 24 \
        -annotate +${x_position}+${y_position} "$text_to_add" \
        "$image_file"

    convert "$image_file" "$overlay_pdf"

    if [ "$total_pages" -eq 1 ]; then
        pdftk "$pdf" stamp "$overlay_pdf" output "new_$pdf"
    else
        pdftk "$pdf" cat $target_page output target_page.pdf
        pdftk target_page.pdf stamp "$overlay_pdf" output stamped_page.pdf

        if [ "$target_page" -gt 1 ]; then
            pdftk "$pdf" cat 1-$(($target_page - 1)) output before.pdf
        fi

        if [ "$target_page" -lt "$total_pages" ]; then
            pdftk "$pdf" cat $(($target_page + 1))-end output after.pdf
        fi

        if [ -f before.pdf ] && [ -f after.pdf ]; then
            pdftk before.pdf stamped_page.pdf after.pdf cat output "new_$pdf"
        elif [ -f before.pdf ]; then
            pdftk before.pdf stamped_page.pdf cat output "new_$pdf"
        elif [ -f after.pdf ]; then
            pdftk stamped_page.pdf after.pdf cat output "new_$pdf"
        else
            mv stamped_page.pdf "new_$pdf"
        fi
    fi

    mv "new_$pdf" "$pdf"

    rm -f before.pdf after.pdf stamped_page.pdf target_page.pdf \
          "$image_file" "$overlay_pdf"

done
