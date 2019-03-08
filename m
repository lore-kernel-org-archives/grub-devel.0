Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h24QC-0004KQ-HI
	for mharc-grub-devel@gnu.org; Thu, 07 Mar 2019 20:35:36 -0500
Received: from eggs.gnu.org ([209.51.188.92]:58955)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pmenzel@molgen.mpg.de>) id 1h24Q9-0004CU-B8
	for grub-devel@gnu.org; Thu, 07 Mar 2019 20:35:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pmenzel@molgen.mpg.de>) id 1h24Q7-00038X-AH
	for grub-devel@gnu.org; Thu, 07 Mar 2019 20:35:33 -0500
Received: from mx3.molgen.mpg.de ([141.14.17.11]:34395 helo=mx1.molgen.mpg.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <pmenzel@molgen.mpg.de>)
	id 1h24Q1-0002XZ-D7
	for grub-devel@gnu.org; Thu, 07 Mar 2019 20:35:27 -0500
Received: from [10.0.116.141] (unknown [62.214.191.65])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested) (Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 61808604E3BE4;
	Fri,  8 Mar 2019 02:34:57 +0100 (CET)
Subject: Re: [PATCH v2] Makefile: Allow to set file systems modules for
	default_payload.elf
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
References: <c324b5cc-3bf0-21a5-c085-23cb8023708c@molgen.mpg.de>
	<20190307193703.c654detlaccqxfyv@tomti.i.net-space.pl>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <57b13085-375d-aa6d-e008-7dacdb91c6a5@molgen.mpg.de>
Date: Fri, 8 Mar 2019 02:34:55 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.5.1
MIME-Version: 1.0
In-Reply-To: <20190307193703.c654detlaccqxfyv@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 141.14.17.11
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
X-List-Received-Date: Fri, 08 Mar 2019 01:35:34 -0000

Dear Daniel,


On 07.03.19 20:37, Daniel Kiper wrote:
> On Thu, Mar 07, 2019 at 12:16:06PM +0100, Paul Menzel wrote:
>> Date: Wed Mar 6 08:14:28 2019 +0100
>>
>> By default all file system modules are added to the GRUB coreboot
>> payload `default_payload.elf`. This makes the image quite big,
>> especially as often not all modules are needed.
>>
>> Introduce the variable `FS_PAYLOAD_MODULES`, which can be used to
>> explicitly set file systems modules to be added.
>>
>>      $ make default_payload.elf
>>      test -f default_payload.elf && rm default_payload.elf || true
>>      pkgdatadir=3D. ./grub-mkstandalone --grub-mkimage=3D./grub-mkimag=
e -O i386-coreboot -o default_payload.elf --modules=3D'ahci pata ehci uhc=
i ohci usb_keyboard usbms part_msdos ext2 fat at_keyboard part_gpt usbser=
ial_usbdebug cbfs' --install-modules=3D'ls linux search configfile normal=
 cbtime cbls memrw iorw minicmd lsmmap lspci halt reboot hexdump pcidump =
regexp setpci lsacpi chain test serial multiboot cbmemc linux16 gzio echo=
 help syslinuxcfg xnu affs afs bfs btrfs cbfs cpio cpio_be exfat ext2 f2f=
s fat hfs hfsplus iso9660 jfs minix minix2 minix2_be minix3 minix3_be min=
ix_be newc nilfs2 ntfs odc procfs reiserfs romfs sfs squash4 tar udf ufs1=
 ufs1_be ufs2 xfs zfs password_pbkdf2 ' --fonts=3D --themes=3D --locales=3D=
 -d grub-core/ /boot/grub/grub.cfg=3D./coreboot.cfg
>>      $ ls -l default_payload.elf
>>      -rw-rw---- 1 joey joey 1199568 Mar  6 13:58 default_payload.elf
>>
>>      $ make default_payload.elf FS_PAYLOAD_MODULES=3D"" # ext2 already=
 in `--modules`
>>      test -f default_payload.elf && rm default_payload.elf || true
>>      pkgdatadir=3D. ./grub-mkstandalone --grub-mkimage=3D./grub-mkimag=
e -O i386-coreboot -o default_payload.elf --modules=3D'ahci pata ehci uhc=
i ohci usb_keyboard usbms part_msdos ext2 fat at_keyboard part_gpt usbser=
ial_usbdebug cbfs' --install-modules=3D'ls linux search configfile normal=
 cbtime cbls memrw iorw minicmd lsmmap lspci halt reboot hexdump pcidump =
regexp setpci lsacpi chain test serial multiboot cbmemc linux16 gzio echo=
 help syslinuxcfg xnu  password_pbkdf2 ' --fonts=3D --themes=3D --locales=
=3D -d grub-core/ /boot/grub/grub.cfg=3D./coreboot.cfg
>>      $ ls -l default_payload.elf
>>      -rw-rw---- 1 joey joey 832976 Mar  7 12:13 default_payload.elf
>>
>> So, the resulting payload size is around 370 kB smaller. (Adding it to
>> the CBFS, it will be compressed, so the effective size difference will
>> be smaller.)
>>
>> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
>> ---
>>   Makefile.am | 3 ++-
>>   1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git a/Makefile.am b/Makefile.am
>> index 94296a37e..1f4bb9b8c 100644
>> --- a/Makefile.am
>> +++ b/Makefile.am
>> @@ -422,9 +422,10 @@ BOOTCHECK_TIMEOUT=3D180
>>   bootcheck: $(BOOTCHECKS)
>>
>>   if COND_i386_coreboot
>> +FS_PAYLOAD_MODULES ?=3D $(shell cat grub-core/fs.lst)
>>   default_payload.elf: grub-mkstandalone grub-mkimage FORCE
>>   	test -f $@ && rm $@ || true
>> -	pkgdatadir=3D. ./grub-mkstandalone --grub-mkimage=3D./grub-mkimage -=
O i386-coreboot -o $@ --modules=3D'ahci pata ehci uhci ohci usb_keyboard =
usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs' -=
-install-modules=3D'ls linux search configfile normal cbtime cbls memrw i=
orw minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi=
 chain test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xn=
u $(shell cat grub-core/fs.lst) password_pbkdf2 $(EXTRA_PAYLOAD_MODULES)'=
 --fonts=3D --themes=3D --locales=3D -d grub-core/ /boot/grub/grub.cfg=3D=
$(srcdir)/coreboot.cfg
>=20
> If you do that why not go further and drop...
>=20
>> +	pkgdatadir=3D. ./grub-mkstandalone --grub-mkimage=3D./grub-mkimage
>> -O i386-coreboot -o $@ --modules=3D'ahci pata ehci uhci ohci
>> usb_keyboard usbms part_msdos ext2 fat at_keyboard part_gpt
>=20
> ... ext2, fat...

They are added to the =E2=80=9Ccore image=E2=80=9D, so that one has a cha=
nce to load=20
modules or other files like payloads from these common file systems. I=20
suppose, it=E2=80=99s safer to have these included by default.

>> usbserial_usbdebug cbfs' --install-modules=3D'ls linux search configfi=
le
>=20
> ... and cbfs from here? Does anything depend on these filesystems?

Yes, at least the configuration file `etc/grub.cfg` is stored in CBFS.=20
The file is read by the GRUB payload by default. So the module *cbfs* is=20
essential for the GRUB payload.

>> normal cbtime cbls memrw iorw minicmd lsmmap lspci halt reboot hexdump
>> pcidump regexp setpci lsacpi chain test serial multiboot cbmemc
>> linux16 gzio echo help syslinuxcfg xnu $(FS_PAYLOAD_MODULES)
>> password_pbkdf2 $(EXTRA_PAYLOAD_MODULES)' --fonts=3D --themes=3D
>> --locales=3D -d grub-core/ /boot/grub/grub.cfg=3D$(srcdir)/coreboot.cf=
g


Kind regards,

Paul

