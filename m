Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jHizn-0004f7-8J
	for mharc-grub-devel@gnu.org; Fri, 27 Mar 2020 03:01:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58803)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <bmeng.cn@gmail.com>) id 1jHizj-0004e4-B5
 for grub-devel@gnu.org; Fri, 27 Mar 2020 03:01:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <bmeng.cn@gmail.com>) id 1jHizh-00016t-Bg
 for grub-devel@gnu.org; Fri, 27 Mar 2020 03:01:31 -0400
Received: from mail-yb1-xb41.google.com ([2607:f8b0:4864:20::b41]:42659)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <bmeng.cn@gmail.com>) id 1jHizh-0000pT-2a
 for grub-devel@gnu.org; Fri, 27 Mar 2020 03:01:29 -0400
Received: by mail-yb1-xb41.google.com with SMTP id c13so775359ybp.9
 for <grub-devel@gnu.org>; Fri, 27 Mar 2020 00:01:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=q17ev/AY7ELulMNpkhYp49BhBA4UkVEjsgrxfa9udhw=;
 b=oUoGddA56/NfsSfHGIHl03Te8cr167ugwMkvpUWKu9cyk2woB3cierGE5+FuoJDS5C
 ifdYlFSgFVCx5FplUyF+eoc6KNO2f+1p89cJ38grR+Q7xNX3tT1gm3RLQGy7si6czBMQ
 LqkIlZSNSC79WNGOmE0WFJXGpeU3lbd9f85GxX/8ugAFBDPXePUPtRr+WYt08RZfigvG
 ZVn8ku47c5FIR2ZkMxo17MvpQACrna7v/gF5MEQXtcOaexeIjJGEEUWCQCevx8MhIWgg
 PcCyHP+jfC/Rt8byksMw587E5KBfTgOrEpbUzoF8tkgMmL8EZ7hNNm/WU4Rr0P7j+U8G
 6apw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=q17ev/AY7ELulMNpkhYp49BhBA4UkVEjsgrxfa9udhw=;
 b=U3O3ZJuyHZazKBmDUE5XEQS39nqnGzXmhRV668nOqoexnY52cbLp/Fp3qSpZ0cTxjS
 aSfnsrl9lqq3hNhrvRABeXR7msIDcJHoYa/ZNmYyWMhhIJXwUNxfThn27YTP2gKpBDDR
 UY9LWt5UWICmOG7HtjPG5iGfLl+PO6rE/x6g2Kpy7g0m3H7E1eB9yxGLOKsFoFHygwEH
 Q9WPLmZXKFBegc1j4k1KdD+7G4rSw2Mp6tNSgBCUg1hzMMNF2hfdvNY2C4CyTlG0lsP1
 FTO8qAnL88WYR9aAeDfqDV6yKTScZYGq3+BrPEYnGfgPAqWMVJttqHb7ZGTPc0ozjVyZ
 n/3Q==
X-Gm-Message-State: ANhLgQ11lJX0ZnprYpcdE4Hyy9hS5qGvj59j88JW6Tx0XUfCeArILCRk
 9fIu1NJz7lxL3fB8LpRQZURHHaAqpMP/ZR+8nXWhCuQ6
X-Google-Smtp-Source: ADFU+vvZQuji8yPR8FsKr5v7pOmDwXLiCCNa+IHOQ25nC7ekwwRaXXaa3wHYK9QaS1ahcX0m1VIXz475dEZS09xkqiI=
X-Received: by 2002:a5b:74e:: with SMTP id s14mr2756725ybq.56.1585292485839;
 Fri, 27 Mar 2020 00:01:25 -0700 (PDT)
MIME-Version: 1.0
From: Bin Meng <bmeng.cn@gmail.com>
Date: Fri, 27 Mar 2020 15:01:15 +0800
Message-ID: <CAEUhbmWZrA15qWoCZ_nWO6r1ROB2HqoqWsb16DhBs_jqpeb_Rg@mail.gmail.com>
Subject: Build RISC-V 32-bit UEFI target fails with kernel.org riscv64
 toolchain
To: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::b41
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
X-List-Received-Date: Fri, 27 Mar 2020 07:01:33 -0000

