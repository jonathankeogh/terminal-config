# Shared by zsh (mac/.zshrc) and bash (linux/.bashrc.local): keep it valid in both.
export PATH="$HOME/.local/bin:$PATH"

alias agy-d='agy --dangerously-skip-permissions'
# Antigravity CLI: push auto-compaction to the full context window
export AGY_CLI_AUTO_COMPACT_OVERRIDE=100%

# yazi shell wrapper: `y` cd's to yazi's last directory on quit (q); Q quits without cd
y() {
	local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
	command rm -f -- "$tmp"
}
