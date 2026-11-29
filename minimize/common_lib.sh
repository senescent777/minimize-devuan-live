#DONE?:distron arpominen $3 jos on, /etc/jotain muuten
#HUOM. -v - ongelmaan saattaa liittyä common_lib oikeudet pikemminkinq debug

#echo "DONE?:PITÄISI VARM ISTAA IHAN AIKUISTEN OIKEASTI ETTÄ ACCEPT-TILANTEESEEN EI PERKELE JÄÄDÄ!!!!!"
#sleep 2
#lienee jo 281126 hgoidettu sillä ehdolla että tlb.bash löytyy, ei-tyhjä ja ajolekpoinen

#... elikkäs jyrkempi meno tlb ja aft kanssa halt exitin sijaan
#, lisäksi netfilter-persistent starttaamaan inittabin kautta jos mahd
#rcs.d alla kuuluisi kai olla persisnent- ja networking. skriptien linkit  vain kerran kutakin?

#palautusarvo olisi tietysti kiva juttu
function guess_conf() {
	echo "guecc_conf ) ${1} ("

	local d00=$(pwd)
	local d02=$(cat /etc/devuan_version)
	local d01=${d00}/${d02}
	g_cfile=""

	if [ ! -z "${1}" ] ; then
		if [ -d ${d00}/${1} ] ; then
			d01=${d00}/${1}
		fi
	fi

	#tähän glob mjan "distro" asetus jos -d $d01 ?

	if [ -s ${d00}/$(whoami).conf ] ; then
		echo "ALT.C0NF1G (. ${d00}/$(whoami).con )"
		g_cfile=${d00}/$(whoami).conf
	else
		echo "ååå"

		if [ -d ${d01} ] && [ -s ${d01}/conf ] ; then
			echo ". ${d01}/conf"
			g_cfile=${d01}/conf
		else
			[ -v b ] || b="/"
			local a=$(${odio} find ${b} -type f -name "$(whoami).conf" | head -n 1)		
			#130926:mitenkähän mahtaa toimia tämä haara sqrot-ympäristössä? let's fnid out (lienee ok?)

			if [ ! -z "${a}" ] ; then
				if [ -s ${a} ] ; then
					g_cfile=${a}
				fi	
			fi
				
			[ $? -eq 0 ] || exit 57
			
			#TODO?:jatkossa nuo globaalit wttuun
			unset b
			unset a				
		fi
	fi

	. ${g_cfile}

	unset d00
	unset d01
	unset d02
}

#151125:lottoaminen voi mennä pieleenkin jos env!=default
guess_conf "${3}"

unset sco
unset scm
unset odio

function dqb() {
	[ ${debug} -eq 1 ] && echo ${1}
}

function csleep() {
	[ ${debug} -eq 1 ] && sleep ${1}
}

[ -v CONF_env ] || exit 99
#tyhjyydfen kristus myös?
[ -z "${CONF_env}" ] && exit 100
echo ${CONF_env}
sleep 4

case "${CONF_env}" in
	TOOR)
		odio=""

		function itni() {
			dqb "alt-itn1"
		}
	;;
	VED)
		odio=""
		[ -v CONF_testgris ] || exit 96

		function itni() {
			dqb "itn1-3"
			}
	;;
	*)
		function itni() {
			dqb "ITN1-2"

			odio=$(which sudo)
			[ y"${odio}" == "y" ] && exit 99 
			[ -x ${odio} ] || exit 100
		}
	;;
esac

itni
#echo "odio: ${odio} "
#sleep 9

