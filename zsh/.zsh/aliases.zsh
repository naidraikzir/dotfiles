alias reload="source ~/.zshrc"

alias python="python3"

# hide/show all desktop icons (useful when presenting)
alias hidedesktop="defaults write com.apple.finder CreateDesktop -bool false && killall Finder"
alias showdesktop="defaults write com.apple.finder CreateDesktop -bool true && killall Finder"

# show/hide hidden files in Finder
alias show="defaults write com.apple.finder AppleShowAllFiles -bool true && killall Finder"
alias hide="defaults write com.apple.finder AppleShowAllFiles -bool false && killall Finder"

# homebrew
alias brup="brew update && brew outdated -g"

# cd
alias cd="z"

# ls
alias k="eza -l --icons --group-directories-first"
alias ka="eza -la --icons --group-directories-first"
alias kt="eza -T --level=2 --icons --group-directories-first"

# cat
alias cat="bat -P"

# du
alias du="dust"

# git
function git_develop_branch() {
  command git rev-parse --git-dir &>/dev/null || return
  local branch
  for branch in dev devel develop development; do
    if command git show-ref -q --verify refs/heads/$branch; then
      echo $branch
      return 0
    fi
  done

  echo develop
  return 1
}
alias gaa="git add --all"
alias gb="git branch"
alias gcd="git checkout $(git_develop_branch)"
alias gcm="git commit -m"
alias gcam="git commit --all --message"
alias gd="git diff"
alias gl="git pull"
alias gs="git status -sb"
alias gst="git status"
alias gpo="git push origin HEAD"
alias gpof="git push -f origin HEAD"

# gen password
alias genpass="openssl rand -base64 32"
