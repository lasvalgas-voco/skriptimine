#!/bin/bash
#
# Antud skript väljastab terminali iseenda lähtekoodi tagurpidi
#
# Skript kasutab iseenda faili sisu ning
# saadab tulemuse standardväljundisse (stdout).
#
# Nõuded:
# Skript peab leidma iseenda faili.
# Faili sisu tuleb lugeda skripti seest.
# Väljund peab olema tagurpidi.
# Tulemus peab ilmuma terminali.
# Ära kirjuta skripti sisu käsitsi teist korda.
#

tac "$0" | rev
