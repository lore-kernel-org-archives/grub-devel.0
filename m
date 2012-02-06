Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RuRT6-0006sf-VO
	for mharc-grub-devel@gnu.org; Mon, 06 Feb 2012 11:31:04 -0500
Received: from eggs.gnu.org ([140.186.70.92]:47806)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RuRT1-0006sK-DA
	for grub-devel@gnu.org; Mon, 06 Feb 2012 11:31:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RuRSt-00034K-0O
	for grub-devel@gnu.org; Mon, 06 Feb 2012 11:30:59 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:44037)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RuRSs-00034G-RQ
	for grub-devel@gnu.org; Mon, 06 Feb 2012 11:30:50 -0500
Received: by obbta7 with SMTP id ta7so8890925obb.0
	for <grub-devel@gnu.org>; Mon, 06 Feb 2012 08:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type:content-transfer-encoding;
	bh=Xv54I6V2OELBTbJ0uwFYyZI6dmhigtm5z2Uz5Gzh2IQ=;
	b=YGIuKsTkZ2zFydHNAogklFM48fJnmmMNL0oAgEV444E9NLPbyXO83/KOlUfVLV/LJX
	WnPfj2g4idWDpDhCHK+dNZL7msZV90GTPLerx62WVPKI54hm21CW6GwBF/1iV0Qg1Wdh
	9cbQ1PCKthJ0UqYnBuH3FiMTr/7S1m0Vd+8PM=
Received: by 10.182.116.100 with SMTP id jv4mr3641501obb.73.1328545850188;
	Mon, 06 Feb 2012 08:30:50 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.50.234 with HTTP; Mon, 6 Feb 2012 08:30:30 -0800 (PST)
In-Reply-To: <CAMPnHXxqNo=7awxGdXtGepPMsWqs-zXJ6eZkmRnC4ggDn9KimQ@mail.gmail.com>
References: <1328543585-23977-1-git-send-email-mjg@redhat.com>
	<1328543585-23977-3-git-send-email-mjg@redhat.com>
	<CAMPnHXxqNo=7awxGdXtGepPMsWqs-zXJ6eZkmRnC4ggDn9KimQ@mail.gmail.com>
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Mon, 6 Feb 2012 22:00:30 +0530
Message-ID: <CAMPnHXw4cOt60GQq3QkC9UfaQtFwRRqxpjo5aXG6UO8x2AvroQ@mail.gmail.com>
Subject: Re: [PATCH V2 3/3] Update Linux loader to follow the kernel's
	preferences
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
Cc: Matthew Garrett <mjg@redhat.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 06 Feb 2012 16:31:03 -0000

On Mon, Feb 6, 2012 at 21:58, Keshav P R <the.ridikulus.rat@gmail.com> wrot=
e:
> On Mon, Feb 6, 2012 at 21:23, Matthew Garrett <mjg@redhat.com> wrote:
>> We should attempt to load the kernel at its preferred address, and if we
>> can't do that then we should at lesat align it correctly. When doing so
>> we should also make sure to avoid putting the kernel on top of any regio=
ns
>> being used by the firmware.
>> ---
>>
>> I managed to screw up the rebase, so this is a fixed version. Also, the =
code
>> now follows the old path if the kernel isn't relocatable - we can't move=
 it,
>> so better to try it and just hope that everything works out.
>>
>> =C2=A0ChangeLog =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 | =C2=A0 =C2=A08 +++++
>> =C2=A0grub-core/loader/i386/linux.c | =C2=A0 67 ++++++++++++++++++++++++=
++++++++++------
>> =C2=A02 files changed, 65 insertions(+), 10 deletions(-)
>>
>> diff --git a/ChangeLog b/ChangeLog
>> index 33e5dda..aedf4bc 100644
>> --- a/ChangeLog
>> +++ b/ChangeLog
>> @@ -1,5 +1,13 @@
>> =C2=A02012-02-06 =C2=A0Matthew Garrett =C2=A0<mjg@redhat.com>
>>
>> + =C2=A0 =C2=A0 =C2=A0 * grub-core/loader/i386/linux.c (allocate_pages):=
 Attempt to obtain
