#!/bin/bash

clear

# --- Multiple Choice Quiz Script ---
# Presents a random Linux question with randomized answer options and checks the user's answer.

# Define ANSI color codes for feedback
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color (resets text)

# --- 1. Define All Questions and Options ---
# Note: For each question, the correct answer MUST be the first option listed in the OPTION_SETS array.
# The options will be shuffled before display.

# Array of question stems (text only)
declare -a STEMS=(
"What is the command used to list files and directories in the current working directory?"
"Which command is used to display the currently running processes on the system?"
"How do you rename a file named 'oldfile.txt' to 'newfile.txt' in Bash?"
"What does 'chmod +x script.sh' do?"
"Which stream is typically used for error messages in a standard Linux environment?"
"Which command is used to search for a specific pattern in a file?"
"What does the '~' symbol typically represent in a Bash terminal?"
"Which directory contains system configuration files?"
"How do you view the contents of a compressed file ('file.tar.gz') without fully extracting it?"
"What is the process ID (PID) of the init/systemd process, which is the parent of all other processes?"
"Which command is used to change the ownership of a file?"
"To stop a running foreground process, which keyboard shortcut is typically used?"
"Which command would you use to continuously monitor the end of a log file in real-time?"
"What is the shell initialization file executed when a user logs in interactively via SSH or a console?"
"Which command is used to display or set the system date and time?"
"What command is used to find the path to a command executable?"
"Which command is used to download files from the internet via the terminal?"
"What is the default shell used by most modern Linux distributions?"
"Which signal is sent when you run the 'kill' command without specifying a signal number?"
"How do you count the number of lines in a file named 'data.txt'?"
"Which file system mount point is traditionally used for temporary files that are cleaned up on reboot?"
"What does the '>' operator do in Bash?"
"What command shows the current user and their effective user ID (UID)?"
"Which command is used to gracefully shut down the system after a time delay?"
"In vi/vim, what command do you use to save your changes and quit?"
"What command is used to create a new directory?"
"How can you check the disk usage of the current directory?"
"What command is used to compare two files line by line?"
"Which command displays the routing table?"
"What does the 'alias' command do?"
"Which environment variable stores the search path for executables?"
"What is the command to create an empty file named 'test.txt'?"
"Which utility is commonly used to manage software packages on Debian-based systems (like Ubuntu)?"
"What does '&&' mean when connecting two commands in Bash (e.g., 'cmd1 && cmd2')?"
"Where are kernel modules typically stored?"
)

# Array of option sets (Correct Answer | Incorrect Option 1 | Incorrect Option 2 | Incorrect Option 3)
declare -a OPTION_SETS=(
"ls|cd|pwd|touch"
"ps|kill|top|renice"
"mv oldfile.txt newfile.txt|rename oldfile.txt newfile.txt|cp oldfile.txt newfile.txt|link oldfile.txt newfile.txt"
"Grants execute permission to the script.|Executes the script immediately.|Changes the owner of the script.|Deletes the script."
"Standard Error (stderr)|Standard Input (stdin)|Standard Output (stdout)|Standard Pipe (stdpipe)"
"grep|find|cat|awk"
"The current user's home directory.|The root directory|The previous working directory|The parent directory"
"/etc|/bin|/usr|/home"
"tar -tf file.tar.gz|gzip -l file.tar.gz|unzip file.tar.gz|view file.tar.gz"
"1|0|99|1000"
"chown|chmod|chgrp|chuser"
"Ctrl+C|Ctrl+Z|Ctrl+D|Ctrl+X"
"tail -f|cat|more|less"
".bash_profile|.bashrc|.zshrc|aliases.sh"
"date|time|cal|clock"
"which|whereis|locate|find"
"wget|curl|fetch|get"
"bash|sh|zsh|csh"
"SIGTERM (15)|SIGHUP (1)|SIGKILL (9)|SIGSTOP (19)"
"wc -l data.txt|count data.txt|nl data.txt|grep -c data.txt"
"/tmp|/var|/dev|/proc"
"Redirects standard output (stdout) to a file, overwriting it.|Redirects standard input (stdin) from a file.|Appends standard output (stdout) to a file.|Pipes the output to another command."
"id|whoami|w|who"
"shutdown|poweroff|reboot|halt"
":wq|:q!|:x|:savequit"
"mkdir|touch|mkfile|newdir"
"du -sh|df -h|ls -l|fdisk"
"diff|cmp|comm|grep"
"ip route|netstat -r|ifconfig|ping"
"Creates a shortcut for a longer command.|Displays the history of executed commands.|Changes the user's password.|Sets a temporary environment variable."
"PATH|HOME|SHELL|USER"
"touch test.txt|create test.txt|new test.txt|make test.txt"
"apt|yum|dnf|pacman"
"Execute cmd2 only if cmd1 succeeds (returns 0).|Execute cmd2 regardless of cmd1's success.|Execute both commands simultaneously in the background.|Pipe the output of cmd1 to cmd2."
"/lib/modules|/boot|/proc|/var/log"
)

