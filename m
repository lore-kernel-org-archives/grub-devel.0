Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M13PG-0004fZ-LV
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 15:00:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M13PE-0004fU-SQ
	for grub-devel@gnu.org; Mon, 04 May 2009 15:00:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M13P9-0004fA-Ay
	for grub-devel@gnu.org; Mon, 04 May 2009 15:00:47 -0400
Received: from [199.232.76.173] (port=32770 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M13P9-0004f7-5d
	for grub-devel@gnu.org; Mon, 04 May 2009 15:00:43 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:21024)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1M13P8-0005a8-7W
	for grub-devel@gnu.org; Mon, 04 May 2009 15:00:42 -0400
Received: by ti-out-0910.google.com with SMTP id b6so445184tic.10
	for <grub-devel@gnu.org>; Mon, 04 May 2009 12:00:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=fta4EyMHEtbsF4JUV0Uv8srC84aYGW0H+r+HtUEyHg4=;
	b=Rk4XM8gObEUo3s7EAQ2AtvuTTHHeFNW+QqewA36SotGbKK4rfaif9eJ/B8wPhdx+OG
	N1t1Fll/uAKobzFIIFJhvniHmDFrRripjnhrzQtALU7L8YZ+SUmrplxuZkhr0NHiHDaV
	eymb2iFIA7anTo141qFM7asbhGaP1fehGTcVY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=A/G5CxE6952/z4HCkIZhA8jjjERx/XadX/WA43OpRRiWKNonHGDXm7LKffRZAZP1mt
	O7ULHIrCNnA2iQov8Tf6+1UYe/Qi7MPmJeC06I4M38UmmZLXnxDXoHl8QbHgCVLmUxKF
	MLbGfCrhLBONiOeUibHhQmljeIMFCycgwc99I=
MIME-Version: 1.0
Received: by 10.110.57.5 with SMTP id f5mr277017tia.10.1241463640093; Mon, 04 
	May 2009 12:00:40 -0700 (PDT)
In-Reply-To: <20090504180015.GB18301@thorin>
References: <20090504161048.GA16967@thorin>
	<ca0f59980905041040y5dc9ca70h1482a1d70124a091@mail.gmail.com>
	<d7ead6de0905041052m5fbd128bn75547f4a15f0fb08@mail.gmail.com>
	<20090504180015.GB18301@thorin>
Date: Tue, 5 May 2009 03:00:40 +0800
Message-ID: <ca0f59980905041200y35757cdeob8fb47a855a74c1a@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Copyright lines not being updated!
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
X-List-Received-Date: Mon, 04 May 2009 19:00:49 -0000

Hi,

I make some improvement to the script, now it only print files that
contains more than 5 lines of changes, which should be qualified as
significant.

grep -lie "Copyright (C).*\(199[0-9]\|200[^9]\) *Free" `git diff
--stat @{2009-01-01}..HEAD 2>/dev/null | gawk '{ if (($2 =3D=3D "|") &&
($3 > 5)) print $1}'` 2>/dev/null

The list:

Makefile.in
bus/usb/ohci.c
bus/usb/uhci.c
bus/usb/usb.c
bus/usb/usbhub.c
bus/usb/usbtrans.c
commands/blocklist.c
commands/cat.c
commands/cmp.c
commands/crc.c
commands/date.c
commands/echo.c
commands/halt.c
commands/help.c
commands/hexdump.c
commands/i386/cpuid.c
commands/i386/pc/halt.c
commands/i386/pc/play.c
commands/i386/pc/pxecmd.c
commands/i386/pc/vbeinfo.c
commands/i386/pc/vbetest.c
commands/ieee1275/suspend.c
commands/ls.c
commands/lsmmap.c
commands/read.c
commands/reboot.c
commands/search.c
commands/sleep.c
commands/test.c
commands/usbtest.c
configure
disk/fs_uuid.c
disk/ieee1275/nand.c
disk/ieee1275/ofdisk.c
disk/loopback.c
disk/lvm.c
disk/raid.c
disk/scsi.c
disk/usbms.c
fs/affs.c
fs/afs.c
fs/cpio.c
fs/ext2.c
fs/hfs.c
fs/hfsplus.c
fs/i386/pc/pxe.c
fs/iso9660.c
fs/jfs.c
fs/minix.c
fs/ntfs.c
fs/reiserfs.c
fs/sfs.c
fs/udf.c
fs/ufs.c
fs/xfs.c
genmk.rb
hello/hello.c
include/grub/datetime.h
include/grub/disk.h
include/grub/efi/api.h
include/grub/efi/pe32.h
include/grub/fs.h
include/grub/i386/bsd.h
include/grub/i386/pc/memory.h
include/grub/i386/pci.h
include/grub/ieee1275/ieee1275.h
include/grub/lib/arg.h
include/grub/memory.h
include/grub/misc.h
include/grub/sparc64/ieee1275/ieee1275.h
include/grub/sparc64/kernel.h
include/grub/sparc64/libgcc.h
include/grub/term.h
include/grub/types.h
include/grub/usb.h
include/grub/usbdesc.h
include/grub/usbtrans.h
kern/device.c
kern/disk.c
kern/dl.c
kern/efi/efi.c
kern/i386/coreboot/init.c
kern/i386/efi/startup.S
kern/i386/loader.S
kern/i386/pc/init.c
kern/i386/pc/startup.S
kern/ieee1275/ieee1275.c
kern/ieee1275/openfw.c
kern/main.c
kern/mm.c
kern/sparc64/dl.c
kern/x86_64/dl.c
lib/arg.c
lib/hexdump.c
loader/efi/appleloader.c
loader/efi/chainloader.c
loader/i386/bsd.c
loader/i386/ieee1275/linux.c
loader/i386/pc/chainloader.c
loader/i386/pc/linux.c
loader/multiboot_loader.c
loader/powerpc/ieee1275/linux.c
normal/cmdline.c
normal/completion.c
normal/datetime.c
normal/menu_entry.c
normal/misc.c
term/efi/console.c
term/i386/pc/serial.c
term/terminfo.c
util/console.c
util/deviceiter.c
util/elf/grub-mkimage.c
util/grub-emu.c
util/grub-fstest.c
util/grub-mkdevicemap.c
util/grub-pe2elf.c
util/grub.d/30_os-prober.in
util/hostfs.c
util/i386/pc/grub-install.in
util/i386/pc/grub-setup.c
util/usb.c


On Tue, May 5, 2009 at 2:00 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Mon, May 04, 2009 at 07:52:39PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> On Mon, May 4, 2009 at 7:40 PM, Bean <bean123ch@gmail.com> wrote:
>>
>> > Hi,
>> >
>> > Well, I just write a small script to detect files that needs updating.
>> > BTW, I use git to access the svn repository:
>> >
>> With the following script :
>> sed "s/ =A0Free/,2009 =A0Free/g;" < $1 > ./tmp
>> cp ./tmp $1
>>
>> xargs and this list I generated a patch to update all these files
>
> Unfortunately they can't be automagically updated. =A0Technically it has =
to
> be done only when we check-in copyright-significant changes, and there's =
no
> automated way to test that.
>
> It's not such a big deal, but it's good to send a reminder from time to t=
ime,
> so people (me included! ;-)) keep it in mind.
>
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Bean


