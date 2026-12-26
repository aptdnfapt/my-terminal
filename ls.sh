#!/bin/bash

## Change following to '0' for output to be like ls and '1' for eza features
grd=1 # Show git status
lnk=1 # Show symlink targets
hdr=1 # Show column headers
ico=1 # Show icons
col=1 # Colorize output
nco=0 # No color (overrides col)
hed=0 # Human readable sizes
meb=0 # Use mebibytes instead of megabytes
hru=1 # Human readable
fgp=1 # Show file git status
rev=0 # Reverse sort order
gpd=1 # Group directories first

# Parse command line arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        -l|--long)
            long=1
            shift
            ;;
        -a|--all)
            all=1
            shift
            ;;
        -h|--help)
            echo "Usage: ls.sh [options] [files...]"
            echo "Options:"
            echo "  -l, --long     Use long listing format"
            echo "  -a, --all      Show hidden files"
            echo "  -h, --help     Show this help"
            exit 0
            ;;
        *)
            break
            ;;
    esac
done

# Build eza command
eza_opts=()

# Add basic options
(( long == 1 )) && eza_opts+=(-l)
(( all == 1 )) && eza_opts+=(-a)
(( rev == 1 )) && eza_opts+=(-r)
(( fgp == 0 )) && eza_opts+=(-g)
(( lnk == 0 )) && eza_opts+=(-H)
(( hru <= 0 )) && eza_opts+=(-B)
(( hed == 1 )) && eza_opts+=(-h)
(( meb == 0 && hru > 0 )) && eza_opts+=(-b)
(( col == 1 )) && eza_opts+=(--color=always) || eza_opts+=(--color=auto)
(( nco == 1 )) && eza_opts+=(--color=never)
(( gpd >= 1 )) && eza_opts+=(--group-directories-first)
(( ico == 1 )) && eza_opts+=(--icons)
(( grd == 1 )) && \
  [[ $(git -C ${*:-.} rev-parse --is-inside-work-tree) == true ]] 2>/dev/null && eza_opts+=(--git)

# Check if eza is available, fallback to ls
if command -v eza >/dev/null 2>&1; then
    eza "${eza_opts[@]}" "$@"
else
    # Fallback to regular ls with some similar options
    ls_opts=()
    (( long == 1 )) && ls_opts+=(-l)
    (( all == 1 )) && ls_opts+=(-a)
    (( col == 1 )) && ls_opts+=(--color=auto)
    (( nco == 1 )) && ls_opts+=(--color=never)
    
    ls "${ls_opts[@]}" "$@"
fi
