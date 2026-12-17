#!/bin/sh

# keine Schleife, wenn wir schon libmodcgi.sh hatten ;-)
[ -z "$SENDSID" ] && . /usr/lib/libmodcgi.sh

# Nach 10 Minuten läuft der Login ab
find /tmp/ -maxdepth 1 -type f -name ".webcfg.${_CGI_CSRF_SCOPE:-default}.*.tmp" -mmin +9 -exec rm -f {} \;
echo "$SENDSID#${login_ip-$REMOTE_ADDR}" > "/tmp/.webcfg.${_CGI_CSRF_SCOPE:-default}.$SENDSID.tmp"

# Schicken wir dem Browser eine SessionID, gueltig fuer alle Pfade. Dazu nicht
# via JS auslesbar und nicht mitsenden bei Anfragen anderer Websites ans Webif.
[ "$MOD_HTTPD_SECURE" == "yes" ] && SECURE="; Secure" || SECURE=""
echo "Set-Cookie: SID=$SENDSID; Path=/; HttpOnly; SameSite=Strict$SECURE"
echo 'X-Freetz-Login-Required: 1'
echo 'Cache-Control: no-store'

cgi_begin "$(lang de:"Anmelden" en:"Login")"
echo '<div style="text-align: center;">'

. /usr/mww/cgi-bin/md5hash.sh

cat << EOF
<br><br>
<form id="login" action="/cgi-bin/login.cgi" method="POST"
	style="display: inline-flex; flex-direction: column; width: 350px; max-width: 100%;"
	onsubmit="document.getElementById('login_hash').value=makemd5(document.getElementById('inp_pw').value,'$SENDSID')">
<input type="hidden" name="hash" id="login_hash">
<strong style="font-size: 2em; line-height: 1.2; margin-bottom: 12px;">Freetz-NG</strong>
<span style="font-size: 1.15em; margin-bottom: 16px;">$(lang de:"Anmeldung erforderlich" en:"Login required")</span>
<label for="inp_pw" style="margin-bottom: 4px;">$(lang de:"Passwort" en:"Password"):</label>
<input type="password" id="inp_pw" style="text-align: center;">
<input type="submit" name="go" id="id_go" value="$(lang de:"Anmelden" en:"Login")" style="margin-top: 22px; min-height: 88px; font-weight: bold;">
EOF
subpage="$(echo "${REQUEST_URI}" | sed -n 's/.*\?subpage=//p' | sed 's/^\/*//;s/&.*//;s/[^-_a-zA-Z0-9\.\/]//g;s/\.\.//g')"
[ -z "$subpage" ] && subpage="${REQUEST_URI%%\?*}" || subpage="/$subpage"
echo "<input type='hidden' name='subpage' value='$(html "$subpage")'>"
echo '</form>'

if [ "$MOD_HTTPD_SECURE" == "yes" ]; then
	echo "<p id='login_https' hidden><a href='https://freetz-ng.github.io/freetz-ng/make/mod/#https-erzwingen' target='_blank'><font color=red>$(lang de:"Anmeldung ben&ouml;tigt HTTPS!" en:"Login requires HTTPS!")</font></a></p>"
	echo "<script>if (location.protocol != 'https:') {document.getElementById('login_https').hidden=false; document.getElementById('inp_pw').disabled=true; document.getElementById('id_go').disabled=true;}</script>"
fi
echo "<script> document.getElementById(\"inp_pw\").focus(); </script>"

# Waren wir schonmal hier? Dann war was falsch!
if [ "$WRONGPW" == "1" ]; then
	echo "<p><b><font color=red>$(lang de:"Passwort falsch!" en:"Wrong password!")</font></b></p>"
	if [ "$(cat /tmp/flash/mod/webmd5 2>/dev/null)" == "465d0ff27bb239292778dc3a0c2f28d9" ]; then
		WGPASS="$(sed -n 's/^webgui_pass[\t ]*//p' /proc/sys/urlader/environment)"
		[ -n "$WGPASS" ] && echo "<p><font color=red>$(lang de:"Bitte das AVM-Ger&auml;tekennwort vom Typenschild verwenden." en:"Please use the AVM device password printed on the label.")</font></p>"
	fi
	echo "<p><a href='https://freetz-ng.github.io/freetz-ng/make/mod/#passwort-zurucksetzen' target='_blank'>$(lang de:"Passwort vergessen?" en:"Forgot password?")</a></p>"
fi

echo '</div>'
cgi_end
