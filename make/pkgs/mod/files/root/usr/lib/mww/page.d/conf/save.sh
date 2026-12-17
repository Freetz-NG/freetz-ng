
# clear token after https-force switch
if [ "$PACKAGE" == "mod" ]; then
	csrf_check__read_post
	NEW_HTTPD_SECURE="$(modcgi httpd_secure | sed -rn "\$s/^MOD_HTTPD_SECURE='(.*)'$/\1/p")"
	case "$QUERY_STRING" in *default*) NEW_HTTPD_SECURE="no" ;; esac
	[ -n "$NEW_HTTPD_SECURE" ] && [ "${MOD_HTTPD_SECURE:-no}" != "$NEW_HTTPD_SECURE" ] && echo 'Set-Cookie: SID=; Path=/; Max-Age=0; HttpOnly; SameSite=Strict'
fi

cgi_begin "$PACKAGE_TITLE: $(lang de:"Speichern" en:"Saving") ..."

echo "<div id='result'>"
( source "$HANDLER_DIR/save_body.sh" )
echo "</div>"

if [ "$PACKAGE" != mod ] || { [ "$MOD_HTTPD_NEWLOGIN" == "$(modconf value MOD_HTTPD_NEWLOGIN mod)" ] && [ "${MOD_HTTPD_SECURE:-no}" == "$(modconf value MOD_HTTPD_SECURE mod)" ]; }; then
	( source "$HANDLER_DIR/edit_body.sh" )
fi

cgi_end

