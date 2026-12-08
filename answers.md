# 1 Searching through multiple files: finding and counting names

## Question 1.

$ ls chapter[[:digit:]]*

Output:
chapter01.txt  chapter02.txt  chapter03.txt  chapter04.txt  chapter05.txt  chapter06.txt  chapter07.txt  chapter08.txt  chapter09.txt  chapter10.txt  chapter11.txt  chapter12.txt

## Question 2

$ grep -c Dinah ls chapter[[:digit:]]*

Output:
chapter01.txt:4
chapter02.txt:1
chapter03.txt:5
chapter04.txt:3
chapter05.txt:0
chapter06.txt:0
chapter07.txt:0
chapter08.txt:0
chapter09.txt:0
chapter10.txt:0
chapter11.txt:0
chapter12.txt:0


## Question 3

$ grep -c Alice chapter[[:digit:]]*

Output:
chapter01.txt:28
chapter02.txt:24
chapter03.txt:23
chapter04.txt:31
chapter05.txt:35
chapter06.txt:43
chapter07.txt:51
chapter08.txt:38
chapter09.txt:51
chapter10.txt:30
chapter11.txt:16
chapter12.txt:23


## Question 4

Important thing to remember is to make the file executable by typing the command 

$ chmod u+x q4.sh 

In the script I included a command to switch the working directory to the absolute path to the chapters folder on my computer. This allows me to run the script from any directory. In a more realistic scenario the path to the txt files could be included in a config file. 

Output:
chapter01.txt:28           212 chapter01.txt
chapter02.txt:24           201 chapter02.txt
chapter03.txt:23           244 chapter03.txt
chapter04.txt:31           261 chapter04.txt
chapter05.txt:35           296 chapter05.txt
chapter06.txt:43           317 chapter06.txt
chapter07.txt:51           339 chapter07.txt
chapter08.txt:38           303 chapter08.txt
chapter09.txt:51           317 chapter09.txt
chapter10.txt:30           299 chapter10.txt
chapter11.txt:16           258 chapter11.txt
chapter12.txt:23           283 chapter12.txt

## Question 5

Notes on the regex pattern:
Instead of a few split() functions I've decided to use a regex pattern to extract all three pieces of information in one go. 
The pattern is *"^(\S+):(\d+)\s+(\d+)\s+\S+"*
(\S+): is the filename, ie everything non-whitespace up to the colon
(\d+) is the Alice count, so digits after the colon
\s+(\d+) skips the tab and the wc padding, then captures the line count as the next digit

The remaining matches the repeated chapter number, which I don't need, but makes sure I capture only the well formed lines. 

The two scripts are run by this command:
$ ./q4.sh | python3 q5.py 

Output:
chapter01.txt   0.132
chapter02.txt   0.119
chapter03.txt   0.094
chapter04.txt   0.119
chapter05.txt   0.118
chapter06.txt   0.136
chapter07.txt   0.150
chapter08.txt   0.125
chapter09.txt   0.161
chapter10.txt   0.100
chapter11.txt   0.062
chapter12.txt   0.081

# 2 Combining commands in pipelines: Making a list with word counts

## Question 6
(run in the same directory as the tokenized.txt file)

$ tr ' ' '\n' < tokenized.txt | sort | uniq -c

Output (shortened output version for this assignement after adding *| head* at the of the command)
    4 _
    264 --
   2418 ,
    194 ;
    233 :
    450 !
    202 ?
    989 .
   1112 ’
   1115 ‘


