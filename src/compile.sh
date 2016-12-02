#!/bin/bash

sjasm -s memory.asm


cat memory.sym |grep -i "\." |sed 's/\..*//g' |sort -u > list.tmp


echo "PLAYER_STR" > list.tmp.1 
echo "PLATFORM_STR" >> list.tmp.1 
echo "ENEMY_STR" >> list.tmp.1 



cat memory.sym |grep -v -e "\." > memory.sym.1

grep -vwF -f list.tmp.1 memory.sym.1 > memory.sym.asm

rm -f memory.sym.1 list.tmp.1 list.tmp

#Timestamp
#timestamp_btv=`date +"%m-%d-%y %T"`
#echo "	db \"$timestamp_btv\"">timestamp.asm

sjasm -s jump.asm

echo "DONE!"

