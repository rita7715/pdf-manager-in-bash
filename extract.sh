name=""
file=""
firstpage=0
lastpage=0
file=$(zenity --entry --title="Plik, z ktorego wycinasz" --text="Podaj nazwe pliku, z ktorego wycinasz")
[ -z "$file" ] && exit
name=$(zenity --entry --title="Plik na wyciete strony" --text="Podaj nazwe pliku na wyciete strony")
[ -z "$name" ] && exit
firstpage=$(zenity --entry --title="1 strona" --text="Od ktorej strony")
[ -z "$firstpage" ] && exit
lastpage=$(zenity --entry --title="ostatnia strona" --text="Do ktorej strony")
[ -z "$lastpage" ] && exit
pdfseparate -f "$firstpage" -l "$lastpage" "$file" xxxx-%d.pdf
pdfunite xxxx-*.pdf "$name"
rm xxxx-*.pdf
