#!/bin/bash

debug=0
distro=$(cat /etc/devuan_version)

d0=$(pwd)
d=${d0}/${distro}
mode=-2
tgtfile=""
gbk=0
mop=""

function usage() {
	echo "$0 3 <tgtfile> [distro?] [-v]: makes th3 main package (new way)"
	echo "$0 4 <tgtfile> [distro?] [-v]: makes lighter main package (just scripts and config)"
	echo "$0 u <tgtfile> [distro?] [-v]: makes Upgrade_pkg"
	echo "$0 e <tgtfile> [distro?] [-v]: archives the Essential .deb packages"
	echo

	echo "$0 l <tgtfile> [-v] [ -d preferred_displaymanager? ] : makes a packaged containing .deb-files for a (preferred) displaymanager(only wdm this time)"
	echo "$0 g adds Gpg for signature checks, maybe?"
	echo "$0 t ... option for ipTables"
	echo "$0 -h: shows tHis message about usage"
}

#jos muuttaisi blokin koskapa gpo() nykyään? (-h kanssa voisi tehdä toisinkin)
#... jospa ensin export3:sen kanssa kokeilut ja sitttten

if [ $# -gt 1 ] ; then
	mode=${1}
	tgtfile=${2}
else
	usage
	exit 1	
fi

function parse_opts_1() {
	dqb "parse_opts_1( ${1})"

	case "${1}" in
		-p)
			#VAIH:VARMISTA ETTÄ TÄMÄ VIPu TOIMII!!! VISSIIN EI TOIMAA JUURI NYT (josko vähitellen?)
			#if [ "${gbk}" == "-1" ] ; then
				gbk=1
			#fi
		;;
#		*)
#			if [ -d ${d}/${1} ] ; then
#				#distro=${1} #090326:kuinkahan oleellinen distron yliajo?
#				d=${d0}/${distro}
#			fi
#		;;
	esac
}

function parse_opts_2() {
	dqb "parse_opts_2)))))))( ${1} ; ${2} ))))))"

	case "${1}" in
		-d)
			mop=${2}
		;;
#		*)
#			if [ "${mode}" == "-2" ] ; then
#				mode=${1}
#				tgtfile=${2}
#			else
#				dqb " ${1} NOT SUPPORTED"
#			fi
#		;;
	esac
}

function fallback() { #tarpeellinen? no lis lib.-sh hukataan ni eghkä, muistuttatamaan
	exit 59
}

CONF_lib=common_lib.sh
[ -v CONF_lib ] || exit 38
[ -z "${CONF_lib}" ] && exit 39

if [ -x ${d0}/${CONF_lib} ] ; then
	. ${d0}/${CONF_lib}
else
	echo "MAYBE chmod a+x YOU-KONW-WTAH"
	exit 57
fi

[ "${CONF_env}" == "DEFAULT" ] || exit 99
[ -z "${distro}" ] && exit 6
d=${d0}/${distro}
process_lib ${d}
mop=${CONF_dm} 

dqb "BEF0RE T1G N0R MKTMP"
sleep 1

if [ -z "${tig}" ] ; then
	echo "SHOULD INSTALL GIT ($0 e)"
	[ "${mode}" == "e" ] || exit 7
fi

if [ -z "${mkt}" ] ; then
	echo "SHOULD INSTALL MKTEMP ($0 e)"
	exit 8
fi

dqb "JUST BEFORE INCLUDING FLIES 1nt0 50UP"
csleep 1

if [ -x ${d0}/e/e22.sh ] ; then
	.  ${d0}/e/e22.sh
	[ $? -gt 0 ] && exit 66
	csleep 1

	.  ${d0}/e/e23.sh
	[ $? -gt 0 ] && exit 67
	csleep 1
else
	echo "NO BACKEND FOUND"
	exit 85
fi

[ -z "${tgtfile}" ] && exit 98
csleep 1
[ -d ${d0}/${tgtfile} ] && exit 64
e22_hdr ${tgtfile}

#ls -las ${tgtfile}
#tar -tf ${tgtfile}
#csleep 6

[ -v CONF_iface ] || echo "SHOULD COMPLAIN ABT MISSING IFACE"

