#!/bin/bash

RESULT=pass.txt

if [ ! -e $RESULT ]; then
	echo "Belum memulai"
	exit 0
fi

while IFS= read -r line; do
	echo "$line" | awk -F'>' '{print $1}' | xargs | tee -a people.txt
	echo "$line" | awk -F'>' '{print $2}' | xargs | tee -a question.txt
done < $RESULT

uniq people.txt > p.txt && mv p.txt people.txt
uniq question.txt > q.txt && mv q.txt question.txt

rm $RESULT
