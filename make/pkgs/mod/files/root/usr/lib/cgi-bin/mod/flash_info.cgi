#!/bin/sh



# include environment variables
. /bin/env.mod.rcconf


sec_begin "$(lang de:"MTDs" en:"MTDs")"
echo "<dl class='info'>"
echo "<pre class='log.unlimited'>"
(
mlen() { local x=$3; while [ ${#x} -lt $1 ]; do x="$2$x"; done; echo "$x"; }
echo "Device   Bytes       Kilobytes     Megabytes   Name"
mlen 69 '='
grep ^mtd /proc/mtd | while read a b c d; do
x="$(mlen 9 ' ' $((0x$b/1024)) )";
y="$((0x$b*1000/1024/1024))";

#r="$(mlen 3 '0' ${y:0-3} )";
r="$(echo "$y" | sed -rn 's/.*(...)$/\1/p')";
r="$(mlen 3 '0' ${r:-$y} )";

#l="${y::-3}";
l="$(echo "$y" | sed -n 's/...$//p')";

l="$(mlen 5 ' ' ${l:-0} )";
echo "$a   $b  $x kB  ${l:-x},${r:-0} MB   ${d//\"/}";
done
) | html
echo '</pre>'
echo "</dl>"
sec_end


if test -f /proc/avm_partitions; then
sec_begin "$(lang de:"AVM-Partitions" en:"AVM partitions")"
echo "<dl class='info'>"
echo "<pre class='log.unlimited'>"
(
echo "     Device          Bytes         Size     Name"
echo "====================================================================="

sed -n 's/_SIZE=.*//p' /proc/avm_partitions | while read line; do
part="$(sed -n "s/^${line}=//p" /proc/avm_partitions)"
size="$(sed -n "s/^${line}_SIZE=//p" /proc/avm_partitions)"

kb="$(( $size /1024 ))"
mb="$(( $size /1024/1024 ))"
[ $kb -lt 1024 ] && xb="$kb kB" || xb="$mb MB"
while [ ${#xb} -lt 7 ]; do xb=" $xb"; done

echo "$part:    $size    $xb    $line"
done
) | html
echo '</pre>'
echo "</dl>"
sec_end
fi


_emmc_slots() {
	for label in avm_filesys_0 avm_filesys_1; do
		local part size bytes m1000 megab

		part="$(readlink /dev/disk/by-partlabel/$label 2>/dev/null)"
		part="${part##*/}"
		[ -n "$part" ] || continue

		size="$(cat /sys/class/block/$part/size 2>/dev/null)"
		[ -n "$size" ] || continue

		bytes="$(( ($size * 512) ))"
		m1000="$(( ($size * 1000 + 1024) / 2048 ))"
		megab="$(echo "000$m1000" | sed -r 's/(...)$/.\1/; s/^0+([0-9])/\1/')"

		echo -n " $part"
		echo -n " $bytes"
		echo -n " $megab"
		echo -n " $label"
		echo
	done
}

emmc_slots="$(_emmc_slots)"

if [ -n "$emmc_slots" ]; then
	sec_begin "$(lang de:"eMMC-Slots" en:"eMMC slots")"
	echo "<dl class='info'><pre class='log.unlimited'>"

	echo "Device                Bytes            MB  Name" | html
	echo "$emmc_slots" | while read -r part bytes megab label; do
		while [ ${#part} -lt 14 ]; do part="$part "; done
		while [ ${#bytes} -lt 12 ]; do bytes=" $bytes"; done
		while [ ${#megab} -lt 13 ]; do megab=" $megab"; done
		echo "$part $bytes $megab  $label"
	done | html

	echo '</pre></dl>'
	sec_end
fi


sec_begin "$(lang de:"Dateisysteme" en:"Filesystems")"
echo "<dl class='info'>"
echo "<pre class='log.unlimited'>"
df -h | html
echo '</pre>'
echo "</dl>"
sec_end


if which ubinfo >/dev/null; then
sec_begin "$(lang de:"UBI-Info" en:"UBI info")"
echo "<dl class='info'>"
echo "<pre class='log.unlimited'>"
ubinfo -a | html
echo '</pre>'
echo "</dl>"
sec_end
fi


