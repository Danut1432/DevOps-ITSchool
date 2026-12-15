#!/bin/bash

#Exercitiul 2

#Faceți un script ce compara dacă 2 fișiere (primite ca argument) sunt identice ca si continut. (sha256sum).


file1="$1"
file2="$2"

sha1=$(sha256sum "$file1" | awk '{print $1}')
sha2=$(sha256sum "$file2" | awk '{print $1}')

if [[ "$sha1" == "$sha2" ]]
then
	echo 'fisierele sunt identice'
	exit 0
else
	echo ' fisierele NU sunt identice'
	exit 1
fi
