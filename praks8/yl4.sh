#!/bin/bash
#
# Antud skript lahendab ruutvõrrandi kujul:
# Ax² + Bx + C = 0
#
# Skript võtab kordajad A, B ja C käsurea argumentidena
# ning väljastab lahendi(d) viie komakohaga.
#
# Näide:
#
# ./yl4.sh 1 -3 2
#
# Kaks lahendit: x1 = 2.00000, x2 = 1.00000
#
# Nõuded:
# Loe kordajad käsurea argumentidest $1, $2 ja $3.
# Kontrolli, et kasutaja sisestaks kolm argumenti.
# Kontrolli, et A ei oleks 0.
# Arvuta diskriminant:
# D = B² - 4AC
# Kasuta lahendite leidmiseks ruutvõrrandi valemit.
# Arvutamiseks kasuta bc või bc -l.
# Väljasta tulemused viie komakohaga.
# Kui reaalarvulisi lahendeid ei ole, kuva vastav teade.
#
# Enne kasutamist paigalda endale:
#
# su -
# apt update && apt install -y bc
# exit
#

if [ "$#" -ne 3 ]; then
	echo "Viga: Palun sisesta täpselt kolm kordajat (A B C)."
	echo "Kasutamine: $0 A B C"
	exit 1
fi

A=$1
B=$2
C=$3

if [ "$(echo "$A == 0" | bc -l)" -eq 1 ]; then
	echo "Viga: Kordaja A ei tohi olla 0 (tegemist ei ole ruutvõrrandiga)."
	exit 1
fi

D=$(echo "($B)^2 - 4 * ($A) * ($C)" | bc -l)

if [ "$(echo "$D < 0" | bc -l)" -eq 1 ]; then
	echo "Reaalarvulisi lahendeid ei ole (D < 0)."

elif [ "$(echo "$D == 0" | bc -l)" -eq 1 ]; then
	x=$(echo "-($B) / (2 * ($A))" | bc -l)
	printf "Üks lahend: x = %.5f\n" "$x"

else
	sqrt_D=$(echo "sqrt($D)" | bc -l)
	x1=$(echo "(-($B) + $sqrt_D) / (2 * ($A))" | bc -l)
	x2=$(echo "(-($B) - $sqrt_D) / (2 * ($A))" | bc -l)
	printf "Kaks lahendit: x1 = %.5f, x2 = %.5f\n" "$x1" "$x2"
fi

