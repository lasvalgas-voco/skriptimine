#!/bin/bash
# Antud skript väljastab kujundi,
# kus o-tähed asenduvad järk-järgult tärnidega

echo -n "Sisesta ridade arv: "
read read_arv

for (( i = 1; i <= read_arv; i++ ))
do
	echo -n "$i. "
	for (( j = 1; j <= read_arv - i; j++ ))
	do
		echo -n "o "
	done
	for (( k = 1; k <= i; k++ ))
	do
		echo -n "* "
	done
	echo ""
done
