# pokaz fastfetch raz na sesje interaktywna
case "$-" in *i*) ;; *) return 2>/dev/null ;; esac
if [ -z "$TLM_FETCHED" ] && [ -t 1 ] && command -v fastfetch >/dev/null 2>&1; then
	export TLM_FETCHED=1
	fastfetch
fi
