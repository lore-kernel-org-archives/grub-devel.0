Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jIDmv-00076y-7i
	for mharc-grub-devel@gnu.org; Sat, 28 Mar 2020 11:54:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42845)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <floppym@gentoo.org>) id 1jIDmr-00076Z-Vm
 for grub-devel@gnu.org; Sat, 28 Mar 2020 11:54:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <floppym@gentoo.org>) id 1jIDmp-00076B-QG
 for grub-devel@gnu.org; Sat, 28 Mar 2020 11:54:17 -0400
Received: from woodpecker.gentoo.org
 ([2001:470:ea4a:1:5054:ff:fec7:86e4]:52617 helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <floppym@gentoo.org>) id 1jIDmp-00071A-Ic
 for grub-devel@gnu.org; Sat, 28 Mar 2020 11:54:15 -0400
Received: from mail-il1-f179.google.com (mail-il1-f179.google.com
 [209.85.166.179])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: floppym)
 by smtp.gentoo.org (Postfix) with ESMTPSA id DC0A734F9DF
 for <grub-devel@gnu.org>; Sat, 28 Mar 2020 15:54:09 +0000 (UTC)
Received: by mail-il1-f179.google.com with SMTP id n13so4313257ilm.5
 for <grub-devel@gnu.org>; Sat, 28 Mar 2020 08:54:09 -0700 (PDT)
X-Gm-Message-State: ANhLgQ3FITS4qR4Uv2jtf0XBBQYalCOE4zKweNnkJjoQFh5u4mLZNOkU
 SVI5oBCGGtgBsrQNyRbBSzSBKcy58PZUfH4SZRc=
X-Google-Smtp-Source: ADFU+vvMqTeLaAL5dKByxAsyzq7dv4D1s99bauxlF2jceZ6h629LqcYrQ9U2gtfs5qLSlBwM4r7Q7j1+sNTopBLfgMA=
X-Received: by 2002:a92:d288:: with SMTP id p8mr4113480ilp.272.1585410847967; 
 Sat, 28 Mar 2020 08:54:07 -0700 (PDT)
MIME-Version: 1.0
References: <CAEUhbmWZrA15qWoCZ_nWO6r1ROB2HqoqWsb16DhBs_jqpeb_Rg@mail.gmail.com>
 <20200327145116.lyrdxyzu4jnxlkgh@tomti.i.net-space.pl>
 <CAEUhbmVL=zYr-VOTrhqtsXjhtGAWAQ3p-JhF-KY=oKWbQochAg@mail.gmail.com>
In-Reply-To: <CAEUhbmVL=zYr-VOTrhqtsXjhtGAWAQ3p-JhF-KY=oKWbQochAg@mail.gmail.com>
From: Mike Gilbert <floppym@gentoo.org>
Date: Sat, 28 Mar 2020 11:53:57 -0400
X-Gmail-Original-Message-ID: <CAJ0EP42eD-nXwsNrGwMk=iAxEjcu6Mu3VZ3B1kHo_jE0ZpJHTA@mail.gmail.com>
Message-ID: <CAJ0EP42eD-nXwsNrGwMk=iAxEjcu6Mu3VZ3B1kHo_jE0ZpJHTA@mail.gmail.com>
Subject: Re: Build RISC-V 32-bit UEFI target fails with kernel.org riscv64
 toolchain
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>, Alexander Graf <agraf@csgraf.de>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2001:470:ea4a:1:5054:ff:fec7:86e4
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
X-List-Received-Date: Sat, 28 Mar 2020 15:54:19 -0000

