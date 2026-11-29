
#281126:josko jo vähitellen(Toimisi), tablesin pakotus , sillä ehdolla että tlb.bash saatavilla sekä ajokelpoinen
debug=1
#TODO:jatkossa debg-mja konftdstosta

if [ -v CONF_env ] && [ "${CONF_env}" == "TOOR" ] ; then
        odio=""
else
        odio=$(which sudo)
fi

function dqb() {
        [ ${debug} -eq 1 ] && echo ${1}
}

function csleep() {
        [ ${debug} -eq 1 ] && sleep ${1}
}

dqb "odio: ${odio}"

function tlah() {
	if [ ${1} -gt 0 ] ; then
		dqb "SHOULD / sb1n / h4lt npow"
		sleep 10
		[ ${debug} -eq 1 ] || /sbin/halt
	fi
}

function ocs() {
	dqb "ocs ${1} "
	local tmp2
	tmp2=$(${odio} which ${1})

	if [ y"${tmp2}" == "y" ] ; then
		dqb "KAKKA-HÄTÄ ${1} "
		dqb "SHOULD H n C F NOW!!!"
		sleep 10
		exit 82
	fi

	if [ ! -x ${tmp2} ] ; then
		dqb "SHOULD HCF() NOW"
		sleep 10
		exit 77
	fi
}

#TODO?:jokin loivennus jos /sbin/ifconfig listaa vain lo-ifacen? tai "ip link show | grep up | ec -l" jotenkin
#TODO?:/etc/rcS.d alaiset linkit, saisiko niitä starttaamaan sen tables-persistentin 

function check_bin_0() {
	for x in iptables ip6tables iptables-restore ip6tables-restore gpg chmod chown mv rm ln ; do
		ocs ${x}
		tlah $?
	done

	ipt=$(${odio} which iptables)
	ip6t=$(${odio} which ip6tables)
	iptr=$(${odio} which iptables-restore)
	ip6tr=$(${odio} which ip6tables-restore)

	case "${CONF_algo}" in
		sha256)
			sah6=$(${odio} which sha256sum)
		;;
		sha512)
			sah6=$(${odio} which sha512sum)
		;;
	esac
	
	ocs ${sah6}
	
	#olisi se ocs() ni tässä ei pakko tarkistaa 
	sco=$(${odio} which chown)
	
	scm=$(${odio} which chmod)
	
	sco="${odio} ${sco} "
	scm="${odio} ${scm} "	
	
	slinky=$(${odio} which ln)
	slinky="${odio} ${slinky} -s "
	svm=$(${odio} which mv)
	svm="${odio} ${svm} "
	smr=$(${odio} which rm)	
	smr="${odio} ${smr} "
	
	fnid=$(${odio} which find)
	fnid="${odio} ${fnid}"
	whack=$(${odio} which pkill)
	whack="${odio} ${whack} --signal 9 "
	gg=$(${odio} which gpg)
}

check_bin_0
csleep 1

dqb "0 cc of \??? intravenompously stat"
c=$(${ipt} -L | grep policy | grep ACCEPT | wc -l)
c2=$(${ip6t} -L | grep policy | grep ACCEPT | wc -l)

if [ ${c} -gt 0 ] || [ ${c2} -gt 0 ] ; then
	for t in INPUT OUTPUT FORWARD ; do
		${ipt} -P ${t} DROP
		tlah $?
		dqb "V4 ${t} $?" #
		csleep 1 #

		#pitäisikö huuhdella myÖs v4-taulut?
		${ipt} -F ${t}
		tlah $?

		${ip6t} -P ${t} DROP
		tlah $?
		dqb "V6 ${t} $?" #
		csleep 1 #

		${ip6t} -F ${t}
		tlah $?
		dqb "V6 -GF ${t} $?" #
		csleep 1 #
	done

	#jatkossa jokin array voisi sisltää nuo
	for t in e b u v c f ; do
		#${ipt} -P ${t} DROP #miski -P kommenteissa? NO TIETENKIN KOSKA 666!!!
		#dqb $?

		${ipt} -F ${t}
		dqb $?

		#${ip6t} -P ${t} DROP
		#dqb $?

		${ip6t} -F ${t}
		dqb $?
	done
fi

csleep 2
c=$(${ipt} -L | grep policy | grep ACCEPT | wc -l)
tlah ${c}

c=$(${ip6t} -L | grep policy | grep ACCEPT | wc -l)
tlah ${c}

dqb "accept that"
csleep 1

function p3r1m3tr() {
	${scm} 0400 /etc/iptables/*
	${scm} 0550 /etc/iptables
	${sco} -R root:root /etc/iptables
	${scm} 0400 /etc/default/rules*
	${sco} -R root:root /etc/default
}

p3r1m3tr

#TODO:jotain sha-gpg-tarq näille main?
#... ehkä viitsisi includoida o/b alaisissa skripteissä jnkn kirjaston sikäli mikäli sisältö tyarkistetaan ensin
#gp,gh-kikkailuja myös?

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

gf ${CONF_hashfile3}
echo "DONE?:nuo dirname- basename- jutut VÄHITELLEN?"
sleep 2

#gh-itin-fnid-jutut mielellään siinä järjestyksessä että tablesin ehtii oikaista tarvottaessa
aa=$(dirname ${CONF_hashfile3})
ab=$(basename ${CONF_hashfile3} )

#chattrin kanssa käviSi ktevämmin, lisäksi pitäisi reagoida jyrkemmin?
c3=$(${fnid} ${aa} -name "${ab}*" -type f -perm /o+w,g+w,u+w | wc -l)
#[ ${c3} -gt 0 ] && echo "SHOULD exit 105"
tlah ${c3}

c3=$(${fnid} ${aa} -name "${ab}*" -type f -perm /o+r,g+r | wc -l)
#[ ${c3} -gt 0 ] && echo "SHOULD exit 106"
tlah ${c3}
#VAIH:ehdollinen exit jatkossa

unset aa
unset ab

#vähän kiikun kaakun onko fiksua sudottaa noita ao. komentoja , gg tilapäisesti jemmaan 280326 (pois jo 12/236?)
#if [ ! -z "${gg}" ] ; then
#	if [ -x ${gg} ] ; then
		${odio} ${gg} --verify ${CONF_hashfile3}.sig
		tlah $?
#		[ $? -eq 0 ] || exit 107
#	fi
#fi
#
${odio} ${sah6} --ignore-missing -c ${CONF_hashfile3}
#[ $? -eq 0 ] || exit 108
tlah $?