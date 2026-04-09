if status is-interactive
# Commands to run in interactive sessions can go here
set -gx EDITOR (command -v nvim)
mise activate fish | source
end
