# Add local bin directories to PATH
set -gx PATH ~/.local/bin /usr/local/bin $PATH

if status is-interactive
    # Check if fastfetch exists before running it
    if command -v fastfetch >/dev/null 2>&1
        fastfetch
    end
    # Commands to run in interactive sessions can go here
end

set -U fish_greeting ""
set -U LANG en_US.UTF-8
set -gx PATH $HOME/.local/bin $PATH

# opencode
fish_add_path $HOME/.opencode/bin

# Initialize zoxide (smart cd) - check if it exists first
if command -v zoxide >/dev/null 2>&1
    zoxide init fish | source
end

# Helper function to generate a prioritized, de-duplicated, null-terminated file list.
function _vf_get_files
    set history_file ~/.local/share/fish/vf_history.txt
    # Ensure history file exists before reading.
    touch "$history_file"
    # The 'begin...end' block ensures all output is piped as a single, clean stream.
    begin
        tac "$history_file" | tr '\n' '\0'
        find $HOME -type f -print0
    end | awk -v RS='\0' '!seen[$0]++{printf "%s%c", $0, 0}'
end

# Main function to find and open a file, prioritizing by recent usage.
function vf
    set history_file ~/.local/share/fish/vf_history.txt
    # Ensure the history directory exists before we create files in it.
    mkdir -p (dirname "$history_file")

    # Get file list from helper and pipe to fzf for interactive selection.
    set file (_vf_get_files | fzf --read0 --preview 'bat --style=numbers --color=always {}' --preview-window=right:60%:wrap --bind ctrl-/:toggle-preview)

    # If a file was selected (i.e., user did not press Esc).
    if test -n "$file"
        set absolute_file_path (realpath "$file")

        # Update history: move the selected file to the top of the recency list.
        set temp_history_file (mktemp)
        grep -Fxv "$absolute_file_path" "$history_file" >"$temp_history_file"
        echo "$absolute_file_path" >>"$temp_history_file"

        # Trim history to the last 1000 entries and replace the old history file.
        tail -n 1000 "$temp_history_file" >"$history_file.tmp"
        mv "$history_file.tmp" "$history_file"
        rm "$temp_history_file" # Clean up the temporary file

        # Open the selected file in nvim.
        echo -n "nvim $absolute_file_path" | xclip -selection clipboard
        nvim "$absolute_file_path"
    end
end

function pf
    cd $HOME
    set file (fzf)
    if test -n "$file"
        echo -n (realpath "$file") | xclip -selection clipboard
    end
    cd -
end

function cd
    # Call the original built-in cd command with all provided arguments
    z $argv
    # Check if the previous command (builtin cd) was successful (exit status 0)
    and ls
end
#find $HOME -type f | fzf
#   alias h="history | fzf | bash"
function h
    set hist (history | fzf )
    if test -n "$hist"
        echo -n $hist | xclip -selection clipboard
    end
end

alias ed="nvim"
#alias nano="nvim"
alias c="clear"
alias ls=ls.sh
alias lzg=lazygit
alias lzd=lazydocker
alias e=exit
alias oc=opencode



set -x EDITOR nvim
set -x VISUAL nvim
set -gx NNN_USE_ICONS nerd

function t
    set -l trash_dir ~/.trash

    # Create trash directory if it doesn't exist
    mkdir -p $trash_dir

    for file in $argv
        set -l filename (basename $file)
        set -l ext ""
        set -l name $filename

        # Split filename and extension
        if string match -q "*.?*" $filename
            set name (string split -r -m1 . $filename)[1]
            set ext "."(string split -r -m1 . $filename)[2]
        end

        # Generate random number between 1000-9999
        set -l random_num (random 1000 9999)

        # Create new filename with random number
        set -l new_name "$name"_"$random_num$ext"

        # Move file to trash
        mv $file $trash_dir/$new_name
        echo "Moved '$file' to '$trash_dir/$new_name'"
    end
end

# Initialize Starship prompt (added by script) - check if it exists first
if command -v starship >/dev/null 2>&1
    starship init fish | source
end
export LANG=en_US.UTF-8

set -gx PATH $HOME/.opencode/bin $PATH
set -gx PATH /usr/local/go/bin $PATH

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

# shuvcode
fish_add_path $HOME/.shuvcode/bin

# Zellij auto-rename tabs based on command/directory
#if set -q ZELLIJ
#     # Helper: shorten path ~/projects/opencode/src → ~/p/o/src
#     function _zellij_short_path
#         set -l path (string replace $HOME "~" $PWD)
#         set -l parts (string split "/" $path)
#         set -l result ""
#         set -l count (count $parts)
#         for i in (seq 1 $count)
#             if test $i -eq $count
#                 # Keep last part full
#                 set result "$result$parts[$i]"
#             else if test -n "$parts[$i]"
#                 # Shorten to first char
#                 set result "$result"(string sub -l 1 $parts[$i])"/"
#             else if test $i -eq 1
#                 # Handle leading empty from split
#                 set result ""
#             end
#         end
#         echo $result
#     end
#
#     # Rename tab after cd/z (show shortened path)
#     function zellij_tab_name_post --on-event fish_postexec
#         set -l cmd (string split " " -- $argv)[1]
#         if test "$cmd" = "z" -o "$cmd" = "cd"
#             zellij action rename-tab (_zellij_short_path) &; disown
#         end
#     end
# end
function y
    set tmp (mktemp -t "yazi-cwd.XXXXXX")
    command yazi $argv --cwd-file="$tmp"
    if read -z cwd <"$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
        builtin cd -- "$cwd"
    end
    rm -f -- "$tmp"
end

# kilo
fish_add_path $HOME/.kilo/bin
set -gx PATH ~/.npm-global/bin $PATH
