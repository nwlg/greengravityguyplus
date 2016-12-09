#!/bin/bash

sjasm -s memory.asm


cat memory.sym |grep -i "\." |sed 's/\..*//g' |sort -u > list.tmp


echo "PLAYER_STR" > list.tmp.1 
echo "PLATFORM_STR" >> list.tmp.1 
echo "ENEMY_STR" >> list.tmp.1 
echo "TRACK_">> list.tmp.1 


echo "TRACK_Instrument: equ FFFFFFEFh">> list.tmp.1 
echo "TRACK_Command: equ FFFFFFF0h">> list.tmp.1 
echo "TRACK_MacroPointer: equ FFFFFFF1h">> list.tmp.1 
echo "TRACK_MacroStart: equ FFFFFFF3h">> list.tmp.1 
echo "TRACK_MacroRestart: equ FFFFFFF5h">> list.tmp.1 
echo "TRACK_Note: equ FFFFFFF6h">> list.tmp.1 
echo "TRACK_Volume: equ FFFFFFF7h">> list.tmp.1 
echo "TRACK_Waveform: equ FFFFFFF8h">> list.tmp.1 
echo "TRACK_Flags: equ FFFFFFF9h">> list.tmp.1 
echo "TRACK_empty: equ FFFFFFFAh">> list.tmp.1 
echo "TRACK_ToneAdd: equ FFFFFFFBh">> list.tmp.1 
echo "TRACK_VolumeAdd: equ FFFFFFFDh">> list.tmp.1 
echo "TRACK_Noise: equ FFFFFFFEh">> list.tmp.1 
echo "TRACK_cmd_VolumeAdd: equ FFFFFFFFh">> list.tmp.1 

cat memory.sym |grep -v -e "\." > memory.sym.1

grep -vwF -f list.tmp.1 memory.sym.1 > memory.sym.asm

rm -f memory.sym.1 list.tmp.1 list.tmp

#Timestamp
#timestamp_btv=`date +"%m-%d-%y %T"`
#echo "	db \"$timestamp_btv\"">timestamp.asm



echo "TRACK_Instrument: equ 0FFFFFFEFh">> memory.sym.asm
echo "TRACK_Command: equ 0FFFFFFF0h">> memory.sym.asm
echo "TRACK_MacroPointer: equ 0FFFFFFF1h">> memory.sym.asm
echo "TRACK_MacroStart: equ 0FFFFFFF3h">> memory.sym.asm 
echo "TRACK_MacroRestart: equ 0FFFFFFF5h">> memory.sym.asm 
echo "TRACK_Note: equ 0FFFFFFF6h">> memory.sym.asm 
echo "TRACK_Volume: equ 0FFFFFFF7h">> memory.sym.asm 
echo "TRACK_Waveform: equ 0FFFFFFF8h">> memory.sym.asm 
echo "TRACK_Flags: equ 0FFFFFFF9h">> memory.sym.asm 
echo "TRACK_empty: equ 0FFFFFFFAh">> memory.sym.asm 
echo "TRACK_ToneAdd: equ 0FFFFFFFBh">> memory.sym.asm 
echo "TRACK_VolumeAdd: equ 0FFFFFFFDh">> memory.sym.asm 
echo "TRACK_Noise: equ 0FFFFFFFEh">> memory.sym.asm 
echo "TRACK_cmd_VolumeAdd: equ 0FFFFFFFFh">> memory.sym.asm 


sjasm -s jump.asm

echo "DONE!"

