#!/bin/bash

for j in {1..50..2}
do
    echo "This is unique content for $j" > "pradeepa$j.txt"
done

for n in {2..25..2}
do
    echo "This is unique content for $n" > "alisa$n.txt"
done

for g in {2..100..2}
do
    echo "This is unique content for $g" > "test$g.txt"
done

for i in test83.txt test43.txt pradeepa44.txt pradeepa26.txt abi93.txt alisa11.txt
do
cat <<EOF > "$i"
Student ID: 101

Department: Security

Location: Chennai

Status: Active
EOF
done

for f in pradeepa6.txt pradeepa20.txt abi58.txt alisa5.txt alisa9.txt test81.txt
do
cat <<EOF > "$f"
Student ID: 101

Department: Mechanical

Location: Mumbai

Status: Active
EOF
done

sha256sum *.txt
