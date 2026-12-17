BLUE=$(tput setaf 4)
GREEN=$(tput setaf 2)
RESET=$(tput sgr0)
echo ${BLUE}"Updating tools..."${RESET}
echo ${BLUE}"Updating brew..."${RESET}
brew update
echo ${BLUE}"Updating brew formulae and casks..."${RESET}
expect <<'EOF'
set timeout -1
spawn brew upgrade --display-times --greedy
expect {
  -re {\[y/n\]} { send "y\r"; exp_continue }
  -re {Yes/No} { send "Yes\r"; exp_continue }
  eof
}
EOF
echo ${BLUE}"Cleaning up brew..."${RESET}
brew cleanup
echo ${BLUE}"Updating uv..."${RESET}
uv self update -v
echo ${BLUE}"Updating uv tools..."${RESET}
export UV_KEYRING_PROVIDER=subprocess
if [ -n "$UV_TOOLS_INDEX_URL" ]; then
  export UV_INDEX="$UV_TOOLS_INDEX_URL"
fi
uv tool upgrade --all
echo ${BLUE}"Updating pi and all extensions..."${RESET}
pi update --all
echo ${BLUE}"Updating global npx skills..."${RESET}
npx skills@latest update -g
echo ${GREEN}"Tools updated! 🎉"${RESET}
