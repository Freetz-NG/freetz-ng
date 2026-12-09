#!/bin/sh

. /mod/etc/conf/mod.cfg
. /usr/lib/mod/cgi/validation.sh
. /usr/lib/mod/cgi/login.sh
login_set_ip

WRONGPW=0

SID="$(echo "$HTTP_COOKIE" | sed -n "s%.*SID=\([^\; ]*\).*%\1%p")"
[ "${#SID}" != "32" ] && SID=""
case $SID in *[!0123456789abcdef]*) SID="" ;; esac

sidfile="/tmp/.webcfg.${_CGI_CSRF_SCOPE:-default}.$SID"
ID_IP=$(cat "$sidfile.tmp" 2>/dev/null)
IP=${ID_IP#*#}
eval "$(modcgi hash:subpage login)"
[ -f /tmp/flash/mod/webmd5 ] || echo "465d0ff27bb239292778dc3a0c2f28d9" > /tmp/flash/mod/webmd5
UPWHASH="$(cat /tmp/flash/mod/webmd5)"
if [ "$UPWHASH" == "465d0ff27bb239292778dc3a0c2f28d9" ]; then
	WGPASS="$(sed -n 's/^webgui_pass[\t ]*//p' /proc/sys/urlader/environment)"
	[ -n "$WGPASS" ] && UPWHASH="$(echo -n "$WGPASS" | md5sum | sed 's/ .*//')"
fi
myhash="$(echo -n "$SID$UPWHASH" | md5sum | sed 's/ .*//')"

lastacc="$(date -r "$sidfile.tmp" +%s 2>/dev/null)"
[ -n "$lastacc" ] && lastacc=$(( $(date +%s) - lastacc ))

if [ -n "$SID" ] && [ -n "$lastacc" ] && [ "$lastacc" -ge 0 ] && [ "$lastacc" -lt 600 ] && [ "$login_ip" == "$IP" ] && [ "$LOGIN_HASH" == "$myhash" ]; then
	. /usr/lib/mod/cgi/csrf.sh
	token="$(csrf_generate)"
	[ "${#token}" == "64" ] || csrf_error '503 Service Unavailable' 'Cannot create CSRF token.'
	umask 077
	session_dir="$sidfile.sid.$$"
	mkdir "$session_dir" || csrf_error '503 Service Unavailable' 'Cannot create login session.'
	session_file="$session_dir/session"
	trap 'rm -f "$session_file"; rmdir "$session_dir"' EXIT
	{
		echo "CSRF=$token"
		echo -n "TICK=" ; date +%s
		echo -n "DATE=" ; date '+%Y-%m-%dT%H:%M:%S%z'
		echo "HOST=$login_ip"
		echo "USER=$HTTP_USER_AGENT"
	} > "$session_file" || csrf_error '503 Service Unavailable' 'Cannot create login session.'
	ln "$session_file" "$sidfile.sid" 2>/dev/null || [ -s "$sidfile.sid" ] || csrf_error '503 Service Unavailable' 'Cannot create login session.'
	rm -f "$sidfile.tmp"
	# cleanup expired sessions
	if [ "$MOD_HTTPD_TIMEOUT" -gt 0 ] 2>/dev/null; then
		cutoff="$(( $(date +%s) - ${MOD_HTTPD_TIMEOUT#"${MOD_HTTPD_TIMEOUT%%[!0]*}"} * 60 ))"
		for file in "${sidfile%.*}."*.sid; do
			mtime="$(date -r "$file" +%s 2>/dev/null)"
			[ "$mtime" -lt "$cutoff" ] 2>/dev/null && rm -f "$file"
		done
	fi
else
	SENDSID=""
	QUERY_STRING=""
	WRONGPW=1
	. /usr/mww/cgi-bin/login_page.sh
fi
# still default-PW "freetz"? Change
if [ "$UPWHASH" == "465d0ff27bb239292778dc3a0c2f28d9" ]; then
	. /usr/lib/libmodredir.sh
	redirect_302 /cgi-bin/pwchange.cgi
	exit
fi
#. $PWD/index.cgi

subpage="$(echo "$LOGIN_SUBPAGE" | sed 's/^\/*//;s/&.*//;s/[^-_a-zA-Z0-9\.\/]//g;s/\.\.//g;s#^/*##')"
[ "$subpage" == "cgi-bin/login.cgi" -o "$subpage" == "cgi-bin/logout.cgi" ] && subpage=''
. /usr/lib/libmodredir.sh
redirect "/$subpage"