# Array of explanations
declare -a EXPLANATIONS=(
"The 'ls' command lists directory contents. 'cd' changes directory, 'pwd' prints the working directory, and 'touch' creates new files."
"The 'ps' command (Process Status) displays a static list of running processes. 'top' provides a real-time, dynamic view."
"'mv' is used for both moving files and renaming them."
"'chmod +x' adds the execute permission, allowing the script to be run directly like './script.sh'."
"Standard Error (stderr, file descriptor 2) is designated for error messages, while stdout (file descriptor 1) is for regular output."
"grep (Global Regular Expression Print) searches for patterns within files. find searches for files, cat displays contents, and awk processes text."
"~ is shorthand for \$HOME, the current user's home directory. This is where most user-specific configuration and files reside."
"/etc (Editable Text Configuration) holds all system-wide configuration files. /bin holds essential binaries, /usr holds user programs/libraries, and /home holds user data."
"The 't' option in 'tar' lists the contents (table of contents) of an archive, and 'f' specifies the filename."
"The very first process initialized by the kernel, responsible for launching all other services, is assigned PID 1."
"'chown' changes file ownership (user and/or group). 'chmod' changes permissions, and 'chgrp' changes only the group."
"Ctrl+C sends a SIGINT signal, which typically terminates a process. Ctrl+Z sends SIGTSTP, which suspends the process."
"'tail -f' (follow) keeps the file open and displays new lines as they are written to the file, perfect for real-time monitoring."
"For Bash, interactive login shells (like SSH) read '.bash_profile'. Non-login interactive shells (like opening a new terminal tab) read '.bashrc'."
"The 'date' command handles both displaying the current date/time and setting it (if run with appropriate permissions)."
"'which' is used to locate the executable binary associated with a given command, often the first one found in the \$PATH."
"'wget' is the most common command-line utility for non-interactive downloading of files."
"Bash (Bourne Again Shell) is the most widely adopted and default shell across major Linux distributions."
"Running 'kill PID' without a signal number defaults to sending SIGTERM (signal 15), a graceful termination request."
"'wc -l' uses the word count utility to count lines. 'wc' also counts words and bytes."
"/tmp is a standard mount point for temporary files. Files here are often deleted on system reboot for security and cleanup."
"The '>' operator redirects output, sending it to the file and creating or overwriting the file's contents."
"'id' prints the user ID and group ID information for the current user (or a specified user)."
"'shutdown' can be scheduled for a specific time and sends warning messages to other users, making it a graceful option."
":wq is a common Vim command to write (save) the file and then quit the editor."
"'mkdir' (make directory) is the fundamental command for creating new folders."
"'du -sh' summarizes the disk usage (-s) of the current directory in human-readable (-h) format."
"'diff' (difference) compares two files line by line and outputs the differences."
"'ip route' (part of the iproute2 utility) displays the kernel routing table. 'netstat -r' is a legacy alternative."
"The 'alias' command creates a shorthand name for a command or sequence of commands, saving typing time."
"\$PATH is a colon-separated list of directories that the shell searches for executable commands."
"'touch' is primarily used to change file timestamps, but if the file does not exist, it creates a new empty file."
"APT (Advanced Package Tool) and its command-line front-end 'apt' or 'apt-get' are standard for Debian, Ubuntu, and related systems."
"The '&&' operator acts as a logical AND; the second command only executes if the first command exits successfully (returns 0)."
"Kernel modules (like drivers) are dynamically loaded and typically reside in subdirectories under '/lib/modules'."
)


