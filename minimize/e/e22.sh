if [ -v CONF_pkgdir ] ; then
	${sco} -Rv _apt:root ${CONF_pkgdir}/partial/
	${scm} -Rv 700 ${CONF_pkgdir}/partial/
fi

function e22_hdr() {
	dqb "e22_hdr()"
	[ -z "${1}" ] && exit 61
	[ "${1}" == "-v" ] && exit 62

	if [ -f ${1} ] ; then
		echo "${1} ALR3ADY EX1STS"
		read -p " U SURE ?" confirm
		[ "${confirm}" == "Y" ] || exit 99

		if [ -x ${1} ] ; then
			echo "EI NÄIN"
			exit 98
		fi
	fi

	fasdfasd ./rnd
	fasdfasd ${1}

	dd if=/dev/random bs=12 count=1 > ./rnd
	#291126:random-tauhqa juuressa, onko hyvä juttu?
	${sr0} -cvf ${1} ./rnd
	[ $? -gt 0 ] && exit 60
}

function e22_tyg() {
	dqb " ; e22_tyg( ${1} )(((("

	[ -z "${1}" ] && exit 45
	[ -s ${1} ] || exit 46
	[ -r ${1} ] || exit 47

	dqb "pars_ok"
	csleep 1

	if [ -x ${gg} ] ; then
		if [ ! -v CONF_pubk ] ; then
			local b="/"
			[ "${CONF_env}" == "VED" ] && b=${CONF_testgris}
			local a=$(${odio} find ${b} -type f -name "keys.conf" | head -n 1)

			if [ ! -z "${a}" ] ; then
				if [ -s ${a} ] ; then
					. ${a}
				fi
			fi

			unset a
			unset b
		fi

		if [ -v CONF_pubk ] ; then
			${gg} -u ${CONF_pubk} -sb ${1}
			[ $? -eq 0 ] || dqb "SIGNING FAILED, SHOUDL IUNSTALLLL PRIVATE KEYS OR SMTHING ELSE"
			csleep 1
			${gg} --verify ${1}.sig
		fi
	fi
}

function e22_ftr() {
	dqb "e22_ftr()"
	[ -z "${1}" ] && exit 62
	[ -s ${1} ] || exit 63
	[ -r ${1} ] || exit 64

	fasdfasd ${1}.sha
	local p=$(pwd)
	local q=$(basename ${1})

	cd $(dirname ${1})
	${sah6} ./${q} > ${q}.sha
	csleep 1

	${sah6} -c ${q}.sha
	csleep 1

	e22_tyg ${q}.sha
	cd ${p}
}

#... joku päivä jos maistuisi selvittää tuo "bash function retuRn value"-juttu että onnnaako vai ei?

#testaapa esim e23_upgp testailun yhteydessä? vai tartteeko?
#function aqsp() {
#	dqb "aqsp ${1} ; "
#	[ -z "${1}" ] && exit 97
#	[ -s ${1} ] || exit 96
#	local rv=0
#
#	if [ -v gg ] ; then #else-haarat takaisin josqs, ehkä
#		if [ -s ${1}.sig ] ; then #eka ehto omalle rivilleen ja sit jhotain
#			if [ ! -z "${gg}" ] && [ -x ${gg} ] ; then
#				${gg} --verify ${1}.sig
#				rv=$?
#			fi
#		fi
#	fi
#
#	if [ -s ${1} ] && [ -x ${sah6} ] && [ ${rv} -eq 0 ] ; then
#		local p=$(pwd)
#		cd $(dirname ${1})
#
#		${sah6} -c ${CONF_hashfile} --ignore-missing
#		rv=$?
#		cd ${p}
#	else
#		rv=93
#	fi
#
#	dqb "rv= ${rv}"
#
#	#destroy() ?
#	if [ ${rv} -gt 0 ] ; then #toistaiseksi sqap() hoitamaan poistot
#		dqb "SMTHNG WENT WR09NG"
#		#${NKVD} ./*.deb
#		#${NKVD} ./${CONF_hashfile}*
#		#${NKVD} ./*.tar
#
#		destroy $(dirname ${1})
#	fi
#
#	dqb "aqsp  DONE"
#}

