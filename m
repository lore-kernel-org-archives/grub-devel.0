Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jIjcF-0002ni-2q
	for mharc-grub-devel@gnu.org; Sun, 29 Mar 2020 21:53:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50061)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <bmeng.cn@gmail.com>) id 1jIjcB-0002nW-HW
 for grub-devel@gnu.org; Sun, 29 Mar 2020 21:53:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <bmeng.cn@gmail.com>) id 1jIjc9-00085T-Td
 for grub-devel@gnu.org; Sun, 29 Mar 2020 21:53:23 -0400
Received: from mail-yb1-xb43.google.com ([2607:f8b0:4864:20::b43]:36549)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <bmeng.cn@gmail.com>) id 1jIjc9-00084t-MW
 for grub-devel@gnu.org; Sun, 29 Mar 2020 21:53:21 -0400
Received: by mail-yb1-xb43.google.com with SMTP id i4so8197022ybl.3
 for <grub-devel@gnu.org>; Sun, 29 Mar 2020 18:53:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=3hJzbGdlHaNHT+QLwH3GqHxGkzVwE5Y+zJZrAcyj1kY=;
 b=bZ8O0DEhPC3P/Pf3YmpeN1Ix6GVTONj1fVQwjMOxNxmSaM3G/UHguaMvAqR3ODhLHB
 mHcZDsFxLLcz6or+hhpyFlsXkeV83OjMS0DwHbpQQuIHrkbzl+u7sH/UXVUuk3KfkCKF
 ft9TwpUoik5lSTdw4OxxGIa90S60i5zxTrsQmsRpH/7BWKFXrd2v2DE/t/nZMMmaM2D8
 qbB0V2/oiUS55HdxpSmfN2TZ8XW4AntyHQN51jELF9sLkxtwqUzkFlTs2S2RHTnPvv2b
 mIO0yph/MUzyzeWDJbCCglpgNF+CDomxjHUafF7LJ6uhCyk4yZ6AM9mAHoSEtrRL4hkI
 imtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=3hJzbGdlHaNHT+QLwH3GqHxGkzVwE5Y+zJZrAcyj1kY=;
 b=kP/uFqARscaoezlmFo7PXaP1qn3X7W9km9XgoqUde1NehytkntifJ2eBTxO2nMV7X+
 YMRtbPllS0PfcwNJE3TCNzgCzO8NLV2CWwLd3d+hvOyKe5iivPaCu7fUVQ42/JOPN1ir
 SAJbLVj80d6BbVe4XTZbwMGj/OaGneth2kNxSYnqoukBfjRjERjyTDRyD5KvQgEK/98G
 uFWlm9dF7Jb13zkwotibvNISOcaPy3V3SC0BP7K2Yl4IlwDhT40ex6Bb2t3G2LwJvlmU
 CBUng9Q83wGbUvOt6dCFChxBk0XVgs7P4nWpFhBh6EBvWUUMRbUOa5cebFmio7YwQG1C
 3Jdg==
X-Gm-Message-State: ANhLgQ26d5kBochEh85aBhp6JvLETYtHVum/r3dBlFMuW/AruUNlHHJn
 tv0We0tZ2TUP0yaF8w1XXGwNsiRAZNrTAaGeroCecg==
X-Google-Smtp-Source: ADFU+vvtFpKDjOrIvxAyr47U3yRj32d+hWK0zzGRe4hAyzFbYRU2sxkaYZdbOOXzOvHndt3d9ot5t5bZEWhVM/E5lks=
X-Received: by 2002:a5b:344:: with SMTP id q4mr5240612ybp.29.1585533200572;
 Sun, 29 Mar 2020 18:53:20 -0700 (PDT)
MIME-Version: 1.0
References: <CAEUhbmWZrA15qWoCZ_nWO6r1ROB2HqoqWsb16DhBs_jqpeb_Rg@mail.gmail.com>
 <20200327145116.lyrdxyzu4jnxlkgh@tomti.i.net-space.pl>
 <CAEUhbmVL=zYr-VOTrhqtsXjhtGAWAQ3p-JhF-KY=oKWbQochAg@mail.gmail.com>
 <CAJ0EP42eD-nXwsNrGwMk=iAxEjcu6Mu3VZ3B1kHo_jE0ZpJHTA@mail.gmail.com>
In-Reply-To: <CAJ0EP42eD-nXwsNrGwMk=iAxEjcu6Mu3VZ3B1kHo_jE0ZpJHTA@mail.gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Mar 2020 09:53:09 +0800
Message-ID: <CAEUhbmXCF2nT6yc563Mkqk7p71E8W4x5TENAV11qTKghpdpwWA@mail.gmail.com>
Subject: Re: Build RISC-V 32-bit UEFI target fails with kernel.org riscv64
 toolchain
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>, Alexander Graf <agraf@csgraf.de>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::b43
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
X-List-Received-Date: Mon, 30 Mar 2020 01:53:25 -0000

