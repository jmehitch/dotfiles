function claude-work --wraps claude --description 'Claude Code (work account)'
    env -u CLAUDE_CONFIG_DIR claude $argv
end
