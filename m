Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jHyg2-0005m7-Q2
	for mharc-grub-devel@gnu.org; Fri, 27 Mar 2020 19:46:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60904)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <bmeng.cn@gmail.com>) id 1jHyfx-0005lz-DR
 for grub-devel@gnu.org; Fri, 27 Mar 2020 19:46:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <bmeng.cn@gmail.com>) id 1jHyfv-0005DG-EP
 for grub-devel@gnu.org; Fri, 27 Mar 2020 19:46:09 -0400
Received: from mail-yb1-xb41.google.com ([2607:f8b0:4864:20::b41]:43975)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <bmeng.cn@gmail.com>) id 1jHyfv-0005Cg-7Y
 for grub-devel@gnu.org; Fri, 27 Mar 2020 19:46:07 -0400
Received: by mail-yb1-xb41.google.com with SMTP id o70so5514297ybg.10
 for <grub-devel@gnu.org>; Fri, 27 Mar 2020 16:46:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=AvhONUtSpnUGego5Aub71Y7QFdoMGEJEMFro0Gj1F8k=;
 b=OHg5euKXDt7/6rg4BSyTIvRB8loul/JLeluei0hIcwWoGXmtw9I2W0chr91SY/jtVZ
 q0t8xOFUEqM6F8HL/gTzTxC9SrjBk6u6uyY7KM5QkYEY3g7A/6fA1QZvI/c9aWtEi+I6
 pKbV4rQJyx8ONzw7/DMbLXyB73racSC55Ds0FqpONqZQKlIJA1c4F+5eXEZvjQtVigkY
 nKxUTAnFUlnJONjDBuo9Z5kxN9MZbeCHraVwcrNVFpDzgluZ2qRSg4Ezx9LmACoPGlaU
 FM126ZAW5A2lFDeJrr4qya+nyD46T4fVH6NM+jBKBALG7sa7a8s9S/D60Qz+aojSrj3w
 8+GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=AvhONUtSpnUGego5Aub71Y7QFdoMGEJEMFro0Gj1F8k=;
 b=qt6BOcG+yKx0Tt5Sy9SKnNF7kF11XNcS416Ed9wcSB1e8e2k/Mew5nF8tgQPgZwkk8
 wFXRapO00dOHBBchJ8DszzLbyCbElc9smnLkOTBv9riQj8ucGor5PccrcuxWgSgeXSHo
 U0gZaDCTGW0gByzHdhbBB39fxpl4puktUX5vuYLpMU/YoyVC2vYRWnBTQKk9Mk6zSQK6
 anfVycYAcUaPpwPqaHOPYbmqt3ZtB+d0j8oKgBlEH2rn7iOHG2lPPY76713Pum9pv5qK
 t0y8wOwtbnOaJGqYNmEihHBFvcC2Wrtr6AVA4KOHZNQZsKwXMWf44nNu0x1aaqDTszsX
 Pq4Q==
X-Gm-Message-State: ANhLgQ2nllefuzZUT8uJjPihoQHO2A5Z1kHgwRK09Hg6PdIkQ5ZwcDrc
 OoyYp6ORI1vcNJ+gKV9NtUmz4ZDvr8FQC/0hAk9pyg==
X-Google-Smtp-Source: ADFU+vsZJGUgZCfaq2qSOiYg32moT4kWmsGy2LAtfJvp2ylpYyXwC+sAQeSznBZW56nZAu5hzrtoMt7pacYV3CBj4cQ=
X-Received: by 2002:a25:d646:: with SMTP id n67mr2097582ybg.65.1585352765336; 
 Fri, 27 Mar 2020 16:46:05 -0700 (PDT)
MIME-Version: 1.0
References: <CAEUhbmWZrA15qWoCZ_nWO6r1ROB2HqoqWsb16DhBs_jqpeb_Rg@mail.gmail.com>
 <20200327145116.lyrdxyzu4jnxlkgh@tomti.i.net-space.pl>
In-Reply-To: <20200327145116.lyrdxyzu4jnxlkgh@tomti.i.net-space.pl>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Sat, 28 Mar 2020 07:45:53 +0800
Message-ID: <CAEUhbmVL=zYr-VOTrhqtsXjhtGAWAQ3p-JhF-KY=oKWbQochAg@mail.gmail.com>
Subject: Re: Build RISC-V 32-bit UEFI target fails with kernel.org riscv64
 toolchain
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Alexander Graf <agraf@csgraf.de>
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
X-List-Received-Date: Fri, 27 Mar 2020 23:46:13 -0000

