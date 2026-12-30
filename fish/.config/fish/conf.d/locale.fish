# The system locale (en_IN) is not a UTF-8 locale name, which makes btop
# (and other tools) refuse to start. Fall back to a UTF-8 locale when needed.
set -l current_locale (string join " " -- $LC_ALL $LC_CTYPE $LANG)
if not string match -q "*UTF-8*" -- $current_locale
    set -gx LANG en_US.UTF-8
    set -gx LC_ALL en_US.UTF-8
end