On Sat, Mar 28, 2020 at 11:54 PM Mike Gilbert <floppym@gentoo.org> wrote:
>
> On Fri, Mar 27, 2020 at 7:45 PM Bin Meng <bmeng.cn@gmail.com> wrote:
> >
> > On Fri, Mar 27, 2020 at 10:51 PM Daniel Kiper <dkiper@net-space.pl> wrote:
> > >
> > > Adding Alex...
> > >
> > > On Fri, Mar 27, 2020 at 03:01:15PM +0800, Bin Meng wrote:
> > > > Hi,
> > > >
> > > > I tried to build RISC-V 32-bit UEFI target using kernel.org riscv64 toolchain:
> > > > https://mirrors.edge.kernel.org/pub/tools/crosstool/files/bin/x86_64/7.3.0/x86_64-gcc-7.3.0-nolibc_riscv64-linux.tar.xz
> > > >
> > > > $ ./configure --target=riscv32 --with-platform=efi CC=gcc
> > > > TARGET_CC=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-gcc
> > > > TARGET_OBJCOPY=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-objcopy
> > > > TARGET_STRIP=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-strip
> > > > TARGET_NM=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-nm
> > > > TARGET_RANLIB=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-ranlib;make
> > > >
> > > > It failed with the following message:
> > > >
> > > > cat syminfo.lst | sort | gawk -f ./genmoddep.awk > moddep.lst || (rm
> > > > -f moddep.lst; exit 1)
> > > > __ashldi3 in affs is not defined
> > > > __ashldi3 in afs is not defined
> > > > __lshrdi3 in afs is not defined
> > > > __ashldi3 in bfs is not defined
> > > > __lshrdi3 in bfs is not defined
> > > > __ucmpdi2 in btrfs is not defined
> > > > __ashldi3 in crc64 is not defined
> > > > __ashldi3 in cryptodisk is not defined
> > > > __lshrdi3 in cryptodisk is not defined
> > > > __ashldi3 in ctz_test is not defined
> > > > __ctzsi2 in ctz_test is not defined
> > > > __ashldi3 in disk is not defined
> > > > __lshrdi3 in disk is not defined
> > > > grub_divmod64s in div_test is not defined
> > > > __ashldi3 in exfat is not defined
> > > > __lshrdi3 in exfat is not defined
> > > > __ashldi3 in ext2 is not defined
> > > > __lshrdi3 in ext2 is not defined
> > > > __ashldi3 in fat is not defined
> > > > __lshrdi3 in fat is not defined
> > > > __ashldi3 in fshelp is not defined
> > > > __lshrdi3 in fshelp is not defined
> > > > __ashldi3 in jfs is not defined
> > > > __lshrdi3 in jfs is not defined
> > > > __ashldi3 in minix is not defined
> > > > __ashldi3 in minix2 is not defined
> > > > __ashldi3 in minix2_be is not defined
> > > > __ashldi3 in minix3 is not defined
> > > > __ashldi3 in minix3_be is not defined
> > > > __ashldi3 in minix_be is not defined
> > > > __ashldi3 in mmap is not defined
> > > > __lshrdi3 in mmap is not defined
> > > > __ashldi3 in mul_test is not defined
> > > > __ashldi3 in net is not defined
> > > > __lshrdi3 in net is not defined
> > > > __lshrdi3 in nilfs2 is not defined
> > > > __ashldi3 in ntfs is not defined
> > > > __lshrdi3 in ntfs is not defined
> > > > __ashldi3 in ntfscomp is not defined
> > > > __lshrdi3 in ntfscomp is not defined
> > > > __ashldi3 in part_gpt is not defined
> > > > __ashldi3 in part_msdos is not defined
> > > > __ashldi3 in sfs is not defined
> > > > __ashldi3 in shift_test is not defined
> > > > __ashrdi3 in shift_test is not defined
> > > > __lshrdi3 in shift_test is not defined
> > > > __lshrdi3 in squash4 is not defined
> > > > __ashldi3 in udf is not defined
> > > > __lshrdi3 in udf is not defined
> > > > __ashldi3 in ufs1 is not defined
> > > > __lshrdi3 in ufs1 is not defined
> > > > __ashldi3 in ufs1_be is not defined
> > > > __lshrdi3 in ufs1_be is not defined
> > > > __ashldi3 in ufs2 is not defined
> > > > __lshrdi3 in ufs2 is not defined
> > > > __ashldi3 in xfs is not defined
> > > > __ashrdi3 in xfs is not defined
> > > > __lshrdi3 in xfs is not defined
> > > > __ashldi3 in xzio is not defined
> > > > __lshrdi3 in xzio is not defined
> > > > __ashldi3 in zfs is not defined
> > > > __lshrdi3 in zfs is not defined
> > > > __lshrdi3 in zfscrypt is not defined
> > > > __ashldi3 in zstd is not defined
> > > > Makefile:47234: recipe for target 'moddep.lst' failed
> > > >
> > > > If I switched to kernel.org riscv32 toolchain, the problem went away.
> > > > https://mirrors.edge.kernel.org/pub/tools/crosstool/files/bin/x86_64/7.3.0/x86_64-gcc-7.3.0-nolibc_riscv32-linux.tar.xz
> > > >
> > > > $ ./configure --target=riscv32 --with-platform=efi CC=gcc
> > > > TARGET_CC=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-gcc
> > > > TARGET_OBJCOPY=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-objcopy
> > > > TARGET_STRIP=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-strip
> > > > TARGET_NM=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-nm
> > > > TARGET_RANLIB=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-ranlib;make
> > >
> > > Are you sure that above mentioned riscv64 compiler supports riscv32 targets?
> > >
> >
> > I think so. It looks the missing symbols are from libgcc, but I see
> > both riscv64 and riscv32 toolchains ship 32-bit and 64-bit libgcc
> > libraries. Not sure why grub build complains. The same 64-bit
> > toolchain can be used to cross-compile 32-bit U-Boot and Linux.
>
> Perhaps you need to pass some option (like -m32) to gcc to make it use
> the correct libgcc?

There is no -m32 for RISC-V GCC. The compiler flags to build RISC-V
32-bit GRUB look correct to me.

Regards,
Bin

