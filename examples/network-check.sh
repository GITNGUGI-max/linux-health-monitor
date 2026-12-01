#!/bin/bash


hosts=("8.8.8.8" "1.1.1.1" "127.0.0.1")

for host in "${hosts[@]}"; do
	ping -c 1 -W 2 "$host"
done
