#!/bin/bash
# Antud skript lubab kasutajale sisestada ridade
# arvu ning reas olevate sümbolite arvu ja
# väjlastab vastava kujundi

echo -n "Sisesta ridade arv: "
read read_arv
echo -n "Sisesta tärnide arv reas: "
read tarnid_arv

for (( i = 1; i <= read_arv; i++ ))
do
	echo -n "$i. "
	for (( j = 1; j <= tarnid_arv; j++ ))
	do
		echo -n "* "
	done
	echo ""
done
