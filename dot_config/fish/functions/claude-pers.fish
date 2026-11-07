function claude-pers --wraps claude --description 'Claude Code (personal account)'
    env CLAUDE_CONFIG_DIR=$HOME/.claude-personal claude $argv
end
