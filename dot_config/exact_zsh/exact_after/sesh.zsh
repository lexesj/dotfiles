if command -v sesh &>/dev/null; then
	function sesh-sessions() {
		# ZLE/readline can leave stdin detached; tmux needs the real terminal.
		sesh picker --icons --preview --hide-duplicates <&1
		zle reset-prompt >/dev/null 2>&1 || true
	}

	zle -N sesh-sessions
	bindkey -M vicmd '\es' sesh-sessions
	bindkey -M viins '\es' sesh-sessions
fi
