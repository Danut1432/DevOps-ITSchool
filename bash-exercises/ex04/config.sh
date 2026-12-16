#!/bin/bash

#Exercitiul 4

#Faceti un script cu numele config.sh ce face load în variabilele de mediu la variabilele 
#definite intr-un fisier config.txt ce arată în felul următor
#DB_USER:admindb
#DB_PASS:12343dsadasdasFDTR!@13
#DB_HOSTNAME:my-db.com 
#DB_PORT:1234

file="$file"

while IFS=":" read -r line valori; do
	export "$line=$valori"
	printenv "$line"
done < "config.txt"
