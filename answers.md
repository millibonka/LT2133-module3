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

After playing around with the sorting of the final order:

$ tr ' ' '\n' < tokenized.txt | sort | uniq -c | sort -nr | head

Output:
   2418 ,
   1638 the
   1115 ‘
   1112 ’
    989 .
    866 and
    725 to
    631 a
    595 it
    553 she

## Question 7

Different systems may have different locale settings, which will influence how the characters are sorted. My own setting is en_US.UTF-8 where punctuation is ordered by the locale's own rules rather than by ASCII code, so the order of tokens such as *!*, *(* and *,* differs from the example output. 

As default sort compares lines as text, -n makes it compare the counts by their numeric values. Without it, the output looked in the following way:

     15 face
     15 done
     15 called
     15 because
    153 for
    152 they
    151 so
     14 us
     14 trying

-r is needed to reverse the sort, as by default it goes from smallest to biggest, so in order to see the highest values on the top of the list, it needs to be reversed. 

# 3 Distribution of frequencies

## Question 8

This command *sed -E 's/^ +//'* added at the end of the pipe from the previous exercise, going from:

$ tr ' ' '\n' < tokenized.txt | sort | uniq -c | head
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


...to:

$ tr ' ' '\n' < tokenized.txt | sort | uniq -c | sed -E 's/^ +//' | head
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


## Question 9

$ tr ' ' '\n' < tokenized.txt | sort | uniq -c | sed -E 's/^ +//' | cut -d' ' -f1 | sort | uniq -c | sort -nr
Output (with *| head* at the end for shorter output):
1151 1
400 2
227 3
149 4
93 5
59 7
59 6
49 8
35 10
34 9


# 4 Counting pairs, triples of words

## Question 10

I've put all commands in the exercise tutorial together in one line into:

$ tr ' ' '\n' < tokenized.txt > one_token_per_line && tail -n+2 one_token_per_line > one_token_per_line_shifted && paste one_token_per_line one_token_per_line_shifted | sort | uniq -c | sort -nr | head -n20 && rm one_token_per_line one_token_per_line_shifted

Output:
    460 ,       and
    427 .       ‘
    397 ,       ’
    330 ’       said
    282 !       ’
    241 ’       ‘
    207 said    the
    199 ,       ‘
    188 .       ’
    169 ‘       i
    157 ?       ’
    129 of      the
    115 said    alice
    108 ’       the
     97 in      a
     83 ,       i
     82 and     the
     79 it      was
     78 in      the
     78 alice   ,


## Question 11

$ tr ' ' '\n' < tokenized.txt > one_token_per_line && tail -n+2 one_token_per_line > one_token_per_line_shifted && tail -n+3 one_token_per_line > one_token_per_line_shifted2 && paste one_token_per_line one_token_per_line_shifted one_token_per_line_shifted2 | sort | uniq -c | sort -nr && rm one_token_per_line one_token_per_line_shifted one_token_per_line_shifted2

Output (with *head*)
    216 ,       ’       said
    203 ’       said    the
    115 ’       said    alice
    110 .       ’       ‘
     69 .       ‘       i
     65 !       ’       said
     59 ,       ’       the
     54 *       *       *
     53 the     mock    turtle
     50 alice   .       ‘


## Question 12

The command is *egrep -v '[[:punct:]]'* and it goes after paste and before sort.

## Question 13

     53 the     mock    turtle
     30 the     march   hare
     29 said    the     king
     21 the     white   rabbit
     20 said    the     hatter
     19 said    to      herself
     19 said    the     mock
     18 said    the     caterpillar
     17 she     went    on
     17 she     said    to

# 5 Tokenization

## Question 14

$ sed -E 's/[[:punct:]]/ & /g' chapters_all.txt | sed -E 's/([[:alpha:]]) - ([[:alpha:]])/\1-\2/g' | sed -E 's/[[:space:]]+/ /g; s/^ //; s/ $//'

Output (with *| head -n20* at the end):
Alice was beginning to get very tired of sitting by her sister on the
bank , and of having nothing to do : once or twice she had peeped into the
book her sister was reading , but it had no pictures or conversations in
it , ‘ and what is the use of a book , ’ thought Alice ‘ without pictures or
conversations ? ’

So she was considering in her own mind ( as well as she could , for the
hot day made her feel very sleepy and stupid ) , whether the pleasure
of making a daisy-chain would be worth the trouble of getting up and
picking the daisies , when suddenly a White Rabbit with pink eyes ran
close by her .

There was nothing so VERY remarkable in that ; nor did Alice think it so
VERY much out of the way to hear the Rabbit say to itself , ‘ Oh dear !
Oh dear ! I shall be late ! ’ ( when she thought it over afterwards , it
occurred to her that she ought to have wondered at this , but at the time
it all seemed quite natural ) ; but when the Rabbit actually TOOK A WATCH
OUT OF ITS WAISTCOAT-POCKET , and looked at it , and then hurried on ,
