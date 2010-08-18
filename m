Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OljRu-0006bs-WB
	for mharc-grub-devel@gnu.org; Wed, 18 Aug 2010 10:17:03 -0400
Received: from [140.186.70.92] (port=47949 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OljRr-0006bN-46
	for grub-devel@gnu.org; Wed, 18 Aug 2010 10:17:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OljR0-00019s-Cl
	for grub-devel@gnu.org; Wed, 18 Aug 2010 10:16:07 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:42574)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OljR0-00019T-8H
	for grub-devel@gnu.org; Wed, 18 Aug 2010 10:16:06 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1OljQx-0006Ce-Tp; Wed, 18 Aug 2010 14:16:04 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) id 1OljQx-0006Bh-00; Wed, 18 Aug 2010 15:16:03 +0100
Date: Wed, 18 Aug 2010 15:16:03 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100818141602.GC12396@riva.ucam.org>
References: <20100818130757.88123.80791.reportbug@kfreebsd-amd64.aurel32.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100818130757.88123.80791.reportbug@kfreebsd-amd64.aurel32.net>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 593467-forwarded@bugs.debian.org, Aurelien Jarno <aurel32@debian.org>
Subject: Re: Bug#593467: grub-pc: add support for root ext2/xfs on
	GNU/kFreeBSD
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
X-List-Received-Date: Wed, 18 Aug 2010 14:17:00 -0000

On Wed, Aug 18, 2010 at 03:07:57PM +0200, Aurelien Jarno wrote:
> Since GNU/kFreeBSD switch to grub as the default bootloader, it is 
> almost possible to use an ext2 or xfs root filesystem. While there
> is not a lot of interest in doing that, the patch to do it is quite
> small. Could you please apply it in the next upload?

Sending upstream first.  Does this require copyright assignment?

> --- grub2-1.98+20100804.orig/util/grub.d/10_kfreebsd.in
> +++ grub2-1.98+20100804/util/grub.d/10_kfreebsd.in
> @@ -75,6 +75,22 @@
>    fi
>  
>    case "${kfreebsd_fs}" in
> +    ext2fs)
> +      test -e "${module_dir}/ext2fs.ko"
> +
> +      printf '%s\n' "${prepare_module_dir_cache}"
> +      cat << EOF
> +	kfreebsd_module_elf	${module_dir_rel}/ext2fs.ko
> +EOF
> +    ;;
> +    xfs)
> +      test -e "${module_dir}/xfs.ko"
> +
> +      printf '%s\n' "${prepare_module_dir_cache}"
> +      cat << EOF
> +	kfreebsd_module_elf	${module_dir_rel}/xfs.ko
> +EOF
> +    ;;
>      zfs)
>        test -e "${module_dir}/opensolaris.ko"
>        test -e "${module_dir}/zfs.ko"
> @@ -121,6 +137,7 @@
>  
>    case ${GRUB_FS} in
>      ufs1 | ufs2)        kfreebsd_fs=ufs ;;
> +    ext2)               kfreebsd_fs=ext2fs ;;
>      *)                  kfreebsd_fs=${GRUB_FS} ;;
>    esac
>  

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