Hi,

I tried to build RISC-V 32-bit UEFI target using kernel.org riscv64 toolchain:
https://mirrors.edge.kernel.org/pub/tools/crosstool/files/bin/x86_64/7.3.0/x86_64-gcc-7.3.0-nolibc_riscv64-linux.tar.xz

$ ./configure --target=riscv32 --with-platform=efi CC=gcc
TARGET_CC=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-gcc
TARGET_OBJCOPY=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-objcopy
TARGET_STRIP=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-strip
TARGET_NM=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-nm
TARGET_RANLIB=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-ranlib;make

It failed with the following message:

cat syminfo.lst | sort | gawk -f ./genmoddep.awk > moddep.lst || (rm
-f moddep.lst; exit 1)
__ashldi3 in affs is not defined
__ashldi3 in afs is not defined
__lshrdi3 in afs is not defined
__ashldi3 in bfs is not defined
__lshrdi3 in bfs is not defined
__ucmpdi2 in btrfs is not defined
__ashldi3 in crc64 is not defined
__ashldi3 in cryptodisk is not defined
__lshrdi3 in cryptodisk is not defined
__ashldi3 in ctz_test is not defined
__ctzsi2 in ctz_test is not defined
__ashldi3 in disk is not defined
__lshrdi3 in disk is not defined
grub_divmod64s in div_test is not defined
__ashldi3 in exfat is not defined
__lshrdi3 in exfat is not defined
__ashldi3 in ext2 is not defined
__lshrdi3 in ext2 is not defined
__ashldi3 in fat is not defined
__lshrdi3 in fat is not defined
__ashldi3 in fshelp is not defined
__lshrdi3 in fshelp is not defined
__ashldi3 in jfs is not defined
__lshrdi3 in jfs is not defined
__ashldi3 in minix is not defined
__ashldi3 in minix2 is not defined
__ashldi3 in minix2_be is not defined
__ashldi3 in minix3 is not defined
__ashldi3 in minix3_be is not defined
__ashldi3 in minix_be is not defined
__ashldi3 in mmap is not defined
__lshrdi3 in mmap is not defined
__ashldi3 in mul_test is not defined
__ashldi3 in net is not defined
__lshrdi3 in net is not defined
__lshrdi3 in nilfs2 is not defined
__ashldi3 in ntfs is not defined
__lshrdi3 in ntfs is not defined
__ashldi3 in ntfscomp is not defined
__lshrdi3 in ntfscomp is not defined
__ashldi3 in part_gpt is not defined
__ashldi3 in part_msdos is not defined
__ashldi3 in sfs is not defined
__ashldi3 in shift_test is not defined
__ashrdi3 in shift_test is not defined
__lshrdi3 in shift_test is not defined
__lshrdi3 in squash4 is not defined
__ashldi3 in udf is not defined
__lshrdi3 in udf is not defined
__ashldi3 in ufs1 is not defined
__lshrdi3 in ufs1 is not defined
__ashldi3 in ufs1_be is not defined
__lshrdi3 in ufs1_be is not defined
__ashldi3 in ufs2 is not defined
__lshrdi3 in ufs2 is not defined
__ashldi3 in xfs is not defined
__ashrdi3 in xfs is not defined
__lshrdi3 in xfs is not defined
__ashldi3 in xzio is not defined
__lshrdi3 in xzio is not defined
__ashldi3 in zfs is not defined
__lshrdi3 in zfs is not defined
__lshrdi3 in zfscrypt is not defined
__ashldi3 in zstd is not defined
Makefile:47234: recipe for target 'moddep.lst' failed

If I switched to kernel.org riscv32 toolchain, the problem went away.
https://mirrors.edge.kernel.org/pub/tools/crosstool/files/bin/x86_64/7.3.0/x86_64-gcc-7.3.0-nolibc_riscv32-linux.tar.xz

$ ./configure --target=riscv32 --with-platform=efi CC=gcc
TARGET_CC=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-gcc
TARGET_OBJCOPY=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-objcopy
TARGET_STRIP=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-strip
TARGET_NM=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-nm
TARGET_RANLIB=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-ranlib;make

Regards,
Bin

