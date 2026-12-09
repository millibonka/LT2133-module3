#!/bin/bash

# use the first argument as the chapters folder if given, otherwise fall back to the hardcoded path which leads to my local copy of the chapters folder
chapters_dir="${1:-/home/millibonka/Downloads/a1_materials/chapters}"

# go to the chapters folder so I can run the script from anywhere
cd "$chapters_dir"

# count the number of lines mentioning Alice in each of the chapters and write the resulting list to a file;
grep -c Alice chapter[[:digit:]]* > count_alice.txt

# count the number of lines in each chapter and write the resulting list to a file;
wc -l --total=never chapter[[:digit:]]* > count_lines.txt

# use the paste command to put these two lists side-by-side and send the result to standard out;
paste count_alice.txt count_lines.txt

# remove the two files you created in the first two commands.
rm count_alice.txt count_lines.txt