>> + =C2=A0 =C2=A0 =C2=A0 appropriately aligned memory if the desired targe=
t is unavailable
>> + =C2=A0 =C2=A0 =C2=A0 (grub_cmd_linux): Update to match newer Linux boo=
t protocols, and
>> + =C2=A0 =C2=A0 =C2=A0 attempt to load the kernel at its preferred addre=
ss rather than
>> + =C2=A0 =C2=A0 =C2=A0 hardcoding.
>> +
>> +2012-02-06 =C2=A0Matthew Garrett =C2=A0<mjg@redhat.com>
>> +
>> =C2=A0 =C2=A0 =C2=A0 =C2=A0* grub-core/lib/efi/relocator.c (grub_relocat=
or_alloc_chunk_addr):
>> =C2=A0 =C2=A0 =C2=A0 =C2=A0Add argument to fail allocation when target a=
ddress overlaps
>> =C2=A0 =C2=A0 =C2=A0 =C2=A0firmware regions. All users updated.
>> diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linux=
.c
>> index 67a4533..3eb8fa0 100644
>> --- a/grub-core/loader/i386/linux.c
>> +++ b/grub-core/loader/i386/linux.c
>> @@ -183,13 +183,14 @@ free_pages (void)
>> =C2=A0 grub_relocator_unload (relocator);
>> =C2=A0 relocator =3D NULL;
>> =C2=A0 real_mode_mem =3D prot_mode_mem =3D initrd_mem =3D 0;
>> - =C2=A0real_mode_target =3D prot_mode_target =3D initrd_mem_target =3D =
0;
>> + =C2=A0real_mode_target =3D initrd_mem_target =3D 0;
>> =C2=A0}
>>
>> =C2=A0/* Allocate pages for the real mode code and the protected mode co=
de
>> =C2=A0 =C2=A0for linux as well as a memory map buffer. =C2=A0*/
>> =C2=A0static grub_err_t
>> -allocate_pages (grub_size_t prot_size)
>> +allocate_pages (grub_size_t prot_size, grub_size_t *align,
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_size_t min_align=
, int relocatable)
>> =C2=A0{
>> =C2=A0 grub_size_t real_size, mmap_size;
>> =C2=A0 grub_err_t err;
>> @@ -269,18 +270,38 @@ allocate_pages (grub_size_t prot_size)
>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0+ efi_mmap_size), 0);
>> =C2=A0 =C2=A0 if (err)
>> =C2=A0 =C2=A0 =C2=A0 goto fail;
>> +
>> + =C2=A0 =C2=A0grub_errno =3D GRUB_ERR_NONE;
>> =C2=A0 =C2=A0 real_mode_mem =3D get_virtual_current_address (ch);
>> =C2=A0 }
>> =C2=A0 efi_mmap_buf =3D (grub_uint8_t *) real_mode_mem + real_size + mma=
p_size;
>>
>> - =C2=A0prot_mode_target =3D GRUB_LINUX_BZIMAGE_ADDR;
>> -
>> =C2=A0 {
>> =C2=A0 =C2=A0 grub_relocator_chunk_t ch;
>> =C2=A0 =C2=A0 err =3D grub_relocator_alloc_chunk_addr (relocator, &ch,
>> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0prot_mode_target, prot_size, 0);
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0prot_mode_target, prot_size,
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0relocatable);
>> + =C2=A0 =C2=A0if (err)
>> + =C2=A0 =C2=A0 =C2=A0{
>> + =C2=A0 =C2=A0 =C2=A0 unsigned int i;
>> + =C2=A0 =C2=A0 =C2=A0 for (i =3D *align; i >=3D min_align; i--)
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 {
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D grub_relocator_alloc_chunk_=
align (relocator, &ch,
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0x1000000, 0xffffffff,
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 prot_size, 1 << i,
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_RELOCATOR_PREFERENCE_LOW);
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!err)
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *align =3D i;
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 prot_mode_target =3D =
get_physical_target_address (ch);
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 }
>> + =C2=A0 =C2=A0 =C2=A0}
>> +
>> =C2=A0 =C2=A0 if (err)
>> =C2=A0 =C2=A0 =C2=A0 goto fail;
>> +
>> =C2=A0 =C2=A0 prot_mode_mem =3D get_virtual_current_address (ch);
>> =C2=A0 }
>>
>> @@ -631,8 +652,9 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((u=
nused)),
>> =C2=A0 struct linux_kernel_header lh;
>> =C2=A0 struct linux_kernel_params *params;
>> =C2=A0 grub_uint8_t setup_sects;
>> - =C2=A0grub_size_t real_size, prot_size;
>> + =C2=A0grub_size_t real_size, prot_size, prot_file_size, align =3D 0, m=
in_align =3D 0;
>> =C2=A0 grub_ssize_t len;
>> + =C2=A0int relocatable =3D 0;
>> =C2=A0 int i;
>>
>> =C2=A0 grub_dl_ref (my_mod);
>> @@ -705,9 +727,32 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((=
unused)),
>> =C2=A0 =C2=A0 setup_sects =3D GRUB_LINUX_DEFAULT_SETUP_SECTS;
>>
>> =C2=A0 real_size =3D setup_sects << GRUB_DISK_SECTOR_BITS;
>> - =C2=A0prot_size =3D grub_file_size (file) - real_size - GRUB_DISK_SECT=
OR_SIZE;
>>
>> - =C2=A0if (allocate_pages (prot_size))
>> + =C2=A0if (grub_le_to_cpu16 (lh.version) >=3D 0x205)
>> + =C2=A0 =C2=A0{
>> + =C2=A0 =C2=A0 =C2=A0for (align =3D 0; align < 32; align++)
>> + =C2=A0 =C2=A0 =C2=A0 {
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_le_to_cpu32 (lh.kernel_alignment)=
 & (1 << align))
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;
>> + =C2=A0 =C2=A0 =C2=A0 }
>> + =C2=A0 =C2=A0 =C2=A0relocatable =3D grub_le_to_cpu32 (lh.relocatable);
>> + =C2=A0 =C2=A0}
>> +
>> + =C2=A0if (grub_le_to_cpu16 (lh.version) >=3D 0x020a)
>> + =C2=A0 =C2=A0{
>> + =C2=A0 =C2=A0 =C2=A0min_align =3D lh.min_alignment;
>> + =C2=A0 =C2=A0 =C2=A0prot_size =3D grub_le_to_cpu32 (lh.init_size);
>> + =C2=A0 =C2=A0 =C2=A0prot_mode_target =3D grub_le_to_cpu64 (lh.pref_add=
ress);
>> + =C2=A0 =C2=A0}
>> + =C2=A0else
>> + =C2=A0 =C2=A0{
>> + =C2=A0 =C2=A0 =C2=A0min_align =3D 0;
>> + =C2=A0 =C2=A0 =C2=A0prot_size =3D grub_file_size (file) - real_size - =
GRUB_DISK_SECTOR_SIZE;
>> + =C2=A0 =C2=A0 =C2=A0prot_mode_target =3D grub_le_to_cpu32 (lh.code32_s=
tart);
>> + =C2=A0 =C2=A0}
>> +
>> + =C2=A0prot_file_size =3D grub_file_size (file) - real_size - GRUB_DISK=
_SECTOR_SIZE;
>> + =C2=A0if (allocate_pages (prot_size, &align, min_align, relocatable))
>> =C2=A0 =C2=A0 goto fail;
>>
>> =C2=A0 params =3D (struct linux_kernel_params *) real_mode_mem;
>> @@ -715,6 +760,8 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((u=
nused)),
>> =C2=A0 grub_memcpy (&params->setup_sects, &lh.setup_sects, sizeof (lh) -=
 0x1F1);