#VAIH:sifd-kikkailut jnkin vivun tai konf-option taakse
if [ ! -v CONF_zzz ] ; then 
	dqb "sifd soon"
	csleep 1	
	[ -v CONF_iface ] && ${sifd} ${CONF_iface}
fi

e22_pre1 ${d} ${distro}
[ ${debug} -eq 1 ] && pwd;sleep 6

e22_pre2 ${CONF_iface} ${CONF_dnsm}
e22_cleanpkgs ${d}
e22_cleanpkgs ${CONF_pkgdir}

#cleanpkgs() vs destroy() , olennaista eroa?
destroy ${d}

doIt=1
csleep 1

dqb "JUST BEFORE ESAC"
csleep 6

case "${mode}" in
	0)
		exit 97
	;;
	3|4) 
		#VAIH:main-oksan kanssa testaus josqs (merd2+exp2) (tai 1take olisi kanssa)
		#291126.1:1take- ja 7thson - oksien kanssa vissin jollain lailla toimasi "exp2 4" output (modattu kiekko)
		#291126.2:1take-oksan kanssa merd-testi uusiksi varm vuoksi 

		#VAIH:7th-oksan kanssa myös jnknlaiset testit (4 menossa ja e)
		[ -v CONF_default_arhcive3 ] || exit 66
		e22_z1 ${CONF_hashfile3}

		e22_ext ${tgtfile} ${distro} ${CONF_dnsm} ${CONF_hashfile3}.tmp
		reqwreqw ${CONF_hashfile3}.tmp
		#HUOM.31725:jatkossa jos vetelisi paketteja vain jos $d alta ei löydy?

		#other ja tblz aiemmin juuri ennen home_Pre	
		e22_home_pre ${tgtfile} ${d} ${CONF_enforce} ${CONF_default_arhcive2} ${CONF_default_arhcive}
		e22_home ${tgtfile} ${d} ${CONF_default_arhcive} 

		e22_pre1 ${d} ${distro}
		e22_acol ${tgtfile} ${CONF_iface} ${CONF_dnsm} ${CONF_enforce}
		fasdfasd ${CONF_hashfile3}.tmp

		e22_sarram ${tgtfile} ${CONF_dm} ${CONF_hashfile3}.tmp
		e22_z2 ${CONF_hashfile3}
		e22_z3 ${CONF_hashfile3} ${tgtfile} ${d0}/MAN1.F2ST

		#koko tätä skriptiä turhahko ajaa jos env != default ?
		if [ ${mode} -eq 3 ] && [ "${CONF_env}" == "DEFAULT" ] ; then
			#131026:tämäkin varmaan joskus testiin?
			exit

			e23_tblz ${CONF_iface} ${CONF_dnsm}
			e23_other_pkgs ${CONF_dnsm}
		else
			doIt=0
		fi
	;;
	e) #011026: tämän casen ja g:n tuotokset vissiin toimivat sqrootissa qhan sq.-rotin vain saisi purkamaan suosiolla
	#131026:vissiin tämän casen uusin oksennus toimaa

		e22_pre_e ${CONF_iface} ${E22_GS}
		e22_pre_e ${CONF_iface} ${E22_GM}

		csleep 2
		message
		csleep 2

		e23_tblz ${CONF_iface} ${CONF_dnsm}
		dqb "BC/AD"
		csleep 2

		e23_other_pkgs ${CONF_dnsm}
		ls -las ${CONF_pkgdir}/libn*
		csleep 2
	;;
	t) #toiminee mikäli case:t e tai 3 toimivat 
		message
		csleep 2
		e23_tblz ${CONF_iface} ${CONF_dnsm}
	;;
	g) #modaamattoman kiekon kanssa jo ok tämä case? jep

		[ -v E22_GI ] || exit 95
		e22_hdr ${d}/e.tar
		${fib}

		#onko aina tarpeellista ase4ntaa, riittäisikö joskus vain vetää paketit /v alle?
		e22_pre_e ${CONF_iface} ${E22_GI}
		e22_pre_e ${CONF_iface} ${E22_GG}

		e22_dblock ${d}/e.tar ${d} ${CONF_pkgdir} ${gbk}
		e22_ftr ${d}/e.tar
		${srat} -rvf ${tgtfile} ${d}/e.tar*

		x=$(${srat} -tf ${tgtfile} | grep e.tar.sha | wc -l)
		[ ${x} -gt 0 ]  || exit 94
		doIt=0
	;;
	n)
		#190926:muodostaa paketin? jep , masentuu? "sqrot 3" kautta (konffaus taisi olla vielä)
		${shary} lsb-base netbase python3 python3-ntp tzdata libbsd0 libcap2 libssl3
		${shary} ntpsec
	;;
	s) #190926:muodostaa paketin? jep , masentuu? "sqrot 3" kautta
		#270926:nalkutuksetkin saatu pois pl libdevmapper ja dmsetup jotka pitäisi kai asentaa samalla kertaa
		
		e22_pre_e ${CONF_iface} ${E22_GS}
		e22_pre_e ${CONF_iface} ${E22_GM}

		e23_st
	;;
	u|upgrade)
		#121026:suht tuore l-paketti + viimeisimmät versiot accept/reject + modaamaton kiekko -> EHKÄ ei mennyt x rikki 
		echo "REMEMBER: l bfore u"
		sleep 5

		#kokeeksi tämmöinen (entä fix-broken install? upgp() tekee sen)
		${odio} apt autoremove

		[ -v CONF_pkgdir ] || exit 96
		dqb " ${CONF_iface} SHOULD Be U P B Y No W - Heisenberg"
		csleep 1

		e23_upgp
	
		#hyvä idea tässä?
		if [ ! -v CONF_zzz ] ; then 
			dqb "sifd soon"
			csleep 1	
			${sifd} ${CONF_iface}
		fi

		csleep 1
	;;
	l)
		#HUOM.saattoi olla että tuorein dm() truotos toimi 2x1026 , modaamattmalla kiekolla testattu
		echo "REMEMBER: l bfore u"
		sleep 5		

		csleep 1
		[ -v CONF_dm ] || exit 77
		e23_dm ${mop}
	;;
