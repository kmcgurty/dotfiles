# General deno completions
complete --keep-order --exclusive --command deno \
    -n "not __fish_seen_subcommand_from task" \
    --arguments "(COMPLETE=fish deno -- (commandline --current-process --tokenize --cut-at-cursor) (commandline --current-token))"

# deno task - only show task names
complete -f -c deno \
    -n "__fish_seen_subcommand_from task" \
    -n "__fish_is_nth_token 2" \
    -a "(NO_COLOR=1 deno task &| string match -rg '^- (\S*)')"
