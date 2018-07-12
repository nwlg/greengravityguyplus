#!/bin/bash
java -cp ../../../utils/ CsvMap2bin 27 24 2048 help_first_frame.csv help_first_frame.bin
java -cp ../../../utils/ CsvMap2bin 18 10 2048 help_frame_down_on.csv help_frame_down_on.bin
java -cp ../../../utils/ CsvMap2bin 18 10 2048 help_frame_down_off.csv help_frame_down_off.bin
java -cp ../../../utils/ CsvMap2bin 18 10 2048 help_frame_up_on.csv help_frame_up_on.bin
java -cp ../../../utils/ CsvMap2bin 18 10 2048 help_frame_up_off.csv help_frame_up_off.bin
java -cp ../../../utils/ CsvMap2bin 18 10 2048 help_frame_left_off.csv help_frame_left_off.bin
java -cp ../../../utils/ CsvMap2bin 18 10 2048 help_frame_left_on.csv help_frame_left_on.bin
java -cp ../../../utils/ CsvMap2bin 18 10 2048 help_frame_right_off.csv help_frame_right_off.bin
java -cp ../../../utils/ CsvMap2bin 18 10 2048 help_frame_right_on.csv help_frame_right_on.bin