On Fri, Mar 27, 2020 at 7:45 PM Bin Meng <bmeng.cn@gmail.com> wrote:
>
> On Fri, Mar 27, 2020 at 10:51 PM Daniel Kiper <dkiper@net-space.pl> wrote:
> >
> > Adding Alex...
> >
> > On Fri, Mar 27, 2020 at 03:01:15PM +0800, Bin Meng wrote:
> > > Hi,
> > >
> > > I tried to build RISC-V 32-bit UEFI target using kernel.org riscv64 toolchain:
> > > https://mirrors.edge.kernel.org/pub/tools/crosstool/files/bin/x86_64/7.3.0/x86_64-gcc-7.3.0-nolibc_riscv64-linux.tar.xz
> > >
> > > $ ./configure --target=riscv32 --with-platform=efi CC=gcc
> > > TARGET_CC=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-gcc
> > > TARGET_OBJCOPY=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-objcopy
> > > TARGET_STRIP=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-strip
> > > TARGET_NM=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-nm
> > > TARGET_RANLIB=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-ranlib;make
> > >
> > > It failed with the following message:
> > >
> > > cat syminfo.lst | sort | gawk -f ./genmoddep.awk > moddep.lst || (rm
> > > -f moddep.lst; exit 1)
> > > __ashldi3 in affs is not defined
> > > __ashldi3 in afs is not defined
> > > __lshrdi3 in afs is not defined
> > > __ashldi3 in bfs is not defined
> > > __lshrdi3 in bfs is not defined
> > > __ucmpdi2 in btrfs is not defined
> > > __ashldi3 in crc64 is not defined
> > > __ashldi3 in cryptodisk is not defined
> > > __lshrdi3 in cryptodisk is not defined
> > > __ashldi3 in ctz_test is not defined
> > > __ctzsi2 in ctz_test is not defined
> > > __ashldi3 in disk is not defined
> > > __lshrdi3 in disk is not defined
> > > grub_divmod64s in div_test is not defined
> > > __ashldi3 in exfat is not defined
> > > __lshrdi3 in exfat is not defined
> > > __ashldi3 in ext2 is not defined
> > > __lshrdi3 in ext2 is not defined
> > > __ashldi3 in fat is not defined
> > > __lshrdi3 in fat is not defined
> > > __ashldi3 in fshelp is not defined
> > > __lshrdi3 in fshelp is not defined
> > > __ashldi3 in jfs is not defined
> > > __lshrdi3 in jfs is not defined
> > > __ashldi3 in minix is not defined
> > > __ashldi3 in minix2 is not defined
> > > __ashldi3 in minix2_be is not defined
> > > __ashldi3 in minix3 is not defined
> > > __ashldi3 in minix3_be is not defined
> > > __ashldi3 in minix_be is not defined
> > > __ashldi3 in mmap is not defined
> > > __lshrdi3 in mmap is not defined
> > > __ashldi3 in mul_test is not defined
> > > __ashldi3 in net is not defined
> > > __lshrdi3 in net is not defined
> > > __lshrdi3 in nilfs2 is not defined
> > > __ashldi3 in ntfs is not defined
> > > __lshrdi3 in ntfs is not defined
> > > __ashldi3 in ntfscomp is not defined
> > > __lshrdi3 in ntfscomp is not defined
> > > __ashldi3 in part_gpt is not defined
> > > __ashldi3 in part_msdos is not defined
> > > __ashldi3 in sfs is not defined
> > > __ashldi3 in shift_test is not defined
> > > __ashrdi3 in shift_test is not defined
> > > __lshrdi3 in shift_test is not defined
> > > __lshrdi3 in squash4 is not defined
> > > __ashldi3 in udf is not defined
> > > __lshrdi3 in udf is not defined
> > > __ashldi3 in ufs1 is not defined
> > > __lshrdi3 in ufs1 is not defined
> > > __ashldi3 in ufs1_be is not defined
> > > __lshrdi3 in ufs1_be is not defined
> > > __ashldi3 in ufs2 is not defined
> > > __lshrdi3 in ufs2 is not defined
> > > __ashldi3 in xfs is not defined
> > > __ashrdi3 in xfs is not defined
> > > __lshrdi3 in xfs is not defined
> > > __ashldi3 in xzio is not defined
> > > __lshrdi3 in xzio is not defined
> > > __ashldi3 in zfs is not defined
> > > __lshrdi3 in zfs is not defined
> > > __lshrdi3 in zfscrypt is not defined
> > > __ashldi3 in zstd is not defined
> > > Makefile:47234: recipe for target 'moddep.lst' failed
> > >
> > > If I switched to kernel.org riscv32 toolchain, the problem went away.
> > > https://mirrors.edge.kernel.org/pub/tools/crosstool/files/bin/x86_64/7.3.0/x86_64-gcc-7.3.0-nolibc_riscv32-linux.tar.xz
> > >
> > > $ ./configure --target=riscv32 --with-platform=efi CC=gcc
> > > TARGET_CC=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-gcc
> > > TARGET_OBJCOPY=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-objcopy
> > > TARGET_STRIP=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-strip
> > > TARGET_NM=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-nm
> > > TARGET_RANLIB=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-ranlib;make
> >
> > Are you sure that above mentioned riscv64 compiler supports riscv32 targets?
> >
>
> I think so. It looks the missing symbols are from libgcc, but I see
> both riscv64 and riscv32 toolchains ship 32-bit and 64-bit libgcc
> libraries. Not sure why grub build complains. The same 64-bit
> toolchain can be used to cross-compile 32-bit U-Boot and Linux.

Perhaps you need to pass some option (like -m32) to gcc to make it use
the correct libgcc?