On Fri, Mar 27, 2020 at 10:51 PM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> Adding Alex...
>
> On Fri, Mar 27, 2020 at 03:01:15PM +0800, Bin Meng wrote:
> > Hi,
> >
> > I tried to build RISC-V 32-bit UEFI target using kernel.org riscv64 toolchain:
> > https://mirrors.edge.kernel.org/pub/tools/crosstool/files/bin/x86_64/7.3.0/x86_64-gcc-7.3.0-nolibc_riscv64-linux.tar.xz
> >
> > $ ./configure --target=riscv32 --with-platform=efi CC=gcc
> > TARGET_CC=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-gcc
> > TARGET_OBJCOPY=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-objcopy
> > TARGET_STRIP=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-strip
> > TARGET_NM=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-nm
> > TARGET_RANLIB=/share/toolchains/gcc-7.3.0-nolibc/riscv64-linux/bin/riscv64-linux-ranlib;make
> >
> > It failed with the following message:
> >
> > cat syminfo.lst | sort | gawk -f ./genmoddep.awk > moddep.lst || (rm
> > -f moddep.lst; exit 1)
> > __ashldi3 in affs is not defined
> > __ashldi3 in afs is not defined
> > __lshrdi3 in afs is not defined
> > __ashldi3 in bfs is not defined
> > __lshrdi3 in bfs is not defined
> > __ucmpdi2 in btrfs is not defined
> > __ashldi3 in crc64 is not defined
> > __ashldi3 in cryptodisk is not defined
> > __lshrdi3 in cryptodisk is not defined
> > __ashldi3 in ctz_test is not defined
> > __ctzsi2 in ctz_test is not defined
> > __ashldi3 in disk is not defined
> > __lshrdi3 in disk is not defined
> > grub_divmod64s in div_test is not defined
> > __ashldi3 in exfat is not defined
> > __lshrdi3 in exfat is not defined
> > __ashldi3 in ext2 is not defined
> > __lshrdi3 in ext2 is not defined
> > __ashldi3 in fat is not defined
> > __lshrdi3 in fat is not defined
> > __ashldi3 in fshelp is not defined
> > __lshrdi3 in fshelp is not defined
> > __ashldi3 in jfs is not defined
> > __lshrdi3 in jfs is not defined
> > __ashldi3 in minix is not defined
> > __ashldi3 in minix2 is not defined
> > __ashldi3 in minix2_be is not defined
> > __ashldi3 in minix3 is not defined
> > __ashldi3 in minix3_be is not defined
> > __ashldi3 in minix_be is not defined
> > __ashldi3 in mmap is not defined
> > __lshrdi3 in mmap is not defined
> > __ashldi3 in mul_test is not defined
> > __ashldi3 in net is not defined
> > __lshrdi3 in net is not defined
> > __lshrdi3 in nilfs2 is not defined
> > __ashldi3 in ntfs is not defined
> > __lshrdi3 in ntfs is not defined
> > __ashldi3 in ntfscomp is not defined
> > __lshrdi3 in ntfscomp is not defined
> > __ashldi3 in part_gpt is not defined
> > __ashldi3 in part_msdos is not defined
> > __ashldi3 in sfs is not defined
> > __ashldi3 in shift_test is not defined
> > __ashrdi3 in shift_test is not defined
> > __lshrdi3 in shift_test is not defined
> > __lshrdi3 in squash4 is not defined
> > __ashldi3 in udf is not defined
> > __lshrdi3 in udf is not defined
> > __ashldi3 in ufs1 is not defined
> > __lshrdi3 in ufs1 is not defined
> > __ashldi3 in ufs1_be is not defined
> > __lshrdi3 in ufs1_be is not defined
> > __ashldi3 in ufs2 is not defined
> > __lshrdi3 in ufs2 is not defined
> > __ashldi3 in xfs is not defined
> > __ashrdi3 in xfs is not defined
> > __lshrdi3 in xfs is not defined
> > __ashldi3 in xzio is not defined
> > __lshrdi3 in xzio is not defined
> > __ashldi3 in zfs is not defined
> > __lshrdi3 in zfs is not defined
> > __lshrdi3 in zfscrypt is not defined
> > __ashldi3 in zstd is not defined
> > Makefile:47234: recipe for target 'moddep.lst' failed
> >
> > If I switched to kernel.org riscv32 toolchain, the problem went away.
> > https://mirrors.edge.kernel.org/pub/tools/crosstool/files/bin/x86_64/7.3.0/x86_64-gcc-7.3.0-nolibc_riscv32-linux.tar.xz
> >
> > $ ./configure --target=riscv32 --with-platform=efi CC=gcc
> > TARGET_CC=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-gcc
> > TARGET_OBJCOPY=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-objcopy
> > TARGET_STRIP=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-strip
> > TARGET_NM=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-nm
> > TARGET_RANLIB=/share/toolchains/gcc-7.3.0-nolibc/riscv32-linux/bin/riscv32-linux-ranlib;make
>
> Are you sure that above mentioned riscv64 compiler supports riscv32 targets?
>

I think so. It looks the missing symbols are from libgcc, but I see
both riscv64 and riscv32 toolchains ship 32-bit and 64-bit libgcc
libraries. Not sure why grub build complains. The same 64-bit
toolchain can be used to cross-compile 32-bit U-Boot and Linux.

Regards,
Bin

