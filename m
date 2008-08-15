Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KTxBw-0008CM-4f
	for mharc-grub-devel@gnu.org; Fri, 15 Aug 2008 07:10:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KTxBu-0008Bd-BE
	for grub-devel@gnu.org; Fri, 15 Aug 2008 07:09:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KTxBt-0008BI-Ut
	for grub-devel@gnu.org; Fri, 15 Aug 2008 07:09:58 -0400
Received: from [199.232.76.173] (port=38844 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KTxBt-0008B6-Iy
	for grub-devel@gnu.org; Fri, 15 Aug 2008 07:09:57 -0400
Received: from yx-out-1718.google.com ([74.125.44.156]:4813)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lafeuil@gmail.com>) id 1KTxBt-0000qM-7W
	for grub-devel@gnu.org; Fri, 15 Aug 2008 07:09:57 -0400
Received: by yx-out-1718.google.com with SMTP id 34so560542yxf.66
	for <grub-devel@gnu.org>; Fri, 15 Aug 2008 04:09:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=Flg+uAKiim2sTSFJy3OutbH4tD4ZmB+XNmYdHRF7v7w=;
	b=PvQ4mFBLw5DPFSphgfI/6gPtExp1tlvSbVseJFyeDW3ewQQQmZljQG0EHoxSZ7ihT3
	11BR7XcnHGPrAU3eUST0Ao66WESmuHi//YT3Q3wjCM2Icp+E4pXH6dEuXCX3C/643xhy
	8BqFEovl0wJ+3gqYABOPlqlxWa68xu4n9dTzs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=XtHgO66Bmsfo/tGjCUPGhhis4RCcttfqKc8lhO6DlsVtTOwvfGWOz/JsfeL8ncSb8K
	PNFa2TncdZKikDf29xmOOpdazZMjA7VaWLcN5ko6ISouGcZhY1/yCCDdQ5YtJqQFW21i
	TbTP4pLF1QdriRIDz3UrvQCk6cmpXFbofSKo8=
Received: by 10.150.145.20 with SMTP id s20mr3682377ybd.197.1218798596619;
	Fri, 15 Aug 2008 04:09:56 -0700 (PDT)
Received: by 10.150.49.20 with HTTP; Fri, 15 Aug 2008 04:09:48 -0700 (PDT)
Message-ID: <1d4c7fd50808150409u14dd9b4s497cceae482df883@mail.gmail.com>
Date: Fri, 15 Aug 2008 13:09:48 +0200
From: "Thomas Champagne" <lafeuil@gmail.com>
To: grub-devel@gnu.org
In-Reply-To: <1d4c7fd50808150356o7d99f8caw782f6f05fe2be47@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <1d4c7fd50808150356o7d99f8caw782f6f05fe2be47@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Build problems on powerpc
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 15 Aug 2008 11:09:58 -0000

Hello

I've builded the current repository on powerpc and I obtain this error :
$ make
.....
gcc -Ikern/powerpc -I./kern/powerpc -I. -Iinclude -I./include -Wall -W
-Wall -W -Wshadow -Wpointer-arith -Wmissing-prototypes
 -Wundef -Wstrict-prototypes -g -Os -m32 -fno-stack-protector
-ffreestanding -MD -c -o kernel_elf-kern_powerpc_dl.o
kern/powerpc/dl.c
gcc -Ikern/generic -I./kern/generic -I. -Iinclude -I./include -Wall -W
-Wall -W -Wshadow -Wpointer-arith -Wmissing-prototypes
 -Wundef -Wstrict-prototypes -g -Os -m32 -fno-stack-protector
