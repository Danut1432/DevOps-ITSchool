#!/bin/bash

#Exercitiul3
#Scrieți un script care verifica dacă un site este available (status code între 200 si 399). 
#Scriptul verifică de un număr maxim de ori primit tot ca argument


site=$1
n=$2 #am adaugat cam de cate ori sa verificam site ul
i=0 #contorul
ping=0 #ping ul inregistrat in momentul comenzii ping
ok=0 #de cate ori a fost ok
esuate=0 # de cate ori nu a fost ok
while((i < n))
do
	ping=$(curl -o /dev/null -s -w "%{http_code}\n" "$site")

	if ((ping >= 200 && ping <=399))
	then
		((ok++))
	else

		((esuate++))
	fi

	if((esuate>0))
	then
		echo "site ul a avut ping in afaara intervalului, oprim verificarea"
		exit 1
	fi
	

	if((ok==n))
	then
		echo "site ul este ok"
		exit 0
	fi

	((i++))
	sleep 1
	echo " mai asteptam o secunda si verificam iar"
done
