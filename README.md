# CMDIFY
### boosts your terminal by adding a ton more commands to your terminal that you always wished for

## Installation:
1. Download `cmdify-v1.0.0.tar.gz` from the Releases page.
2. Run:

       tar -xzf cmdify-v1.0.0.tar.gz -C ~
       mv ~/cmdify ~/.cmdify
       bash ~/.cmdify/install.sh
       source ~/.bashrc

3. Run `cmdify help` to see all commands.

## Commands
 - **again**:   re-run the previous command, showing what it is first
 - **ago**:     show how long ago a file or folder was last modified
 - **backup**:  save a numbered backup copy of a file or folder
 - **base64**:  -e encodes the given text, -d decodes it
 - **battery**: show battery charge level and status for laptops
 - **biggest**: list the largest files/folders in the current directory (default 10)
 - **bookmark**: save directories by name and jump back (bookmark name | -l | -d name | name to jump)
 - **calc**:    for quick math
 - **cmdify**:  manage cmdify (help | reload | check) for stuff
 - **color**:   print a truecolor gradient for fun!
 - **weather**: show current weather (optionally for a city)
 - **copythisdir**: copy the current directory path to the clipboard
 - **count**:   show the number of files and folders in the current directory
 - **cpu**:     show current CPU usage (measured over one second)
 - **currenttime**: show the current time and timezone of the system
 - **def**:     look up the definition of a word
 - **desktop**: go to your desktop folder
 - **downloads**: go to your downloads folder
 - **emptydirs**: list empty directories under the current directory
 - **extract**: unpack any common archive optionally into a folder with the flag -d
 - **flipacoin**: flip a coin (optionally flip it N times)
 - **gitstats**: show a quick summary of the current git repository
 - **goto**:    jump to a saved bookmark
 - **hello**:   greet user
 - **hidden**:  list hidden files and folders on one line, separated by |
 - **home**:    goes to home dir
 - **joke**:    print a random joke from the internet
 - **ld**:      list only directories in the current directory add -a to include hidden ones too
 - **lf**:      list only files in the current directory add -a to include hidden ones too
 - **localip**: show your local IP address
 - **lorem**:   print placeholder text lol
 - **mkcd**: make directory with cd'ing into it
 - **mkcdt**:   create a temporary directory and cd into it
 - **myip**:    show your public ip address
 - **newest**:  show the most recently modified file or folder in the current directory
 - **note**:    save quick timestamped notes (note text | note | note -a | note -e | note -c)
 - **oldest**:  show the least recently modified file/folder in the current directory
 - **pass**:    generate a random 16 character password
 - **pjson**:   pretty-print JSON (usage: pjson 'json' | pjson file | cmd | pjson)
 - **prevdir**: go back to the previous directory you were in
 - **ram**:     show current ram usage
 - **roleadie**: roll a simple die
 - **sizeof**:  show the total size of files or folders sizeof path...
 - **speedtest**: quick download and latency test
 - **.. , ..., ...., ....., ...... **: go up one, two, three, four or five directories

## Uninstall

    bash ~/.cmdify/uninstall.sh

Then open a new terminal.


### Notes
- : the comments in the files are written by me so that i can remember which file does what and the algorithm uses these comments for a part of the docs**
- Some commands share names with real programs (base64, ld, pass, speedtest, hello).
In your interactive shell the cmdify version wins; use `command <name>` for the original.

![alt text](image.png)