-ffreestanding -MD -c -o kernel_elf-kern_generic_millisleep.o
kern/generic/millisleep.c
/bin/sh gensymlist.sh include/grub/arg.h include/grub/boot.h
include/grub/cache.h include/grub/device.h include/grub/disk.h
include/grub/dl.h include/grub/elf.h include/grub/elfload.h
include/grub/env.h include/grub/err.h include/grub/file.h
include/grub/fs.h include/grub/kernel.h include/grub/misc.h
include/grub/mm.h include/grub/net.h include/grub/parser.h
include/grub/rescue.h include/grub/symbol.h include/grub/term.h
include/grub/time.h include/grub/types.h include/grub/powerpc/libgcc.h
include/grub/loader.h include/grub/partition.h
include/grub/pc_partition.h include/grub/ieee1275/ieee1275.h
include/grub/machine/kernel.h config.h > symlist.c || (rm -f
symlist.c; exit 1)
gcc -I. -I./. -I. -Iinclude -I./include -Wall -W -Wall -W -Wshadow
-Wpointer-arith -Wmissing-prototypes                  -Wundef
-Wstrict-prototypes -g -Os -m32 -fno-stack-protector -ffreestanding
-MD -c -o kernel_elf-symlist.o symlist.c
gcc -Ikern/powerpc -I./kern/powerpc -I. -Iinclude -I./include -Wall -W
-Wall -W -Wshadow -Wpointer-arith -Wmissing-prototypes
 -Wundef -Wstrict-prototypes -g -Os -m32 -fno-stack-protector
-ffreestanding -MD -c -o kernel_elf-kern_powerpc_cache.o
kern/powerpc/cache.S
gcc -o kernel.elf kernel_elf-kern_powerpc_ieee1275_crt0.o
kernel_elf-kern_ieee1275_cmain.o kernel_elf-kern_ieee1275_ieee1275.o
kernel_elf-kern_main.o kernel_elf-kern_device.o kernel_elf-kern_disk.o
kernel_elf-kern_dl.o kernel_elf-kern_err.o kernel_elf-kern_file.o
kernel_elf-kern_fs.o kernel_elf-kern_misc.o kernel_elf-kern_mm.o
kernel_elf-kern_loader.o kernel_elf-kern_rescue.o
kernel_elf-kern_term.o kernel_elf-kern_ieee1275_init.o
kernel_elf-term_ieee1275_ofconsole.o kernel_elf-kern_ieee1275_openfw.o
kernel_elf-disk_ieee1275_ofdisk.o kernel_elf-kern_parser.o
kernel_elf-kern_partition.o kernel_elf-kern_env.o
kernel_elf-kern_powerpc_dl.o kernel_elf-kern_generic_millisleep.o
kernel_elf-symlist.o kernel_elf-kern_powerpc_cache.o -m32 -nostdlib
-static-libgcc -lgcc -Wl,-N,-S,-Ttext,0x10000,-Bstatic
kernel_elf-kern_disk.o: In function `grub_disk_close':
/home/lafeuil/grub2/kern/disk.c:318: undefined reference to `grub_get_time_=
ms'
kernel_elf-kern_disk.o: In function `grub_disk_open':
/home/lafeuil/grub2/kern/disk.c:283: undefined reference to `grub_get_time_=
ms'
kernel_elf-kern_ieee1275_init.o: In function `grub_machine_init':
/home/lafeuil/grub2/kern/ieee1275/init.c:259: undefined reference to
`grub_install_get_time_ms'
kernel_elf-kern_ieee1275_init.o: In function `grub_machine_set_prefix':
/home/lafeuil/grub2/kern/ieee1275/init.c:82: undefined reference to
`grub_prefix'
/home/lafeuil/grub2/kern/ieee1275/init.c:82: undefined reference to
`grub_prefix'
/home/lafeuil/grub2/kern/ieee1275/init.c:82: undefined reference to
`grub_prefix'
kernel_elf-kern_generic_millisleep.o: In function `grub_millisleep':
/home/lafeuil/grub2/kern/generic/millisleep.c:30: undefined reference
to `grub_get_time_ms'
/home/lafeuil/grub2/kern/generic/millisleep.c:37: undefined reference
to `grub_get_time_ms'
kernel_elf-symlist.o:(.data+0x21c): undefined reference to `grub_get_time_m=
s'
collect2: ld a retourn=E9 1 code d'=E9tat d'ex=E9cution
make: *** [kernel.elf] Erreur 1

Thanks in advance for your help.

Thomas


