#!/bin/bash
debug=0
distro=$(cat /etc/devuan_version)
d0=$(pwd)
d=${d0}/${distro}
mode=-2
tgtfile=""
gbk=0

function usage() {
	echo "$0 <mode> <tgtfile> [ -v] [-p] "
	echo "mode:"
	echo "f: makes archive of .deb-Files"
	echo "q: makes archive contaihing firefox profile"
	echo "c: is sq-Chroot-env-related option"
	echo "p: Pulls \${CONF_default_archive3} from somewhere?"
}

function parse_opts_1() {
	dqb "x3.popts1 ${1} "

	case "${1}" in
		-p)
			#if [ ${gbk} -lt 1 ] ; then
				gbk=1
			#fi
		;;
		*)
			#tämä voisi olla myös parse_opts_2:sessa?
			if [ "${mode}" == "-2" ] ; then
				mode=${1}
			fi
		;;
	esac
}

CONF_lib=common_lib.sh
[ -v CONF_lib ] || exit 38
[ -z "${CONF_lib}" ] && exit 39

function parse_opts_2() {
	if [ -z "${tgtfile}" ] ; then
		if [ "${2}" != "-v" ] ; then			
			tgtfile=${2}
		fi
	fi
}

if [ -x ${d0}/${CONF_lib} ] ; then
	. ${d0}/${CONF_lib}
else
	exit 5
fi

[ -z "${distro}" ] && exit 6
process_lib ${d}

if [ -x ${d0}/e/e22.sh ] ; then
	.  ${d0}/e/e22.sh
	.  ${d0}/e/e23.sh
else
	echo "NO BACKEND FOUND"
	exit 58
fi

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

if [ "${mode}" == "s" ] ; then
	[ -d ${tgtfile} ] || exit 98
	e22_stu $0 ${tgtfile} 
	exit
fi

[ -d ${tgtfile} ] && exit 99 #P.V.H.H
[ "${mode}" == "rp" ] || e22_hdr ${tgtfile}
[ -v CONF_iface ] && ${sifd} ${CONF_iface}

case "${mode}" in
	rp)
		#TODO?:näille main muutoksia? esim mitä?
		[ -s "${tgtfile}" ] || exit 67
		[ -r "${tgtfile}" ] || exit 68

		e22_cleanpkgs ${d}
		e22_cleanpkgs ${CONF_pkgdir}

		c=$(tar -tf ${tgtfile} | grep f.tar | grep -v '.sha' | head -n 1)
		t=/

		if [ ! -z "${c}" ] ; then
			#TODO?:tämän kanssa jotain? mitä?	
			if [ -v CONF_testgris ] && [ -d ${CONF_testgris} ] ; then
				t=${CONF_testgris} 
			fi

			${srat} --exclude "${CONF_hashfile}*" --exclude "*pkgs*" -C ${t} -xvf ${tgtfile}
		fi

		csleep 2
		${srat} --exclude "${CONF_hashfile}*" --exclude "*pkgs*" -C ${d} -xvf ${d}/f.tar
		csleep 2

		[ $? -eq 0 ] || exit 99
		${svm} ${d}/f.tar ${d}/f.tar.OLD
		csleep 2
	
		e22_arch ${d}/f.tar ${d} ${gbk}

		if [ ! -z "${c}" ] ; then
			cd ${t}
			${srat} -uvf ${tgtfile} ${c}
			${srat} -uvf ${tgtfile} ${c}.sha
		fi
	;;
	f) #mitenkähän toimii nykyään?
		t=$(echo ${d} | cut -d "/" -f 1-5 | tr -d -c 0-9a-zA-Z/.)
		enforce_access $(whoami) ${t}
		e22_arch ${tgtfile} ${d} ${gbk}
	;;
	q)
		#131026:profiilijuttuihin muutoksia ffoxin uuden version takia vai ei?
		[ -v CONF_default_arhcive ] || exit 33
		[ -v CONF_default_arhcive2 ] || exit 34
		[ -v CONF_default_arhcive3 ] || exit 35

		e23_qrs ${tgtfile} ${d0} ${CONF_default_arhcive2} ${CONF_default_arhcive} ${CONF_default_arhcive3}
	;;
	c)
		#note to self:tämän tuotos ei sitten riitä muuttamaan kaikkia tarpeellisia juttuja squash-hmiston alaisuudessa
		#TODO:jospa välillä koklaisi "exp2 3" tuotoksia sqrootissa siis
		#CONF_enforce ehkä liittyy jotenkin johonkin?

		e22_cde ${tgtfile} ${d0} ${distro}
	
		#HUOM. EI NÄIN KOSKA e22_cde() NYKYINEN SISÄLTÖ
		#bzip2 -c -z ${tgtfile}.tmp > ${tgtfile}
	;;
	p)
		[ -v CONF_default_arhcive3 ] || exit 66
		csleep 1

		if [ ! -v CONF_zzz ] ; then
			[ -v CONF_iface ] && ${sifu} ${CONF_iface}
		fi

		e23_profs ${tgtfile} ${d0} ${CONF_default_arhcive3}	
	;;
	-h)
		usage
	;;
#	b)
#		#230326:tekee jo jotain, vielä sietää miettiä onko siinä pointtia mitä tekee
#		for f in $(find ${d0} -type f -name "*lib.sh") ; do
#			e22_ftr ${f}
#		done
#	;;
#	*)
#		cont=1
#	;;
esac

e22_ftr ${tgtfile}
