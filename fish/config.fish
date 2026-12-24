source /etc/theme/colors.fish

set -gx VISUAL nvim

test -f ~/local-ai/shell/ai.fish; and source ~/local-ai/shell/ai.fish

if status is-interactive
    set -g fish_greeting
    fish_vi_key_bindings

    if not set -q TMUX; and not set -q NVIM
        fastfetch
    end

    abbr rbd "sudo nixos-rebuild switch"
    abbr gst "git status"
    abbr gaa "git add ."
    abbr ga "git add"
    abbr gd "git diff"
    abbr gp "git push"
    abbr gcmsg "git commit -m"
    abbr cat "bat"
    abbr ls "eza"
    abbr ll "eza -al --git"
end
