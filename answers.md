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

$ grep -c Alice ls chapter[[:digit:]]*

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


