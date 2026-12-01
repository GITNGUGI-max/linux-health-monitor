#!/bin/bash

greet(){

	echo "Welcome to linux Health Monitor, $1"
}

greet "Admin"
greet "Developer"
greet "Cloud Engineer"


separator(){
	echo "=================================="
}

separator
echo "Linux Health Monitor"
separator
echo "Information system"
separator
hostname
separator

app_name="Linux Health Monitor"

display_name(){
	echo "$app_name"
}

display_name
