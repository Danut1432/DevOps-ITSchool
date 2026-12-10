#!/bin/bash

#Exercitiul 1

#Faceți un script ce așteaptă (la nesfarsit) după un fisier pe disk sa fie creat (ce fișier doriti).
#După ce fișierul a fost create scriptul afișează un mesaj și iese cu succes.

#Bonus (dificultate medie): Modificați scriptul să nu aștepte la nesfarsit ci maxim 1 minut. 
#Dar daca fisierul este create mai devreme de 1 minut scriptul trebuie sa se termine mai devreme.

x="$1"
i=0
total_timp=60
afisam=1
while(( i < total_timp)) 
do
	if [[ -f "$x" ]] 

	then
		echo " am gasit fisierul din prima... oprim codul"
		afisam=0
		break
	fi
	echo " asteptam $(( total_timp - i )) secunde.. daca nu il gasim oprim codul"
	sleep 1
	(( i++ ))

done

if ((afisam==1))
then
	echo "Au trecut cele $total_timp de secunde si nu l am gasit"
	exit 1
fi
