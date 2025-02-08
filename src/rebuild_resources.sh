#!/bin/bash
cd bin
java -cp ../../utils/ Csv2bin test_tilemap.csv test_tilemap.bin
java -cp ../../utils/ Csv2bin test_tilemap_initial.csv test_tilemap_initial.bin
wine ../../utils/bmp2g9b.exe plane_B_tiles.bmp
wine ../../utils/bmp2g9b.exe sprites.bmp
cd ..
