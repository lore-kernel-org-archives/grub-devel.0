Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jHqKZ-0006Ou-Nu
	for mharc-grub-devel@gnu.org; Fri, 27 Mar 2020 10:51:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51222)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jHqKX-0006OZ-GN
 for grub-devel@gnu.org; Fri, 27 Mar 2020 10:51:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jHqKV-0007B8-Vj
 for grub-devel@gnu.org; Fri, 27 Mar 2020 10:51:29 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:37976)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jHqKV-0006qL-Ie
 for grub-devel@gnu.org; Fri, 27 Mar 2020 10:51:27 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59544 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1947765AbgC0OvT (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 27 Mar 2020 15:51:19 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 27 Mar 2020 15:51:16 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Bin Meng <bmeng.cn@gmail.com>
Cc: grub-devel@gnu.org, agraf@csgraf.de
Subject: Re: Build RISC-V 32-bit UEFI target fails with kernel.org riscv64
 toolchain
Message-ID: <20200327145116.lyrdxyzu4jnxlkgh@tomti.i.net-space.pl>
References: <CAEUhbmWZrA15qWoCZ_nWO6r1ROB2HqoqWsb16DhBs_jqpeb_Rg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEUhbmWZrA15qWoCZ_nWO6r1ROB2HqoqWsb16DhBs_jqpeb_Rg@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 27 Mar 2020 14:51:30 -0000

Adding Alex...

On Fri, Mar 27, 2020 at 03:01:15PM +0800, Bin Meng wrote:
> Hi,
>
> I tried to build RISC-V 32-bit UEFI target using kernel.org riscv64 toolchain:
> https://mirrors.edge.kernel.org/pub/tools/crosstool/files/bin/x86_64/7.3.0/x86_64-gcc-7.3.0-nolibc_riscv64-linux.tar.xz
>
> $ ./configure --target=riscv32 --with-platform=efi CC=gcc
> TARGET_CC=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-gcc
> TARGET_OBJCOPY=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-objcopy
> TARGET_STRIP=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-strip
> TARGET_NM=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-nm
> TARGET_RANLIB=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-ranlib;make
>
> It failed with the following message:
>
> cat syminfo.lst | sort | gawk -f ./genmoddep.awk > moddep.lst || (rm
> -f moddep.lst; exit 1)
> __ashldi3 in affs is not defined
> __ashldi3 in afs is not defined
> __lshrdi3 in afs is not defined
> __ashldi3 in bfs is not defined
> __lshrdi3 in bfs is not defined
> __ucmpdi2 in btrfs is not defined
> __ashldi3 in crc64 is not defined
> __ashldi3 in cryptodisk is not defined
> __lshrdi3 in cryptodisk is not defined
> __ashldi3 in ctz_test is not defined
> __ctzsi2 in ctz_test is not defined
> __ashldi3 in disk is not defined
> __lshrdi3 in disk is not defined
> grub_divmod64s in div_test is not defined
> __ashldi3 in exfat is not defined
> __lshrdi3 in exfat is not defined
> __ashldi3 in ext2 is not defined
> __lshrdi3 in ext2 is not defined
> __ashldi3 in fat is not defined
> __lshrdi3 in fat is not defined
> __ashldi3 in fshelp is not defined
> __lshrdi3 in fshelp is not defined
> __ashldi3 in jfs is not defined
> __lshrdi3 in jfs is not defined
> __ashldi3 in minix is not defined
> __ashldi3 in minix2 is not defined
> __ashldi3 in minix2_be is not defined
> __ashldi3 in minix3 is not defined
> __ashldi3 in minix3_be is not defined
> __ashldi3 in minix_be is not defined
> __ashldi3 in mmap is not defined
> __lshrdi3 in mmap is not defined
> __ashldi3 in mul_test is not defined
> __ashldi3 in net is not defined
> __lshrdi3 in net is not defined
> __lshrdi3 in nilfs2 is not defined
> __ashldi3 in ntfs is not defined
> __lshrdi3 in ntfs is not defined
> __ashldi3 in ntfscomp is not defined
> __lshrdi3 in ntfscomp is not defined
> __ashldi3 in part_gpt is not defined
> __ashldi3 in part_msdos is not defined
> __ashldi3 in sfs is not defined
> __ashldi3 in shift_test is not defined
> __ashrdi3 in shift_test is not defined
> __lshrdi3 in shift_test is not defined
> __lshrdi3 in squash4 is not defined
> __ashldi3 in udf is not defined
> __lshrdi3 in udf is not defined
> __ashldi3 in ufs1 is not defined
> __lshrdi3 in ufs1 is not defined
> __ashldi3 in ufs1_be is not defined
> __lshrdi3 in ufs1_be is not defined
> __ashldi3 in ufs2 is not defined
> __lshrdi3 in ufs2 is not defined
> __ashldi3 in xfs is not defined
> __ashrdi3 in xfs is not defined
> __lshrdi3 in xfs is not defined
> __ashldi3 in xzio is not defined
> __lshrdi3 in xzio is not defined
> __ashldi3 in zfs is not defined
> __lshrdi3 in zfs is not defined
> __lshrdi3 in zfscrypt is not defined
> __ashldi3 in zstd is not defined
> Makefile:47234: recipe for target 'moddep.lst' failed
>
> If I switched to kernel.org riscv32 toolchain, the problem went away.
> https://mirrors.edge.kernel.org/pub/tools/crosstool/files/bin/x86_64/7.3.0/x86_64-gcc-7.3.0-nolibc_riscv32-linux.tar.xz
>
> $ ./configure --target=riscv32 --with-platform=efi CC=gcc
> TARGET_CC=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-gcc
> TARGET_OBJCOPY=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-objcopy
> TARGET_STRIP=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-strip
> TARGET_NM=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-nm
> TARGET_RANLIB=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-ranlib;make

Are you sure that above mentioned riscv64 compiler supports riscv32 targets?

Daniel

