#!/bin/bash
# Antud skript väljastab tühja sisuga ristküliku
# vastavalt sisestatud mõõtudele

echo -n "Sisesta ridade arv: "
read read_arv
echo -n "Sisesta tarnide arv reas: "
read tarnid_arv

for (( i = 1; i <= read_arv; i++ ))
do
	echo -n "$i. "
	if [ $i -eq 1 ] || [ $i -eq $read_arv ]; then
		for (( j = 1; j <= tarnid_arv; j++ ))
		do
			echo -n "* "
		done
	else
		echo -n "* "
		for (( j = 2; j < tarnid_arv; j++ ))
		do
			echo -n "  "
		done
		if [ $tarnid_arv -gt 1 ]; then
			echo -n "* "
		fi
	fi
	echo ""
done
