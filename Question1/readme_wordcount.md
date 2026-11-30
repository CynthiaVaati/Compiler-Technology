# Assignment 1 (i): Count the Number of Words in a File and Their Total Size

## Question
Write a LEX specification file to count the number of words in a file and their
total size.

## File
assignment1.l

## Answer (Approach)
- A word is one or more letters: [a-zA-Z]+
- For every word matched, add 1 to word_count and add yyleng (the length of the
  matched word) to total_size.
- All other characters (spaces, digits, punctuation, newlines) are ignored.
- main() opens the file given on the command line (or reads standard input if no
  file is given), calls yylex(), then prints both totals.

## Requirements
flex and gcc (Ubuntu/Debian: sudo apt install flex gcc)

## Compile and Run
flex assignment1.l
gcc lex.yy.c -o assignment1
./assignment1 input.txt

Or from standard input (end with Ctrl+D):
./assignment1

## Sample Run
input.txt:
Hello world, this is Lex!
It has 3 lines and 12 words.

Output:
Number of words: 10
Total size of words (characters): 37

(10 words: 5+5+4+2+3+2+3+5+3+5 = 37 characters; the numbers 3 and 12 are ignored.)

## Notes
- Only letters count, so "don't" is 2 words (don, t).
- No -lfl flag is needed because main() and yywrap() are defined in the file.