function e22_pre1() {
	dqb "e22_pre1( ${1} ; ${2} ; ${3}) "
	csleep 1

	[ -z "${1}" ] && exit 65
	[ -z "${2}" ] && exit 66
	[ -d ${1} ] || exit 111

	dqb "pars_ok"
	csleep 1

	${sco} -Rv _apt:root ${CONF_pkgdir}/partial/
	${scm} -Rv 700 ${CONF_pkgdir}/partial/

	local lefid=$(echo ${1} | tr -d -c 0-9a-zA-Z/) #entä cut?
	enforce_access $(whoami) ${lefid}

	csleep 1
	${scm} 0755 /etc/apt
	${scm} a+w /etc/apt/sources.list*
	part1 ${2} ${1}
	${scm} a-w /etc/apt/sources.list*
}

#TODO?:common_lib fktio jos ei nimeäisi linkkejä uudestaan jatkossa, mikjä fktio olikaan
#... e_e() ? vai dis() ?

function e22_pre2() {
	dqb "e22pre2 )))) ${1} ; ${2} ; ${3} ; ${4} )()))) "
	csleep 1

	[ -z "${1}" ] && exit 66
	[ -z "${2}" ] && exit 67

	#HUOM.tämän sekoilun piti olla lopetettu
	local par4=$(echo ${2} | tr -d -c 0-9)
	echo $?
	csleep 1

	[ -z "${par4}" ] && exit 89
	csleep 5
	#pedanttiuden nimissä tämmöisiä

	if [ -d /etc/resolv.conf ] ; then
		echo "D"
	else
		if [ -h /etc/resolv.conf ] ; then
			echo "-L"
		else
			[ -f /etc/resolv.conf ] || ${slinky} /etc/resolv.conf.${par4} /etc/resolv.conf
		fi
	fi

	ls -las /etc/resolv.*
	csleep 4

	if [ ! -v CONF_zzz ] ; then #pitäisikö olla pois kommenteista vai ei?
		${sifu} ${1}
		csleep 1
	fi

	${sco} -Rv _apt:root ${CONF_pkgdir}/partial/
	${scm} -Rv 700 ${CONF_pkgdir}/partial/
	${sag_u}

	dqb "pre2.done"
	csleep 1
}

