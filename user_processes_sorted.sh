#!/bin/bash

read -p "By which metric shall the ouput be sorted? Type 'cpu' for CPU or 'mem' for memory: " metric

ps aux --sort=%$metric | grep "$USER"
