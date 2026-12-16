function git-user
	set file ~/.local/share/fish/git-user-data

	if not test -f "$file"
		echo "Please create $file"
		echo "in the format of user:email, separated by new lines."
		return 1
	end

	set users (cat "$file")

	set usernames (string split -f 1 : -- $users)
	set emails (string split -f 2 : -- $users)

	if test (count $usernames) -ne (count $emails)
		echo "Error: $file format is invalid."
		echo "Please ensure each line is formatted as user:email"
		return 1
	end

    if test (count $argv) -ne 1
        echo "Usage: git-user <profile>"
        echo "Profiles: $(string join ', ' $usernames)"
        return 1
    end

	set profileIndex (contains -i -- $argv[1] $usernames)

	if not set -q profileIndex[1]
		echo "Profile $argv[1] does not exist."
        echo "Profiles: $(string join ', ' $usernames)"
		return 1
	end

	if not string match -q '*@*' -- "$emails[$profileIndex]"
		echo "Using profile $argv[1]"
		echo "The email $emails[$profileIndex] is not a valid email."
		return 1
	end

	git config user.name "$usernames[$profileIndex]"
	git config user.email "$emails[$profileIndex]"

	echo "Set git config user to $argv[1] ($emails[$profileIndex]) for repo '$(basename (git rev-parse --show-toplevel))'"
end