>>
>> =C2=A0 params->ps_mouse =3D params->padding10 =3D =C2=A00;
>> + =C2=A0params->code32_start =3D prot_mode_target;
>> + =C2=A0params->kernel_alignment =3D (1 << align);
>>
>> =C2=A0 len =3D 0x400 - sizeof (lh);
>> =C2=A0 if (grub_file_read (file, (char *) real_mode_mem + sizeof (lh), l=
en) !=3D len)
>> @@ -774,7 +821,7 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((u=
nused)),
>> =C2=A0 grub_file_seek (file, real_size + GRUB_DISK_SECTOR_SIZE);
>>
>> =C2=A0 grub_dprintf ("linux", "bzImage, setup=3D0x%x, size=3D0x%x\n",
>> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (unsigned) real_size,=
 (unsigned) prot_size);
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (unsigned) real_size,=
 (unsigned) prot_file_size);
>>
>> =C2=A0 /* Look for memory size and video mode specified on the command l=
ine. =C2=A0*/
>> =C2=A0 linux_mem_size =3D 0;
>> @@ -911,7 +958,7 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((u=
nused)),
>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0maximal_cmdline_size
>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0- (sizeof (LINUX_IMAGE) - 1));
>>
>> - =C2=A0len =3D prot_size;
>> + =C2=A0len =3D prot_file_size;
>> =C2=A0 if (grub_file_read (file, prot_mode_mem, len) !=3D len && !grub_e=
rrno)
>> =C2=A0 =C2=A0 grub_error (GRUB_ERR_FILE_READ_ERROR, N_("premature end of=
 file %s"),
>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0argv[0]);
>> --
>> 1.7.7.6
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
> Boot fine in VirtualBox X64 UEFI (UEFI 2.1 Tianocore OVMF). Patch V1
> 3/3 failed with premature end of file error.
>
> Regards.
>
> Keshav

Compile error for grub2-bios (i386-pc target)

gcc -DHAVE_CONFIG_H -I. -I..  -Wall -W -I../include -I../include
-DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_MACHINE=3DI386_PC
-DGRUB_TARGET_CPU_I386=3D1 -m32 -nostdinc -isystem
/usr/lib/gcc/x86_64-unknown-linux-gnu/4.6.2/include
-DGRUB_FILE=3D\"loader/i386/pc/plan9.c\" -I. -I. -I.. -I.. -I../include
-I../include     -Os -Wall -W -Wshadow -Wpointer-arith
-Wmissing-prototypes -Wundef -Wstrict-prototypes -g -falign-jumps=3D1
-falign-loops=3D1 -falign-functions=3D1 -mno-mmx -mno-sse -mno-sse2
-mno-3dnow -fno-dwarf2-cfi-asm -fno-asynchronous-unwind-tables -m32
-fno-stack-protector -mno-stack-arg-probe -Wno-trampolines
-DUSE_ASCII_FAILBACK=3D1 -DHAVE_UNIFONT_WIDTHSPEC=3D1  -mrtd -mregparm=3D3
    -ffreestanding   -MT loader/i386/pc/plan9_module-plan9.o -MD -MP
-MF loader/i386/pc/.deps-core/plan9_module-plan9.Tpo -c -o
loader/i386/pc/plan9_module-plan9.o `test -f 'loader/i386/pc/plan9.c'
|| echo './'`loader/i386/pc/plan9.c
loader/i386/pc/plan9.c: In function 'grub_cmd_plan9':
loader/i386/pc/plan9.c:420:9: error: too few arguments to function
'grub_relocator_alloc_chunk_addr'
../include/grub/relocator.h:34:1: note: declared here
loader/i386/pc/plan9.c:451:9: error: too few arguments to function
'grub_relocator_alloc_chunk_addr'
../include/grub/relocator.h:34:1: note: declared here
make[3]: *** [loader/i386/pc/plan9_module-plan9.o] Error 1


with all the three V2 patches applied in order (didn't try V1). No
error in x86_64-efi compile.

- Keshav

