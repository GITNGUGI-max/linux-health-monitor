#!/bin/bash

for number in 1 2 3 4 5; do
	echo "Current number: $number"
done


services=("nginx", "ssh", "docker")

for service in ${services[@]}; do
	echo "Current service is: $service"
done
