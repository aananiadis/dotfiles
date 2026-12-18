# Environment and PATH. Lives in conf.d as 00-env.fish so it runs before any
# machine-specific conf.d files (e.g. work overrides), which can then win.

# Homebrew (macOS or Linuxbrew)
for brew in /opt/homebrew/bin/brew /home/linuxbrew/.linuxbrew/bin/brew
    if test -x $brew
        $brew shellenv | source
        break
    end
end

set -gx VOLTA_HOME $HOME/.volta
fish_add_path -g $VOLTA_HOME/bin ~/.local/bin

# Cursor locally on macOS, vim everywhere else (e.g. remote workspaces)
if test (uname) = Darwin; and type -q cursor
    set -gx EDITOR "cursor --wait"
else
    set -gx EDITOR vim
end
set -gx VISUAL $EDITOR
