#!/bin/bash

util/sjasm/sjasm.exe -s memory.asm


cat memory.sym |grep -i "\." |sed 's/\..*//g' |sort -u > list.tmp


echo "EBULLET_STR" > list.tmp.1 



cat memory.sym |grep -v -e "\." > memory.sym.1

grep -vwF -f list.tmp.1 memory.sym.1 > memory.sym.asm

rm -f memory.sym.1 list.tmp.1 list.tmp

util/sjasm/sjasm.exe -s jump.asm




