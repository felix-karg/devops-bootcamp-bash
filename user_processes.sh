#!/bin/bash

# Checks an prints all the processes running for the current user
ps aux | grep "$USER"
