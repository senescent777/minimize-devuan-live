

function gf() {

	[ -z "${1}" ] && exit 103
	local c2

	if [ -z "${2}" ] ; then
		c2=$(${fnid} ${1} -type d -not -user 0 | wc -l)
	else
		dqb "fnid ${1} -name ${2} -type d -not \$smthing"
		c2=$(${fnid} ${1} -name "${2}*" -type d -not -user 0 | wc -l)
	fi

	[ ${c2} -gt 0 ] && exit 104

	if [ -z "${2}" ] ; then
		c2=$(${fnid} ${1} -type d -not -group 0 | wc -l)
	else
		c2=$(${fnid} ${1} -name "${2}*" -type d -not -group 0 | wc -l)
	fi

	[ ${c2} -gt 0 ] && exit 105
}

gf ${CONF_hashfile3}

#TODO:basename.- ja dirname- juttuja tuohon alle nyt ei hyvin
#gh-itin-fnid-jutut mielellään siinä järjestyksessä että tablesin ehtii oikaista tarvottaessa

c3=$(${fnid} ${CONF_dir2} -name "zxcv*" -type f -perm /o+w,g+w,u+w | wc -l)
[ ${c3} -gt 0 ] && exit 105
c3=$(${fnid}  ${CONF_dir2} -name "zxcv*" -type f -perm /o+r,g+r | wc -l)
[ ${c3} -gt 0 ] && exit 106


${odio} ${sah6} --ignore-missing -c ${CONF_hashfile3}
[ $? -eq 0 ] || exit 108

function gh() {

	[ -z "${1}" ] && exit 108
	local c2
	dqb "hg.raps.0kj"

	if [ -z "${2}" ] ; then
		c2=$(${fnid} ${1} -type f  -not -user 0 | wc -l)
	else
		dqb "${fnid} ${1} -type f -name "
		c2=$(${fnid} ${1} -type f -name "${2}*" -not -user 0 | wc -l)
	fi

	[ ${c2} -gt 0 ] && exit 106

	if [ -z "${2}" ] ; then
		c2=$(${fnid} ${1} -type f -not -group 0 | wc -l)
	else
		c2=$(${fnid} ${1} -type f -name "${2}*" -not -group 0 | wc -l)
	fi

	[ ${c2} -gt 0 ] && exit 107
}

function itin2 {
	dqb "nirrti"
	local c
	c=$(${fnid} /etc -name "iptab*" -type d -perm /o+w,o+r,o+x | wc -l)
	[ ${c} -gt 0 ] && exit 111

       	c=$(${fnid} /etc -name "iptab*" -type d -perm /g+w | wc -l)
	[ ${c} -gt 0 ] && exit 123

	gf /etc iptab

	c=$(${fnid} /etc -name "rules.v?.?" -type f -perm /g+x,g+w | wc -l)
	[ ${c} -gt 0 ] && exit 114

	gh /etc rules.v
	c=$(${fnid} /etc -name "sudoers*" -type d -perm /o+w,o+r,o+x | wc -l)
	[ ${c} -gt 0 ] && exit 117
	gf /etc sudoers

	c=$(${fnid} /etc/sudoers.d -type f -perm /o+w,o+r,o+x | wc -l)
	[ ${c} -gt 0 ] && exit 120
	gf /etc/sudoers.d

	c=$(${fnid} /etc -name "ntp*" -type f -perm /o+w | wc -l)
	gh /etc ntp
}

itin2

function clouds_pp1() {
	local f
	local c0

	for f in resolv.conf dhclient.conf ; do
		if [ -h ${f} ] ; then
			c0=$(${fnid} /etc -type f -name "${f}.*" | wc -l)

			if [ ${c0} -gt 0 ] ; then
				${smr} ${f}
				[ $? -gt 0 ] && dqb "FAILURE TO COMPLY WHILE TRYING TO REMOVE ${f}"
			else
				dqb "N.S.T.A.S: ${f}.xxx"
			fi
		else
			dqb "NOt A SHARk... link: ${f}"
			${svm} ${f} ${f}.OLD
		fi
	done


	if [ -h /etc/network/interfaces ] ; then
		${smr} /etc/network/interfaces
	else
		${svm} /etc/network/interfaces /etc/network/interfaces.OLD
	fi

}

function clouds_pre() {

	clouds_pp1
	csleep 1

}

function clouds_post() {
	csleep 1
	local f

	for f in $(${fnid} /etc -type f -name "resolv.conf*") ; do
		${scm} 0444 ${f}
		${sco} root:root ${f}
	done

	for f in $(${fnid} /etc -type f -name "dhclient*") ; do
		${scm} 0444 ${f}
		${sco} root:root ${f}
	done

	${scm} 0555 /etc/dhcp

	for f in $(${fnid} /sbin -type f -name "dhclient*") ; do
		${scm} 0555 ${f}
		${sco} root:root ${f}
	done

	${scm} 0555 /sbin
	p3r1m3tr

	for f in $(${fnid} /etc -type f -name "ntp*") ; do
		${scm} 0444 ${f}
                ${sco} root:root ${f}
	done

	for f in $(${fnid} /etc/network -type f -name "interface*") ; do
		${scm} 0444 ${f}
		${sco} root:root ${f}
	done


	${scm} 0555 /etc/dhcp
	${scm} 0555 /etc/network
	${sco} root:root /etc/network
	${scm} 0555 /etc/init.d/ntpsec
	${sco} 0:0 /etc/init.d/ntpsec

		csleep 1

	dqb "d0n3"
}

[ -z "${1}" ] && exit 99
t=$(echo ${1} | tr -dc a-zA-Z0-9/.)
slinky=$(${odio} which ln)
slinky="${odio} ${slinky} -s "
clouds_pre ${t}

if [ -f /etc/resolv.conf.${t} ] ; then
	${slinky} /etc/resolv.conf.${t} /etc/resolv.conf
	[ $? -eq 0 ] || echo "LINKING FAILED"
else
	dqb "WHERE IS /etc/resolv.conf.${t} ???"
fi

sleep 10

[ -f /etc/dhcp/dhclient.conf.${t} ] && ${slinky} /etc/dhcp/dhclient.conf.${t} /etc/dhcp/dhclient.conf
[ -f /etc/network/interfaces.${t} ] && ${slinky} /etc/network/interfaces.${t} /etc/network/interfaces


clouds_post
