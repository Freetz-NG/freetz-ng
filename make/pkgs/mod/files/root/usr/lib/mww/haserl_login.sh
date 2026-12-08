[ -n "$REQUEST_METHOD" ] && [ "$WEBIF" == "mww" ] || return 0
. /mod/etc/conf/mod.cfg
[ "$MOD_HTTPD_NEWLOGIN" != "yes" ] && return 0

. /usr/lib/mod/cgi/validation.sh
. /usr/lib/mod/cgi/login.sh
checklogin || exec sh /usr/mww/cgi-bin/login_page.sh </dev/null