function e22_cleanpkgs() {
	dqb "e22_cleanpkgs() ${1} )))))) "
	[ -z "${1}" ] && exit 53

	if [ -d ${1} ] ; then #destroy() ?
		${smr} ${1}/*.deb
		${smr} ${1}/${CONF_hashfile}*
		ls -las ${1}/*.deb | wc -l
	fi

	dqb "e22_cleanpkgs() DONE"
}

csleep 1

function e22_config1() {
	dqb "e22_config1( ${1} ( ${2} )"
	csleep 2

	[ -z "${1}" ] && exit 11
	[ -d ${1} ] || exit 22
	[ -z "${2}" ] && exit 11

	dqb "pars.ok"
	csleep 2

	local p=$(pwd)
	cd ${1}
	[ -f ${1}/${2} ] && mv ${1}/${2} ${1}/${2}.ÅLD

	#miten se $srat ja -v , saisiko toimimaan josqs?
	${sr0} --exclude "chromium*" --exclude "mozilla*" -jcvf ${2} ./xorg.conf* ./.config
	csleep 6

	[ -s ${2} ] || exit 99

	cd ${p}
	dqb "e22_config1()"
	csleep 5
}

#120426:vissiin menee kohteeseen fedi ja profs (mutta meneekö 1. mainittu myös juureen?)

function e22_settings() {
	dqb "e22_settings(e22_settings)( ${1} ;;; ${2} ()()"

	[ -z "${1}" ] && exit 11
	[ -d ${1} ] || exit 22
	[ -z "${2}" ] && exit 44
	[ -z "${3}" ] && exit 89

	if [ ! -x ${1}/${3} ] ; then
		echo "SHOU.LD exp3 p asgfd asgfd"
		exit 24
	fi

	.  ${1}/${3}
	[ -f ${1}/${2} ] && mv ${1}/${2} ${1}/${2}.ÅLD

	
	fasdfasd ./rnd
	dd if=/dev/random bs=6 count=1 > ./rnd
	${srat} -cvf ${1}/${2} ./rnd
	
	exp_prof ${1}/${2} default-esr
	[ -s ${1}/${2} ] || exit 32
	local t

	t=$(tar -tf ${1}/${2} | grep prefs.js | wc -l)
	dqb "FOUND PREFS: ${t}"
	[ ${t} -lt 1 ] && exit 27
}

function e22_home_pre() {
	dqb "home_pre()"
	[ -z "${1}" ] && exit 67
	[ -s ${1} ] || exit 68
	[ -z "${2}" ] && exit 69
	[ -d ${2} ] || exit 70
	[ -z "${3}" ] && exit 71
	[ -z "${4}" ] && exit 73
	[ -z "${5}" ] && exit 79

	dqb "paks_ok"
	csleep 1

	#TODO:ftioksi ao. if-blokki?
	if [ ${3} -eq 1 ] && [ -d ${2} ] ; then
		e22_config1 ~ ${4}
		${NKVD} ~/${5}		
		e22_settings ${2}/.. ${5} ${CONF_default_arhcive3}
	fi

	#291126:vissiin riittää tuo e_f()
	e_final
	
	#DONE?:pitäisi kai miettiä vähän, $d/$conf_dir2 alta ne .s tarkistuksien alaiseksi se kantava idea
	#e22_home() ja e22_z3() liittyisivät aiheeseen

	#291126:turha exclude jo? miten nykyään pitäisi mennä rajauksien?
	${scm} -R a+r ${CONF_DIR2}
	${sr0} --exclude "changedns*" --exclude "*.sh" -rvf ${1} ${CONF_DIR2}
	csleep 10

	#TODO:scm takaisinp kanssa (taisiis teatsua lähinnä)
	${scm} -R a-r ${CONF_DIR2}

	dqb "2ND GALF OF HOME_PRE"
	csleep 1

	#tämän kanssa vähitellen jotain?
	for t in $(find ~ -type f -name merd2.sh | head -n 1) ; do
		${sr0} -rvf ${1} ${t}
	done	

	#config.tar.bz2

	for t in $(find ~ -type f -name ${4} -or -name "xorg.conf*" ) ; do 
		${sr0} -rvf ${1} ${t}
	done

	dqb "home.pre.-donr"
	csleep 1
}

function e22_home() {
	dqb "e22_home()"

	[ -z "${1}" ] && exit 67
	[ -s ${1} ] || exit 68
	[ -z "${2}" ] && exit 69
	[ -d ${2} ] || exit 70
	[ -z "${3}" ] && exit 71

	dqb "pars_ok"
	csleep 1
	local f

	${sr0} -rvf ${1} ${2}/../${3}
	local t=$(${sr0} -tf ${1} | grep ${3} | wc -l)
	[ ${t} -lt 1 ] && exit 72
	csleep 1

	t=$(echo ${2} | tr -d -c 0-9a-zA-Z/ | cut -d / -f 1-5)
	${sr0} --exclude "*.deb" --exclude "*.conf" --exclude olds -rvf ${1} /home/stubby ${t}

	#180796: ${TARGET_TPX} käyttöön tähän? tartteeko?
	csleep 1

	dqb "e22_hoem_dnoe()"
	csleep 1
}

function luca() {
	dqb "luca()"
	[ -z "${1}" ] && exit 11
	[ -s ${1} ] || exit 12

	${sr0} -rvf ${1} /etc/timezone /etc/localtime

	local f
	for f in $(find /etc -type f -name "local*" -and -not -name "*.202*" ) ; do ${sr0} -rvf ${1} ${f} ; done
	[ ${debug} -eq 1 ] && ${sr0} -tf ${1} | grep local
}

#(meneekö rules.* kohteeseen useamman kerran? ehkä)

function e22_acol() {
	dqb "e22_acol(( ${1} (( ${2} ( ${3} ( ${4} )"
	csleep 2

	[ -z "${1}" ] && exit 1
	[ -s ${1} ] || exit 4 

	[ -z "${2}" ] && exit 2
	[ -z "${3}" ] && exit 3		
	[ -z "${4}" ] && exit 5

	dqb "PARS.OK"
	csleep 1

	${scm} 0555 /etc/iptables
	${scm} 0444 /etc/iptables/rules*
	${scm} 0444 /etc/default/rules*

	local f
	local ef
	local g

	for f in $(find /etc -type f -name "interfaces*" -and -not -name "*.202*" ) ; do 
		${sr0} -rvf ${1} ${f}
	done

	for f in $(${odio} find /etc -type f -name "rules*" -and -not -name "*.202*" ) ; do
		if [ -s ${f} ] && [ -r ${f} ] ; then
			${sr0} -rvf ${1} ${f}
		fi
	done

	luca ${1}
	other_horrors

	if [ -r /etc/iptables ] || [ -w /etc/iptables ] || [ -r /etc/iptables/rules.v4 ] ; then
		exit 112
	fi

	${scm} 0400 /etc/iptables/rules*
	${scm} 0400 /etc/default/rules*
	${sr0} -rvf ${1} /etc/default/net*

	case "${2}" in
		wlan0)
			${sr0} -rvf ${1} /etc/wpa_supplicant
			${sr0} -tf ${1} | grep wpa
		;;
		*)
		;;
	esac

	if [ ${3} -gt 0 ] ; then
		for f in $(find /etc -type f -name "stubby*" -and -not -name "*.202*" ) ; do ${sr0} -rf ${1} ${f} ; done
		for f in $(find /etc -type f -name "dns*" -and -not -name "*.202*" ) ; do ${sr0} -rf ${1} ${f} ; done
	fi

	ef=$(echo ${4} | tr -d -c 0-9)
	[ -v CONF_enforce ] || exit 99
	[ -v CONF_enforce_prefix ] || exit 101

	if  [ ${ef} -eq 1 ] ; then
		dqb "SMTHING"
	else
		${scm} -R a+r /etc/sudoers.d
		csleep 5

		${sr0} -rvf ${1} /etc/fstab /etc/sudoers.d/${CONF_enforce_prefix}*
		csleep 5

		${scm} 0440 /etc/sudoers.d/*
		${scm} 0750 /etc/sudoers.d
		#entä $sco?
		${odio} ls -las /etc/sudoers.d
		csleep 5		
	fi

	dqb "DONeW EITH THE CALOYTES:MAngET0"
	csleep 1
}

[ -v CONF_BASEURL ] || exit 6

function e22_pre_e() {
	dqb "e22_pre_e() ))) $@ )))))))("
	csleep 1

	worf ${2} 2
}

function e22_ext() {
	dqb ")))e22_ext ) ${1} ;;; ${2} ;;; ${3} ;;; ${5} ("

	[ -z "${1}" ] && exit 1
	[ -d ${1} ] && exit 59
	[ -f ${1} ] || exit 67
	[ -s ${1} ] || exit 2
	[ -w ${1} ] || exit 6
	[ -z "${2}" ] && exit 3
	[ -z "${3}" ] && exit 4
	[ -z "${4}" ] && exit 47
	[ -d ${4} ] && exit 53
	[ -f ${4} ] || exit 61

	dqb "paramz_ok"
	csleep 1

	local p
	local q	
	local r
	local st

	p=$(pwd)
	q=$(${mkt} -d)
	r=$(echo ${2} | cut -d '/' -f 1 | tr -d -c a-zA-Z)
	st=$(echo ${3} | tr -d -c 0-9)

#	[ ${debug} -eq 1 ] && pwd
#	dqb "st: ${st}"
	cd ${q}
#	pwd
#	csleep 5

	${tig} clone https://${CONF_BASEURL}/more_scripts.git
	[ $? -eq 0 ] || exit 66

	cd more_scripts/misc
	#echo $?
	#exit

	#findin kautta jatkossa (kts home_pre()) (VAIH:josq0 vähitellen?)
	#${svm} ~/Desktop/merd2.sh ~/Desktop/merd2.sh.ÅLD
	#${spc} merd2.sh ~/Desktop
	#... miski muuten pitää merd2 koskea tässä ja toisessa fktiossa?
	#
	#ls -las .
	#dqb "JUST BFOR ${fnid} "
	#csleep 6
	##fasdfasd ./etc

	for t in $(${fnid} ~ -type f -name merd2.sh | head -n 1) ; do
		${svm} ${t} ${t}.ÅLD
	done

	for t in $(${fnid} . -type f -name merd2.sh | head -n 1) ; do
		${spc} ${t} ~/Desktop
	done

	#csleep 2
	${spc} /etc/dhcp/dhclient.conf ./etc/dhcp/dhclient.conf.${st}
	#exit

	if [ ! -s ./etc/dhcp/dhclient.conf.1 ] ; then
		${spc} ./etc/dhcp/dhclient.conf.new ./etc/dhcp/dhclient.conf.1	
	fi

	${spc} /etc/resolv.conf ./etc/resolv.conf.${st}

	if [ ! -s ./etc/resolv.conf.1 ] ; then
		${spc} ./etc/resolv.conf.new ./etc/resolv.conf.1
	fi

#	#HUOM:"tar -c | tar -x" ILMAN -f saattaisi olla jyvä ieda sbin suhteen
#toimii nykyään vai ei?

	if [ -s /sbin/dhclient-script ] ; then
		#dhclient-kohtaan josqs muutoksia vai ei?
		[ -d ./sbin ] || ${smd}  ./sbin 
		${spc} /sbin/dhclient-script ./sbin/dhclient-script.${st}
	fi

	if [ ! -s ./sbin/dhclient-script.1 ] && [ -d ./sbin ] ; then
		${spc} ./sbin/dhclient-script.new ./sbin/dhclient-script.1
		ls -las ./sbin
	fi

	local c=0	

	if [ -f /etc/apt/sources.list ] ; then
		c=$(grep -v '#' /etc/apt/sources.list | grep 'http:'  | wc -l)

		if [ ${c} -lt 1 ] ; then
			${spc} /etc/apt/sources.list ./etc/apt/sources.list.${2}
		fi
	fi

	#exit
	${svm} ./etc/apt/sources.list ./etc/apt/sources.list.tmp
	${svm} ./etc/network/interfaces ./etc/network/interfaces.tmp
	${spc} /etc/network/interfaces ./etc/network/interfaces.${r}

#	dqb "BFR REQW"
#	csleep 1
#
#	#reqwreqw  ./etc
	${sco} -R root:root ./etc
	#findin kanssa parempi? entä reqwreqw? eivielä inakaan
	${scm} -R a-w ./etc
#
#	dqb "aftr reqw"
#	csleep 1

	fasdfasd ${1}
	ls -las ${1}
	csleep 5

	dqb "JUST BEFOPRE \\SINB()"
	csleep 5

	#tähänkö kaatui fktion suoritus? ehlöei
	if [ -d ./sbin ] ; then
		${sco} -R root:root ./sbin 
		${scm} -R a-w ./sbin
		${sr0} -rvf ${1} ./sbin
	fi

#	ls -las ${1}
#	csleep 10
#
#	dqb "SOON: ${sr0} -rvf ${1} ./etc"
#	csleep 5
#
	${sr0} -rvf ${1} ./etc
#	echo $?
#	csleep 10
#	local f

	c=$(${sr0} -tf ${1} | grep resolv.conf.${st} | wc -l)
	[ ${c} -gt 0 ] || exit 97
#	echo $?
#	
#	#DONE?:voisiko nämä kikkailut jo poistaa? "-not - name" siis
#	#DONE?:fnid() ?

	for f in $(${fnid} ./etc -type f ) ; do #-not -name "interfaces.*" -and -not -name "resolv.*"
		${sah6} ${f} >> ${4}
	done

	cd ${p}
	dqb "e22_ext() DONE"
	csleep 1
}

function cg_udp6() { 
	dqb " GENERIC REPLACEMENT FOR daud.lib.UPDP-6 ${1}"
	csleep 4

	[ -z "${1}" ] && exit 65
	[ -d ${1} ] || exit 66
	dqb "paramz 0k"
	csleep 1

	dqb "${1} :"
	[ ${debug} -eq 1 ] && ls -las ${1}/*.deb | wc -l
	csleep 2

	dqb "${pkgdir} :"
	[ ${debug} -eq 1 ] && ls -las ${CONF_pkgdir}/*.deb | wc -l
	csleep 2

	common_lib_tool ${1} reject_pkgs
	dqb "D0NE"
	csleep 1

	dqb " GENERIC REPLACEMENT FOR daud.lib.UPDP-6  DONE FOR NOW"
	csleep 4
}

function e22_ts() {
	dqb "e22_ts( ${1} ;; ${2} )"
	csleep 1

	[ -z "${1}" ] && exit 13
	[ -d ${1} ] || exit 14
	[ -w ${1} ] || exit 15
	[ -z "${2}" ] && exit 16
	[ -d ${2} ] || exit 17

	dqb "${svm} ${2}/*.deb ${1} IN 2 SECS"
	csleep 2

	${svm} ${2}/*.deb ${1}
	[ $? -eq 0 ] || exit 56

	fasdfasd ${1}/tim3stamp
	date > ${1}/tim3stamp
	cg_udp6 ${1}

	ls -las ${1}/*.deb
	csleep 2

	dqb "e22_ts() done"
}

function e22_arch() {
	dqb "e22_arch( ${1} )  ${2} ) ${3} ) ))) ) ("
	csleep 1

	[ -z "${1}" ] && exit 1
	[ -s ${1} ] || exit 11
	[ -d ${2} ] || exit 22
	[ -w ${2} ] || exit 44
	[ -z "${3}" ] && exit 53

	dqb "e22_a.pars maybe ok"
	csleep 1

	[ -v CONF_hashfile ] || exit 94
	[ -z "${CONF_hashfile}" ] && exit 95

	local p=$(pwd)
	local c=$(find ${2} -type f -name "*.deb" | wc -l)
	local q=${2}/${CONF_hashfile}

	if [ -f ${q} ] ; then #turha tarq?
		${NKVD} ${q}*
		csleep 1
	fi

	if [ ${c} -lt 1 ] ; then
		echo "N0 .deb - FIL35s UND3R ${2}"
		exit 52
	fi

	${scm} 0444 ${2}/*.deb
	fasdfasd ${q}
	fasdfasd ${q}.1
	[ ${debug} -eq 1 ] && ls -las ${q}*;sleep 3

	cd ${2}
	#jtnkn toisin jatkossa kuitenkin?
	#echo "TODO?:POLUT UUSIKSI e22_arch() ?" jatkossa sah ja muut saisivat paaremtriksi ./$distro/ ?
	#...esim cut on kEKdsitty jos ei muuta keksi , vaiko sqrot.sh muuttaminen mieluummin?

	${sah6} ./*.deb > ./${CONF_hashfile}
	csleep 1
	dqb "${CONF_hashfile}.1"

	for f in $(find . -type f -name "*pkgs*" | grep -v olds) ; do
		if [ ${3} -eq 1 ]; then
			dqb "SOON: ${sr0} -rvf ${1} ${f}"
			${sr0} -rvf ${1} ${f}
			csleep 1
		fi

		[ -s ./${f} ] && ${sah6} ${f} >> ./${CONF_hashfile}.1
		csleep 1
	done

	csleep 1

	for f in e.tar g.tar ; do
		dqb "sah6 ./${f}"
		[ -s ./${f} ] && ${sah6} ./${f} >> ./${CONF_hashfile}.1 # | grep -v ${t} 
	done

	[ ${debug} -eq 1 ] && cat ./${CONF_hashfile}.1
	csleep 2
	e22_tyg ./${CONF_hashfile}

	if [ -s ./${CONF_hashfile}.1 ] ; then #miski näin?
		e22_tyg ./${CONF_hashfile}.1
	else
		dqb "./${CONF_hashfile}.1 EMPTY"
		csleep 10
		exit
	fi

	psqa ./${CONF_hashfile}
	#TODO?:psqa():n paluuuarvon kanssa testailua vielä, että oikeasti dellitään jos x tai siis

	if [ $? -gt 0 ] ; then #destroy() ? tai siis...
		${NKVD} ./*.deb
		${NKVD} ./${CONF_hashfile}*
		${NKVD} ./*.tar
	else
		${sr0} -rf ${1} ./*.deb ./${CONF_hashfile}* ./tim3stamp
	fi

	cd ${p}
	dqb "E22_A_DONE"
	csleep 1
}

function e22_dblock() {
	dqb "e22_dblock(${1} , ${2} , ${3} , ${4} )))) "
	csleep 3

	[ -z "${1}" ] && exit 14
	[ -s ${1} ] || exit 15
	[ -z "${2}" ] && exit 11
	[ -d ${2} ] || exit 22
	[ -w ${2} ] || exit 23
	[ -z "${3}" ] && exit 33
	[ -d ${3} ] || exit 34
	#[ -w ${3} ] || exit 35 #tämän kanssa taas jotain, man bash...
	[ -z "${4}" ] && exit 37

	dqb ".PARS-OK"
	csleep 1

	[ ${debug} -eq 1 ] && pwd
	ls -la ${3}/*.deb | wc -l
	
	for s in ${PART175_LIST} ; do
		${sharpy} ${s}*
		${NKVD} ${3}/${s}*.deb
	done

	dqb "SHOULD: apt autoremove?"
	csleep 1

	ls -la ${3}/*.deb | wc -l
	dqb "JST BFTr TS()"
	csleep 1

	local t=$(echo ${2} | cut -d "/" -f 1-6)
	e22_ts ${t} ${3}
	dqb "JST B3F0R3 3NF0RC3"
	csleep 1
	
	enforce_access $(whoami) ${t}
	dqb "ENFORC1NG D0N3, arch() 15 N3XT"
	csleep 1

	e22_arch ${1} ${2} ${4}
	e22_cleanpkgs ${2}

	dqb "DBLOK DONE"
	csleep 1
}

#function aval0n() {
#	dqb  \$ {sharpy} libavahi \* #saattaa sotkea ?
#	dqb  \$ {NKVD} $ {CONF_pkgdir} / libavahi \* ?
#}

function e22_rpg() {
	dqb "R-P-G ${1} , ${2} , ${3}"
	[ -z "${1}" ] && exit 99
	[ -z "${2}" ] && exit 98	
	[ -s "${1}" ] || exit 97
	[ -d ${2} ] || exit 96
	exit 95

#	e22_cleanpkgs ${2}
#		
#	${smr} ${2}/f.tar
#	csleep 1
#		
#	#toimiiko tuo exclude? jos ei ni jotain tarttis tehrä
#	#... koko case pois käytöstä vaikka
#	
#	${sr0} --exclude "${CONF_hashfile}*" --exclude "*pkgs*" -C ${d} -xvf ${1}
#	[ $? -eq 0 ] && ${svm} ${1} ${1}.OLD
#	csleep 1
#
#	#... toimii vissiin mutta laitettu pois pelistä 241225 jokatapauksessa
#			
#	e22_arch ${1} ${2} ${4}
#	cd ${2}
#
#	#sotkee sittenkin liikaa?
#	#${sr0} -rvf ${1} ./accept_pkgs* ./reject_pkgs* ./pkgs_drop
#		
#	#for t in $(${sr0} -tf ${1}) ; do #fråm update2.sh
#	#	${sr0} -uvf  ${1} ${t}
#	#done
#		
#	exit
}

#HUOM. muistettava sitten muuttaaoleellinen komento jos skriptin päätteitä muuttelee
function e22_cde() {
	dqb "e22_cde()"
	
	[ -z "${1}" ] && exit 99
	[ -z "${2}" ] && exit 98
	[ -z "${3}" ] && exit 96
	[ -d "${2}" ] || exit 97
	[ -d "${3}" ] || exit 95

	cd ${2}
	fasdfasd ${1}
	[ ${debug} -eq 1 ] && ls -las ${1}*
	csleep 1

	${sr0} --exclude "*merd*" -jcvf ${1} ./*.sh ./pkgs_drop ./${3}/*.sh ./${3}/*pkgs*
}

function e22_z1() {
	dqb "e22_z1()) ${1} (()"
	[ -z "${1}" ] && exit 66
	dqb "pars ok"
	csleep 2

	${NKVD} ${1}.tmp
	${spc} ${1} ${1}.ÅLD
	${spc} ${1}.sig ${1}.sig.ÅLD
	${spc} ${1}.sha ${1}.sha.ÅLD

	csleep 1
	fasdfasd ${1}.tmp

	dqb "e22_z1() DONE"
	csleep 1
}

function e22_z2() {
	dqb "e22.z2((( ${1} ))(("
	[ -z "${1}" ] && exit 66

	#ekan parametrin kanssa lisää tarkistuksia?
	#.tmp tulisi kai olla olemassa ennenq reqw qtsutaan ... paitsi että mv myöhemmin
	#[ -s ${1} ] || exit 76

	dqb "par\$ 0k"
	csleep 1
	
	reqwreqw ${1}.tmp
	csleep 1

	${NKVD} ${1}.sig
	${NKVD} ${1}.sha
	${NKVD} ${1}
	csleep 1

	fasdfasd ${1}.sig
	fasdfasd ${1}.sha

	${svm} ${1}.tmp ${1}
	[ $? -eq 0 ] || exit
	csleep 1

	${sah6} --ignore-missing -c ${1}
	csleep 3
	e22_tyg ${1}
	${sah6} ${1} > ${1}.sha

	dqb "e22_z2.D0M3"
	csleep 1
}

function e22_z3() {
	dqb "e22_z3()((( ${1} (( ${2} ))))))))))) ${3} ;;;("

	#lisää trk mukaan?
	[ -z "${1}" ] && exit 66
	[ -s ${2} ] || exit 67
	[ -z "${3}" ] && exit 68

	csleep 1
	dqb "pars.ko"

	fasdfasd ${3}
	csleep 1

	if [ ! -s ${3} ] ; then
		${sr0} -tf ${2} | grep -v .tar | grep -v .deb > ${3}
		csleep 1
	fi

	${sr0} -rvf ${2} ${3}
	local t=$(dirname ${1})

	dqb "2ND HALF 0F Z3"
	csleep 1

	${scm} go-w ${t}/*
	${sco} -R 0:0 ${1}
	${scm} -R a+r ${t}/*

	${sr0} -rvf ${2} ${1}*
	${scm} go-r ${t}/*
	csleep 1

	dqb "3pxe K0"
}

#(josko exp2 voisi korvata "tar -T -cf":llä?)
echo "TODO:JOKO JO ntp-jutut kuntoon ?" #aftr2.bash saattoi liittyä
sleep 3

function e22_sarram() {
	dqb "e22_sarram() "
	#[ -z "${1}" ] && exit 1
	[ -s ${1} ] || exit 4 
	#[ -w ${1} ] || exit 9
	[ -z "${2}" ] && exit 11
	[ -z "${3}" ] && exit 13
	[ -s ${3} ] || exit 17

	dqb "pars_ok"
	csleep 1

	${sr0} -rf ${1} /etc/init.d/net*
	${sr0} -rf ${1} /etc/rcS.d/S*net*
	csleep 1
	local f

	dqb "XR0G"
	csleep 1
	#291126:pitäisiköhän tar olla mukana CB_LIST1:sessä?

	for f in $(${odio} find /etc -type f -name "xorg*" -and -not -name "*.202*" ) ; do
		${scm} a+r ${f}
		${sr0} -rvf ${1} ${f}
	done

	csleep 1
	#display_manager

	dqb "E ${2}"
	csleep 1

	for f in $(${odio} find /etc -type f -name "${2}*" -and -not -name "*.202*" ) ; do
		${scm} a+r ${f}
		#291126:TÄLLAISEN TURHAN JA HAITALLISEN KIKKAILUN VOISI VÄLTTÄÄ KUNMHAN VAIN SRAT TOIMISI!!! (liikaa tauhaa /e/s.d alla aiheuttaa?)
		${sr0} -rvf ${1} ${f}
		csleep 1

		${scm} go-r ${f}
	done

	${sr0} -rvf ${1} /etc/X11/default-display-manager
	#VAIH:jatkossa haetaan jostain muualta? ts kovolangoitettuja juttuja (glob mjat parempi?) vähemmäksi ($d0 parempi?)
	#DONE?:jotain kautta ne ./o/b/*.s - jutskat mukaan	
	#HUOM. /o/b/*.bash kanssa taas on juttuja, tunnetusti g_doit -> sss()

	for f in $(find ${d0} -type f -name "*pkgs*" -or -name "*.s" | grep -v OLD | grep -v old) ; do 
		${sah6} ${f} >> ${3}
	done

	if [ -x /usr/sbin/ntpd ] ; then
		for f in $(${odio} find /etc -type f -name "ntp*" ) ; do
			${sr0} -rvf ${1} ${f}
			${sah6} ${f} >> ${3}
		done

	fi

	other_horrors
	dqb "VON TCO"
	csleep 1
}

function e22_stu() { #jatkosäätöä josqs (gpg --clearsign -u $pubkeyid mukaan?)
	head -n 1 $1

	echo "base64 -d << FOE | tar -jxv"
	${sr0} -jc ${2} | base64
	echo "FOE"
}
