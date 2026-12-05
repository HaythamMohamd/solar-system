#!/bin/bash

sudo apt-get install cowsay  -y

#     - name: execute cawsay command
cowsay -f dragon "5ali balak el dragon is here" >> dragon.txt
        
#     - name: test files exists
cat dragon.txt | grep -i dragon
  
#     - name: List Repo files
ls -ltra
    
#     - name: Read file
cat dragon.txt 