function fix_sudo() {
	echo "ODioUS zIpF()"
	sleep 3

	sco=$(${odio} which chown)
	[ y"${sco}" == "y" ] && exit 98
	[ -x ${sco} ] || exit 97
	
	scm=$(${odio} which chmod)
	[ y"${scm}" == "y" ] && exit 96
	[ -x ${scm} ] || exit 95

	sco="${odio} ${sco} "
	scm="${odio} ${scm} "	

	if [ "${CONF_env}" == "DEFAULT" ] ; then #!VED jatkossa? vai kokonaan ehto pois?
		dqb "1NNERMöST"

		${sco} -R 0:0 /etc/sudoers.d
		${scm} 0440 /etc/sudoers.d/*
		${sco} -R 0:0 /etc/sudo*
		${scm} -R a-w /etc/sudo*

		dqb "POT. DANGEROUS PT 1"

		if [ -d /usr/lib/sudo ] ; then
			${sco} 0:0 /usr/lib/sudo/*
			${scm} -R a-w /usr/lib/sudo/*
			${scm} 0444 /usr/lib/sudo/sudoers.so
		fi

		dqb "fix_sud0.pt whåtever"
		${scm} 0750 /etc/sudoers.d
		${scm} 0440 /etc/sudoers.d/*
	fi
	
	[ ${debug} -eq 1 ] && ls -las /usr/bin/sudo*
	dqb "fix_sud0.d0n3"
}

function other_horrors() {
	dqb "other_horrors"
	
	if [ "${CONF_env}" == "DEFAULT" ] ; then #!VED jatkossa? tei ehto kokonaan pois? (TODO)
		dqb "hERBAL 5UFFER1NG"
	
		for f in $(${odio} find /etc -type f -name "rules.*" ) ; do
			${sco} -R root:root ${f}
			${scm} 0400 ${f}
		done

		${scm} 0550 /etc/iptables
		${sco} -R root:root /etc/iptables

		#170926:suattaapi olla että näillä main pykii jokin 
		#${scm} 0400 /etc/default/rules* kokeeksi jemmaan

		${scm} 0555 /etc/default
		${sco} -R root:root /etc/default

		echo $?
	fi

	dqb " DONE"
}

fix_sudo
other_horrors

function ocs() {
	dqb "ocs () () ((( ${1} "
	local tmp2
	tmp2=$(${odio} which ${1})

	if [ -z "${tmp2}" ] ; then
		dqb "KAKKA-HÄTÄ ${1} "

		#jospa ei näin kuitenkaan: [ "${CONF_env}" == "VED" ] || 
		exit 82
	fi

	if [ ! -x ${tmp2} ] ; then
		exit 77
	fi
}

#common_funcs ttee
function check_bin_0() {
	dqb "cb01"

	ocs dpkg
	ocs tar
	ocs shred

	unset sdi
	unset sr0
	unset srat
	unset sah6
	unset NKVD

	[ -v CONF_algo ] || exit 77

	#bissiin ei näin kuitenkaan
	[ -s /etc/resolv.conf ] || echo "MAYBE MUTILATETC.BASH?"

	case "${CONF_algo}" in
		sha256)
			sah6=$(${odio} which sha256sum)
			ocs sha256sum
		;;
		sha512)
			sah6=$(${odio} which sha512sum)
			ocs sha512sum
		;;
		*)
			exit 99
		;;
	esac

	sd0=$(${odio} which dpkg)	
	[ -v sd0 ] || exit 78
	[ -z "${sd0}" ] && exit 79
	[ -x ${sd0} ] || exit 77

	sr0=$(${odio} which tar)
	[ -v sr0 ] || exit 80
	[ -z "${sr0}" ] && exit 81
	[ -x ${sr0} ] || exit 76
	srat=${sr0}
	
	#HUOM. TOIMIIKO TÄMÄ KOHTA KUTEN PITÄÄ? KISTA?
	if [ ${debug} -eq 1 ] ; then
		srat="${srat} -v "
	fi

	slinky=$(${odio} which ln)
	slinky="${odio} ${slinky} -s "
	spc=$(${odio} which cp)
	svm=$(${odio} which mv)
	svm="${odio} ${svm} "

	spc="${odio} ${spc} "
	#tämmöisten kanssa kkana sitten koska check_bin_2

	whack=$(${odio} which pkill)
	whack="${odio} ${whack} --signal 9 "
	snt=$(${odio} which netstat)
	snt="${odio} ${snt} -tulpan "
	smr=$(${odio} which rm)	
	smr="${odio} ${smr} "

	NKVD=$(${odio} which shred)
	[ -z "${NKVD}" ] && exit 37
	NKVD="${odio} ${NKVD} -fu "

	PART175_LIST="avahi blu cups exim4 nfs network mdadm sane rpc lm-sensors dnsmasq stubby brltty openssh" #  ssh too soon

	#HUOM.YRITÄ SINÄKIN SAATANAN SIMPANSSI JA VITUN PUOLIAPINA KÄSITTÄÄ ETTÄ EI NÄIN 666!!!
	#sdi=$(${odio} which dpkg)
	#sdi="${odio} ${sdi} -i "

	#näille main jotain muutoksia?
	sifu=$(${odio} which ifup)
	sifd=$(${odio} which ifdown)
	
	sip=$(${odio} which ip)
	sip="${odio} ${sip} "
	smd=$(${odio} which mkdir)

	sca=$(${odio} which chattr)
	#käytössä?
	sca="${odio} ${sca}"
	
	mkt=$(${odio} which mktemp)
	tig=$(${odio} which git)

	gg=$(${odio} which gpg)
	gv=$(${odio} which gpgv)
	fnid=$(${odio} which find)
	fnid="${odio} ${fnid}"

	if [ -v distro ] ; then 
		dqb "DUSTRO OK"
	else
		distro=$(cat /etc/devuan_version)
	fi

	export LC_TIME
	export LANGUAGE
	export LC_ALL
	export LANG

	if [ "${CONF_env}" == "DEFAULT" ] ; then #!VED jatkossa?
		[ -v CONF_hashfile3 ] || exit 66
		[ -v CONF_DIR2 ] || exit 99

		if [ -d ${CONF_DIR2} ] ; then
			[ -s ${CONF_hashfile3} ] || echo "should exit 98" 
			[ -s ${CONF_hashfile3}.sig ] || echo "ahouls exit 99"
			[ -s ${CONF_hashfile3}.sha ] || echo "shoul.d ext1 8 97"
	
			${odio} ${sah6} -c ${CONF_hashfile3}.sha
			[ $? -gt 0 ] && echo "gh0uls 0f n1n1w3h"

			[ -z "${gg}" ] || ${gg} --verify ${CONF_hashfile3}.sig
			[ $? -gt 0 ] && echo "dhoulf exit 126"

			local p=$(pwd)
			cd /

			${odio} ${sah6} -c ${CONF_hashfile3}
			[ $? -gt 0 ] && echo "dhoulf exit 1234!!!"
			cd ${p}
		fi
	fi

	dqb "cb0 done"
}

check_bin_0

function jules() {
	other_horrors
	[ ${debug} -eq 1 ] && ${odio} ls -las /etc/iptables
}

function destroy() {
	[ -z "${1}" ] && exit 99
	[ -d ${1} ] || exit 98

	${NKVD} ${1}/*.deb
	${NKVD} ${1}/${CONF_hashfile}*
	${NKVD} ${1}/*.tar*
#
	dqb "(ESSENTIAL) CONTENTS OF ${1} DESTROYED"
}

function psqa() {
	dqb "c.Q () () () () ${1} ;;;"

	[ -z "${1}" ] && exit 97
	[ -d ${1} ] && exit 95 #tällainenkun nykyään trvitaan?
	[ -s ${1} ] || exit 96 #arpoo arpoo
	[ -r ${1} ] || exit 94 
	[ ${debug} -gt 0 ] && ls -las ${1}*

	#dpkg -V oli tässä josqs , [ -v ] takana

	if [ -v gg ] && [ -s ${1}.sig ] ; then
		dqb "))S))))( ${1} )"
	
		#pitäisikö testata dgdts-hmiston sisltöä tai .gnupg? pubring.kbx yli 32 tavua?
		if [ ! -z "${gg}" ] && [ -x ${gg} ] ; then
			dqb "${gg} --verify ${1}.sig "
			
			${gg} --verify ${1}.sig 

			if [ $? -eq 0 ] ; then
				dqb "KÖ"
			else
				dqb "SHOULD imp2 k \$dir !!!"
				destroy $(dirname ${1})				
				return 95 #jatk exit pois
			fi

			[ -f ${1}.1.sig ] && ${gg} --verify ${1}.1.sig			
		else
			dqb "COULD NOT VERIFY SIGNATURES"
		fi
	else
		dqb "Лаврентий Берия MADE .txt.sig DISAPPEAR"
	fi

	if [ -s ${1} ] && [ -x ${sah6} ] ; then
		dqb "R ${1} "
	
		local p=$(pwd)
		#mitä jos $1 == $(dirname $1) ??
		cd $(dirname ${1})
		${sah6} -c ${CONF_hashfile} --ignore-missing

		if [ $? -eq 0 ] ; then
			dqb "Q.KO"
		else
			dqb "SHOULD \${NKVD} ${1}/ \* .deb"
			destroy $(dirname ${1})
			return 94
		fi

		if [ -f ${1}.1 ] ; then
			${sah6} --ignore-missing -c ${CONF_hashfile}.1
		else
			echo "EILINRN PULLA 90 c"
			#HUOM.12726:hashfile.1 ei välttämättä saatavillA ennen f.tar purkua
			# joten suurta mölinää ei syytä laittaa käyntiin ennenq cefgh() ajettu (tai miteb lienee)
		fi
		
		cd ${p}
	else
		dqb "NO SUMS CAN BE CHECK3D FOR R3AQS0N 0R AN0TH3R"
		dqb "SHOULD \${NKVD} ${1} / \*.deb"

		destroy $(dirname ${1})
		return 93
	fi

	dqb " DONE WITH THE Q-FEVER () ;;;; (((((("	
}

#pikemminkin siellä $2-hmistossa käsin se sha-kstus?  ehkä ei kuitenkaan?
function common_pp3() {	
	dqb "(;;;) common_pp3 )))))) ${1} ) ${2} ))))))))))))) "

	[ -z "${1}" ] && exit 99
	[ -d ${1} ] || exit 101
	[ -z "${2}" ] && exit 98
	[ -d ${2} ] || exit 102

	[ ${debug} -eq 1 ] && pwd
	dqb "find ${1} -type f -name \* .deb"

	local q=$(find ${1} -type f -name "*.deb" | wc -l)
	local r=$(echo ${1} | cut -d "/" -f 1-5)

	[ -v CONF_hashfile ] || exit 103
	[ -z "${CONF_hashfile}" ] && exit 104

	if [ ${q} -lt 1 ] ; then
		${scm} a-wx ${r}/common_lib.sh
		#TODO?: $0 jatkossa? tai siis mihin osoittaa?
		#TODO:kirjaston_nimi -> Const?
	else
		psqa ${1}/${CONF_hashfile}

		#if [ $? -gt 0 ] ; then #17926:psqa() käskyttää destroy() virhetilanteissa joten tässä ei ihan pakko
		#	destroy ${1}
		#fi

		 if [ "${1}" != "${2}" ] ; then
			local s

			for s in $(grep -v '#' ${1}/${CONF_hashfile} | awk '{print $2}') ; do
				${svm} ${1}/${s} ${2}
			done

			#olisiko niin että kiukuttelut koskevat vain yhtä arjistoa?
			for s in $(grep -v '#' ${1}/${CONF_hashfile}.1 | grep -v drop | awk '{print $2}') ; do
				dqb " SHOULD ${spc} ${1}/${s} ${2}"
				${spc} ${1}/${s} ${2}
			done

			${spc} ${1}/${CONF_hashfile}* ${2}
			ls -las ${2}/${CONF_hashfile}*
			csleep 3
		fi
	fi

	dqb "COMMON_PP3-DONE()"
}

function efk1() {
	dqb "efk1 $@"
	${sdi} $@

	if [ $? -eq 0 ] ; then
		${NKVD} $@
	fi
}

#oleellinen fktio? voisiko cefg hoitaa kyuitenkin?= (DONE?)
#function efk2() {
#	dqb "efk2 )))))))) ${1} ))) ${2} )))))"
#	[ -z "${1}" ] && exit 96
#	#[ -f ${1} ] || exit 97 
#	[ -z "${2}" ] && exit 98
#	[ -d ${2} ] || exit 99
#	dqb "epk2.pars.ok"
#
#	if [ -s ${1} ] && [ -r ${1} ] ; then
#		${odio} ${sr0} -C ${2} -xf ${1}
#		dqb $?
#	else
#		dqb "WE NEED T0 TALK ABT ${1}"
#	fi
#
#	dqb "eqp oned"
#} #KKUUTTA PRKL

function fromtend() {
	dqb "FRöMTEND"
	[ -v sd0 ] || exit 99
	[ -z "${sd0}" ] && exit 98
	[ -x ${sd0} ] || exit 97

	export DEBIAN_FRONTEND=noninteractive

	##ehtoa joutanee viilata vielä, odio:n ei-tyhjyys voisi määrätä jatkossa (TODO)
	##if [ "${CONF_env}" != "TOOR" ] ; then
	#if [ "${CONF_env}" == "DEFAULT" ] ; then
	if [ ! -z "${odio}" ] ; then
		dqb "${odio} -E ${sd0} --force-confold -i $@"
		csleep 1
		${odio} -E ${sd0} --force-confold -i $@
	else
		${odio} ${sd0} --force-confold -i $@
	fi
}

function cefgh() {
	dqb "HGEFX ${1} ; ${2}"
	[ -z "${1}" ] && exit 66
	[ -d ${1} ] || exit 67
	#pitäisikö ${1}/f.tar olemassaolo trkistaa tässä?

	if [ -z "${gg}" ] ; then
		local p=$(pwd)
		cd ${1}
		dqb "SHOULD {sah6} -c ./e.tar HERE"

		if [ -s ./e.tar.sha ] ; then
			${sah6} -c ./e.tar.sha
			[ $? -eq 0 ] || ${NKVD} ./e.tar* #NKVD pois jatkossa?
		fi

		csleep 2
		${odio} ${sr0} -xf ./e.tar #srat?
		${NKVD} ./e.tar

		cd ${p}
	fi

	${odio} ${sr0} -C ${1} -xf ${1}/f.tar

	if [ $? -eq 0 ] && [ -x ${gg} ] ; then #-z mukaan?
		dqb "HGEFX.inner: SH0ULD ${NKVD} ${1}/f.tar SOON"
		${NKVD} ${1}/f.tar
	else
		echo "COULD NOT DESTROY   ${1}/f.tar  YET"
		[ -x ${gg} ] || echo "MATTI NUSSI9" 
	fi
}

function ten1() {
	dqb "TEM10 ) ${1} ;; ${2} ;; ${3} ("
	
	if [ "${CONF_env}" == "DEFAULT" ] ; then
		[ -z "${1}" ] && exit 56
	fi
	
	dqb "t1m10.pars.ok"
	csleep 1

	if [ "${1}" == "wlan0" ] ; then
		dqb "NOT REMOVING WPASUPPLICANT"
	else
		${sharpy} modem* wireless* 
		${sharpy} wpa*
		${sharpy} iw

		if [ ! -z "${2}" ] ; then
			if [ -d ${2} ] ; then
				${NKVD} ${2}/modem*
				${NKVD} ${2}/wireless*
				${NKVD} ${2}/wpa*
				${NKVD} ${2}/iw*
			fi
		fi
	fi 

	if [ "${1}" == "eth0:1" ] ; then
		${sharpy} isc-dchp*

		if [ ! -z "${2}" ] ; then
			if [ -d ${2} ] ; then
				${NKVD} ${2}/isc-dchp*
			fi
		fi
	fi

	dpkg -l wpa*
	dqb "TEN1 ENOD()"
}

function worf() {
	dqb "wotrf ) ${1} ) ${2} ))) ${3} ))"
	[ -z "${1}" ] && exit 76
	[ -z "${2}" ] && exit 75

	local t=$(echo ${1} | tr ',' '\040')
	local u
	local v

	for u in ${t} ; do
		case "${2}" in
			0)
				${sharpy} ${u}*
			;;
			1)
				efk1 ${3}/${u}*
			;;
			2)
				${shary} ${u}
			;;
		esac
	done
}

function wopr() {
	dqb "wpor ) ${1} ; ${2} ; ${3} ; )"
	local r=$(find ${1} -type f -name "${2}*.deb" )
	csleep 2

	for s in ${r} ; do
		case "${3}" in
			reject_pkgs)
				dqb "${NKVD} ${s}"
				${NKVD} ${s}
				dqb $?
				csleep 1
			;;
			accept_pkgs_1|accept_pkgs_2)
				efk1 ${s}
			;;
			*)
				exit 99
			;;
		esac
	done
}

function CB01() {
	dqb "common.lib.CB01( ${1} (( ${2} )"
	[ -z "${1}" ] && exit 99
	[ -d ${1} ] || exit 100
	[ -z "${2}" ] && exit 98
	[ -d ${2} ] || exit 102

#	if [ -s ${1}/g.tar ] ; then
#		#JOSPA KISTETTAISIIn g.tar ennen purq eikä sisällön purun jälkeen
#		#... tai ilman gpg:tä voi tehdä vain sha-trq ja sekin oikeastaan tapahtuu jo kutsuvassa koodissa
#		#... g.tar:in saisi kyllä listaan mukaan
#
#		#efk2 ${1}/g.tar /
#${odio} ${sr0} -C ${2} -xf ${1}
#		common_pp3 ${1} ${t}
#		${NKVD} ${1}/g.tar
#		exit 103
#	fi

	#common_pp3 ${1} ${2} #kuinkahan monta kertaa pitää tuo kistus ajaa, ennen CB0x-kutsuja jo...
	#toi v on HI aluts qts menn
	#HUOM. common_pp3() - kutsu takaisin jos kutsuvaan koodiin muutoksia kistuksiin liittyen

	worf ${E22_GI} 1 ${2}	
	dqb "iZOMVIE"
	
	gg=$(${odio} which gpg)
	gv=$(${odio} which gpgv)

	#TODO?: $0 käyttöön vai ei? riippuu mihin osoittaa
	[ -z "${gg}" ] && ${scm} a-wx ${1}/../common_lib.sh #$0 #josko näin kuitenkin?

	common_pp3 ${1} ${2}
	dqb "common.lib.CB01() DONE"
}

function message() {
	echo "INSTALLING NEW PACKAGES IN x SECS"
	echo "DO NOT xxx yyy"
	echo "... FOR POSITIVE ANSWER MAY BREAK THINGS"
}

#pitäisikö tämä fktio olla GU esittelyjen jälkeen?
function CB02() {
	dqb "CB02()"
	jules

	[ -z "${1}" ] && exit 99
	[ -d ${1} ] || exit 100
	
	[ "${CONF_env}" == "TOOR" ] && message
	local p

	dqb "JUST BVEFORE worf ${E22_GU} 1 ${1}"
	worf ${E22_GU} 1 ${1}	

	dqb "JUST AFTER worf ${E22_GU} 1 ${1}	"

	for p in ${E22_GV} ; do 
		fromtend ${1}/${p}*.deb
		[ $? -eq 0 ] && ${NKVD} ${1}/${p}*.deb
	done
	
	dqb "GYUV DONE, NXT:P2T"
	other_horrors
	
	ipt=$(${odio} which iptables)
	ip6t=$(${odio} which ip6tables)
	iptr=$(${odio} which iptables-restore)
	ip6tr=$(${odio} which ip6tables-restore)
	
	[ -z "${ipt}" ] && ${scm} a-wx $(pwd)/common_lib.sh #tai $0 ?
	dqb "CB02() D0.N3"
}

function check_binaries() {
	dqb "c0mm0n_lib.ch3ck_b1nar135 ( ${1} ; ${2} ) "	
	
	ipt=$(${odio} which iptables)
	iptr=$(${odio} which iptables-restore)
	ip6tr=$(${odio} which ip6tables-restore)

	dqb "cb.ipt: ${ipt}"
	csleep 6

	E22_GS="gcc-12-base,libgcc-s1,libc6" 	
	E22_GS="${E22_GS},libgmp10,libisl23,libmpfr6,libmpc3,libzstd1,zlib1g"
	E22_GS="${E22_GS},libstdc++6,libgomp1,cpp-12"

	#moni pak ttee nämä
	E23_GS="zlib1g,libreadline8,groff-base,libgdbm6,libpipeline1,libseccomp2,libaudit1,libselinux1,man-db,sudo"
	E22_GG="coreutils,libcurl3-gnutls,libexpat1,liberror-perl,libpcre2-8-0,git-man,git"
	
	E22_GM="libc6,libselinux1"
	E22_GM="${E22_GM},debianutils,debconf,liblocale-gettext-perl,libtext-charwidth-perl,libtext-iconv-perl,libtext-wrapi18n-perl" # nfs-common
	E22_GM="${E22_GM},debconf-i18n,libelf1,libbpf1" #zlib1,libc6
	E22_GM="${E22_GM},libmnl0,libxtables12" # oikeastaanm jo toisissakin jutussa mukana

	E22_GM="${E22_GM},libcom-err2,libk5crypto3,libkeyutils1,libkrb5support0,libssl3,libkrb5-3,libkrb5support0"
	E22_GM="${E22_GM},libmnl0,libatm1,libpcre2-8-0,libmd0,libgssapi-krb5-2"
	E22_GM="${E22_GM},libbsd0,libcap2,libcap2-bin,libdb5.3,libtirpc-common,libtirpc3,iproute2"

	E22_D="isc-dhcp-client,isc-dhcp-common"

	#19926:miten dhcp-jutut nykyään? peellinen if? TODO?:selvitä?
	[ "${CONF_iface}" == "eth0:1" ] || E22_GM="${E22_GM},${E22_D}"
	E22_GM="${E22_GM},libpam0g,libcrypt1,libaudit1,libpam-modules-bin,libpam-modules"

	E22_GM="${E22_GM},libbz2-1.0,libsemanage-common,libsemanage2,libsepol2,passwd,adduser,ifupdown"
	E22_GM="${E22_GM},libblkid1,libmount1,libsmartcols1,mount,net-tools"
	E22_GM="${E22_GM},libacl1,libattr1,libgmp10,coreutils"

	dqb "before 0c.s"
	local y="/sbin/ifup /sbin/ifdown apt-get apt ip netstat ${sd0} ${sr0} mount umount mkdir mktemp"
	
#281126:vielä tarpeellinen, varsinaisen remasterointi-repon skriptien takia
#... jospa siirtäisi aiempiin fktioihin tuon asettelun
	if [ "${CONF_env}" == "VED" ] ; then
		ipt="/usr/sbin/iptables"
		gg="/usr/bin/gpg"
		dqb "P1SSE"
	else
		dqb "SCHEISS3"
	fi
	
	dqb "ipt: ${ipt}"
	dqb "gg: ${gg}"
	csleep 6

	for x in ${y} ; do ocs ${x} ; done
	sdi="${odio} ${sd0} -i "
	E22_GI="libassuan0,libbz2-1.0,libc6,libgcrypt20,libgpg-error0,libreadline8,libsqlite3-0,gpgconf,zlib1g,gpg"

	E22_GT=""
	E22_GU=""

	#190926:tarpeellista täsäs GT:n kansa kikkailla dhcp kanssa jos e22_pre_e tekee jotain vastaavaa?

	if [ -v CONF_iface ] && [ ! -z "${CONF_iface}" ] ; then
		if [ "${CONF_iface}" != "eth0:1" ] ; then
			#E22_GT="${E22_D},"
			E22_GU="isc-dhcp,"
		fi
	fi

	E22_GT="${E22_GT}libip4tc2,libip6tc2,libxtables12,netbase,libmnl0"
	E22_GT="${E22_GT},libnetfilter-conntrack3,libnfnetlink0,libnftnl11,libnftables1,libedit2"
	E22_GT="${E22_GT},iptables,init-system-helpers" # iptables-persistent netfilter-persistent
	E22_GU="${E22_GU},libnfnet,libnetfilter,libxtables,libmnl,libnftnl,libnftables,libnl-3-200,libnl-route,libnl,nftables"
	E22_GV="libip iptables_ iptables-" # netfilter-persistent
	
	local t
	t=""
	
	#HUOM. gpg:n opistumis-ongelmalle voisi vähitellen keksiä ratkaisun prkl
	#HUOM.281126:ehkä kätevämpi laittaa CB0-blokkeihin lisäehto kuin tu o ocs/() viritys
	#... tai siis pitää tuo VED-ehto käytössä alempana
	if [ -z "${ipt}" ] || [ -z "${gg}" ] ; then
		[ -z "${1}" ] && exit 99
		[ -d ${1} ] || exit 102

		if [ -z "${2}" ] ; then
			t=$(${mkt} -d) 
		else
			t=${2}
		fi

		cefgh ${1}
		common_pp3 ${1} ${t}
		dqb "BF0R3 CVB0"
	fi
	
	if [ -z "${gg}" ] ; then
		CB01 ${1} ${t}
	fi
	
	if [ -z "${ipt}" ] ; then
		CB02 ${t}
	fi

	dqb "#jäölk ÄYÖYÄ SDDFSDSDGH t. Paska-Ankka"
	ls ${t}/*.deb | wc -l

	if [ "${CONF_env}" != "VED" ] ; then #281126:pois jo trq? no ei ihan vielä
		for x in iptables ip6tables iptables-restore ip6tables-restore gpg ; do ocs ${x} ; done
	fi

	#HUOM.30626:kts. pre_enforce() kommentit
	[ "${CONF_env}" == "TOOR" ] || CB_LIST1="$(${odio} which halt) $(${odio} which reboot) /usr/bin/which ${sifu} ${sifd}"
	dqb "second half of c_bin_1"
	
	#DONE?:josq0 vähitellen eka tarq pois?
	if [ -v CONF_iface ] ; then
		if [ ! -z "${CONF_iface}" ] ; then
			if [ "${CONF_iface}" != "eth0:1" ] ; then
				ocs dhclient
			fi
		fi
	fi

	sag=$(${odio} which apt-get)
	sa=$(${odio} which apt)

	som=$(${odio} which mount)
	uom=$(${odio} which umount)
	sifc=$(${odio} which ifconfig)

	dqb "b1nar135 0k"
}

function check_binaries2() {
	#oikeastaaan ei tämä fktio ota vastaamn param,,,
	dqb "c0mm0n_lib.ch3ck_b1nar135.2 ))) ${1} ; ${2} ((((((("

	[ -v sd0 ] || exit 66
	
	ipt="${odio} ${ipt} "
	ip6t="${odio} ${ip6t} "
	iptr="${odio} ${iptr} "
	ip6tr="${odio} ${ip6tr} "

	#TODO:shary:n kanssa muutoksia jatkossa? a-offline...
	sharpy="${odio} ${sag} remove --purge --yes "
	#HUOM. ${sag} oltava VIIMEISENÄ tai siis ao. kolmikosta
	shary="${odio} ${sag} --no-install-recommends reinstall --yes "
	sag_u="${odio} ${sag} update "
	sag="${odio} ${sag} "

	sa="${odio} ${sa} "
	asy="${odio} ${sa} autoremove --yes "
	fib="${odio} ${sa} --fix-broken install "

	sifu="${odio} ${sifu} "
	sifd="${odio} ${sifd} "

	INITRD=No
	export INITRD
	lftr="${smr} -rf /run/live/medium/live/initrd.img* "
	
	#30926.1.:muuttaako ehtoa joskus vai ei?
	#30926.2.:a-wx voi aiheuttaa joitain ongelmia pakettien asentelussa, sittenkin pois?
	if [ "${CONF_env}" != "VED" ] ; then
		${scm} a-wx /usr/sbin/update-initramfs
	fi

	srat="${odio} ${srat} "

	som="${odio} ${som} "
	uom="${odio} ${uom} "
	smd="${odio} ${smd} "

	dqb "b1nar135.2 0k.2" 
}

function sss() {
	dqb "sss ) ${1} ) ${2}"
	local f2
	local g2

	csleep 1

	[ -z "${1}" ] && exit 39
	[ -d ${1}/${CONF_DIR2} ] || exit 40
	[ -z "${2}" ] && exit 41
	[ -s ${2} ] || exit 42
	[ -r ${2} ] || exit 43

	#211126:polkuja joutaa viilata vielä
	g2=${1}/./${CONF_DIR2}

	#HUOM.281126:jos tämän kirjaston järjkestelisi uudelleen niin ei tarvitsisi erillistöä lib.s, "head -n" riittäisi
	${scm} a+r ${g2}/lib.s	
	${scm} a+r ${2}

	for f in $(find ${g2} -type f -name '*.s' -not -name 'lib.s') ; do
		dqb "MANGLING ${f} BEYOND RECQG"				
		f2=$(echo ${f} | cut -d '.' -f 2)
		${scm} a+r ${f}

		#151126:ehkä pystyisi kikkailemaan niinkin ettei tarvitse erillistä kirjastoa /o/b alla
		fasdfasd ${f2}.bash
		head -n 1 $0 > ${f2}.bash

		#JOKO JO???
		${odio} grep -v '#' ${2} >> ${f2}.bash
		${odio} grep -v '#' ${g2}/lib.s >> ${f2}.bash 
		${odio} grep -v '#' ${f} >> ${f2}.bash
		csleep 1

		${scm} a-rx ${f}
		#reqw?
		${scm} 0511 ${f2}.bash
	done

	csleep 1
	${scm} a-rx ${g2}/lib.s	

	dqb "sss ) ${1} done"
}

function TLA() {
	dqb "TLA.ipt :  ${ipt} "
	dqb "TLA.testgris : ${CONF_testgris}"
	
	#TODO:env-tarq, voisiko niitä karsia?
	if [ -z "${ipt}" ] || [ "${ipt}" == "${odio}" ] || [ "${CONF_env}" == "VED" ] ; then #oli ennen [ "${CONF_env}" == "TOOR" ]
		echo "5H0ULD-1N\$TALL-1PTABL35!!!"
	else
		[ -v CONF_DIR2 ] || exit 89	

		#koitapa päättää miten pitäisi mennä 
		#if [ "${CONF_env}" == "DEFAULT" ] && 
		if [ -d ${CONF_DIR2} ] ; then			
			dqb "JST B3F0R: ${odio} ${CONF_DIR2} / tlb.bash "
			csleep 5

			#g_doit mode 0 ja 1 pitäisi sallia
			#lisäksi sqroot-ympstössä pitäisi a) muokata tbls-säännölt b) tallentaa c( mahdollistaa netfilter.persistentin tekemä lataaminen
			[ -s ${CONF_DIR2}/tlb.bash ] || echo "SHOULD exit 99"
			${scm} 0511 ${CONF_DIR2}/tlb.bash

			#koituksella ilman param
			${odio} ${CONF_DIR2}/tlb.bash
		else
			dqb "NO SUCH THNG ADS: ${CONF_DIR2}"
		fi
	fi
}

#==================================================================

function mangle_s() {
	dqb " mangle_s( ${1} ( ${2} ( ${3} )"

	[ -z "${1}" ] && exit 44
	[ -x ${1} ] || exit 55
	[ -z "${2}" ] && exit 45
	[ -f ${2} ] || exit 54
	[ -z "${3}" ] && exit 65 #no nyt?

	[ -v CONF_algo ] || exit 98
	[ -z "${CONF_algo}" ] && exit 99 

	dqb "pars ok"

	local r=$(echo ${1} | tr -dc a-zA-Z0-9/._)
	local s=$(echo ${2} | tr -dc a-zA-Z0-9/_-)

	${scm} 0555 ${r}
	${sco} root:root ${r}

	local aa=$(echo ${3} | tr -dc a-zA-Z0-9 )
	r=$(${sah6} ${r})

	local ab=$(echo ${r} | awk '{print $1}' | tr -dc a-fA-F0-9)
	local ac=$(echo ${r} | awk '{print $2}' | tr -dc a-zA-Z0-9./_)	
	echo "${aa} ALL=NOPASSWD:${CONF_algo}:${ab} ${ac}" >> ${s} #{2} ennen
	dqb " mangle_s() done"
}

function dinf() {
	local g
	local t
	local frist=1

	echo -n "#" >> ${1} #toimiiko näin?
	echo -n " $(whoami)" | tr -dc a-zA-Z >> ${1}
	echo -n " localhost=NOPASSWD:" >> ${1}

	for g in $(${odio} find /sbin -type f -name "dhclient-script*" ) ; do
		if [ ${frist} -eq 1 ] ; then 
			frist=0
		else
			echo -n "," >> ${1}
		fi

		echo -n "${CONF_algo}:" >> ${1}
		t=$(${sah6} ${g} | awk '{print $1}' | tr -dc a-fA-F0-9) #RKK PRKL
		echo -n ${t} >> ${1}
	done

	echo " /sbin/dhclient-script" >> ${1}
	cat ${1}
	dqb "DINSDALE"
}

function fasdfasd() {
	dqb "fasdfasd ))) ${1} )))"
	#HUOM.ei-olemassaoleva tdstonnimi sallittava parametriksi
	[ -z "${1}" ] && exit 99

	${odio} touch ${1}
	${sco} $(whoami):$(whoami) ${1}
	${scm} 0644 ${1}
}

function reqwreqw() {
	[ -z "${1}" ] && exit 99
	[ -f ${1} ] || exit 100
	${sco} 0:0 ${1}
	${scm} a-w ${1}
}

function e_final() {
	dqb "Alm0st f1NAL"
	[ -v CONF_DIR2 ] || exit 99
	csleep 5

	if [ "${CONF_env}" == "DEFAULT" ] && [ -d ${CONF_DIR2} ] ; then 
		${scm} go-rw ${CONF_DIR2}/*
		${scm} 0400 ${CONF_DIR2}/*.sh
		${scm} 0511 ${CONF_DIR2}/*.bash
	fi

	${scm} 0755 /
	${sco} root:root /
	dqb "D+T"
	
	${scm} 0777 /tmp
	${sco} root:root /tmp

	#uutena 281126
	local p=$(pwd)
	cd /

	${scm} go+rx .
	${scm} go+rx ..
	${sco} 0:0 .
	${sco} 0:0 ..	
	cd ${p}

	#tekeekö o+t mitään merkittävää tässä vai ei? 221126 alettu kokeilemaan
	${scm} o+t /tmp

	#barm vuoksi lisätty 281126
	${sco} -R 0:0 /opt
	${scm} -R a-w /opt

	echo "SALA DE ANALIS CLINICOS ASD ASD 123"
	sleep 1
}

function e_h() {
	dqb "EH ((( ${1} ;; ((( ${2} ))(((((("
	[ -z "${1}" ] && exit 98
	[ -d ${2} ] || exit 99
	dqb "pars.ok"

	#221126;mennäänkö tänän kohtraabn?
	${sco} root:root /home
	${scm} 0755 /home
	
	ls -las /home
	csleep 5

	local f
	local c=$(grep ${1} /etc/passwd | wc -l)
	local m=0555

	if [ ${c} -gt 0 ] ; then
		${sco} -R ${1}:${1} ~
	fi

	${scm} 0755 ${2}
	dqb "FNID"
	
	for f in $(find ${2} -type d) ; do ${scm} 0755 ${f} ; done
	for f in $(find ${2} -type f) ; do ${scm} 0444 ${f} ; done
	dqb "ETH TAOG FO EHT HTOA)("

	for f in $(find ${2} -type f -name "*.sh" ) ; do ${scm} ${m} ${f} ; done
	dqb "${CONF_DIR2} SOON"
	csleep 6

	if [ "${CONF_env}" == "DEFAULT" ] && [ -d ${CONF_DIR2} ] ; then	#tänään näin
		if [ -d ${2}${CONF_DIR2} ] ; then
			${sco} -R root:root ${2}${CONF_DIR2}
			#TODO:ao, rivi uusicksi vähitellen
			${scm} 0400 ${2}${CONF_DIR2}/*
			${scm} 0511 ${2}${CONF_DIR2}/*.bash
		fi
	fi

	dqb "EH DONE"
}

function mangle2() {
	[ -z  "${1}" ] && exit 99

	if [ -f ${1} ] ; then
		${scm} o-rwx ${1}
		${sco} root:root ${1}
	fi
}

#251126:pitäisikö tämäkin debugata?
function e_e() {
	fix_sudo
	for f in $(find /etc/sudoers.d/ -type f) ; do mangle2 ${f} ; done

	for f in $(find /etc -name "sudo*" -type f | grep -v log) ; do
		mangle2 ${f}
	done

	other_horrors
	${scm} 0755 /etc
	${sco} -R root:root /etc

	dqb "VAIH:voisi välillä testailla miten wpasupplicant nykyään , esim-konf jostain jnpp"
	csleep 6

	${scm} 0555 /etc/network
	${scm} 0444 /etc/network/*

	for f in $(find /etc/network -type d ) ; do ${scm} 0555 ${f} ; done

	local f
	local c
	f=$(date +%F)

	[ -f /sbin/dhclient-script.${f} ] || ${spc} /sbin/dhclient-script /sbin/dhclient-script.${f}

	#221126:pitäisikö trq olla toisessa järjestyksessä?
	if [ -f /etc/resolv.conf.${f} ] ; then
		dqb "SADF SADF SADFS ASDGH"
	else
		if [ -h /etc/resolv.conf ] ; then
			c=$(find /etc -type f -name "resolv.conf.*" -size +10c | wc -l )

			if [ ${c} -gt 0 ] ; then 
				${smr} /etc/resolv.conf
			fi
		else
			${svm} /etc/resolv.conf /etc/resolv.conf.${f}
		fi
	fi

	[ ${debug} -eq 1 ] && ls -las /etc/resolv.*

	${sco} -R root:root /etc/wpa_supplicant
	${scm} -R a-w /etc/wpa_supplicant

	for f in $(${odio} find /etc -type f -name "rules.*" ) ; do
		${sco} -R root:root ${f}
		${scm} 0400 ${f}
	done
}

function e_v() {
	dqb "e_v()"
	${sco} -R root:root /sbin
	${scm} -R 0755 /sbin
	dqb "e_V_2 IN 1 SECS"

	${sco} root:root /var
	${scm} 0755 /var
	${sco} root:staff /var/local
	${sco} root:mail /var/mail
	${sco} -R man:man /var/cache/man
	${scm} -R 0755 /var/cache/man
}

function enforce_access() {
	dqb "common_lib.enforce_access(${1} , ${2} ))))))"
	[ -z "${1}" ] && exit 67
	[ -z "${2}" ] && exit 68
	
	dqb "pars.ok"
	csleep 5

	e_e
	e_v
	e_h ${1} ${2}
	e_final
	jules

	[ ${debug} -eq 1 ] && ${odio} ls -las /etc/iptables;sleep 2
	dqb "3NF0RC D0N3"
}

#tavoitetila dokumentoituna: https://www.devuan.org/os/packages
#kts myös https://github.com/topics/sources-list

function part1_5() {
	dqb "part1_5()"

	[ -z "${1}" ] && exit 66
	[ -z "${2}" ] && exit 67
	[ -d ${2} ] || exit 68

	dqb "part1_5().pasr.ko"
	local t
	t=$(echo ${1} | cut -d "/" -f 1)

	if [ ! -s /etc/apt/sources.list.${t} ] ; then
		dqb "S3RV1CE F0R A VCANT C0FF1N"
		[ -v mkt ] || exit 99
		[ -z "${mkt}" ] && exit 98

		local h
		h=$(${mkt} -d)
		[ $? -eq 0 ] || exit 97

		if [ ! -s /etc/apt/sources.list.tmp ] ; then	
			dqb "MUST MUTILATE sources.list FOR SEXUAL PURPOSES"
			csleep 1
			touch ${h}/sources.list.tmp
			local b

			#tai jos repon paikalle jkn proxy?
			if [ "${CONF_env}" == "TOOR" ] && [ -v CONF_alt_root ] ; then
				b="deb file://${2}"
			else
				b="deb https://REPOSITORY/merged"
			fi

			for x in DISTRO DISTRO-updates DISTRO-security ; do
				echo "${b} ${x} main" >> ${h}/sources.list.tmp
			done
		else
			${svm} /etc/apt/sources.list.tmp ${h}
			fasdfasd ${h}/sources.list.tmp
		fi

		dqb "p1.5.2"
		local tdmc

		tdmc="sed -i 's/DISTRO/${t}/g'"
		echo "${tdmc} ${h}/sources.list.tmp" | bash -s

		if [ ! -z "${CONF_pkgsrv}" ] ; then
			tdmc="sed -i 's/REPOSITORY/${CONF_pkgsrv}/g'" #RKK PRKL
			echo "${tdmc} ${h}/sources.list.tmp" | bash -s
		fi

		${svm} ${h}/sources.list.tmp /etc/apt/sources.list.${t}

		dqb "finally"
	fi

	${sco} -R root:root /etc/apt
	${scm} -R a-w /etc/apt/
	[ ${debug} -eq 1 ] && ls -las /etc/apt

	dqb "p1.5 done"
}

function part1() {
	dqb "()()() PART1 ${1} , ${2} ()()()()() "
	[ -z "${1}" ] && exit 66
	[ -z "${2}" ] && exit 67
	[ -d ${2} ] || exit 68

	dqb "man date;man hwclock; sudo date --set | sudo hwclock --set --date if necessary"

	[ -v ipt ] || dqb "SHOULD exit 96"
	local c
	local g
	local t

	g=$(date +%F)
	t=$(echo ${1} | cut -d '/' -f 1 | tr -dc a-z) 

	if [ -f /etc/apt/sources.list ] ; then
		c=$(grep -v '#' /etc/apt/sources.list | grep 'http:' | wc -l) #RKK PRKL

		if [ ${c} -gt 0 ] ; then #ehtona pikemminkin https: poissaolo?
			${svm} /etc/apt/sources.list /etc/apt/sources.list.${g}
		fi
	fi

	#alt_root-kohta voi muuttuA jos jos/qn alkaa a-offLInen kanssa säätää
	if [ "${CONF_env}" == "TOOR" ] && [ -v CONF_alt_root ] ; then
		part1_5 ${t} ${CONF_alt_root}/${t}
	else
		part1_5 ${t} ${2}
	fi

	if [ ! -f /etc/apt/sources.list ] ; then
		if [ -s /etc/apt/sources.list.${t} ] && [ -r /etc/apt/sources.list.${t} ] ; then
			${slinky} /etc/apt/sources.list.${t} /etc/apt/sources.list
		fi
	fi

	[ ${debug} -eq 1 ] && cat /etc/apt/sources.list

	${sco} -R root:root /etc/apt
	${scm} -R a-w /etc/apt/
	dqb "FOUR-LEGGED WH0R3"
}

function part2() {
	dqb "PART2.5.1 ( $1 , $2 , $3 ((("
	csleep 1

	[ -z "${1}" ] && exit 55
	[ -z "${2}" ] && exit 56
	
	#hycä näin?
	if [ "${CONF_env}" == "DEFAULT" ] ; then
		[ -z "${3}" ] && exit 75
	fi
	
	dqb "PARS_OK"
	csleep 1

	if [ ${1} -eq 1 ] ; then
		dqb "pHGHGUYFLIHLYGLUYROI mglwafh..."
		${lftr}
		${fib}

		#261026:blu-jutut jo ok?
		for s in ${PART175_LIST} ; do 
			dqb "processing ${s}"
			${sharpy} ${s}*
			echo $?
		done

		dpkg -l blu*

		${lftr}
		${sharpy} libblu* libcupsfilters* libgphoto*
		${lftr}
		
		#josko vielä pkexec:istä ajo-oik poisto? vai riittäisikö sharpy?
		${sharpy} pkexec po*
		${lftr}

		${sharpy} python3-cups
		${lftr}
		
		#010826:senrosit laukaisivat purkkavirityksen?	
		#${sharpy} lm-sensors 

		#dqb "JUST BEFORE ten1 ${3}"	#280926:kokeeksi kommentoitu pois tästä, hyvä niin?
		#ten1 ${3}
	fi

	dqb "PART2.5.2 )))))( $1 , $2"
	${lftr}

	if [ ! -z "${ipt}" ] ; then
		jules
		local t

		t=$(echo ${2} | tr -d -c 0-9)
		[ -v CONF_DIR2 ] || exit 99

		#ved vai default?
		if [  "${CONF_env}" == "DEFAULT" ] && [ -d ${CONF_DIR2} ] ; then
			${odio} ${CONF_DIR2}/tlb.bash ${t}
		fi
	fi

	if [ ${debug} -eq 1 ] ; then
		${snt}
	fi

	dqb "PART2.5 d0ne"
}

function common_lib_tool() {
	dqb "common_lib_tool( ${1}  ; ${2} )))) "
	[ -d ${1} ] || exit 66
	[ -z "${2}" ] && exit 67

	if [ ! -s ${1}/${2} ] ; then
		dqb "SHOULD COMPLAIN ABT MISSing f ILE"
		sleep 16
	fi

	dqb "WLL STRT PRC3551NG TGTs NW"
	csleep 2
	local q

	for q in $(grep -v "#" ${1}/${2}) ; do
		dqb "outer; ${q}"

		if [ "${2}" != "pkgs_drop" ] ; then
			wopr ${1} ${q} ${2}

			if [ ${debug} -eq 1 ] ; then
				ls -las ${1}/${q}* | wc -l
			fi
		else
			dqb "SOON: wofr ) ${q} 0 ) "
			worf ${q} 0
			t2p_filler
		fi
	done

	csleep 1
	dqb "t00l DONE"
}

echo "#VAIH:muista myös a-offline, pp3-sdi-välille muutoksia"

function part3() {
	dqb "))() part3 ${1} ,((()()()()()( ${2} (((((((("

	[ -z "${1}" ] && exit 99
	[ -d ${1} ] || exit 103
	#alla 2. param. kanssa riittävät trq?

	dqb "PARAMS_OK"

	local n15=0
	local t=""

	if [ -z "${2}" ] ; then
		t=$(${mkt} -d)
		n15=$(find ${1} -type f -name "*.deb" | wc -l)
	else
		t=${2} #jotain mankelointia mukaan?
		common_pp3 ${t} ${t} #toimisiko näin?
		n15=$(find ${2} -type f -name "*.deb" | wc -l)
	fi
	
	if [ ${n15} -lt 1 ] ; then
		cefgh ${1}
		#common_pp3 ${1} ${t}
	fi

	jules

	#if [ ! -x /usr/bin/apt-offline ] ; then
		common_pp3 ${1} ${t} #tämä kai pois jatkossa?
		dqb "AL-fPGA"

		#tämän tulisi poistella ei-toivotut .deb ennen asennusta 
		common_lib_tool ${t} reject_pkgs
		dqb "B3T4"
		
		#tässä kohtaa edelleen urputusta?
		efk1 ${t}/gcc-12-base*.deb ${t}/libgcc-s1*.deb ${t}/libc6*.deb
		dqb "LAcKK.a"

		worf ${E22_GS} 1 ${t}	
		dqb "önEGA-VGA RA"

		#tässä kohtaa jokin johti äksän poistoon (toiv ei enää)
		common_lib_tool ${t} accept_pkgs_1
		common_lib_tool ${t} accept_pkgs_2
	#fi

	echo "g4RP D0NE"
	ls -las ${1}/*.tar

#	efk1 ${t}/lib*.deb #HUOM.SAATANAN TONTTU EI SE NÄIN MENE 666
#	[ $? -eq 0 ] || echo "SHOULD exit 66"

#
#	efk1 ${t}/*.deb #HUOM.SAATANAN TONTTU EI SE NÄIN MENE 666
#	[ $? -eq 0 ] || echo "SHOULD exit 67"	

	local f
	for f in $(find ${t} -name "lib*.deb" ) ; do ${sdi} ${f} ; done

	if [ $? -eq  0 ] ; then
               dqb "part3.1 ok"
               ${NKVD} ${t}/lib*.deb
	else
               exit 66
	fi

	dqb "LIBS DONE"
	for f in $(find ${t} -name "*.deb" ) ; do ${sdi} ${f} ; done

	if [ $? -eq  0 ] ; then
		dqb "part3.2 ok"
		${NKVD} ${t}/*.deb
	else
	       	exit 67
 	fi

	[ -f ${1}/${CONF_hashfile} ] && ${NKVD} ${1}/${CONF_hashfile}*	
	other_horrors
}

function process_lib() {
	dqb "PORCESS LIB ) ${1}"
	csleep 1
	[ -z "${1}" ] && exit 66
	
	if [ -x "${gg}" ] && [ -s ${1}/lib.sh.sig ] ; then
		dqb "SHOULD ${gg} --verify ${1}/lib.sh.sig ? "
		${gg} --verify ${1}/lib.sh.sig
		[ $? -eq 0 ] || echo "SHOULD HALT AND CATCH FIRE NOW"
	fi
	
	if [ -d ${1} ] && [ -x ${1}/lib.sh ] ; then
		. ${1}/lib.sh
	else
		fallback
	fi

	dqb "JSUT BFORE CKEH_BIN 1"

	check_binaries ${1} ${2}
	[ $? -eq 0 ] || dqb "SHOULD exit 67"
	
	check_binaries2
	[ $? -eq 0 ] || dqb "SHOULD exit 68 också"

	TLA
	dqb "common.process_lib.done()"
}

function gpo() {
	dqb "GPO"
	local prevopt
	local opt
	prevopt=""

	if [ $# -lt 1 ] ; then
		echo "$0 -h"
	fi

	for opt in $@ ; do
		case ${opt} in	
			-v|--v)
				debug=1
			;;
			-h|--h)
				usage
				exit
			;;
		esac

		parse_opts_1 ${opt}
		parse_opts_2 ${prevopt} ${opt}
		prevopt=${opt}
	done
}

#https://stackoverflow.com/questions/16988427/calling-one-bash-script-from-another-script-passing-it-arguments-with-quotes-and
gpo "$@"

#function cptp2() { #KKUUTTA PRKL
#	dqb "rot.c tp2 ${1}, ${2}, ${3}"
#
#	[ -z "${1}" ] && exit 99
#	[ -d ${1} ] || exit 97
#
#	dqb "cptp2:pars ok"
#
#	#tr-kikkailu tässä ei niitä parhaimpia ideoita 
#	local t
#	t=$(echo ${1} | cut -d "/" -f 1-5 | tr -d -c 0-9a-zA-Z/.)
#
#	if [ -f ${t}/common_lib.sh ] ; then
#		#onkohan tuossa kistuksessa pointtia?
#		if [ -s ${t}/common_lib.sh.sig ] && [ ! -z "${gg}" ] ; then
#			${gg} --verify ${t}/common_lib.sh.sig 
#			[ $? -eq 0 ] || echo "SHOULD HALT AND CATCH FIRE NOW"
#		fi
#
#		if [ -x ${t}/common_lib.sh ] ; then
#			enforce_access $(whoami) ${t}
#		
#			dqb "TRO: running mutilatetc.bash maY be necessary now to fix some things"
#		else
#			dqb "n s 3x3cutabl3 as ${t}/common_lib.sh, needed 2 3nf0rc3 some things  "
#		fi
#		
#	fi
#
#
#	if [ -d ${t} ] ; then
#		dqb "HAIL2 TH3 TH13F"
#
#		${scm} 0755 ${t}
#		${scm} 0555 ${t}/*.sh
#		${scm} 0444 ${t}/conf*
#		${scm} 0444 ${t}/*.deb
#
#	fi
#
#	[ ${debug} -eq 1 ] && ls -las ${1}
#	dqb "ALL DONE"
#}
