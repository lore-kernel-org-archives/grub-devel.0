Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M129E-0005gS-IT
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 13:40:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M129D-0005fk-Ev
	for grub-devel@gnu.org; Mon, 04 May 2009 13:40:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M1298-0005bb-EC
	for grub-devel@gnu.org; Mon, 04 May 2009 13:40:10 -0400
Received: from [199.232.76.173] (port=60269 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M1298-0005bJ-8i
	for grub-devel@gnu.org; Mon, 04 May 2009 13:40:06 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:14261)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1M1297-0001EM-8E
	for grub-devel@gnu.org; Mon, 04 May 2009 13:40:05 -0400
Received: by ti-out-0910.google.com with SMTP id b6so443151tic.10
	for <grub-devel@gnu.org>; Mon, 04 May 2009 10:40:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=mG74rh1F8cgA6uJLNBCGe1c1LJSZvlMGjEXnrCybP0g=;
	b=TWBkIT0Z3iLVToPNPCnrH7S+mG8lSBAzXY+2F8ZTgMV8fG0Z/qLV+i9jP3LDEuVVoy
	SojtFfJJRygaG1m9f0fzv8NapPiiQv9oGTDJroCNMyE072zgeka4CHgFIA/p9S01MLUL
	rNybfCEjugUIN4rwe61YJ2t/+drfmj9Pngz20=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=rFYUTaoaLDqVH8vydKg00jef4Fkd5xfc2WBCgeW52g5qAE/Y5gLnYPg1BYsqrvjTJ9
	8cc6c8mAVLhYtcY4KN6cdhvdzAUwVN6KuEYiY5dxNQKgt29oOsTYA4p0myrDsMtvU8EQ
	NNKd60vKvkN4Qm1Z+Zwx/Lro3uY5aI4S2aXYI=
MIME-Version: 1.0
Received: by 10.110.42.17 with SMTP id p17mr441469tip.47.1241458802742; Mon, 
	04 May 2009 10:40:02 -0700 (PDT)
In-Reply-To: <20090504161048.GA16967@thorin>
References: <20090504161048.GA16967@thorin>
Date: Tue, 5 May 2009 01:40:02 +0800
Message-ID: <ca0f59980905041040y5dc9ca70h1482a1d70124a091@mail.gmail.com>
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
X-List-Received-Date: Mon, 04 May 2009 17:40:11 -0000

Hi,

Well, I just write a small script to detect files that needs updating.
BTW, I use git to access the svn repository:

grep -lie "Copyright (C).*\(199[0-9]\|200[^9]\) *Free" `git diff
--stat @{2009-01-01}..HEAD 2>/dev/null | grep '|' | cut -d\  -f2`
2>/dev/null

Here are the result:
Makefile.in
boot/i386/pc/boot.S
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
disk/efi/efidisk.c
disk/fs_uuid.c
disk/i386/pc/biosdisk.c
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
fs/fshelp.c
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
gencmdlist.sh
genfslist.sh
genkernsyms.sh.in
genmk.rb
gensymlist.sh.in
hello/hello.c
hook/datehook.c
include/grub/datetime.h
include/grub/disk.h
include/grub/dl.h
include/grub/efi/api.h
include/grub/efi/efi.h
include/grub/efi/pe32.h
include/grub/elf.h
include/grub/err.h
include/grub/fs.h
include/grub/fshelp.h
include/grub/gpt_partition.h
include/grub/i386/bsd.h
include/grub/i386/efi/loader.h
include/grub/i386/ieee1275/loader.h
include/grub/i386/linux.h
include/grub/i386/pc/biosdisk.h
include/grub/i386/pc/chainloader.h
include/grub/i386/pc/init.h
include/grub/i386/pc/memory.h
include/grub/i386/pci.h
include/grub/i386/pit.h
include/grub/ieee1275/ieee1275.h
include/grub/lib/arg.h
include/grub/memory.h
include/grub/misc.h
include/grub/pci.h
include/grub/powerpc/ieee1275/memory.h
include/grub/sparc64/ieee1275/ieee1275.h
include/grub/sparc64/kernel.h
include/grub/sparc64/libgcc.h
include/grub/symbol.h
include/grub/term.h
include/grub/types.h
include/grub/usb.h
include/grub/usbdesc.h
include/grub/usbtrans.h
include/grub/util/misc.h
include/grub/x86_64/efi/loader.h
kern/device.c
kern/disk.c
kern/dl.c
kern/efi/efi.c
kern/efi/mm.c
kern/fs.c
kern/i386/coreboot/init.c
kern/i386/coreboot/startup.S
kern/i386/efi/startup.S
kern/i386/ieee1275/startup.S
kern/i386/loader.S
kern/i386/pc/init.c
kern/i386/pc/startup.S
kern/ieee1275/ieee1275.c
kern/ieee1275/init.c
kern/ieee1275/mmap.c
kern/ieee1275/openfw.c
kern/main.c
kern/mm.c
kern/powerpc/ieee1275/startup.S
kern/sparc64/dl.c
kern/x86_64/dl.c
lib/arg.c
lib/efi/datetime.c
lib/hexdump.c
lib/i386/datetime.c
loader/efi/appleloader.c
loader/efi/chainloader.c
loader/i386/bsd.c
loader/i386/ieee1275/linux.c
loader/i386/pc/chainloader.c
loader/i386/pc/linux.c
loader/i386/pc/multiboot2.c
loader/multiboot2.c
loader/multiboot_loader.c
loader/powerpc/ieee1275/linux.c
normal/cmdline.c
normal/completion.c
normal/datetime.c
normal/menu_entry.c
normal/misc.c
term/efi/console.c
term/i386/pc/at_keyboard.c
term/i386/pc/console.c
term/i386/pc/serial.c
term/i386/pc/vga_text.c
term/ieee1275/ofconsole.c
term/terminfo.c
util/console.c
util/deviceiter.c
util/elf/grub-mkimage.c
util/grub-emu.c
util/grub-fstest.c
util/grub-mkconfig.in
util/grub-mkdevicemap.c
util/grub-pe2elf.c
util/grub.d/30_os-prober.in
util/hostfs.c
util/i386/pc/grub-install.in
util/i386/pc/grub-mkrescue.in
util/i386/pc/grub-setup.c
util/lvm.c
util/raid.c
util/usb.c
video/readers/jpeg.c
video/readers/png.c
video/readers/tga.c


On Tue, May 5, 2009 at 12:10 AM, Robert Millan <rmh@aybabtu.com> wrote:
>
> Hi all,
>
> Please remember to update copyright lines in files when you commit
> copyright significant changes. =A0As a general rule of thumb, if your
> commit modifies/adds more than 10 lines of code it's likely going to
> be copyright-significant. =A0And if in doubt, it's better to err on the
> safe side and update it anyway.
>
> It becomes a PITA at the end of each year when the full list of modified
> files needs to be checked manually.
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


