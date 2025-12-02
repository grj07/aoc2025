#!/bin/bash

i=0
dialat=50
while IFS= read -r line; do
    letter="${line//[!LR]/}"
    number=(( 10#"${line//[^0-9]/}" ))
    if [[ $letter == L ]]; then 
        (( dialat -= number % 100)); 
    else 
        (( dialat += number % 100)); 
    fi;
    if (( (dialat >= 100 || dialat <= 0) && dialat != -( number % 100 ) && dialat != ( number % 100 ) )); then (( i += 1  ));fi
    (( dialat = (dialat % 100 + 100) % 100 ))
    (( i+= number/100 ))
done < input.txt
echo $i
