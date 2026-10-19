if status is-interactive
# Commands to run in interactive sessions can go here
set -gx EDITOR (command -v nvim)
fish_add_path -U /home/loner/.opencode/bin
mise activate fish | source
end
