#!/bin/bash

read -p "By which metric shall the ouput be sorted? Type 'cpu' for CPU or 'mem' for memory: " metric
read -p "How many processes do you want to print?: " number_of_processes

ps aux --sort=%$metric | grep "$USER" | head -n$number_of_processes
