#!/bin/bash
mode=2

#190926:pääsisiköhän jatkossa noista d,d0,distro-mjista eroon jtnkn? tai yhteistoiminta guess_conf kanssa?
distro=$(cat /etc/devuan_version)
d0=$(pwd)
[ -z "${distro}" ] && exit 6
debug=0 #1
d=${d0}/${distro} 

#020426:uudelleen_nimeäminen josqs tämän hmiston tdstoille?

function parse_opts_1() {
	if [ -d ${d0}/${1} ] ; then #18926:tekeekö tällä haaralla mitään nykyään?
		dqb "asdfasd.asdfgh"
	else
		case  "${1}" in
			0|1|2)
				mode=${1}
			;;
			*)
			;;
		esac
	fi
}

function parse_opts_2() {
	dqb "g_doit.qwertupoy 1 2"
}

function fallback() {
	exit 111
}

CONF_lib=common_lib.sh
[ -v CONF_lib ] || exit 38
[ -z "${CONF_lib}" ] && exit 39

if [ -x ${d0}/${CONF_lib} ] ; then
	. ${d0}/${CONF_lib}
else
	[ ${debug} -gt 0 ] && ls -las ${d0}
	exit 55
fi

[ $? -gt 0 ] && exit 56

function dis() {
	dqb "sid $1 ;; $2 ((((("
	[ -z "${1}" ] && exit 44
	[ -z "${2}" ] && echo "SHOULD exit 45"

	dqb "ko.srap"
	csleep 1

	${scm} 0755 /etc/network
	${sco} -R root:root /etc/network
	${scm} a+r /etc/network/*

	#tämän ei kai ptäöis i koskea linkkeihin
	if [ -f /etc/network/interfaces ] ; then
		if [ ! -h /etc/network/interfaces ] ; then
			${svm} /etc/network/interfaces /etc/network/interfaces.$(date +%F)
		fi	
	fi

	local t
	t=$(echo ${1} | cut -d '/' -f 1 | tr -d -c a-zA-Z) #KK PKL

	if [ -f /etc/network/interfaces.${t} ] ; then
		${slinky} /etc/network/interfaces.${t} /etc/network/interfaces
		echo $?		
		csleep 1
	fi

	${scm} 0555 /etc/network
	[  ${debug} -eq 1 ] && ls -las /etc/network
	csleep 1

	#TEHTY:selvitä mikä kolmesta puolestaan rikkoo dbusin , eka ei, toinen kyllä, kolmas ei, sysctl ei
	dqb "aftr.int.faces"
	
	if [ ! -z "${2}" ] ; then
		[ -z "${sifd}" ] && sifd=/sbin/ifdown

		dqb "${odio} ${sifd} ${2}"	
		[ -z "${sifd}" ] || ${odio} ${sifd} ${2}
		csleep 1
	
		#011126:ao. komento taas käyttöön?
		#${odio} ${sifd} -a
		csleep 1

		#tämmöiselle riville jos saisi fktion tyyliin dqb ja csleep
		[ ${debug} -eq 1 ] && ${sifc};sleep 1

		${sip} link set ${2} down
		[ $? -eq 0 ] || echo "PROBLEMS WITH NETWORK CONNECTION"
	fi
	
	${odio} sysctl -p
	csleep 1
	dqb "d1s.d0n3"
}

function part0() {
	dqb "part0)))( ${1} ;; ${2})(((((("
	[ -z "${1}" ] && exit 76
	
	if [ "${CONF_env}" == "DEFAULT" ] ; then
		[ -z "${2}" ] && exit 78
	fi
	
	dqb "pars.ok"
	csleep 2

	dis ${1} ${2}
	local s
	dqb "смерть шпионам"

	#ehkä nuo komennot jotain tekevät mutta xfce4-session näkyy edelleen pgrepillä
	#vielä 11/26?

	xfconf-query -c xfce4-session -p /startup/ssh-agent/enabled -n -t bool -s false
	xfconf-query -c xfce4-session -p /startup/gpg-agent/enabled -n -t bool -s false
	${whack} ssh-agent*

	for s in ${PART175_LIST} ; do
		dqb ${s}
		#HUOM.271125:saisiko tällä tyylillä myös slimin sammutettua? saa, mutta...
		#miten 11/26?

		for t in $(find /etc/init.d -name "${s}*" ) ; do
			${odio} ${t} stop
			csleep 1
			${scm} a-wx ${t} #uutena
			csleep 1
		done

		${whack} ${s}*
		csleep 1
	done

	${whack} nm-applet
	${snt}
}

#150326:miten /proc/cmdline:n lokaaliasetukset vs /e/d/l ja tämän ao. kikkareen jutut
#HUOM.to state the obvious:roottina tätä skriptiä ajettaessa salakalan vaihto menee vähän pielöeen
function el_loco() {
	dqb "el_loco ))${1} ; ${2}((((("
	csleep 1

	if [ ${1} -gt 0 ] ; then
		${smr} /etc/timezone
		${smr} /etc/localtime
		${odio} dpkg-reconfigure locales
		${odio} dpkg-reconfigure tzdata
	#else
	#	${odio} locale-gen #tilapäisesti jemmaan koska kestää
	fi

	if [ ${2} -lt 1 ] ; then
		${svm} /etc/default/locale /etc/default/locale.ÅLD
		fasdfasd /etc/default/locale
		csleep 1

		#TODO?:pitäisi kai kutsuvassa koodissa huomioida LCF666 vs env vs /e/d/locale
		#.. siis onko huomioitu kunnolla 3 eri lähdettä asetuksille vaiko ei?

		env | grep LC >> /etc/default/locale
		env | grep LAN >> /etc/default/locale

		[ ${debug} -eq 1 ] && tail -n 10 /etc/default/locale
		csleep 1

		cat /etc/timezone
		csleep 1
		reqwreqw /etc/default/locale
	fi

	export LC_TIME
	export LANGUAGE
	export LC_ALL

	if [ ${debug} -gt 0 ] ; then
		env | grep LC
		env | grep LAN
	fi
}

function adieu() {
#	pidetäänpä nämä jutut kommenteissa sitä varten että sattuukin vitsemaan
#
#	${odio} usermod -G devuan,cdrom,floppy,audio,dip,video,plugdev,netdev,tty devuan #,input tämä vai tty?
#	groups #ryhmiin kuulumisen muutokset eivät tapahtune ennen uloskirjautumista?
#	#140126:aiemmin oli scm ennen usermod, lieneekö järjestyksellä merkitystä
#
#	${scm} g+rw /dev/tty0
#	ls -las /dev/tty?
#	#väärä tapa pakottaa uudelleen_kirjautuminen?
	${whack} xfce4-session
}

#=====================================PART0=========================================================
pkgcache=$(${mkt} -d)
#mitä jos iface puuttuu konffista? part0 suoritus pyshtynee? tekisikö jotain vei ei?
part0 ${distro} ${CONF_iface}
process_lib ${d} ${pkgcache}

#==================================PART 1============================================================
[ -v CONF_enforce ] || exit 99
[ -v CONF_enforce_prefix ] || exit 102

if [ -s ~/xorg.conf.new ] ; then
	if [ ! -s /etc/X11/xorg.conf ] ; then
		${spc} ~/xorg.conf.new /etc/X11/xorg.conf
		reqwreqw /etc/X11/xorg.conf
	fi
fi

function pre_enforce() {
	dqb "pre em_force ) ${1} ; ${2} ( "
	[ -v mkt ] || exit 99
	[ -z "${1}" ] && exit 98
	[ -d ${1} ] || exit 97

	#VAIH:muiden param tarq?
	[ -z "${2}" ] && exit 96
	[ -s ${2} ] || exit 95
	[ -r ${2} ] || exit 95

	dqb "pars_ok"
	csleep 1

	local q
	local f
	local g

	[ -v CONF_enforce_prefix ] || exit 99
	q=$(${mkt} ${CONF_enforce_prefix}-XXXX)

	#satunnainen tauhka (/e/s.d alaisena) tdston_nimenä? toimivuus riippuu tauhkasta, "man 5 sudoers"
	csleep 1

	fasdfasd ${q}
	[ ${debug} -eq 1 ] && ls -las ${q}
	csleep 1
	[ -f ${q} ] || exit 33

	#...ved kanssa lista kai ok, vitseeko TOOR oikeastaan listaa lainkaan?

	#parempi jos vain sanoisi ryhmän mihin pitää kuulua että x
	if [ "${CONF_env}" == "VED" ] ; then
		g="devuan"
	else
		g=$(whoami) # | tr -dc a-zA-Z0-9 ) vissiin tämä haara vpoi kusta?
	fi

	for f in ${CB_LIST1} ; do 
		mangle_s ${f} ${q} ${g}
	done

	dqb "BFOR3 testgris"
	csleep 1
	#HUOM:$1/o/b alainen sisältö yulisi tietenkin kistaa ennen kopsailua, check_bin hoitaa jälkikäteen?
	[ -v CONF_DIR2 ] || exit 79

	#onko nyt hyvin tuon hmiston kanssa?
		if [ ! -d ${CONF_DIR2} ] ; then
			${smd} ${CONF_DIR2}
			[ $? -eq 0 ] || ${odio} ${smd} ${CONF_DIR2}
		fi

		

	e_final

	# "semmoinen juttu" 
	if [ "${CONF_env}" == "DEFAULT" ] && [ -d ${CONF_DIR2} ] ; then
		#281126:tripla-s oli aiemmin ennen e_final() - kutsua
		sss ${1} ${2} #VAIH:jälk glob pois 

		for f in $(${odio} find ${CONF_DIR2} -type f -name "*.bash" ) ; do
			mangle_s ${f} ${q} ${g}
		done
	fi

	csleep 1

	if [ -s ${q} ] ; then
		csleep 1
		reqwreqw ${q}
		${scm} 0440 ${q}

		${svm} ${q} /etc/sudoers.d
		CB_LIST1=""
		unset CB_LIST1
	fi

	q=$(${mkt} ${CONF_enforce_prefix}3-XXXX)

	fasdfasd ${q}
	dinf ${q}
	reqwreqw ${q}
	${scm} 0440 ${q}
	${svm} ${q} /etc/sudoers.d

	dqb "semtex"
	local c4=0

	if [ -v CONF_dir ] ; then
		c4=$(grep ${CONF_dir} /etc/fstab | wc -l)
	else
		exit 99
	fi

	if [ ${c4} -lt 1 ] ; then #tämä blokki vs setup2.bash vastaava kohta...
		fasdfasd /etc/fstab

		${odio} echo "/dev/disk/by-uuid/${CONF_part0} ${CONF_dir} auto nosuid,noexec,noauto,user 0 2" >> /etc/fstab
		csleep 1

		reqwreqw /etc/fstab
		csleep 1

		[ ${debug} -eq 1 ] && cat /etc/fstab
		csleep 1
	fi

	dqb "pre_enforce() done"
	csleep 1
}

#tarviiko dev-env kanssa ajaa pre_e ? no ehkä sen CB_LIST:in takia, JOS meinaa omegan josqs ajaa
#... toisaalta taas g_doit sudotus-jutut hoidetaan toisessa skriptissä

#TODO?:CONF_enforce_prefix käytttöön? findin kautta siis?
if [ -s /etc/sudoers.d/meshuqqah ] || [ "${CONF_env}" == "TOOR" ] || [ ${CONF_enforce} -eq 0 ] ; then
	dqb "BYPASSING pre_enforce()"
else 
	pre_enforce ${d0} ${g_cfile}
fi

#281126:parempi ottaa pois kommenteista koska purettavat paketit voivat paskoa oikeyudet ja omistajat
#i#f [ "${CONF_env}" != "DEFAULT" ] ; then
#	dqb "BYPASSING enforce_access()"
#else 
	enforce_access $(whoami) ${d0}
#fi

#190926:miksi tarvfitsikaan 2 åaram? kts part1_5
part1 ${distro} ${d}
[ ${mode} -eq 0 ] && exit

echo "#260626:alla tuo mv menee pieleen jos ajetaan root-tunnuksella tämän skripti , tee jotain (VAIH)"
sleep 1
${snt}

if [ "${CONF_env}" != "VED" ] ; then
	${svm} ${d0}/1c0ns/*.desktop ~/Desktop
fi

#===================================================PART 2===================================
c14=1
c13=0

if [ ${mode} -gt 1 ] ; then
	#nollasta ei ttisi välittää koska exit aiempana
	if [ -v LCF666 ] ; then
		c13=$(env | grep LC_TIME | grep ${LCF666} | wc -l)
		 #barm vuoksi näin
		[ $c13 -gt 0 ] && c14=0
	fi
fi

el_loco ${c14} ${c13}
#=========================================================================================

#260626:passwd kanssa menee vähän mettään jos root-tunnuksella ajelllaan, tekisikö jotain ?
if [ ${mode} -eq 1 ] || [ ${CONF_changepw} -eq 1 ] ; then
	dqb "JUST VFORE MTILATE"
	csleep 5
	${odio} ${CONF_DIR2}/mutilatetc.bash ${CONF_dnsm}

	${odio} passwd

	if [ $? -eq 0 ] ; then
		passwd
	fi

	if [ $? -eq 0 ] ; then
		adieu
		#HUOM. tässä ei tte exit jos myöhemmin joka tap
	fi

	#ennen vai jälkeen adieu?
	if [ "${CONF_env}" == "VED" ] ; then
		#... aka "hands off"
		${sco} 0:0 ${d0}/*.conf
		${scm} 0444 ${d0}/*.conf
		#${sca} +ui ${d0}/*.conf

		${sco} 0:0 ${0}
		${scm} 0444 ${0}
		#${sca} +ui ${0}
	fi

	exit
fi

pre_part2

if [ "${CONF_env}" == "DEFAULT" ] ; then
	c14=$(find ${d} -name "*.deb" | wc -l)
	[ ${c14} -gt 0 ] || CONF_removepkgs=0
fi

#miten tuo 3. parametri? tarpeellinen nykyään?
part2 ${CONF_removepkgs} ${CONF_dnsm} ${CONF_iface}
[ ${CONF_removepkgs} -eq 1  ] && ten1 ${CONF_iface} #280926:kokeeksi näin päin (ennen part2() ...)

#===================================================PART 3===========================================================
message
part3 ${d} ${pkgcache}

other_horrors
dqb "AFTER THE HORROR"

if [ "${CONF_env}" == "DEFAULT" ] ; then
	${scm} 0555 ${d0}/${CONF_lib}
	${d0}/import2.sh r ${d0} -v
	echo $?
fi

dqb "PR0F IMPORT DONE?"
csleep 3

jules
${asy}
e_final
e_h $(whoami) ${d0}

${sco} 0:0 ${CONF_DIR2}/*
${scm} 0400 ${CONF_hashfile3}*

#011126:1 ajokerta ei nykyään riitä? tai siis jos mode ykkösellä tehtäisiin jatqssa (VAIH)
#281126:missä tilanteissa mutilatetc tarttee ajaa? riittäisikö default_encv?

if [ -x ${CONF_DIR2}/mutilatetc.bash ] && [ -v CONF_dnsm ] && [ "${CONF_env}" != "TOOR" ] ; then
	dqb "JUST VFORE MTILATE"
	csleep 5

	${odio} ${CONF_DIR2}/mutilatetc.bash ${CONF_dnsm}
else
	echo "NOTHING LEFT TO MUTILATE"
fi

#ifup nykyään muuttelee tables-sääntöjä yhdellä jekulla joten ei erikseen tte käskyttää...
#VAIH:Const tuohon alle?
${sipt} -L
${scm} 0555 ${d0}/${CONF_lib}
${scm} a-wx $0

#tämä saattaa laukaista pakettien poistelun
${fib}

#===================================================PART 4(final)==========================================================
if [ ${mode} -eq 2 ] ; then
	adieu
	exit 
fi