#	x)
#		#:uusiksi vain koko pasq?
#		e23_xyz
#	;;
	r)
		${fib}
		${shary} chromium-common libdouble-conversion3 libharfbuzz-subset0 libminizip1 libopenh264-7 mesa-va-drivers
		${shary} chromium
	;;
	*)
		echo "MAYBE U SHOULD USE export3 INSTEAD"
		sleep 5
		${d0}/export3.bash ${mode} ${tgtfile} -v
		exit
	;;
esac

#tktiona vähän turhaq, tarkistuksia enemmän kun varsnsiats koodia, toisaalta voisi prujata fktion sisällön niihin 2 kohtaan export2:sessa
#function e22_dblock() {
#	dqb "e22_dblock(${1} , ${2} , ${3} , ${4} )))) "
#
#	[ -z "${1}" ] && exit 14
#	[ -s ${1} ] || exit 15
#	[ -z "${2}" ] && exit 11
#	[ -d ${2} ] || exit 22
#	[ -w ${2} ] || exit 23
#	[ -z "${3}" ] && exit 33
#	[ -d ${3} ] || exit 34
#	#[ -w ${3} ] || exit 35 #tämän kanssa taas jotain, man bash...
#	[ -z "${4}" ] && exit 37
#
#	dqb ".PARS-OK"
#	csleep 1
#
#	[ ${debug} -eq 1 ] && pwd
#
#	ls -la ${3}/*.deb | wc -l
#
#	for s in ${PART175_LIST} ; do
#		${sharpy} ${s}*
#		${NKVD} ${3}/${s}*.deb
#	done
#
#	local t
#	t=$(echo ${2} | cut -d "/" -f 1-6)
#	e22_ts ${t} ${3}
#	dqb "JST B3F0R3 3NF0RC3"
#	csleep 10
#
#	enforce_access $(whoami) ${t}
#	dqb "ENFORC1NG D0N3, arch() 15 N3XT"
#	csleep 10
#
#	e22_arch ${1} ${2} ${4}
#	e22_cleanpkgs ${2}
#}

if [ -d ${d} ] && [ ${doIt} -eq 1 ] ; then
	#2. param. jatkossa d0? miksi?
	e22_dblock ${tgtfile} ${d} ${CONF_pkgdir} ${gbk}
fi

if [ -s ${tgtfile} ] ; then
	e22_ftr ${tgtfile}
fi
