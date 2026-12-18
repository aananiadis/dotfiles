# Interactive setup. Environment/PATH lives in conf.d/00-env.fish.

# Disable default greeting
set -g fish_greeting ""

# Starship
if type -q starship
    starship init fish | source
    enable_transience
end
