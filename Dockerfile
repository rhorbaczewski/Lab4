# syntax=docker/dockerfile:1
# deklaracja rozszerzonego frontendu


FROM ubuntu:latest
# obraz bazowy - Ubuntu w najnowszej wersji

LABEL author="Robert Horbaczewski s101574@pollub.edu.pl"
# instrukcja do dodawania metadanych - autora

RUN apt-get update && \
apt-get upgrade -y && \
apt-get install -y apache2 && \
apt-get clean
# wykonanie poleceń - update pobiera aktualna liste pakietow w bazie repozytorium, upgrade - aktualizacja, install - instalowanie serwera Apache, clean - usuwa niepotrzebne pliki
# operator && sprawia, ze tworzona jest jedna warstwa

COPY index.html /var/www/html/index.html
# kopiowanie pliku index.html do katalogu serwera Apache w kontenerze

EXPOSE 80
# dokumentacja portu sieciowego aplikacji

CMD ["apache2ctl","-D","FOREGROUND"]
# polecenie, ktore docker wykona za kazdym razem, gdy uruchomi kontener z tego obrazu. Uruchomienie w trybie pierwszoplanowym zapewni, ze kontener sie nie zatrzyma
