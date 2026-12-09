#!/bin/bash
#
# Antud skript leiab kõik õnnenumbrid vahemikus 1000-9999
# Õnnenumber on arv, mille numbrite summa annab korduva liitmise tulemusena arvu 7.
#
# Näiteks 62431
# 6 + 2 + 4 + 3 + 1
# 1 + 6 = 7
#
# Nõuded:
# Funktsioone ei tohi kasutada.
# Kasuta tsükleid ja tingimuslauseid.
# Arvu ei tohi teisendada tekstiks.
# Numbrid tuleb arvust eraldada arvutuslikult.
# Algne kontrollitav arv peab säilima, et vajadusel saaks selle väljastada.
# Numbrite liitmist tuleb korrata seni, kuni tulemuseks jääb ühekohaline arv.
#

for (( arv=1000; arv<=9999; arv++ )); do
	ajutine=$arv

	while (( ajutine > 9 )); do
		summa=0

		while (( ajutine > 0 )); do
			summa=$(( summa + ajutine % 10 ))
			ajutine=$(( ajutine / 10 ))
		done
		ajutine=$summa
	done

	if (( ajutine == 7 )); then
		echo $arv
	fi
done
