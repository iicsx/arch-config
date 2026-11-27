function snipe
  ps -aux | fzf --height=40% --layout=reverse --prompt="Which process should we kill? > " | awk '{print $2}' | xargs -r sudo kill
end
