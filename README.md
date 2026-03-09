Do działania skryptów erase.sh oraz simultaneous.sh potrzebny jest zmieniający pliki pdf ImageMagick. Należy zainstalować zależności poleceniem

```sudo apt install imagemagick pdftk poppler-utils```

a następnie nadać odpowiednie uprawnienia ImageMagick poprzez

```sudo nano /etc/ImageMagick-6/policy.xml```

i dodanie linijki (lub zmianę istniejącej, jeżeli istnieje taka linijka, gdzie rights='none')

```<policy domain="coder" rights="read|write" pattern="PDF" />```
