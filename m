Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OFFST-0003Gp-LP
	for mharc-grub-devel@gnu.org; Thu, 20 May 2010 19:47:21 -0400
Received: from [140.186.70.92] (port=44195 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OFFSQ-0003Gk-R2
	for grub-devel@gnu.org; Thu, 20 May 2010 19:47:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OFFSO-0004AP-CB
	for grub-devel@gnu.org; Thu, 20 May 2010 19:47:18 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:64449)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OFFSO-0004AL-4q
	for grub-devel@gnu.org; Thu, 20 May 2010 19:47:16 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o4KNlCDD022117
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 20 May 2010 23:47:14 GMT
Received: from acsmt354.oracle.com (acsmt354.oracle.com [141.146.40.154])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o4K9fMOu016863
	for <grub-devel@gnu.org>; Thu, 20 May 2010 23:47:11 GMT
Received: from abhmt004.oracle.com by acsmt355.oracle.com
	with ESMTP id 255815101274399141; Thu, 20 May 2010 16:45:41 -0700
Received: from kasha (/10.1.48.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 20 May 2010 16:45:40 -0700
Date: Thu, 20 May 2010 16:45:01 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <AANLkTinJBFqnIcHO7YKOMm-bWu0XoTxHlbIIp53AnAaK@mail.gmail.com>
Message-ID: <alpine.GSO.2.00.1005201644430.102552@oretfbsg.ybpny>
References: <AANLkTinJBFqnIcHO7YKOMm-bWu0XoTxHlbIIp53AnAaK@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Auth-Type: Internal IP
X-Source-IP: acsinet15.oracle.com [141.146.126.227]
X-CT-RefId: str=0001.0A090206.4BF5CA02.00E1:SCFMA922111,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: update-grub & Xen boot stanza generation
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 20 May 2010 23:47:20 -0000


  What is this 'dummy=dummy' on the multiboot line?

  --S

Quoting Bruce Edge, who wrote the following on Thu, 20 May 2010:

> Hi
> Apologies in advance if this is already in the works.
>
> I wanted to provide an etc/grub.d rule for generating boot stanzas for Xen
> based systems such that it would end up in the upstream grub release.
> If this conforms to the appropriate conventions, could someone possibly add
> it ?
>
> It's basically a copy of etc/grub.d/10_linux and adds checks for dom0
> capable kernels. I picked "09_" as I assumed that one would want to default
> to the Xen boot entry, but that may be a matter of some debate.
>
> Thanks
>
> -Bruce
>
>
> #!/bin/bash -e
> #===============================================================================
> #
> #          FILE:  09_xen
> #
> #         USAGE:  update-grub ... with this in /etc/grub.d
> #
> #   DESCRIPTION: Generate grub2 boot stanza for Xen systems
> #                               Xen boot entries are automatically added to
> grub.cfg
> #                               The 09-... name prefix puts the Xen boot
> entries before
> #                               the linux kernel entries
> #
> #       OPTIONS:  ---
> #  REQUIREMENTS:  --- grub2, Xen hypervisor
> #          BUGS:  --- probably
> #         NOTES:  --- Copied from 10_linux with a few hacks to make ir work
> for Xen.
> #                                       Incorporated suggestions to only do
> this for valid dom0 kernels
> #        AUTHOR:  Bruce Edge (BRE), bruce.edge@lsi.com
> #       COMPANY:  LSI
> #       VERSION:  1.0
> #       CREATED:  05/19/2010 02:32:34 PM PDT
> #      REVISION:  ---
> #===============================================================================
>
> prefix=/usr
> exec_prefix=${prefix}
> libdir=${exec_prefix}/lib
> . ${libdir}/grub/update-grub_lib
>
> if [ "x${GRUB_DISTRIBUTOR}" = "x" ] ; then
>  OS=GNU/Linux
> else
>  OS="${GRUB_DISTRIBUTOR}"
> fi
>
> # Source grub defaults
> . /etc/default/grub
>
> # loop-AES arranges things so that /dev/loop/X can be our root device, but
> # the initrds that Linux uses don't like that.
> case ${GRUB_DEVICE} in
>  /dev/loop/*|/dev/loop[0-9])
>    GRUB_DEVICE=`losetup ${GRUB_DEVICE} | sed -e
> "s/^[^(]*(\([^)]\+\)).*/\1/"`
>  ;;
> esac
>
> if [ "x${GRUB_DEVICE_UUID}" = "x" ] || [ "x${GRUB_DISABLE_LINUX_UUID}" =
> "xtrue" ] \
>    || ! test -e "/dev/disk/by-uuid/${GRUB_DEVICE_UUID}" ; then
>  LINUX_ROOT_DEVICE=${GRUB_DEVICE}
> else
>  LINUX_ROOT_DEVICE=UUID=${GRUB_DEVICE_UUID}
> fi
>
> test_gt ()
> {
>  local a=`echo $1 | sed -e
> "s,.*/vmlinu[zx]-,,g;s/[._-]\(pre\|rc\|test\|git\|old\)/~\1/g"`
>  local b=`echo $2 | sed -e
> "s,.*/vmlinu[zx]-,,g;s/[._-]\(pre\|rc\|test\|git\|old\)/~\1/g"`
>  if [ "x$b" = "x" ] ; then
>    return 0
>  fi
>  dpkg --compare-versions "$a" gt "$b"
>  return $?
> }
>
> find_latest ()
> {
>  local a=""
>  for i in $@ ; do
>    if test_gt "$i" "$a" ; then
>      a="$i"
>    fi
>  done
>  echo "$a"
> }
>
> list=`for i in /boot/vmlinu[xz]-* /vmlinu[xz]-* ; do
>        if grub_file_is_not_garbage "$i" && grep -q 'DOM0=y'
> ${i/vmlinu[xz]/config} ; then echo -n "$i " ; fi
>      done`
>
> while [ "x$list" != "x" ] ; do
>  linux=`find_latest $list`
>  echo "Found linux image: $linux" >&2
>  basename=`basename $linux`
>  dirname=`dirname $linux`
>  rel_dirname=`make_system_path_relative_to_its_root $dirname`
>  version=`echo $basename | sed -e "s,^[^0-9]*-,,g"`
>  alt_version=`echo $version | sed -e "s,\.old$,,g"`
>  linux_root_device_thisversion="${LINUX_ROOT_DEVICE}"
>
>  initrd=
>  for i in "initrd.img-${version}" "initrd-${version}.img" \
>           "initrd.img-${alt_version}" "initrd-${alt_version}.img"; do
>    if test -e "${dirname}/${i}" ; then
>      initrd="$i"
>      break
>    fi
>  done
>  if test -n "${initrd}" ; then
>    echo "Found initrd image: ${dirname}/${initrd}" >&2
>  else
>    # "UUID=" magic is parsed by initrds.  Since there's no initrd, it can't
> work here.
>    linux_root_device_thisversion=${GRUB_DEVICE}
>  fi
>
>  cat << EOF
>  insmod lvm
>  set root=(system-dom0_0)
> menuentry "Xen ${OS}, linux ${version}" {
>        multiboot dummy=dummy /boot/xen.gz $GRUB_CMDLINE_XEN_DEFAULT
>        module ${rel_dirname}/${basename}
> root=${linux_root_device_thisversion} $GRUB_CMDLINE_LINUX_DEFAULT
> EOF
>  if test -n "${initrd}" ; then
>    cat << EOF
>        module ${rel_dirname}/${initrd} ${rel_dirname}/${initrd}
> EOF
>  fi
>  cat << EOF
> }
> EOF
>
>  list=`echo $list | tr ' ' '\n' | grep -vx $linux | tr '\n' ' '`
> done
>

