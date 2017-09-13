Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dsBby-00020P-80
	for mharc-grub-devel@gnu.org; Wed, 13 Sep 2017 13:38:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46331)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1dsBbu-0001z9-TI
	for grub-devel@gnu.org; Wed, 13 Sep 2017 13:38:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1dsBbr-0000Kt-Iw
	for grub-devel@gnu.org; Wed, 13 Sep 2017 13:38:02 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:39595)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <konrad.wilk@oracle.com>)
	id 1dsBbr-0000Jm-99
	for grub-devel@gnu.org; Wed, 13 Sep 2017 13:37:59 -0400
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v8DHbtBv029089
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 13 Sep 2017 17:37:56 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id v8DHbtTh022813
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK) for <grub-devel@gnu.org>; Wed, 13 Sep 2017 17:37:55 GMT
Received: from ubhmp0004.oracle.com (ubhmp0004.oracle.com [156.151.24.57])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id v8DHbtee012869
	for <grub-devel@gnu.org>; Wed, 13 Sep 2017 17:37:55 GMT
Received: from char.us.oracle.com (/10.137.176.158)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 13 Sep 2017 17:37:54 +0000
Received: by char.us.oracle.com (Postfix, from userid 1000)
	id 762EB6A0A42; Wed, 13 Sep 2017 11:02:48 -0400 (EDT)
Date: Wed, 13 Sep 2017 11:02:48 -0400
From: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: ZFS boot environment patch
Message-ID: <20170913150248.GB10319@char.us.oracle.com>
References: <CALysVxs9WP0O17DVWKdPDdmDDyc3UhoyU9YFQgevE96XT2Lkbw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CALysVxs9WP0O17DVWKdPDdmDDyc3UhoyU9YFQgevE96XT2Lkbw@mail.gmail.com>
User-Agent: Mutt/1.8.3 (2017-05-23)
X-Source-IP: aserv0022.oracle.com [141.146.126.234]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 156.151.31.81
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 13 Sep 2017 17:38:04 -0000

On Fri, Sep 01, 2017 at 01:31:28PM +0200, Paul Lagerweij wrote:
> Hello,
> 
> I've created a patch for util/grub.d/10_linux.in for dynamic ZFS boot
> environment entries. I've only tested the patch in Ubuntu 16.04.2 with GRUB
> 2.02~beta2, ZFS on Linux 0.6.5.6, Linux 4.4.0-83 and 4.4.0-81, but the
> patch should work with any root ZFS configuration, because it only changes
> the 10_linux shell script. It is designed to work with FreeBSD's beadm
> tool, for which I'm currently making a Debian package, but isn't dependent
> on beadm. I added the patch as an attachment and would like to request a
> review.

You seem to be missing an Signed off?

And perhaps an commit description?
> 
> Thanks.

> diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
> index de9044c..c9a318e 100644
> --- a/util/grub.d/10_linux.in
> +++ b/util/grub.d/10_linux.in
> @@ -20,6 +20,7 @@ set -e
>  prefix="@prefix@"
>  exec_prefix="@exec_prefix@"
>  datarootdir="@datarootdir@"
> +zfs_be="0"

Why not just

zfs_be=

And then you can just check for zfs_be having an value instead of for 1 or 0?

Or alternatively,

zfs_be=0

and then you can do if [ $zfs_be -ne 0 ]; .. or such?

>  
>  . "$pkgdatadir/grub-mkconfig_lib"
>  
> @@ -62,9 +63,15 @@ case x"$GRUB_FS" in
>  	fi;;
>      xzfs)
>  	rpool=`${grub_probe} --device ${GRUB_DEVICE} --target=fs_label 2>/dev/null || true`
> -	bootfs="`make_system_path_relative_to_its_root / | sed -e "s,@$,,"`"
> -	LINUX_ROOT_DEVICE="ZFS=${rpool}${bootfs}"
> -	;;
> +	zfs_active_bootfs="`zpool list -H -o bootfs ${rpool} || true`"

Is zpool usually in /sbin or such? Perhaps a full path?
> +	if [ -n "${zfs_active_bootfs}" ] && [ "${zfs_active_bootfs}" != "-" ] && \
> +	   [ `echo ${zfs_active_bootfs} | grep -o '/' | wc -l` -gt 1 ]; then
> +	    zfs_be="1"
> +	    LINUX_ROOT_DEVICE="ZFS=${zfs_active_bootfs}"
> +	else
> +	    bootfs="`make_system_path_relative_to_its_root / | sed -e "s,@$,,"`"
> +	    LINUX_ROOT_DEVICE="ZFS=${rpool}${bootfs}"
> +	fi;;

