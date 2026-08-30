function nano
    if test -e /usr/bin/micro
        echo "nano: Micro is installed. Use the 'micro' command instead."
    else
        command nano $argv
    end
end
