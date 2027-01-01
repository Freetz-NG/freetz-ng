default_password_set() {
	if [ "$MOD_HTTPD_NEWLOGIN" == 'yes' ]; then
		[ "$(cat /tmp/flash/mod/webmd5 2>/dev/null)" == '465d0ff27bb239292778dc3a0c2f28d9' ] && return 0
	else
		[ "$MOD_HTTPD_PASSWD" == '$1$$zO6d3zi9DefdWLMB.OHaO.' ] && return 0
		[ "$MOD_HTTPD_PASSWD" == '$1$freetzng$i0SVp/Hgvxd80q6MIUq701' ] && return 0
	fi
	return 1
}

default_password_warn() {
	local text="$(lang de:"Standard-Passwort gesetzt." en:"Default password set.")"
	local link="$(lang de:"Bitte &auml;ndern!" en:"Please change!")"
	local page
	[ "$MOD_HTTPD_NEWLOGIN" == 'yes' ] && page='pwchange.cgi' || page='passwd.cgi'
	print_warning "${text} <a href=\"/cgi-bin/$page\">${link}</a>"
}

if default_password_set; then
	default_password_warn
fi

