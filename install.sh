#!/bin/zsh
# Installs OS on this Mac: paste the one line from github.com/JasonnLiangg/os-install into the Terminal app, or double-click this file. (If macOS refuses to open it: right-click it, choose Open, then Open.)
# It installs Homebrew if needed (asks for your Mac password once), signs you in to GitHub in your browser, downloads OS
# to ~/OS and runs its installer, which fetches everything else. Safe to run again.
export PATH="/opt/homebrew/bin:/usr/local/bin:$HOME/.local/bin:$PATH"
print -P "%BInstalling OS%b"
# Homebrew brings git and the GitHub helper. It is only installed when one of them is missing.
if ! command -v gh >/dev/null || ! git --version >/dev/null 2>&1; then
  if ! command -v brew >/dev/null; then
    print "  … Homebrew (it asks for your Mac password; typing shows nothing, that is normal)"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)" || { print "Homebrew could not be installed. Paste the line again."; exit 1; }
    [[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"
    [[ -x /usr/local/bin/brew ]] && eval "$(/usr/local/bin/brew shellenv)"
  fi
  command -v gh >/dev/null || brew install gh || { print "The GitHub helper could not be installed. Paste the line again."; exit 1; }
fi
if ! gh auth status >/dev/null 2>&1; then
  print "  … sign in to GitHub: a code is shown here, your browser opens, you paste the code and approve"
  gh auth login --hostname github.com --git-protocol https --web || { print "GitHub sign-in did not finish. Paste the line again."; exit 1; }
fi
gh auth setup-git
# Accept the invitations to the private repos, so nothing has to be clicked on github.com.
for id in $(gh api /user/repository_invitations --jq '.[] | select(.repository.owner.login == "JasonnLiangg") | .id' 2>/dev/null); do
  gh api -X PATCH "/user/repository_invitations/$id" >/dev/null 2>&1
done
if [[ -d "$HOME/OS/.git" ]]; then git -C "$HOME/OS" pull --quiet
else
  git clone --quiet https://github.com/JasonnLiangg/os-app.git "$HOME/OS" || {
    print "OS could not be downloaded. The GitHub account you signed in with has not been invited yet, or the invitations were not accepted (github.com/notifications). Then run this again."; exit 1; }
fi
exec zsh "$HOME/OS/install.sh"
