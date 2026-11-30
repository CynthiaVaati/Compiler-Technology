# Compiler-Technology

# ICS 2401 Compiler Construction – Assignment I

Group assignment: LEX (flex) specifications. Each question lives in its own folder with its own README that explains the code and shows how to run it.

## The questions

| # | Task | Folder |
|---|------|--------|
| 1 (i) | Count the number of words in a file and their total size | [`q1_i/`](q1_i/) |
| 1 (ii) | Accept English words and replace each occurrence of the string `abc` with `ABC` | [`q1_ii/`](q1_ii/) |
| 2 | Recognize a given set of verbs (is, am, are, were, was, be, being, been, do, does, did, will, would, should, can, could, has, have, had, go) | [`q2/`](q2/) |

Open the README inside each folder for the explanation, sample input and output, and run instructions for that question.



## Requirements

You need `flex` and `gcc`.

**Ubuntu / Debian / WSL**
```bash
sudo apt update
sudo apt install flex gcc
```

**macOS**
```bash
xcode-select --install
brew install flex
```

**Windows**: use WSL (Ubuntu) and the commands above, or install `flex` and `gcc` through MSYS2 or Cygwin.

Check the install:
```bash
flex --version
gcc --version
```

## General build pattern

Every program is built the same way. Go into the question's folder, then:

```bash
flex <file>.l
gcc lex.yy.c -o <name>
./<name>
```

Type your input and press **Ctrl+D** to finish (Linux, macOS, WSL). On Windows `cmd` use **Ctrl+Z**, then Enter. The exact file and program names are in each folder's README.
