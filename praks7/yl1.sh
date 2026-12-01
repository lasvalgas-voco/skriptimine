#!/bin/bash
# Antud skript väljastab kujundi
#
# 1. * * * * *
# 2. * * * * *
# 3. * * * * *
# 4. * * * * *
# 5. * * * * *
#
# 5x5 tärnidest koos reanumbritega 

for (( i = 1; i <=5; i++ ))
do
	echo -n "$i. "
	for (( j = 1; j <= 5; j++ ))
	do
		echo -n "* "
	done
	echo ""
done
