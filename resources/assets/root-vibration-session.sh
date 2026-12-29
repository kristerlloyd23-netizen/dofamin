#!/system/bin/sh
# Scope the game's VIBRATE app-op to the lifetime of the Root child process.
# The parent shell survives a crash/SIGKILL of the native child and restores it.
umask 077
package=com.catsbit.oxidesurvivalisland
restore_only=0
if [ "$1" = --restore ]; then restore_only=1; shift; fi
control=$1
shift
case "$control" in /data/local/tmp/dofamine-*) ;; *) exit 64;; esac
[ -d "$control" ] && [ ! -L "$control" ] || exit 64
[ "$(stat -c %u "$control")" = 0 ] || exit 64
snapshot="$control/vibration.previous"
guard="$control/vibration.guard.pid"
child=

valid_mode() { case "$1" in allow|ignore|deny|default|foreground) return 0;; *) return 1;; esac; }
mode_for() {
    output=$(/system/bin/cmd appops get --user "$1" "$package" VIBRATE 2>&1) || return 1
    parsed=$(printf '%s\n' "$output" | sed -n 's/^[[:space:]]*VIBRATE: \([[:alpha:]_]*\).*/\1/p' | head -n 1)
    if [ -z "$parsed" ]; then
        case "$output" in *"No operations."*) parsed=default;; *) return 1;; esac
    fi
    valid_mode "$parsed" || return 1
    printf '%s\n' "$parsed"
}
restore_previous() {
    [ -f "$snapshot" ] || return 0
    IFS=: read -r saved_user saved_mode < "$snapshot" || return 1
    case "$saved_user" in ''|*[!0-9]*) return 1;; esac
    valid_mode "$saved_mode" || return 1
    current_mode=$(mode_for "$saved_user") || return 1
    # Do not overwrite a setting changed by the owner during the session.
    if [ "$current_mode" = ignore ]; then
        /system/bin/cmd appops set --user "$saved_user" "$package" VIBRATE "$saved_mode" || return 1
        echo "OXIDE_HAPTICS restored game vibration ($saved_mode)"
    else
        echo "OXIDE_HAPTICS kept owner change ($current_mode)"
    fi
    rm -f "$snapshot"
}
if [ -f "$guard" ]; then
    read -r old_pid < "$guard"
    case "$old_pid" in ''|*[!0-9]*) ;; *)
        if kill -0 "$old_pid" 2>/dev/null; then
            [ "$restore_only" = 1 ] && exit 0
            echo 'OXIDE_HAPTICS previous Root session is still running' >&2
            exit 73
        fi;;
    esac
fi
restore_previous || { echo 'OXIDE_HAPTICS previous vibration state could not be restored' >&2; exit 78; }
rm -f "$guard"
[ "$restore_only" = 1 ] && exit 0
[ "$#" -gt 0 ] || exit 64
printf '%s\n' "$$" > "$guard" || exit 73
cleanup() {
    if [ -f "$guard" ] && [ "$(cat "$guard")" = "$$" ]; then
        if restore_previous; then rm -f "$guard"; else echo 'OXIDE_HAPTICS restoration pending; retry with Stop or next launch' >&2; fi
    fi
}
terminate() {
    if [ -n "$child" ]; then kill -TERM "$child" 2>/dev/null; wait "$child" 2>/dev/null; fi
    exit 143
}
trap cleanup EXIT
trap terminate HUP INT TERM
user=$(/system/bin/cmd activity get-current-user) || exit 78
case "$user" in ''|*[!0-9]*) exit 78;; esac
previous=$(mode_for "$user") || { echo 'OXIDE_HAPTICS cannot read game vibration permission' >&2; exit 78; }
printf '%s:%s\n' "$user" "$previous" > "$snapshot" || exit 73
/system/bin/cmd appops set --user "$user" "$package" VIBRATE ignore || exit 78
[ "$(mode_for "$user")" = ignore ] || { echo 'OXIDE_HAPTICS game vibration suppression was not applied' >&2; exit 78; }
echo "OXIDE_HAPTICS game vibration disabled for Root session; previous=$previous"
"$@" &
child=$!
wait "$child"
result=$?
child=
exit "$result"