# --- 2. Random Question Selection ---
NUM_QUESTIONS=${#STEMS[@]}
# Generate a random index between 0 and NUM_QUESTIONS-1
RANDOM_INDEX=$(( RANDOM % NUM_QUESTIONS ))

# Extract the selected question data
QUESTION_TEXT="${STEMS[$RANDOM_INDEX]}"
EXPLANATION="${EXPLANATIONS[$RANDOM_INDEX]}"

# Parse the options set into an array. IFS='|' splits the string by the pipe character.
IFS='|' read -r -a OPTIONS_ARRAY <<< "${OPTION_SETS[$RANDOM_INDEX]}"
CORRECT_OPTION_TEXT="${OPTIONS_ARRAY[0]}"


# --- 3. Shuffling Logic ---

# Define the display letters
CHOICE_LETTERS=("A" "B" "C" "D")
# Create an array of indices (0, 1, 2, 3) representing the options
INDICES=(0 1 2 3)

# Simple Bash shuffle algorithm (Fisher-Yates style) for the indices
for i in 3 2 1 0; do
    # Generate a random index j from 0 up to i
    j=$(( RANDOM % (i + 1) ))

    # Swap elements in INDICES array
    temp=${INDICES[i]}
    INDICES[i]=${INDICES[j]}
    INDICES[j]=$temp
done

# Initialize variables to hold the final display text and the correct letter (A, B, C, or D)
SHUFFLED_DISPLAY=""
CORRECT_LETTER=""

# Map the shuffled indices to the display letters
for i in 0 1 2 3; do
    # original_index is the position in OPTIONS_ARRAY (0 is always the correct answer)
    original_index=${INDICES[i]}

    # Get the option text using the shuffled index
    option_text="${OPTIONS_ARRAY[$original_index]}"

    # Get the display letter (A, B, C, or D)
    display_letter="${CHOICE_LETTERS[i]}"

    # Build the display string
    SHUFFLED_DISPLAY+="${display_letter}) $option_text\n"

    # If the original index was 0 (the correct answer), record the current display letter
    if [[ "$original_index" -eq 0 ]]; then
        CORRECT_LETTER="$display_letter"
    fi
done


# --- 4. Display the Quiz ---
echo -e "\n========================================"
echo -e "           HuskyFOSS Quiz           "
echo -e "========================================\n"

# Display the question stem
echo -e "$QUESTION_TEXT\n"

# Display the shuffled options
echo -e "$SHUFFLED_DISPLAY\n"

# --- 5. Read User Input ---
# Use -n 1 to read exactly one character, bypassing the need to press Enter.
read -r -n 1 -p "Enter your choice (A, B, C, or D): " USER_CHOICE
echo # Print a newline to separate the prompt from the results

# Convert input to uppercase for case-insensitive comparison
USER_CHOICE_UPPER=$(echo "$USER_CHOICE" | tr '[:lower:]' '[:upper:]')


# --- 6. Check the Answer and provide feedback ---
echo -e "\n----------------------------------------"

if [[ "$USER_CHOICE_UPPER" == "$CORRECT_LETTER" ]]; then
    echo -e "${GREEN}Correct!${NC}"
else
    echo -e "${RED}Incorrect.${NC}"
fi

# Always show the explanation, referencing the dynamically calculated correct letter
echo -e "The correct answer was ${GREEN}$CORRECT_LETTER${NC}. $EXPLANATION"

echo -e "========================================\n"

echo -e "Thank you for playing!"
echo -e "Please take a piece of candy and join our Discord!"
echo -e "Have fun at SeaGL!"
