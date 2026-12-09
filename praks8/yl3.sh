#!/bin/bash
#
# Antud skript genereerib 5 erinevat pseudojuhuslikku arvu vahemikus 1-50
#
# Genereeritud numbrid ajutiselt salvestatakse faili, et kontrollida
# kas sama number on juba varem loodud
#
# Skript võimaldab kasutajal valida, kas tulemus:
# kuvatatakse terminalis (stdout);
# salvestatakse faili koos genereerimise kuupäeva ja kellaajaga.
#
# Nõuded:
# Kasuta juhusliku arvu loomiseks $RANDOM muutujat.
# Genereeri ainult arvud vahemikus 1–50.
# Kõik 5 numbrit peavad olema erinevad.
# Ära kasuta massiive.
# Salvesta juba genereeritud numbrid ajutisse faili.
# Kontrolli enne uue numbri lisamist, et seda failis veel ei oleks.
# Tulemusele lisa kuupäev ja kellaaeg.
# Faili salvestamisel ära kirjuta varasemaid tulemusi üle.
#

AJUTINE_FAIL="ajutised_lotonumbrid.txt"
TULEMUSTE_FAIL="lototulemused.txt"

> "$AJUTINE_FAIL"

while [ $(wc -l < "$AJUTINE_FAIL") -lt 5 ]; do
	nr=$(( RANDOM % 50 + 1 ))

	if ! grep -qx "$nr" "$AJUTINE_FAIL"; then
		echo "$nr" >> "$AJUTINE_FAIL"
	fi
done

numbrid=$(tr '\n' ' ' < "$AJUTINE_FAIL" | sed 's/ $//')
aeg=$(date "+%Y-%m-%d %H:%M:%S")
tulemus="$aeg - Lotonumbrid: $numbrid"

rm -f "$AJUTINE_FAIL"

echo "Vali väljund:"
echo "1) Kuva terminalis"
echo "2) Salvesta faili ($TULEMUSTE_FAIL)"
read -p "Sinu valik (1 või 2): " valik

if [ "$valik" = "1" ]; then
	echo "$tulemus"
elif [ "$valik" = "2" ]; then
	echo "$tulemus" >> "$TULEMUSTE_FAIL"
	echo "Tulemus salvestatud faili $TULEMUSTE_FAIL."
else
	echo "Vigane valik! Kuvame tulemuse igaks juhuks terminalis:"
	echo "$tulemus"
fi
