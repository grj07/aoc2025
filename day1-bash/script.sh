#!/bin/bash

i=0
dialat=50
while IFS= read -r line; do
    letter="${line//[!LR]/}"
    number=(( 10#"${line//[^0-9]/}" ))
    if [[ $letter == L ]]; then (( dialat -= number)); else (( dialat += number )); fi;
    (( dialat = (dialat % 100 + 100) % 100 ))
    (( dialat == 0 )) && (( i++ ))
done < input.txt
echo $i