Did you test this where zpool is not installed?
>  esac
>  
>  title_correction_code=
> @@ -177,6 +184,16 @@ title_correction_code=
>  # yet, so it's empty. In a submenu it will be equal to '\t' (one tab).
>  submenu_indentation=""
>  
> +if [ "${zfs_be}" = 1 ]; then
> +  while read ZFS_BE_NAME ZFS_ORIGIN; do
> +    if [ "${ZFS_ORIGIN}" != "-" ]; then
> +      zfs_be_list="${zfs_be_list} ${ZFS_BE_NAME}"
> +    fi
> +  done << EOF
> +`zfs list -H -t filesystem -S creation -o name,origin -d 1 ${zfs_active_bootfs%/*} || true`
> +EOF
> +fi
> +
>  is_top_level=true
>  while [ "x$list" != "x" ] ; do
>    linux=`version_find_latest $list`
> @@ -184,6 +201,10 @@ while [ "x$list" != "x" ] ; do
>    basename=`basename $linux`
>    dirname=`dirname $linux`
>    rel_dirname=`make_system_path_relative_to_its_root $dirname`
> +  # If ZFS BE support and /boot is in ZFS.
> +  if [ "${zfs_be}" = 1 ] && [ -n "${rel_dirname}" ]; then
> +    rel_dirname="/""${zfs_active_bootfs#*/}""@/boot"
> +  fi
>    version=`echo $basename | sed -e "s,^[^0-9]*-,,g"`
>    alt_version=`echo $version | sed -e "s,\.old$,,g"`
>    linux_root_device_thisversion="${LINUX_ROOT_DEVICE}"
> @@ -238,12 +259,53 @@ while [ "x$list" != "x" ] ; do
>      is_top_level=false
>    fi
>  
> -  linux_entry "${OS}" "${version}" advanced \
> -              "${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT}"
> -  if [ "x${GRUB_DISABLE_RECOVERY}" != "xtrue" ]; then
> -    linux_entry "${OS}" "${version}" recovery \
> -                "single ${GRUB_CMDLINE_LINUX}"
> -  fi
> +  for menu_entries_group in default ${zfs_be_list}; do
> +    found_entry="0"
> +    if [ "${menu_entries_group}" = "default" ]; then
> +      found_entry="1"
> +      os_title="${OS}"
> +    else
> +      found_zfs_be="0"
> +      zfs_be_name=${menu_entries_group}
> +      # If /boot is not in ZFS.
> +      if [ -z "${rel_dirname}" ]; then
> +        found_zfs_be="1"
> +      else
> +        zfs_be_mounted="`zfs list -H -o mounted ${zfs_be_name}`"
> +        if [ "${zfs_be_mounted}" = "yes" ]; then
> +          ZFSMNT=`mount | grep -m 1 "^${zfs_be_name} " | cut -d' ' -f3)`
> +        else
> +          ZFSMNT=`mktemp -d "/tmp/$(echo ${zfs_be_name} | sed 's^/^-^g').XXX" || true`
> +          zfs set mountpoint=legacy ${zfs_be_name} || true
> +          mount -t zfs -o ro ${zfs_be_name} ${ZFSMNT} || true
> +        fi
> +        if [ -n "${ZFSMNT}" ] && [ -f "${ZFSMNT}/boot/vmlinuz-${version}" ]; then
> +          found_zfs_be="1"
> +          rel_dirname="/""${zfs_be_name#*/}""@/boot"
> +        fi
> +        if [ "${zfs_be_mounted}" != "yes" ]; then
> +          umount ${ZFSMNT} && rm -rf ${ZFSMNT} || true
> +          zfs set mountpoint=/ ${zfs_be_name} || true
> +        fi
> +      fi
> +
> +      if [ "${found_zfs_be}" = 1 ]; then
> +        found_entry="1"
> +        os_title="${OS} (${zfs_be_name##*/} BE)"
> +        gettext_printf "Found ZFS boot environment: (%s BE) %s\n" "${zfs_be_name##*/}" "$linux" >&2
> +        linux_root_device_thisversion="ZFS=${zfs_be_name}"
> +      fi
> +    fi
> +
> +    if [ "${found_entry}" = 1 ]; then
> +      linux_entry "${os_title}" "${version}" advanced \
> +                  "${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT}"
> +      if [ "x${GRUB_DISABLE_RECOVERY}" != "xtrue" ]; then
> +        linux_entry "${os_title}" "${version}" recovery \
> +                    "single ${GRUB_CMDLINE_LINUX}"
> +      fi
> +    fi
> +  done
>  
>    list=`echo $list | tr ' ' '\n' | fgrep -vx "$linux" | tr '\n' ' '`
>  done

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


