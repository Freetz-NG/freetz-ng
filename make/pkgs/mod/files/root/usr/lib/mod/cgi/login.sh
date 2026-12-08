login_set_ip() {
	login_ip="$REMOTE_ADDR"
	[ "$MOD_HTTPD_NEWLOGIN" != "yes" ] && return 0
	[ -z "$MOD_HTTPD_TRUSTED" ] && return 0
	[ -z "$HTTP_X_FORWARDED_FOR" ] && return 0

	local peer="${REMOTE_ADDR}"
	peer="${peer#\[}"
	peer="${peer%\]}"
	[ "${peer#::ffff:}" != "$MOD_HTTPD_TRUSTED" ] && return 0

	login_ip="$HTTP_X_FORWARDED_FOR"
}

# validate login, renew "timer"
checklogin() {
login_set_ip
SENDSID=""
_CGI_CSRF_TOKEN=""
SID="$(echo "$HTTP_COOKIE" | sed -n "s%.*SID=\([^\; ]*\).*%\1%p")"
# SIDs are 32 hex digits
[ "${#SID}" == "32" ] || SID=""
case $SID in *[!0123456789abcdef]*) SID="" ;; esac
local lastacc=0
local idfile="/tmp/.webcfg.${_CGI_CSRF_SCOPE:-default}.$SID.sid"
local token="$(grep '^CSRF=' "$idfile" 2>/dev/null)"
case $token in
	CSRF=*[!0123456789abcdef]*) token="" ;;
	CSRF=*) token="${token#CSRF=}" ;;
	*) token="" ;;
esac
[ "$MOD_HTTPD_TIMEOUT" -gt 0 ] 2>/dev/null && [ -f "$idfile" ] && lastacc="$(( $(date +%s) - $(date -r "$idfile" +%s 2>/dev/null) ))"
if [ -z "$SID" ] || [ "${#token}" != "64" ] || [ ! -f "$idfile" ] || { [ "$MOD_HTTPD_TIMEOUT" -gt 0 ] 2>/dev/null && [ $lastacc -gt $(( ${MOD_HTTPD_TIMEOUT#"${MOD_HTTPD_TIMEOUT%%[!0]*}"} * 60 )) ]; }; then
	[ -n "$SID" ] && [ -e "$idfile" ] && rm "$idfile"
elif [ "$MOD_HTTPD_LOCKING" == "no" ] || { [ -n "$login_ip" ] && [ "$(sed -n 's/^HOST=//p' "$idfile" 2>/dev/null)" == "$login_ip" ]; }; then
	touch -c "$idfile"
	_CGI_CSRF_TOKEN="$token"
	isauth="1"
	return 0
fi
isauth="0"
SENDSID="$( (date "+%s";echo "$$";cat /etc/.freetz-ng-version /proc/avm/calib/avmzertifikate /proc/sys/urlader/environment 2>/dev/null) | md5sum | sed 's/ *-//')"
return 1
}

