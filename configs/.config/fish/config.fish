if status is-interactive
	# Commands to run in interactive sessions can go here
end

function fish_git_prompt
	# Remove git branch from terminal
end

function fish_user_key_bindings
	# ctrl+backspace
	bind \b backward-kill-word

	# ctrl+delete
	bind \e\[3\;5~ kill-word

    # ctrl+shift+right
    bind \e\[1\;6C '
        echo
        echo terminator: Use ctrl+alt+right to split vertically.
        commandline -f repaint
    '

    
end


fish_add_path ~/.deno/bin
fish_add_path ~/.cargo/bin

