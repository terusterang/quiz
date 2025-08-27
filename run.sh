#!/bin/bash

P="people.txt"
Q="question.txt"
Z="pass.txt"

touch "$Z"

if [[ ! -s $P || ! -s $Q ]]; then
	echo "OK finish."
	exit 0
fi

PERSON=$(shuf -n 1 $P)

echo "Giliran: $PERSON"

read -p "Lanjutakan quiz..." </dev/tty

QUESTION=$(shuf -n 1 $Q)

echo "Quiz: $QUESTION"

echo "$PERSON > $QUESTION" >> "$Z"

grep -vxF "$PERSON" "$P" > temp.txt && mv temp.txt "$P"
grep -vxF "$QUESTION" "$Q" > temp.txt && mv temp.txt "$Q"
