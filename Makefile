MAKEFLAGS := --silent

all: stat

run: run.sh
	bash run.sh

rule: rule.txt
	cat rule.txt

stat: pass people question

question: question.txt
	echo "Tersisa $$(wc -l question.txt | awk '{print $$1}') pertanyaan"

people: people.txt
	echo "Tersisa $$(wc -l people.txt | awk '{print $$1}') peserta"

pass:
	if [ ! -e pass.txt ]; then echo "Mulai dengan 'make run'"; else cat pass.txt; fi

reset: reset.sh
	bash reset.sh
