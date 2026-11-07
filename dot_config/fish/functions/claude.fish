function claude --description 'Claude Code (blocked: pick a profile)'
    echo "claude: choose a profile explicitly with 'claude-work' or 'claude-pers'" >&2
    return 1
end
