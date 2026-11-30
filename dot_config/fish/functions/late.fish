function late --wraps late --description "late coding agent, keyed from ~/.config/llm/secrets/openrouter"
    # ~/.config/late/config.json holds no key; late takes OPENAI_API_KEY over it.
    set -l keyfile ~/.config/llm/secrets/openrouter
    if not set -q OPENAI_API_KEY; and test -r $keyfile
        OPENAI_API_KEY=(cat $keyfile) command late $argv
    else
        command late $argv
    end
end
