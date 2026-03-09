pdf_files=()
input=$(zenity --entry --title="Nazwy plikow" --text="Podaj nazwy plikow")
x=$(zenity --entry --title="Szerokosc" --text="Podaj szerokosc strony")
y=$(zenity --entry --title="Wysokosc" --text="Podaj wysokosc strony")
IFS=' ' read -r -a pdf_files <<< "$input"
for pdf in "${pdf_files[@]}"; do
 convert -size "$x"x"$y" canvas:none  temp.pdf
 pdfunite "$pdf" temp.pdf temp2.pdf && mv temp2.pdf "$pdf"
 rm temp.pdf
done
