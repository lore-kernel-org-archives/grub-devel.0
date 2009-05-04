Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M12LO-0008BB-7B
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 13:52:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M12LM-0008B0-HE
	for grub-devel@gnu.org; Mon, 04 May 2009 13:52:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M12LK-00089I-Ej
	for grub-devel@gnu.org; Mon, 04 May 2009 13:52:44 -0400
Received: from [199.232.76.173] (port=33558 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M12LK-000895-Av
	for grub-devel@gnu.org; Mon, 04 May 2009 13:52:42 -0400
Received: from ey-out-1920.google.com ([74.125.78.145]:65505)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M12LI-00030U-Na
	for grub-devel@gnu.org; Mon, 04 May 2009 13:52:42 -0400
Received: by ey-out-1920.google.com with SMTP id 13so826085eye.24
	for <grub-devel@gnu.org>; Mon, 04 May 2009 10:52:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=0MTSIAAuFH12dgKWCJQTLvIQfkvYyV8NlDQ2wm87Msc=;
	b=k/YU89j5vQss3eG4vP3dXBrUZRAs3icVrI2U/AK/7HggEYYph56gx4E57eh/HwFWDM
	8knkupH72Qy9adg+keUqNAM0QhQE6cbloAR5y0IwOkdN/7yBvC3Mxhu90RqfvjMxOpK6
	glx97igg3sLaLuhXkJObfFmXhziA0jImjgmI8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=ImAYk4Zryv29d0WWVVduDc09E5z/EYlTARo1iEWcg9ilplNvS4mCeTvly2lolMzFqp
	/AkcJLe5OAifxjCApcByB5IKRzmnIZO9+yOtxoCLotwGk4XbJCmC3erMSoR17WCGg0Y4
	5N6+i7MRYLhLqomYyy65qtS7enVL4KARhaZdc=
MIME-Version: 1.0
Received: by 10.210.119.5 with SMTP id r5mr6478007ebc.30.1241459559676; Mon, 
	04 May 2009 10:52:39 -0700 (PDT)
In-Reply-To: <ca0f59980905041040y5dc9ca70h1482a1d70124a091@mail.gmail.com>
References: <20090504161048.GA16967@thorin>
	<ca0f59980905041040y5dc9ca70h1482a1d70124a091@mail.gmail.com>
Date: Mon, 4 May 2009 19:52:39 +0200
Message-ID: <d7ead6de0905041052m5fbd128bn75547f4a15f0fb08@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=000e0cd1fab60ebbb7046919d426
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
X-List-Received-Date: Mon, 04 May 2009 17:52:44 -0000

--000e0cd1fab60ebbb7046919d426
Content-Type: multipart/alternative; boundary=000e0cd1fab60ebba9046919d424

--000e0cd1fab60ebba9046919d424
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Mon, May 4, 2009 at 7:40 PM, Bean <bean123ch@gmail.com> wrote:

> Hi,
>
> Well, I just write a small script to detect files that needs updating.
> BTW, I use git to access the svn repository:
>
With the following script :
sed "s/  Free/,2009  Free/g;" < $1 > ./tmp
cp ./tmp $1

xargs and this list I generated a patch to update all these files

>
> grep -lie "Copyright (C).*\(199[0-9]\|200[^9]\) *Free" `git diff
> --stat @{2009-01-01}..HEAD 2>/dev/null | grep '|' | cut -d\  -f2`
> 2>/dev/null
>
> Here are the result:
> Makefile.in
> boot/i386/pc/boot.S
> bus/usb/ohci.c
> bus/usb/uhci.c
> bus/usb/usb.c
> bus/usb/usbhub.c
> bus/usb/usbtrans.c
> commands/blocklist.c
> commands/cat.c
> commands/cmp.c
> commands/crc.c
> commands/date.c
> commands/echo.c
> commands/halt.c
> commands/help.c
> commands/hexdump.c
> commands/i386/cpuid.c
> commands/i386/pc/halt.c
> commands/i386/pc/play.c
> commands/i386/pc/pxecmd.c
> commands/i386/pc/vbeinfo.c
> commands/i386/pc/vbetest.c
> commands/ieee1275/suspend.c
> commands/ls.c
> commands/lsmmap.c
> commands/read.c
> commands/reboot.c
> commands/search.c
> commands/sleep.c
> commands/test.c
> commands/usbtest.c
> configure
> disk/efi/efidisk.c
> disk/fs_uuid.c
> disk/i386/pc/biosdisk.c
> disk/ieee1275/nand.c
> disk/ieee1275/ofdisk.c
> disk/loopback.c
> disk/lvm.c
> disk/raid.c
> disk/scsi.c
> disk/usbms.c
> fs/affs.c
> fs/afs.c
> fs/cpio.c
> fs/ext2.c
> fs/fshelp.c
> fs/hfs.c
> fs/hfsplus.c
> fs/i386/pc/pxe.c
> fs/iso9660.c
> fs/jfs.c
> fs/minix.c
> fs/ntfs.c
> fs/reiserfs.c
> fs/sfs.c
> fs/udf.c
> fs/ufs.c
> fs/xfs.c
> gencmdlist.sh
> genfslist.sh
> genkernsyms.sh.in
> genmk.rb
> gensymlist.sh.in
> hello/hello.c
> hook/datehook.c
> include/grub/datetime.h
> include/grub/disk.h
> include/grub/dl.h
> include/grub/efi/api.h
> include/grub/efi/efi.h
> include/grub/efi/pe32.h
> include/grub/elf.h
> include/grub/err.h
> include/grub/fs.h
> include/grub/fshelp.h
> include/grub/gpt_partition.h
> include/grub/i386/bsd.h
> include/grub/i386/efi/loader.h
> include/grub/i386/ieee1275/loader.h
> include/grub/i386/linux.h
> include/grub/i386/pc/biosdisk.h
> include/grub/i386/pc/chainloader.h
> include/grub/i386/pc/init.h
> include/grub/i386/pc/memory.h
> include/grub/i386/pci.h
> include/grub/i386/pit.h
> include/grub/ieee1275/ieee1275.h
> include/grub/lib/arg.h
> include/grub/memory.h
> include/grub/misc.h
> include/grub/pci.h
> include/grub/powerpc/ieee1275/memory.h
> include/grub/sparc64/ieee1275/ieee1275.h
> include/grub/sparc64/kernel.h
> include/grub/sparc64/libgcc.h
> include/grub/symbol.h
> include/grub/term.h
> include/grub/types.h
> include/grub/usb.h
> include/grub/usbdesc.h
> include/grub/usbtrans.h
> include/grub/util/misc.h
> include/grub/x86_64/efi/loader.h
> kern/device.c
> kern/disk.c
> kern/dl.c
> kern/efi/efi.c
> kern/efi/mm.c
> kern/fs.c
> kern/i386/coreboot/init.c
> kern/i386/coreboot/startup.S
> kern/i386/efi/startup.S
> kern/i386/ieee1275/startup.S
> kern/i386/loader.S
> kern/i386/pc/init.c
> kern/i386/pc/startup.S
> kern/ieee1275/ieee1275.c
> kern/ieee1275/init.c
> kern/ieee1275/mmap.c
> kern/ieee1275/openfw.c
> kern/main.c
> kern/mm.c
> kern/powerpc/ieee1275/startup.S
> kern/sparc64/dl.c
> kern/x86_64/dl.c
> lib/arg.c
> lib/efi/datetime.c
> lib/hexdump.c
> lib/i386/datetime.c
> loader/efi/appleloader.c
> loader/efi/chainloader.c
> loader/i386/bsd.c
> loader/i386/ieee1275/linux.c
> loader/i386/pc/chainloader.c
> loader/i386/pc/linux.c
> loader/i386/pc/multiboot2.c
> loader/multiboot2.c
> loader/multiboot_loader.c
> loader/powerpc/ieee1275/linux.c
> normal/cmdline.c
> normal/completion.c
> normal/datetime.c
> normal/menu_entry.c
> normal/misc.c
> term/efi/console.c
> term/i386/pc/at_keyboard.c
> term/i386/pc/console.c
> term/i386/pc/serial.c
> term/i386/pc/vga_text.c
> term/ieee1275/ofconsole.c
> term/terminfo.c
> util/console.c
> util/deviceiter.c
> util/elf/grub-mkimage.c
> util/grub-emu.c
> util/grub-fstest.c
> util/grub-mkconfig.in
> util/grub-mkdevicemap.c
> util/grub-pe2elf.c
> util/grub.d/30_os-prober.in
> util/hostfs.c
> util/i386/pc/grub-install.in
> util/i386/pc/grub-mkrescue.in
> util/i386/pc/grub-setup.c
> util/lvm.c
> util/raid.c
> util/usb.c
> video/readers/jpeg.c
> video/readers/png.c
> video/readers/tga.c
>
>
> On Tue, May 5, 2009 at 12:10 AM, Robert Millan <rmh@aybabtu.com> wrote:
> >
> > Hi all,
> >
> > Please remember to update copyright lines in files when you commit
> > copyright significant changes.  As a general rule of thumb, if your
> > commit modifies/adds more than 10 lines of code it's likely going to
> > be copyright-significant.  And if in doubt, it's better to err on the
> > safe side and update it anyway.
> >
> > It becomes a PITA at the end of each year when the full list of modified
> > files needs to be checked manually.
> >
> > --
> > Robert Millan
> >
> >  The DRM opt-in fallacy: "Your data belongs to us. We will decide when
> (and
> >  how) you may access your data; but nobody's threatening your freedom: we
> >  still allow you to remove your data and not access it at all."
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
>
> --
> Bean
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

--000e0cd1fab60ebba9046919d424
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Mon, May 4, 2009 at 7:40 PM, Bean <sp=
an dir=3D"ltr">&lt;<a href=3D"mailto:bean123ch@gmail.com">bean123ch@gmail.c=
om</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"bord=
er-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-l=
eft: 1ex;">
Hi,<br>
<br>
Well, I just write a small script to detect files that needs updating.<br>
BTW, I use git to access the svn repository:<br>
</blockquote><div>With the following script :<br>sed &quot;s/=A0 Free/,2009=
=A0 Free/g;&quot; &lt; $1 &gt; ./tmp<br>cp ./tmp $1<br><br>xargs and this l=
ist I generated a patch to update all these files<br></div><blockquote clas=
s=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margi=
n: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
grep -lie &quot;Copyright (C).*\(199[0-9]\|200[^9]\) *Free&quot; `git diff<=
br>
--stat @{2009-01-01}..HEAD 2&gt;/dev/null | grep &#39;|&#39; | cut -d\ =A0-=
f2`<br>
2&gt;/dev/null<br>
<br>
Here are the result:<br>
Makefile.in<br>
boot/i386/pc/boot.S<br>
bus/usb/ohci.c<br>
bus/usb/uhci.c<br>
bus/usb/usb.c<br>
bus/usb/usbhub.c<br>
bus/usb/usbtrans.c<br>
commands/blocklist.c<br>
commands/cat.c<br>
commands/cmp.c<br>
commands/crc.c<br>
commands/date.c<br>
commands/echo.c<br>
commands/halt.c<br>
commands/help.c<br>
commands/hexdump.c<br>
commands/i386/cpuid.c<br>
commands/i386/pc/halt.c<br>
commands/i386/pc/play.c<br>
commands/i386/pc/pxecmd.c<br>
commands/i386/pc/vbeinfo.c<br>
commands/i386/pc/vbetest.c<br>
commands/ieee1275/suspend.c<br>
commands/ls.c<br>
commands/lsmmap.c<br>
commands/read.c<br>
commands/reboot.c<br>
commands/search.c<br>
commands/sleep.c<br>
commands/test.c<br>
commands/usbtest.c<br>
configure<br>
disk/efi/efidisk.c<br>
disk/fs_uuid.c<br>
disk/i386/pc/biosdisk.c<br>
disk/ieee1275/nand.c<br>
disk/ieee1275/ofdisk.c<br>
disk/loopback.c<br>
disk/lvm.c<br>
disk/raid.c<br>
disk/scsi.c<br>
disk/usbms.c<br>
fs/affs.c<br>
fs/afs.c<br>
fs/cpio.c<br>
fs/ext2.c<br>
fs/fshelp.c<br>
fs/hfs.c<br>
fs/hfsplus.c<br>
fs/i386/pc/pxe.c<br>
fs/iso9660.c<br>
fs/jfs.c<br>
fs/minix.c<br>
fs/ntfs.c<br>
fs/reiserfs.c<br>
fs/sfs.c<br>
fs/udf.c<br>
fs/ufs.c<br>
fs/xfs.c<br>
gencmdlist.sh<br>
genfslist.sh<br>
<a href=3D"http://genkernsyms.sh.in" target=3D"_blank">genkernsyms.sh.in</a=
><br>
genmk.rb<br>
<a href=3D"http://gensymlist.sh.in" target=3D"_blank">gensymlist.sh.in</a><=
br>
hello/hello.c<br>
hook/datehook.c<br>
include/grub/datetime.h<br>
include/grub/disk.h<br>
include/grub/dl.h<br>
include/grub/efi/api.h<br>
include/grub/efi/efi.h<br>
include/grub/efi/pe32.h<br>
include/grub/elf.h<br>
include/grub/err.h<br>
include/grub/fs.h<br>
include/grub/fshelp.h<br>
include/grub/gpt_partition.h<br>
include/grub/i386/bsd.h<br>
include/grub/i386/efi/loader.h<br>
include/grub/i386/ieee1275/loader.h<br>
include/grub/i386/linux.h<br>
include/grub/i386/pc/biosdisk.h<br>
include/grub/i386/pc/chainloader.h<br>
include/grub/i386/pc/init.h<br>
include/grub/i386/pc/memory.h<br>
include/grub/i386/pci.h<br>
include/grub/i386/pit.h<br>
include/grub/ieee1275/ieee1275.h<br>
include/grub/lib/arg.h<br>
include/grub/memory.h<br>
include/grub/misc.h<br>
include/grub/pci.h<br>
include/grub/powerpc/ieee1275/memory.h<br>
include/grub/sparc64/ieee1275/ieee1275.h<br>
include/grub/sparc64/kernel.h<br>
include/grub/sparc64/libgcc.h<br>
include/grub/symbol.h<br>
include/grub/term.h<br>
include/grub/types.h<br>
include/grub/usb.h<br>
include/grub/usbdesc.h<br>
include/grub/usbtrans.h<br>
include/grub/util/misc.h<br>
include/grub/x86_64/efi/loader.h<br>
kern/device.c<br>
kern/disk.c<br>
kern/dl.c<br>
kern/efi/efi.c<br>
kern/efi/mm.c<br>
kern/fs.c<br>
kern/i386/coreboot/init.c<br>
kern/i386/coreboot/startup.S<br>
kern/i386/efi/startup.S<br>
kern/i386/ieee1275/startup.S<br>
kern/i386/loader.S<br>
kern/i386/pc/init.c<br>
kern/i386/pc/startup.S<br>
kern/ieee1275/ieee1275.c<br>
kern/ieee1275/init.c<br>
kern/ieee1275/mmap.c<br>
kern/ieee1275/openfw.c<br>
kern/main.c<br>
kern/mm.c<br>
kern/powerpc/ieee1275/startup.S<br>
kern/sparc64/dl.c<br>
kern/x86_64/dl.c<br>
lib/arg.c<br>
lib/efi/datetime.c<br>
lib/hexdump.c<br>
lib/i386/datetime.c<br>
loader/efi/appleloader.c<br>
loader/efi/chainloader.c<br>
loader/i386/bsd.c<br>
loader/i386/ieee1275/linux.c<br>
loader/i386/pc/chainloader.c<br>
loader/i386/pc/linux.c<br>
loader/i386/pc/multiboot2.c<br>
loader/multiboot2.c<br>
loader/multiboot_loader.c<br>
loader/powerpc/ieee1275/linux.c<br>
normal/cmdline.c<br>
normal/completion.c<br>
normal/datetime.c<br>
normal/menu_entry.c<br>
normal/misc.c<br>
term/efi/console.c<br>
term/i386/pc/at_keyboard.c<br>
term/i386/pc/console.c<br>
term/i386/pc/serial.c<br>
term/i386/pc/vga_text.c<br>
term/ieee1275/ofconsole.c<br>
term/terminfo.c<br>
util/console.c<br>
util/deviceiter.c<br>
util/elf/grub-mkimage.c<br>
util/grub-emu.c<br>
util/grub-fstest.c<br>
util/<a href=3D"http://grub-mkconfig.in" target=3D"_blank">grub-mkconfig.in=
</a><br>
util/grub-mkdevicemap.c<br>
util/grub-pe2elf.c<br>
util/grub.d/<a href=3D"http://30_os-prober.in" target=3D"_blank">30_os-prob=
er.in</a><br>
util/hostfs.c<br>
util/i386/pc/<a href=3D"http://grub-install.in" target=3D"_blank">grub-inst=
all.in</a><br>
util/i386/pc/<a href=3D"http://grub-mkrescue.in" target=3D"_blank">grub-mkr=
escue.in</a><br>
util/i386/pc/grub-setup.c<br>
util/lvm.c<br>
util/raid.c<br>
util/usb.c<br>
video/readers/jpeg.c<br>
video/readers/png.c<br>
video/readers/tga.c<br>
<div><div></div><div class=3D"h5"><br>
<br>
On Tue, May 5, 2009 at 12:10 AM, Robert Millan &lt;<a href=3D"mailto:rmh@ay=
babtu.com">rmh@aybabtu.com</a>&gt; wrote:<br>
&gt;<br>
&gt; Hi all,<br>
&gt;<br>
&gt; Please remember to update copyright lines in files when you commit<br>
&gt; copyright significant changes. =A0As a general rule of thumb, if your<=
br>
&gt; commit modifies/adds more than 10 lines of code it&#39;s likely going =
to<br>
&gt; be copyright-significant. =A0And if in doubt, it&#39;s better to err o=
n the<br>
&gt; safe side and update it anyway.<br>
&gt;<br>
&gt; It becomes a PITA at the end of each year when the full list of modifi=
ed<br>
&gt; files needs to be checked manually.<br>
&gt;<br>
&gt; --<br>
&gt; Robert Millan<br>
&gt;<br>
&gt; =A0The DRM opt-in fallacy: &quot;Your data belongs to us. We will deci=
de when (and<br>
&gt; =A0how) you may access your data; but nobody&#39;s threatening your fr=
eedom: we<br>
&gt; =A0still allow you to remove your data and not access it at all.&quot;=
<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D=
"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
<br>
<br>
<br>
</div></div>--<br>
<font color=3D"#888888">Bean<br>
</font><div><div></div><div class=3D"h5"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br>

--000e0cd1fab60ebba9046919d424--
--000e0cd1fab60ebbb7046919d426
Content-Type: text/x-diff; charset=US-ASCII; name="copy2009.diff"
Content-Disposition: attachment; filename="copy2009.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fubgyja90

ZGlmZiAtLWdpdCBhL2Jvb3QvaTM4Ni9wYy9ib290LlMgYi9ib290L2kzODYvcGMvYm9vdC5TCmlu
ZGV4IDgwNTY3MzEuLjg0MTI5NDggMTAwNjQ0Ci0tLSBhL2Jvb3QvaTM4Ni9wYy9ib290LlMKKysr
IGIvYm9vdC9pMzg2L3BjL2Jvb3QuUwpAQCAtMSw3ICsxLDcgQEAKIC8qIC0qLUFzbS0qLSAqLwog
LyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0
IChDKSAxOTk5LDIwMDAsMjAwMSwyMDAyLDIwMDUsMjAwNiwyMDA3LDIwMDggIEZyZWUgU29mdHdh
cmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMTk5OSwyMDAwLDIwMDEsMjAw
MiwyMDA1LDIwMDYsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5j
LgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0
IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFs
IFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvYnVzL3VzYi9vaGNp
LmMgYi9idXMvdXNiL29oY2kuYwppbmRleCA2ZmZhODRiLi42MzVhYzk2IDEwMDY0NAotLS0gYS9i
dXMvdXNiL29oY2kuYworKysgYi9idXMvdXNiL29oY2kuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIG9o
Y2kuYyAtIE9IQ0kgU3VwcG9ydC4gICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVk
IEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRh
dGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZv
dW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJl
ZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRo
ZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBh
L2J1cy91c2IvdWhjaS5jIGIvYnVzL3VzYi91aGNpLmMKaW5kZXggODQwNmFlZC4uZWUxNzhlYiAx
MDA2NDQKLS0tIGEvYnVzL3VzYi91aGNpLmMKKysrIGIvYnVzL3VzYi91aGNpLmMKQEAgLTEsNyAr
MSw3IEBACiAvKiB1aGNpLmMgLSBVSENJIFN1cHBvcnQuICAqLwogLyoKICAqICBHUlVCICAtLSAg
R1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA4ICBGcmVlIFNv
ZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDgsMjAwOSAgRnJl
ZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2Fy
ZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRo
ZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5
CmRpZmYgLS1naXQgYS9idXMvdXNiL3VzYi5jIGIvYnVzL3VzYi91c2IuYwppbmRleCBhMzA1OThm
Li5mODc4NjY1IDEwMDY0NAotLS0gYS9idXMvdXNiL3VzYi5jCisrKyBiL2J1cy91c2IvdXNiLmMK
QEAgLTEsNyArMSw3IEBACiAvKiB1c2IuYyAtIEdlbmVyaWMgVVNCIGludGVyZmFjZXMuICAqLwog
LyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0
IChDKSAyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQg
KEMpIDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdS
VUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlm
eQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vu
c2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9idXMvdXNiL3VzYmh1Yi5jIGIvYnVzL3Vz
Yi91c2JodWIuYwppbmRleCBiYTA5MjVhLi4xODhkMjFjIDEwMDY0NAotLS0gYS9idXMvdXNiL3Vz
Ymh1Yi5jCisrKyBiL2J1cy91c2IvdXNiaHViLmMKQEAgLTEsNyArMSw3IEBACiAvKiB1c2IuYyAt
IFVTQiBIdWIgU3VwcG9ydC4gICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJv
b3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlv
biwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5k
YXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlz
dHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBH
TlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2J1
cy91c2IvdXNidHJhbnMuYyBiL2J1cy91c2IvdXNidHJhbnMuYwppbmRleCBmZDgyOTU3Li5kMTZi
NDgwIDEwMDY0NAotLS0gYS9idXMvdXNiL3VzYnRyYW5zLmMKKysrIGIvYnVzL3VzYi91c2J0cmFu
cy5jCkBAIC0xLDcgKzEsNyBAQAogLyogdXNidHJhbnMuYyAtIFVTQiBUcmFuc2ZlcnMgYW5kIFRy
YW5zYWN0aW9ucy4gICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2Fk
ZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5j
LgorICogIENvcHlyaWdodCAoQykgMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24s
IEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0
ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2Vu
ZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2NvbW1hbmRz
L2Jsb2NrbGlzdC5jIGIvY29tbWFuZHMvYmxvY2tsaXN0LmMKaW5kZXggMjA1NzI5MS4uMWFkZThh
NCAxMDA2NDQKLS0tIGEvY29tbWFuZHMvYmxvY2tsaXN0LmMKKysrIGIvY29tbWFuZHMvYmxvY2ts
aXN0LmMKQEAgLTEsNyArMSw3IEBACiAvKiBibG9ja2xpc3QuYyAtIHByaW50IHRoZSBibG9jayBs
aXN0IG9mIGEgZmlsZSAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9h
ZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA2LDIwMDcgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlv
biwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNiwyMDA3LDIwMDkgIEZyZWUgU29mdHdhcmUg
Rm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4g
cmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2Yg
dGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0
IGEvY29tbWFuZHMvY2F0LmMgYi9jb21tYW5kcy9jYXQuYwppbmRleCBmMmQ1ZjFjLi5jOTBkNzhi
IDEwMDY0NAotLS0gYS9jb21tYW5kcy9jYXQuYworKysgYi9jb21tYW5kcy9jYXQuYwpAQCAtMSw3
ICsxLDcgQEAKIC8qIGNhdC5jIC0gY29tbWFuZCB0byBzaG93IHRoZSBjb250ZW50cyBvZiBhIGZp
bGUgICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBD
b3B5cmlnaHQgKEMpIDIwMDMsMjAwNSwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlv
biwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwMywyMDA1LDIwMDcsMjAwOCwyMDA5ICBGcmVl
IFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJl
OiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhl
IHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkK
ZGlmZiAtLWdpdCBhL2NvbW1hbmRzL2NtcC5jIGIvY29tbWFuZHMvY21wLmMKaW5kZXggYjVkNGY4
ZC4uNzViNWEyNiAxMDA2NDQKLS0tIGEvY29tbWFuZHMvY21wLmMKKysrIGIvY29tbWFuZHMvY21w
LmMKQEAgLTEsNyArMSw3IEBACiAvKiBjbWQuYyAtIGNvbW1hbmQgdG8gY21wIGFuIG9wZXJhdGlu
ZyBzeXN0ZW0gKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgot
ICogIENvcHlyaWdodCAoQykgMjAwMywyMDA1LDIwMDYsMjAwNyAgRnJlZSBTb2Z0d2FyZSBGb3Vu
ZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDAzLDIwMDUsMjAwNiwyMDA3LDIwMDkg
IEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29m
dHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRl
ciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hl
ZCBieQpkaWZmIC0tZ2l0IGEvY29tbWFuZHMvY3JjLmMgYi9jb21tYW5kcy9jcmMuYwppbmRleCA2
YjRiMWQxLi43YjE5MmVhIDEwMDY0NAotLS0gYS9jb21tYW5kcy9jcmMuYworKysgYi9jb21tYW5k
cy9jcmMuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIGNyYy5jIC0gY29tbWFuZCB0byBjYWxjdWxhdGUg
dGhlIGNyYzMyIGNoZWNrc3VtIG9mIGEgZmlsZSAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5k
IFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwOCAgRnJlZSBTb2Z0d2Fy
ZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA4LDIwMDkgIEZyZWUgU29m
dHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlv
dSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVy
bXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZm
IC0tZ2l0IGEvY29tbWFuZHMvZGF0ZS5jIGIvY29tbWFuZHMvZGF0ZS5jCmluZGV4IDFkNjA5NjQu
LmMzNmE3YjQgMTAwNjQ0Ci0tLSBhL2NvbW1hbmRzL2RhdGUuYworKysgYi9jb21tYW5kcy9kYXRl
LmMKQEAgLTEsNyArMSw3IEBACiAvKiBkYXRlLmMgLSBjb21tYW5kIHRvIGRpc3BsYXkvc2V0IGN1
cnJlbnQgZGF0ZXRpbWUuICAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290
bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24s
IEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0
aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3Ry
aWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05V
IEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9jb21t
YW5kcy9lY2hvLmMgYi9jb21tYW5kcy9lY2hvLmMKaW5kZXggZjNiNWY4Ny4uYmEwNjY0NCAxMDA2
NDQKLS0tIGEvY29tbWFuZHMvZWNoby5jCisrKyBiL2NvbW1hbmRzL2VjaG8uYwpAQCAtMSw3ICsx
LDcgQEAKIC8qIGVjaG8uYyAtIENvbW1hbmQgdG8gZGlzcGxheSBhIGxpbmUgb2YgdGV4dCAgKi8K
IC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdo
dCAoQykgMjAwNiwyMDA3ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5
cmlnaHQgKEMpIDIwMDYsMjAwNywyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4K
ICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBh
bmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQ
dWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2NvbW1hbmRzL2hhbHQu
YyBiL2NvbW1hbmRzL2hhbHQuYwppbmRleCBiOTAyNDE4Li42YjAzNTJlIDEwMDY0NAotLS0gYS9j
b21tYW5kcy9oYWx0LmMKKysrIGIvY29tbWFuZHMvaGFsdC5jCkBAIC0xLDcgKzEsNyBAQAogLyog
aGFsdC5jIC0gY29tbWFuZCB0byBoYWx0IHRoZSBjb21wdXRlci4gICovCiAvKgogICogIEdSVUIg
IC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDUsMjAw
NywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMp
IDIwMDUsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoK
ICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9v
ciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1Ymxp
YyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvY29tbWFuZHMvaGVscC5jIGIv
Y29tbWFuZHMvaGVscC5jCmluZGV4IDYxNTlhNjMuLjdiMTk3N2UgMTAwNjQ0Ci0tLSBhL2NvbW1h
bmRzL2hlbHAuYworKysgYi9jb21tYW5kcy9oZWxwLmMKQEAgLTEsNyArMSw3IEBACiAvKiBoZWxw
LmMgLSBjb21tYW5kIHRvIHNob3cgYSBoZWxwIHRleHQuICAqLwogLyoKICAqICBHUlVCICAtLSAg
R1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA1LDIwMDcsMjAw
OCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA1
LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAg
R1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9k
aWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGlj
ZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2NvbW1hbmRzL2hleGR1bXAuYyBiL2Nv
bW1hbmRzL2hleGR1bXAuYwppbmRleCAwZTU2MGMwLi4xMjRkOTFiIDEwMDY0NAotLS0gYS9jb21t
YW5kcy9oZXhkdW1wLmMKKysrIGIvY29tbWFuZHMvaGV4ZHVtcC5jCkBAIC0xLDcgKzEsNyBAQAog
LyogaGV4ZHVtcC5jIC0gY29tbWFuZCB0byBkdW1wIHRoZSBjb250ZW50cyBvZiBhIGZpbGUgb3Ig
bWVtb3J5ICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAq
ICBDb3B5cmlnaHQgKEMpIDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMu
CisgKiAgQ29weXJpZ2h0IChDKSAyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0
aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3Ry
aWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05V
IEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9jb21t
YW5kcy9pMzg2L2NwdWlkLmMgYi9jb21tYW5kcy9pMzg2L2NwdWlkLmMKaW5kZXggYjgwYjE0Yy4u
MGFkY2I0OSAxMDA2NDQKLS0tIGEvY29tbWFuZHMvaTM4Ni9jcHVpZC5jCisrKyBiL2NvbW1hbmRz
L2kzODYvY3B1aWQuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIGNwdWlkLmMgLSB0ZXN0IGZvciBDUFUg
ZmVhdHVyZXMgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgot
ICogIENvcHlyaWdodCAoQykgMjAwNiwgMjAwNyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJ
bmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA2LCAyMDA3LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91
bmRhdGlvbiwgSW5jLgogICogIEJhc2VkIG9uIGdjYy9nY2MvY29uZmlnL2kzODYvZHJpdmVyLWkz
ODYuYwogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRl
IGl0IGFuZC9vciBtb2RpZnkKZGlmZiAtLWdpdCBhL2NvbW1hbmRzL2kzODYvcGMvaGFsdC5jIGIv
Y29tbWFuZHMvaTM4Ni9wYy9oYWx0LmMKaW5kZXggYWRkODYzMS4uOGIxYzFhZSAxMDA2NDQKLS0t
IGEvY29tbWFuZHMvaTM4Ni9wYy9oYWx0LmMKKysrIGIvY29tbWFuZHMvaTM4Ni9wYy9oYWx0LmMK
QEAgLTEsNyArMSw3IEBACiAvKiBoYWx0LmMgLSBjb21tYW5kIHRvIGhhbHQgdGhlIGNvbXB1dGVy
LiAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENv
cHlyaWdodCAoQykgMjAwNSwyMDA3ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAq
ICBDb3B5cmlnaHQgKEMpIDIwMDUsMjAwNywyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24s
IEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0
ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2Vu
ZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2NvbW1hbmRz
L2kzODYvcGMvcGxheS5jIGIvY29tbWFuZHMvaTM4Ni9wYy9wbGF5LmMKaW5kZXggZjk1MTJjZS4u
MTgzNWI4ZiAxMDA2NDQKLS0tIGEvY29tbWFuZHMvaTM4Ni9wYy9wbGF5LmMKKysrIGIvY29tbWFu
ZHMvaTM4Ni9wYy9wbGF5LmMKQEAgLTEsNyArMSw3IEBACiAvKiBwbGF5LmMgLSBjb21tYW5kIHRv
IHBsYXkgYSB0dW5lICAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9h
ZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA1LDIwMDcgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlv
biwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNSwyMDA3LDIwMDkgIEZyZWUgU29mdHdhcmUg
Rm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4g
cmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2Yg
dGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0
IGEvY29tbWFuZHMvaTM4Ni9wYy9weGVjbWQuYyBiL2NvbW1hbmRzL2kzODYvcGMvcHhlY21kLmMK
aW5kZXggZGY1Mzg3MC4uOGVkOGQxYyAxMDA2NDQKLS0tIGEvY29tbWFuZHMvaTM4Ni9wYy9weGVj
bWQuYworKysgYi9jb21tYW5kcy9pMzg2L3BjL3B4ZWNtZC5jCkBAIC0xLDcgKzEsNyBAQAogLyog
cHhlLmMgLSBjb21tYW5kIHRvIGNvbnRyb2wgdGhlIHB4ZSBkcml2ZXIgICovCiAvKgogICogIEdS
VUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDgg
IEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwOCwy
MDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVl
IHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQg
dW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJs
aXNoZWQgYnkKZGlmZiAtLWdpdCBhL2NvbW1hbmRzL2kzODYvcGMvdmJlaW5mby5jIGIvY29tbWFu
ZHMvaTM4Ni9wYy92YmVpbmZvLmMKaW5kZXggM2MzOTdhMS4uNWEwM2E0ZCAxMDA2NDQKLS0tIGEv
Y29tbWFuZHMvaTM4Ni9wYy92YmVpbmZvLmMKKysrIGIvY29tbWFuZHMvaTM4Ni9wYy92YmVpbmZv
LmMKQEAgLTEsNyArMSw3IEBACiAvKiB2YmVpbmZvLmMgLSBjb21tYW5kIHRvIGxpc3QgY29tcGF0
aWJsZSBWQkUgdmlkZW8gbW9kZXMuICAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmll
ZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA1LDIwMDcsMjAwOCAgRnJlZSBTb2Z0
d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA1LDIwMDcsMjAwOCwy
MDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVl
IHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQg
dW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJs
aXNoZWQgYnkKZGlmZiAtLWdpdCBhL2NvbW1hbmRzL2kzODYvcGMvdmJldGVzdC5jIGIvY29tbWFu
ZHMvaTM4Ni9wYy92YmV0ZXN0LmMKaW5kZXggYmZjZjIxNS4uNGFjYTk3ZCAxMDA2NDQKLS0tIGEv
Y29tbWFuZHMvaTM4Ni9wYy92YmV0ZXN0LmMKKysrIGIvY29tbWFuZHMvaTM4Ni9wYy92YmV0ZXN0
LmMKQEAgLTEsNyArMSw3IEBACiAvKiB2YmV0ZXN0LmMgLSBjb21tYW5kIHRvIHRlc3QgVkVTQSBC
SU9TIEV4dGVuc2lvbiAyLjArIHN1cHBvcnQuICAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQg
VW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA1LDIwMDcgIEZyZWUgU29m
dHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNSwyMDA3LDIwMDkg
IEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29m
dHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRl
ciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hl
ZCBieQpkaWZmIC0tZ2l0IGEvY29tbWFuZHMvaWVlZTEyNzUvc3VzcGVuZC5jIGIvY29tbWFuZHMv
aWVlZTEyNzUvc3VzcGVuZC5jCmluZGV4IDAyOGRkM2MuLjg4NmRiYWMgMTAwNjQ0Ci0tLSBhL2Nv
bW1hbmRzL2llZWUxMjc1L3N1c3BlbmQuYworKysgYi9jb21tYW5kcy9pZWVlMTI3NS9zdXNwZW5k
LmMKQEAgLTEsNyArMSw3IEBACiAvKiBzdXNwZW5kLmMgLSBjb21tYW5kIHRvIHN1c3BlbmQgR1JV
QiBhbmQgcmV0dXJuIHRvIE9wZW4gRmlybXdhcmUgICovCiAvKgogICogIEdSVUIgIC0tICBHUmFu
ZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDUsMjAwNyAgRnJlZSBT
b2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA1LDIwMDcsMjAw
OSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBz
b2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVu
ZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlz
aGVkIGJ5CmRpZmYgLS1naXQgYS9jb21tYW5kcy9scy5jIGIvY29tbWFuZHMvbHMuYwppbmRleCBm
YjM4ZmFiLi5mNjRjZTE0IDEwMDY0NAotLS0gYS9jb21tYW5kcy9scy5jCisrKyBiL2NvbW1hbmRz
L2xzLmMKQEAgLTEsNyArMSw3IEBACiAvKiBscy5jIC0gY29tbWFuZCB0byBsaXN0IGZpbGVzIGFu
ZCBkZXZpY2VzICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIK
LSAqICBDb3B5cmlnaHQgKEMpIDIwMDMsMjAwNSwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91
bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwMywyMDA1LDIwMDcsMjAwOCwyMDA5
ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNv
ZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5k
ZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNo
ZWQgYnkKZGlmZiAtLWdpdCBhL2NvbW1hbmRzL2xzbW1hcC5jIGIvY29tbWFuZHMvbHNtbWFwLmMK
aW5kZXggMDlmMTQxZS4uOTZhMjY2MiAxMDA2NDQKLS0tIGEvY29tbWFuZHMvbHNtbWFwLmMKKysr
IGIvY29tbWFuZHMvbHNtbWFwLmMKQEAgLTEsNiArMSw2IEBACiAvKgogICogIEdSVUIgIC0tICBH
UmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDggIEZyZWUgU29m
dHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwOCwyMDA5ICBGcmVl
IFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJl
OiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhl
IHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkK
ZGlmZiAtLWdpdCBhL2NvbW1hbmRzL3JlYWQuYyBiL2NvbW1hbmRzL3JlYWQuYwppbmRleCA4MmIz
MGI0Li42YjdhMGViIDEwMDY0NAotLS0gYS9jb21tYW5kcy9yZWFkLmMKKysrIGIvY29tbWFuZHMv
cmVhZC5jCkBAIC0xLDcgKzEsNyBAQAogLyogcmVhZC5jIC0gQ29tbWFuZCB0byByZWFkIHZhcmlh
YmxlcyBmcm9tIHVzZXIuICAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290
bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBG
b3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA2LDIwMDcsMjAwOCwyMDA5ICBG
cmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3
YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIg
dGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQg
YnkKZGlmZiAtLWdpdCBhL2NvbW1hbmRzL3JlYm9vdC5jIGIvY29tbWFuZHMvcmVib290LmMKaW5k
ZXggMTFiY2VlYi4uZjFmZjg2MyAxMDA2NDQKLS0tIGEvY29tbWFuZHMvcmVib290LmMKKysrIGIv
Y29tbWFuZHMvcmVib290LmMKQEAgLTEsNyArMSw3IEBACiAvKiByZWJvb3QuYyAtIGNvbW1hbmQg
dG8gcmVib290IHRoZSBjb21wdXRlci4gICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlm
aWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDUsMjAwNywyMDA4ICBGcmVlIFNv
ZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDUsMjAwNywyMDA4
LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZy
ZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBp
dCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1
Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvY29tbWFuZHMvc2VhcmNoLmMgYi9jb21tYW5kcy9zZWFy
Y2guYwppbmRleCAwMzg4NGE5Li42YWI0ZWQ1IDEwMDY0NAotLS0gYS9jb21tYW5kcy9zZWFyY2gu
YworKysgYi9jb21tYW5kcy9zZWFyY2guYwpAQCAtMSw3ICsxLDcgQEAKIC8qIHNlYXJjaC5jIC0g
c2VhcmNoIGRldmljZXMgYmFzZWQgb24gYSBmaWxlIG9yIGEgZmlsZXN5c3RlbSBsYWJlbCAqLwog
LyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0
IChDKSAyMDA1LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAg
Q29weXJpZ2h0IChDKSAyMDA1LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRp
b24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJp
YnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUg
R2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2NvbW1h
bmRzL3NsZWVwLmMgYi9jb21tYW5kcy9zbGVlcC5jCmluZGV4IGM5ZDUzMzMuLjgwMmNhZTUgMTAw
NjQ0Ci0tLSBhL2NvbW1hbmRzL3NsZWVwLmMKKysrIGIvY29tbWFuZHMvc2xlZXAuYwpAQCAtMSw3
ICsxLDcgQEAKIC8qIHNsZWVwLmMgLSBDb21tYW5kIHRvIHdhaXQgYSBzcGVjaWZpZWQgbnVtYmVy
IG9mIHNlY29uZHMuICAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9h
ZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3Vu
ZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVl
IFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJl
OiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhl
IHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkK
ZGlmZiAtLWdpdCBhL2NvbW1hbmRzL3Rlc3QuYyBiL2NvbW1hbmRzL3Rlc3QuYwppbmRleCA2OGI1
ZWZlLi4zYzcwNmJjIDEwMDY0NAotLS0gYS9jb21tYW5kcy90ZXN0LmMKKysrIGIvY29tbWFuZHMv
dGVzdC5jCkBAIC0xLDcgKzEsNyBAQAogLyogdGVzdC5jIC0tIFRoZSB0ZXN0IGNvbW1hbmQuLiAg
Ki8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHly
aWdodCAoQykgMjAwNSwyMDA3ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBD
b3B5cmlnaHQgKEMpIDIwMDUsMjAwNywyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIElu
Yy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBp
dCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJh
bCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2NvbW1hbmRzL3Vz
YnRlc3QuYyBiL2NvbW1hbmRzL3VzYnRlc3QuYwppbmRleCAwMTlkM2ZlLi5mMDQ5NDJhIDEwMDY0
NAotLS0gYS9jb21tYW5kcy91c2J0ZXN0LmMKKysrIGIvY29tbWFuZHMvdXNidGVzdC5jCkBAIC0x
LDcgKzEsNyBAQAogLyogdXNidGVzdC5jIC0gdGVzdCBtb2R1bGUgZm9yIFVTQiAqLwogLyoKICAq
ICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAy
MDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIw
MDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMg
ZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICog
IGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMg
cHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9kaXNrL2VmaS9lZmlkaXNrLmMgYi9kaXNrL2VmaS9l
ZmlkaXNrLmMKaW5kZXggNzY3ZWJmOC4uZTVmYjQxNCAxMDA2NDQKLS0tIGEvZGlzay9lZmkvZWZp
ZGlzay5jCisrKyBiL2Rpc2svZWZpL2VmaWRpc2suYwpAQCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAg
R1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAw
NiwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdo
dCAoQykgMjAwNiwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMu
CiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQg
YW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwg
UHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9kaXNrL2ZzX3V1aWQu
YyBiL2Rpc2svZnNfdXVpZC5jCmluZGV4IGU5ODg4YTcuLjAxNTkyNjAgMTAwNjQ0Ci0tLSBhL2Rp
c2svZnNfdXVpZC5jCisrKyBiL2Rpc2svZnNfdXVpZC5jCkBAIC0xLDcgKzEsNyBAQAogLyogZnNf
dXVpZC5jIC0gQWNjZXNzIGRpc2tzIGJ5IHRoZWlyIGZpbGVzeXN0ZW0gVVVJRC4gICovCiAvKgog
ICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMp
IDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0
IChDKSAyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgog
ICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29y
IG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGlj
IExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9kaXNrL2kzODYvcGMvYmlvc2Rp
c2suYyBiL2Rpc2svaTM4Ni9wYy9iaW9zZGlzay5jCmluZGV4IGJhMWViNzcuLmJlOGU2NDggMTAw
NjQ0Ci0tLSBhL2Rpc2svaTM4Ni9wYy9iaW9zZGlzay5jCisrKyBiL2Rpc2svaTM4Ni9wYy9iaW9z
ZGlzay5jCkBAIC0xLDYgKzEsNiBAQAogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBC
b290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAxOTk5LDIwMDAsMjAwMSwyMDAyLDIwMDMsMjAw
NCwyMDA1LDIwMDYsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAq
ICBDb3B5cmlnaHQgKEMpIDE5OTksMjAwMCwyMDAxLDIwMDIsMjAwMywyMDA0LDIwMDUsMjAwNiwy
MDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdS
VUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlm
eQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vu
c2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9kaXNrL2llZWUxMjc1L29mZGlzay5jIGIv
ZGlzay9pZWVlMTI3NS9vZmRpc2suYwppbmRleCBlMmM3ODY3Li41YmE1MDU3IDEwMDY0NAotLS0g
YS9kaXNrL2llZWUxMjc1L29mZGlzay5jCisrKyBiL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMKQEAg
LTEsNyArMSw3IEBACiAvKiBvZmRpc2suYyAtIE9wZW4gRmlybXdhcmUgZGlzayBhY2Nlc3MuICAq
LwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJp
Z2h0IChDKSAyMDA0LDIwMDYsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIElu
Yy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDQsMjAwNiwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0
d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91
IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJt
cyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYg
LS1naXQgYS9kaXNrL2xvb3BiYWNrLmMgYi9kaXNrL2xvb3BiYWNrLmMKaW5kZXggM2NiMmJmMC4u
NTdkMmM3MiAxMDA2NDQKLS0tIGEvZGlzay9sb29wYmFjay5jCisrKyBiL2Rpc2svbG9vcGJhY2su
YwpAQCAtMSw3ICsxLDcgQEAKIC8qIGxvb3BiYWNrLmMgLSBjb21tYW5kIHRvIGFkZCBsb29wYmFj
ayBkZXZpY2VzLiAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRl
cgotICogIENvcHlyaWdodCAoQykgMjAwNSwyMDA2LDIwMDcgIEZyZWUgU29mdHdhcmUgRm91bmRh
dGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNSwyMDA2LDIwMDcsMjAwOSAgRnJlZSBT
b2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTog
eW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0
ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRp
ZmYgLS1naXQgYS9kaXNrL2x2bS5jIGIvZGlzay9sdm0uYwppbmRleCA5ZjZjMTk3Li44ZTMwNjY0
IDEwMDY0NAotLS0gYS9kaXNrL2x2bS5jCisrKyBiL2Rpc2svbHZtLmMKQEAgLTEsNyArMSw3IEBA
CiAvKiBsdm0uYyAtIG1vZHVsZSB0byByZWFkIExvZ2ljYWwgVm9sdW1lcy4gICovCiAvKgogICog
IEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIw
MDYsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmln
aHQgKEMpIDIwMDYsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5j
LgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0
IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFs
IFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvZGlzay9yYWlkLmMg
Yi9kaXNrL3JhaWQuYwppbmRleCAyYjMxMzBiLi5mMTBkYmM3IDEwMDY0NAotLS0gYS9kaXNrL3Jh
aWQuYworKysgYi9kaXNrL3JhaWQuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIHJhaWQuYyAtIG1vZHVs
ZSB0byByZWFkIFJBSUQgYXJyYXlzLiAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZp
ZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwNiwyMDA3LDIwMDggIEZyZWUgU29m
dHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNiwyMDA3LDIwMDgs
MjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJl
ZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0
IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVi
bGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9kaXNrL3Njc2kuYyBiL2Rpc2svc2NzaS5jCmluZGV4IDA4
MWQ5YzYuLjk1YTAxMGUgMTAwNjQ0Ci0tLSBhL2Rpc2svc2NzaS5jCisrKyBiL2Rpc2svc2NzaS5j
CkBAIC0xLDcgKzEsNyBAQAogLyogc2NzaS5jIC0gc2NzaSBzdXBwb3J0LiAgKi8KIC8qCiAgKiAg
R1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAw
OCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA4
LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZy
ZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBp
dCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1
Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvZGlzay91c2Jtcy5jIGIvZGlzay91c2Jtcy5jCmluZGV4
IGQwODI1NmIuLjRkOGU1NTAgMTAwNjQ0Ci0tLSBhL2Rpc2svdXNibXMuYworKysgYi9kaXNrL3Vz
Ym1zLmMKQEAgLTEsNyArMSw3IEBACiAvKiB1c2Jtcy5jIC0gVVNCIE1hc3MgU3RvcmFnZSBTdXBw
b3J0LiAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICog
IENvcHlyaWdodCAoQykgMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAg
Q29weXJpZ2h0IChDKSAyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgog
ICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFu
ZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1
YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvZnMvYWZmcy5jIGIvZnMv
YWZmcy5jCmluZGV4IDRkZGMzNDcuLjQ1ZDA3OGIgMTAwNjQ0Ci0tLSBhL2ZzL2FmZnMuYworKysg
Yi9mcy9hZmZzLmMKQEAgLTEsNyArMSw3IEBACiAvKiBhZmZzLmMgLSBBbWlnYSBGYXN0IEZpbGVT
eXN0ZW0uICAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0g
KiAgQ29weXJpZ2h0IChDKSAyMDA1LDIwMDYsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5k
YXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDUsMjAwNiwyMDA3LDIwMDgsMjAwOSAg
RnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0
d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVy
IHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVk
IGJ5CmRpZmYgLS1naXQgYS9mcy9hZnMuYyBiL2ZzL2Fmcy5jCmluZGV4IDkwZDg4NjQuLmM5MmFl
YmEgMTAwNjQ0Ci0tLSBhL2ZzL2Fmcy5jCisrKyBiL2ZzL2Fmcy5jCkBAIC0xLDcgKzEsNyBAQAog
LyogYWZzLmMgLSBUaGUgbmF0aXZlIEF0aGVPUyBmaWxlLXN5c3RlbS4gICovCiAvKgogICogIEdS
VUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDgg
IEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwOCwy
MDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVl
IHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQg
dW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJs
aXNoZWQgYnkKZGlmZiAtLWdpdCBhL2ZzL2V4dDIuYyBiL2ZzL2V4dDIuYwppbmRleCBhYjUwZGIw
Li4wYmU0MzFhIDEwMDY0NAotLS0gYS9mcy9leHQyLmMKKysrIGIvZnMvZXh0Mi5jCkBAIC0xLDcg
KzEsNyBAQAogLyogZXh0Mi5jIC0gU2Vjb25kIEV4dGVuZGVkIGZpbGVzeXN0ZW0gKi8KIC8qCiAg
KiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykg
MjAwMywyMDA0LDIwMDUsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4K
KyAqICBDb3B5cmlnaHQgKEMpIDIwMDMsMjAwNCwyMDA1LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNv
ZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5
b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRl
cm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlm
ZiAtLWdpdCBhL2ZzL2ZzaGVscC5jIGIvZnMvZnNoZWxwLmMKaW5kZXggODliNjIzOC4uMjEwNTRk
ZSAxMDA2NDQKLS0tIGEvZnMvZnNoZWxwLmMKKysrIGIvZnMvZnNoZWxwLmMKQEAgLTEsNyArMSw3
IEBACiAvKiBmc2hlbHAuYyAtLSBGaWxlc3lzdGVtIGhlbHBlciBmdW5jdGlvbnMgKi8KIC8qCiAg
KiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykg
MjAwNCwyMDA1LDIwMDYsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4K
KyAqICBDb3B5cmlnaHQgKEMpIDIwMDQsMjAwNSwyMDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNv
ZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5
b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRl
cm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlm
ZiAtLWdpdCBhL2ZzL2hmcy5jIGIvZnMvaGZzLmMKaW5kZXggMjgzYzZiYy4uMmY3MzIyOCAxMDA2
NDQKLS0tIGEvZnMvaGZzLmMKKysrIGIvZnMvaGZzLmMKQEAgLTEsNyArMSw3IEBACiAvKiBoZnMu
YyAtIEhGUy4gICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIK
LSAqICBDb3B5cmlnaHQgKEMpIDIwMDQsMjAwNSwyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2Fy
ZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA0LDIwMDUsMjAwNiwyMDA3
LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIg
aXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQog
ICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2Ug
YXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9mcy9oZnNwbHVzLmMgYi9mcy9oZnNwbHVzLmMK
aW5kZXggODJlYzg4MC4uMjIyZDYxZiAxMDA2NDQKLS0tIGEvZnMvaGZzcGx1cy5jCisrKyBiL2Zz
L2hmc3BsdXMuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIGhmc3BsdXMuYyAtIEhGUysgRmlsZXN5c3Rl
bS4gICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBD
b3B5cmlnaHQgKEMpIDIwMDUsMjAwNiwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlv
biwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNSwyMDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVl
IFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJl
OiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhl
IHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkK
ZGlmZiAtLWdpdCBhL2ZzL2kzODYvcGMvcHhlLmMgYi9mcy9pMzg2L3BjL3B4ZS5jCmluZGV4IDk2
NzZiZTQuLmQyODQ4M2YgMTAwNjQ0Ci0tLSBhL2ZzL2kzODYvcGMvcHhlLmMKKysrIGIvZnMvaTM4
Ni9wYy9weGUuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIHB4ZS5jIC0gRHJpdmVyIHRvIHByb3ZpZGUg
YWNjZXNzIHRvIHRoZSBweGUgZmlsZXN5c3RlbSAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5k
IFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwOCAgRnJlZSBTb2Z0d2Fy
ZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA4LDIwMDkgIEZyZWUgU29m
dHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlv
dSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVy
bXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZm
IC0tZ2l0IGEvZnMvaXNvOTY2MC5jIGIvZnMvaXNvOTY2MC5jCmluZGV4IDIyNzhmZGMuLjJjY2M3
YmEgMTAwNjQ0Ci0tLSBhL2ZzL2lzbzk2NjAuYworKysgYi9mcy9pc285NjYwLmMKQEAgLTIsNyAr
Miw3IEBACiAgICBTVVNQLCBSb2NrIFJpZGdlLiAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5k
IFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwNCwyMDA1LDIwMDYsMjAw
NywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMp
IDIwMDQsMjAwNSwyMDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24s
IEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0
ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2Vu
ZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2ZzL2pmcy5j
IGIvZnMvamZzLmMKaW5kZXggM2I1NTIwZi4uZDYxYTkxMCAxMDA2NDQKLS0tIGEvZnMvamZzLmMK
KysrIGIvZnMvamZzLmMKQEAgLTEsNyArMSw3IEBACiAvKiBqZnMuYyAtIEpGUy4gICovCiAvKgog
ICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMp
IDIwMDQsMjAwNSwyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMu
CisgKiAgQ29weXJpZ2h0IChDKSAyMDA0LDIwMDUsMjAwNiwyMDA3LDIwMDgsMjAwOSAgRnJlZSBT
b2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTog
eW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0
ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRp
ZmYgLS1naXQgYS9mcy9taW5peC5jIGIvZnMvbWluaXguYwppbmRleCAwNzg5NzE4Li4xZDE4Yjc2
IDEwMDY0NAotLS0gYS9mcy9taW5peC5jCisrKyBiL2ZzL21pbml4LmMKQEAgLTEsNyArMSw3IEBA
CiAvKiBtaW5peC5jIC0gVGhlIG1pbml4IGZpbGVzeXN0ZW0sIHZlcnNpb24gMSBhbmQgMi4gICov
CiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmln
aHQgKEMpIDIwMDQsMjAwNSwyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9u
LCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA0LDIwMDUsMjAwNiwyMDA3LDIwMDgsMjAwOSAg
RnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0
d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVy
IHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVk
IGJ5CmRpZmYgLS1naXQgYS9mcy9yZWlzZXJmcy5jIGIvZnMvcmVpc2VyZnMuYwppbmRleCA0MzNl
ODliLi40Mzk3YmZiIDEwMDY0NAotLS0gYS9mcy9yZWlzZXJmcy5jCisrKyBiL2ZzL3JlaXNlcmZz
LmMKQEAgLTEsNyArMSw3IEBACiAvKiByZWlzZXJmcy5jIC0gUmVpc2VyRlMgdmVyc2lvbnMgdXAg
dG8gMy42ICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAq
ICBDb3B5cmlnaHQgKEMpIDIwMDMsMjAwNCwyMDA1LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRh
dGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwMywyMDA0LDIwMDUsMjAwOCwyMDA5ICBG
cmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3
YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIg
dGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQg
YnkKZGlmZiAtLWdpdCBhL2ZzL3Nmcy5jIGIvZnMvc2ZzLmMKaW5kZXggMzE0YTZmZC4uNjliODE4
NCAxMDA2NDQKLS0tIGEvZnMvc2ZzLmMKKysrIGIvZnMvc2ZzLmMKQEAgLTEsNyArMSw3IEBACiAv
KiBzZnMuYyAtIEFtaWdhIFNtYXJ0IEZpbGVTeXN0ZW0uICAqLwogLyoKICAqICBHUlVCICAtLSAg
R1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA1LDIwMDYsMjAw
NywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMp
IDIwMDUsMjAwNiwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMu
CiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQg
YW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwg
UHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9mcy91ZGYuYyBiL2Zz
L3VkZi5jCmluZGV4IGFiZTk5MmUuLmZlMTI2MDQgMTAwNjQ0Ci0tLSBhL2ZzL3VkZi5jCisrKyBi
L2ZzL3VkZi5jCkBAIC0xLDcgKzEsNyBAQAogLyogdWRmLmMgLSBVbml2ZXJzYWwgRGlzayBGb3Jt
YXQgZmlsZXN5c3RlbS4gICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rs
b2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwg
SW5jLgorICogIENvcHlyaWdodCAoQykgMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRp
b24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJp
YnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUg
R2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2ZzL3Vm
cy5jIGIvZnMvdWZzLmMKaW5kZXggYjc5OTQ0OS4uZWEzMTYwNCAxMDA2NDQKLS0tIGEvZnMvdWZz
LmMKKysrIGIvZnMvdWZzLmMKQEAgLTEsNyArMSw3IEBACiAvKiB1ZnMuYyAtIFVuaXggRmlsZSBT
eXN0ZW0gKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICog
IENvcHlyaWdodCAoQykgMjAwNCwyMDA1LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0
aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA0LDIwMDUsMjAwNywyMDA4LDIwMDkgIEZy
ZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdh
cmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0
aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBi
eQpkaWZmIC0tZ2l0IGEvZnMveGZzLmMgYi9mcy94ZnMuYwppbmRleCBhNWMyZDQyLi5iMjg3ZTBk
IDEwMDY0NAotLS0gYS9mcy94ZnMuYworKysgYi9mcy94ZnMuYwpAQCAtMSw3ICsxLDcgQEAKIC8q
IHhmcy5jIC0gWEZTLiAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxv
YWRlcgotICogIENvcHlyaWdodCAoQykgMjAwNSwyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2Fy
ZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA1LDIwMDYsMjAwNywyMDA4
LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZy
ZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBp
dCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1
Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvZ2VuY21kbGlzdC5zaCBiL2dlbmNtZGxpc3Quc2gKaW5k
ZXggNWQzODk3Yy4uNTQyNzQ2MSAxMDA2NDQKLS0tIGEvZ2VuY21kbGlzdC5zaAorKysgYi9nZW5j
bWRsaXN0LnNoCkBAIC0xLDYgKzEsNiBAQAogIyEgL2Jpbi9zaAogIwotIyBDb3B5cmlnaHQgKEMp
IDIwMDUgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorIyBDb3B5cmlnaHQgKEMpIDIw
MDUsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAjCiAjIFRoaXMgZ2Vuc3lt
bGlzdC5zaCBpcyBmcmVlIHNvZnR3YXJlOyB0aGUgYXV0aG9yCiAjIGdpdmVzIHVubGltaXRlZCBw
ZXJtaXNzaW9uIHRvIGNvcHkgYW5kL29yIGRpc3RyaWJ1dGUgaXQsCmRpZmYgLS1naXQgYS9nZW5m
c2xpc3Quc2ggYi9nZW5mc2xpc3Quc2gKaW5kZXggNmZhN2U5Mi4uOGZhN2VjYiAxMDA2NDQKLS0t
IGEvZ2VuZnNsaXN0LnNoCisrKyBiL2dlbmZzbGlzdC5zaApAQCAtMSw2ICsxLDYgQEAKICMhIC9i
aW4vc2gKICMKLSMgQ29weXJpZ2h0IChDKSAyMDA1LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRh
dGlvbiwgSW5jLgorIyBDb3B5cmlnaHQgKEMpIDIwMDUsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJl
IEZvdW5kYXRpb24sIEluYy4KICMKICMgVGhpcyBnZW5zeW1saXN0LnNoIGlzIGZyZWUgc29mdHdh
cmU7IHRoZSBhdXRob3IKICMgZ2l2ZXMgdW5saW1pdGVkIHBlcm1pc3Npb24gdG8gY29weSBhbmQv
b3IgZGlzdHJpYnV0ZSBpdCwKZGlmZiAtLWdpdCBhL2dlbmtlcm5zeW1zLnNoLmluIGIvZ2Vua2Vy
bnN5bXMuc2guaW4KaW5kZXggM2RlYzU4Mi4uZGM2M2M3MSAxMDA2NDQKLS0tIGEvZ2Vua2VybnN5
bXMuc2guaW4KKysrIGIvZ2Vua2VybnN5bXMuc2guaW4KQEAgLTEsNiArMSw2IEBACiAjISAvYmlu
L3NoCiAjCi0jIENvcHlyaWdodCAoQykgMjAwMiwyMDA2LDIwMDggIEZyZWUgU29mdHdhcmUgRm91
bmRhdGlvbiwgSW5jLgorIyBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwNiwyMDA4LDIwMDkgIEZyZWUg
U29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogIwogIyBUaGlzIGdlbnN5bWxpc3Quc2ggaXMgZnJl
ZSBzb2Z0d2FyZTsgdGhlIGF1dGhvcgogIyBnaXZlcyB1bmxpbWl0ZWQgcGVybWlzc2lvbiB0byBj
b3B5IGFuZC9vciBkaXN0cmlidXRlIGl0LApkaWZmIC0tZ2l0IGEvZ2VubWsucmIgYi9nZW5tay5y
YgppbmRleCAzNTMyY2Q4Li5kNzQ4YTQ4IDEwMDY0NAotLS0gYS9nZW5tay5yYgorKysgYi9nZW5t
ay5yYgpAQCAtMSw2ICsxLDYgQEAKICMhIC91c3IvYmluL3J1YnkgLXcKICMKLSMgQ29weXJpZ2h0
IChDKSAyMDAyLDIwMDMsMjAwNCwyMDA1LDIwMDYsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZv
dW5kYXRpb24sIEluYy4KKyMgQ29weXJpZ2h0IChDKSAyMDAyLDIwMDMsMjAwNCwyMDA1LDIwMDYs
MjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogIwogIyBUaGlz
IGdlbm1rLnJiIGlzIGZyZWUgc29mdHdhcmU7IHRoZSBhdXRob3IKICMgZ2l2ZXMgdW5saW1pdGVk
IHBlcm1pc3Npb24gdG8gY29weSBhbmQvb3IgZGlzdHJpYnV0ZSBpdCwKZGlmZiAtLWdpdCBhL2dl
bnN5bWxpc3Quc2guaW4gYi9nZW5zeW1saXN0LnNoLmluCmluZGV4IDhmNTBiOTkuLjBlNjk1ZTYg
MTAwNjQ0Ci0tLSBhL2dlbnN5bWxpc3Quc2guaW4KKysrIGIvZ2Vuc3ltbGlzdC5zaC5pbgpAQCAt
MSw2ICsxLDYgQEAKICMhIC9iaW4vc2gKICMKLSMgQ29weXJpZ2h0IChDKSAyMDAyLDIwMDYsMjAw
NywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyMgQ29weXJpZ2h0IChDKSAy
MDAyLDIwMDYsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgog
IwogIyBUaGlzIGdlbnN5bWxpc3Quc2guaW4gaXMgZnJlZSBzb2Z0d2FyZTsgdGhlIGF1dGhvcgog
IyBnaXZlcyB1bmxpbWl0ZWQgcGVybWlzc2lvbiB0byBjb3B5IGFuZC9vciBkaXN0cmlidXRlIGl0
LApAQCAtMjEsNyArMjEsNyBAQCBjYXQgPDxFT0YKIC8qIFRoaXMgZmlsZSBpcyBhdXRvbWF0aWNh
bGx5IGdlbmVyYXRlZCBieSBnZW5zeW1saXN0LnNoLiBETyBOT1QgRURJVCEgKi8KIC8qCiAgKiAg
R1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAw
MiwyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29w
eXJpZ2h0IChDKSAyMDAyLDIwMDYsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRh
dGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0
cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdO
VSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvaGVs
bG8vaGVsbG8uYyBiL2hlbGxvL2hlbGxvLmMKaW5kZXggYmU2MDc2MS4uNDE5ZTQzMSAxMDA2NDQK
LS0tIGEvaGVsbG8vaGVsbG8uYworKysgYi9oZWxsby9oZWxsby5jCkBAIC0xLDcgKzEsNyBAQAog
LyogaGVsbG8uYyAtIHRlc3QgbW9kdWxlIGZvciBkeW5hbWljIGxvYWRpbmcgKi8KIC8qCiAgKiAg
R1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAw
MywyMDA3ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMp
IDIwMDMsMjAwNywyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqICBDb3B5
cmlnaHQgKEMpIDIwMDMgIE5JSUJFIFl1dGFrYSA8Z25paWJlQG0xN24ub3JnPgogICoKICAqICBH
UlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2Rp
ZnkKZGlmZiAtLWdpdCBhL2hvb2svZGF0ZWhvb2suYyBiL2hvb2svZGF0ZWhvb2suYwppbmRleCBi
NzY2M2NjLi40YmNhYWMzIDEwMDY0NAotLS0gYS9ob29rL2RhdGVob29rLmMKKysrIGIvaG9vay9k
YXRlaG9vay5jCkBAIC0xLDcgKzEsNyBAQAogLyogZGF0ZWhvb2suYyAtIE1vZHVsZSB0byBpbnN0
YWxsIGRhdGV0aW1lIGhvb2tzLiAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQg
Qm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0
aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91
bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVk
aXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhl
IEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEv
aW5jbHVkZS9ncnViL2RhdGV0aW1lLmggYi9pbmNsdWRlL2dydWIvZGF0ZXRpbWUuaAppbmRleCBm
NGJkYWUyLi5kZmExZjE3IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZGF0ZXRpbWUuaAorKysg
Yi9pbmNsdWRlL2dydWIvZGF0ZXRpbWUuaApAQCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JVQiAg
LS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwOCAgRnJl
ZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA4LDIwMDkg
IEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29m
dHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRl
ciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hl
ZCBieQpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2Rpc2suaCBiL2luY2x1ZGUvZ3J1Yi9kaXNr
LmgKaW5kZXggMWU4MDQ2YS4uMmQ0Yjg0OCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2Rpc2su
aAorKysgYi9pbmNsdWRlL2dydWIvZGlzay5oCkBAIC0xLDYgKzEsNiBAQAogLyoKICAqICBHUlVC
ICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDAyLDIw
MDMsMjAwNCwyMDA1LDIwMDYsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIElu
Yy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwMywyMDA0LDIwMDUsMjAwNiwyMDA3LDIwMDgs
MjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJl
ZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0
IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVi
bGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZGwuaCBiL2luY2x1ZGUvZ3J1Yi9k
bC5oCmluZGV4IDVlNDYzNzQuLjRiMDk3OWQgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9kbC5o
CisrKyBiL2luY2x1ZGUvZ3J1Yi9kbC5oCkBAIC0xLDcgKzEsNyBAQAogLyogZGwuaCAtIHR5cGVz
IGFuZCBwcm90b3R5cGVzIGZvciBsb2FkYWJsZSBtb2R1bGUgc3VwcG9ydCAqLwogLyoKICAqICBH
UlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDAy
LDIwMDQsMjAwNSwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICog
IENvcHlyaWdodCAoQykgMjAwMiwyMDA0LDIwMDUsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdh
cmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBj
YW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMg
b2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0t
Z2l0IGEvaW5jbHVkZS9ncnViL2VmaS9hcGkuaCBiL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgKaW5k
ZXggNDMyMjY2Yi4uZTNlZTk4MSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2VmaS9hcGkuaAor
KysgYi9pbmNsdWRlL2dydWIvZWZpL2FwaS5oCkBAIC0xLDcgKzEsNyBAQAogLyogZWZpLmggLSBk
ZWNsYXJlIEVGSSB0eXBlcyBhbmQgZnVuY3Rpb25zICovCiAvKgogICogIEdSVUIgIC0tICBHUmFu
ZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDYsMjAwNywyMDA4ICBG
cmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDYsMjAw
NywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVC
IGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkK
ICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNl
IGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2VmaS9lZmkuaCBiL2lu
Y2x1ZGUvZ3J1Yi9lZmkvZWZpLmgKaW5kZXggOTE2ZjlkNi4uNzRmMTc4ZSAxMDA2NDQKLS0tIGEv
aW5jbHVkZS9ncnViL2VmaS9lZmkuaAorKysgYi9pbmNsdWRlL2dydWIvZWZpL2VmaS5oCkBAIC0x
LDcgKzEsNyBAQAogLyogZWZpLmggLSBkZWNsYXJlIHZhcmlhYmxlcyBhbmQgZnVuY3Rpb25zIGZv
ciBFRkkgc3VwcG9ydCAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9h
ZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3Vu
ZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVl
IFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJl
OiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhl
IHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkK
ZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9lZmkvcGUzMi5oIGIvaW5jbHVkZS9ncnViL2VmaS9w
ZTMyLmgKaW5kZXggMTVkZTc5MC4uYzY1Mjc0MCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2Vm
aS9wZTMyLmgKKysrIGIvaW5jbHVkZS9ncnViL2VmaS9wZTMyLmgKQEAgLTEsNiArMSw2IEBACiAv
KgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQg
KEMpIDIwMDYsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBD
b3B5cmlnaHQgKEMpIDIwMDYsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlv
biwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmli
dXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBH
ZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvaW5jbHVk
ZS9ncnViL2ZzLmggYi9pbmNsdWRlL2dydWIvZnMuaAppbmRleCBmYTJjMDcwLi44MDNiMzFjIDEw
MDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZnMuaAorKysgYi9pbmNsdWRlL2dydWIvZnMuaApAQCAt
MSw3ICsxLDcgQEAKIC8qIGZzLmggLSBmaWxlc3lzdGVtIG1hbmFnZXIgKi8KIC8qCiAgKiAgR1JV
QiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwMiwy
MDAzLDIwMDQsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBD
b3B5cmlnaHQgKEMpIDIwMDIsMjAwMywyMDA0LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJl
IEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2Fu
IHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9m
IHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdp
dCBhL2luY2x1ZGUvZ3J1Yi9mc2hlbHAuaCBiL2luY2x1ZGUvZ3J1Yi9mc2hlbHAuaAppbmRleCA0
MmQ4ZGE1Li4xNzI1ODI5IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZnNoZWxwLmgKKysrIGIv
aW5jbHVkZS9ncnViL2ZzaGVscC5oCkBAIC0xLDcgKzEsNyBAQAogLyogZnNoZWxwLmggLS0gRmls
ZXN5c3RlbSBoZWxwZXIgZnVuY3Rpb25zICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlm
aWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDQsMjAwNSwyMDA2LDIwMDcsMjAw
OCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA0
LDIwMDUsMjAwNiwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMu
CiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQg
YW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwg
UHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIv
Z3B0X3BhcnRpdGlvbi5oIGIvaW5jbHVkZS9ncnViL2dwdF9wYXJ0aXRpb24uaAppbmRleCA0Mjhj
ZWIxLi5lOGM5OTg5IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZ3B0X3BhcnRpdGlvbi5oCisr
KyBiL2luY2x1ZGUvZ3J1Yi9ncHRfcGFydGl0aW9uLmgKQEAgLTEsNiArMSw2IEBACiAvKgogICog
IEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIw
MDIsMjAwNSwyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisg
KiAgQ29weXJpZ2h0IChDKSAyMDAyLDIwMDUsMjAwNiwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0
d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91
IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJt
cyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYg
LS1naXQgYS9pbmNsdWRlL2dydWIvaTM4Ni9ic2QuaCBiL2luY2x1ZGUvZ3J1Yi9pMzg2L2JzZC5o
CmluZGV4IDMyMWIzMWYuLmJkYWJiOTEgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9pMzg2L2Jz
ZC5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9pMzg2L2JzZC5oCkBAIC0xLDYgKzEsNiBAQAogLyoKICAq
ICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAy
MDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIw
MDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMg
ZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICog
IGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMg
cHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvaTM4Ni9lZmkvbG9hZGVyLmgg
Yi9pbmNsdWRlL2dydWIvaTM4Ni9lZmkvbG9hZGVyLmgKaW5kZXggMjIyZGFlOC4uMGExYjZkYSAx
MDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2kzODYvZWZpL2xvYWRlci5oCisrKyBiL2luY2x1ZGUv
Z3J1Yi9pMzg2L2VmaS9sb2FkZXIuaApAQCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JVQiAgLS0g
IEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwMiwyMDAzLDIw
MDQsMjAwNiwyMDA3ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmln
aHQgKEMpIDIwMDIsMjAwMywyMDA0LDIwMDYsMjAwNywyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5k
YXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlz
dHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBH
TlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2lu
Y2x1ZGUvZ3J1Yi9pMzg2L2llZWUxMjc1L2xvYWRlci5oIGIvaW5jbHVkZS9ncnViL2kzODYvaWVl
ZTEyNzUvbG9hZGVyLmgKaW5kZXggMjBkZjJlMS4uZDM0ODUwNCAxMDA2NDQKLS0tIGEvaW5jbHVk
ZS9ncnViL2kzODYvaWVlZTEyNzUvbG9hZGVyLmgKKysrIGIvaW5jbHVkZS9ncnViL2kzODYvaWVl
ZTEyNzUvbG9hZGVyLmgKQEAgLTEsNiArMSw2IEBACiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBV
bmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwMywyMDA0LDIwMDcs
MjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAy
MDAyLDIwMDMsMjAwNCwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJ
bmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUg
aXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVy
YWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dy
dWIvaTM4Ni9saW51eC5oIGIvaW5jbHVkZS9ncnViL2kzODYvbGludXguaAppbmRleCBkYWQzOGU1
Li45YWFlZTIxIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvaTM4Ni9saW51eC5oCisrKyBiL2lu
Y2x1ZGUvZ3J1Yi9pMzg2L2xpbnV4LmgKQEAgLTEsNiArMSw2IEBACiAvKgogICogIEdSVUIgIC0t
ICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDE5OTksMjAwMCwy
MDAxLDIwMDIsMjAwMywyMDA0LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJ
bmMuCisgKiAgQ29weXJpZ2h0IChDKSAxOTk5LDIwMDAsMjAwMSwyMDAyLDIwMDMsMjAwNCwyMDA3
LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIg
aXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQog
ICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2Ug
YXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvaTM4Ni9wYy9iaW9zZGlz
ay5oIGIvaW5jbHVkZS9ncnViL2kzODYvcGMvYmlvc2Rpc2suaAppbmRleCA2NGQ0ZjIxLi44MmFl
YTIyIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvaTM4Ni9wYy9iaW9zZGlzay5oCisrKyBiL2lu
Y2x1ZGUvZ3J1Yi9pMzg2L3BjL2Jpb3NkaXNrLmgKQEAgLTEsNiArMSw2IEBACiAvKgogICogIEdS
VUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDIs
MjAwNSwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHly
aWdodCAoQykgMjAwMiwyMDA1LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRp
b24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJp
YnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUg
R2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2luY2x1
ZGUvZ3J1Yi9pMzg2L3BjL2NoYWlubG9hZGVyLmggYi9pbmNsdWRlL2dydWIvaTM4Ni9wYy9jaGFp
bmxvYWRlci5oCmluZGV4IGNhMWRhMjMuLmU5NDZhOGUgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1
Yi9pMzg2L3BjL2NoYWlubG9hZGVyLmgKKysrIGIvaW5jbHVkZS9ncnViL2kzODYvcGMvY2hhaW5s
b2FkZXIuaApAQCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQg
Qm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwNCwyMDA3ICBGcmVlIFNvZnR3YXJlIEZv
dW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDQsMjAwNywyMDA5ICBGcmVlIFNv
ZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5
b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRl
cm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlm
ZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9pMzg2L3BjL2luaXQuaCBiL2luY2x1ZGUvZ3J1Yi9pMzg2
L3BjL2luaXQuaAppbmRleCAwMDI5OTU5Li4xOWRkY2QzIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dy
dWIvaTM4Ni9wYy9pbml0LmgKKysrIGIvaW5jbHVkZS9ncnViL2kzODYvcGMvaW5pdC5oCkBAIC0x
LDYgKzEsNiBAQAogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0g
KiAgQ29weXJpZ2h0IChDKSAyMDAyLDIwMDQsMjAwNSwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUg
Rm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwMiwyMDA0LDIwMDUsMjAwNywy
MDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlz
IGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAq
ICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFz
IHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2kzODYvcGMvbWVtb3J5Lmgg
Yi9pbmNsdWRlL2dydWIvaTM4Ni9wYy9tZW1vcnkuaAppbmRleCBjOTVlYWUwLi41ZTI0NjdlIDEw
MDY0NAotLS0gYS9pbmNsdWRlL2dydWIvaTM4Ni9wYy9tZW1vcnkuaAorKysgYi9pbmNsdWRlL2dy
dWIvaTM4Ni9wYy9tZW1vcnkuaApAQCAtMSw3ICsxLDcgQEAKIC8qIG1lbW9yeS5oIC0gZGVzY3Jp
YmUgdGhlIG1lbW9yeSBtYXAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9v
dGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwMiwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUg
Rm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwMiwyMDA3LDIwMDgsMjAwOSAg
RnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0
d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVy
IHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVk
IGJ5CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvaTM4Ni9wY2kuaCBiL2luY2x1ZGUvZ3J1Yi9p
Mzg2L3BjaS5oCmluZGV4IDk5NmY2NDIuLjVlZTFiNjEgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1
Yi9pMzg2L3BjaS5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9pMzg2L3BjaS5oCkBAIC0xLDYgKzEsNiBA
QAogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJp
Z2h0IChDKSAyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmln
aHQgKEMpIDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICog
IEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1v
ZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExp
Y2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvaTM4Ni9waXQu
aCBiL2luY2x1ZGUvZ3J1Yi9pMzg2L3BpdC5oCmluZGV4IGZmOWI5YTYuLmU1MGNkNjYgMTAwNjQ0
Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9pMzg2L3BpdC5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9pMzg2L3Bp
dC5oCkBAIC0xLDYgKzEsNiBAQAogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290
bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24s
IEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0
aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3Ry
aWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05V
IEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9pbmNs
dWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaCBiL2luY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVl
MTI3NS5oCmluZGV4IDc1MTA1NWYuLjM5MjljMDAgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9p
ZWVlMTI3NS9pZWVlMTI3NS5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5o
CkBAIC0xLDcgKzEsNyBAQAogLyogaWVlZTEyNzUuaCAtIEFjY2VzcyB0aGUgT3BlbiBGaXJtd2Fy
ZSBjbGllbnQgaW50ZXJmYWNlLiAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQg
Qm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwMywyMDA0LDIwMDUsMjAwNywyMDA4ICBG
cmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDMsMjAw
NCwyMDA1LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAq
CiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQv
b3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJs
aWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9saWIv
YXJnLmggYi9pbmNsdWRlL2dydWIvbGliL2FyZy5oCmluZGV4IGU2YWY2MGMuLjgyNjNkYmYgMTAw
NjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9saWIvYXJnLmgKKysrIGIvaW5jbHVkZS9ncnViL2xpYi9h
cmcuaApAQCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9v
dGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwMywyMDA1LDIwMDcgIEZyZWUgU29mdHdhcmUg
Rm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwMywyMDA1LDIwMDcsMjAwOSAg
RnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0
d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVy
IHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVk
IGJ5CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvbWVtb3J5LmggYi9pbmNsdWRlL2dydWIvbWVt
b3J5LmgKaW5kZXggZjdmZTJiZS4uMmU4NTc4NyAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL21l
bW9yeS5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9tZW1vcnkuaApAQCAtMSw3ICsxLDcgQEAKIC8qIG1l
bW9yeS5oIC0gZGVzY3JpYmUgdGhlIG1lbW9yeSBtYXAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdS
YW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwMiwyMDA3LDIwMDgg
IEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwMiwy
MDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdS
VUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlm
eQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vu
c2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvbWlzYy5oIGIvaW5j
bHVkZS9ncnViL21pc2MuaAppbmRleCAzNDkwZGIwLi5kYzgzYzlhIDEwMDY0NAotLS0gYS9pbmNs
dWRlL2dydWIvbWlzYy5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9taXNjLmgKQEAgLTEsNyArMSw3IEBA
CiAvKiBtaXNjLmggLSBwcm90b3R5cGVzIGZvciBtaXNjIGZ1bmN0aW9ucyAqLwogLyoKICAqICBH
UlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDAy
LDIwMDMsMjAwNSwyMDA2LDIwMDcsMjAwOCwyMDA5LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRh
dGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwMiwyMDAzLDIwMDUsMjAwNiwyMDA3LDIw
MDgsMjAwOSwyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAq
ICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBt
b2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBM
aWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3BjaS5oIGIv
aW5jbHVkZS9ncnViL3BjaS5oCmluZGV4IDdjOGI1MDUuLjAzYzlkNmIgMTAwNjQ0Ci0tLSBhL2lu
Y2x1ZGUvZ3J1Yi9wY2kuaAorKysgYi9pbmNsdWRlL2dydWIvcGNpLmgKQEAgLTEsNiArMSw2IEBA
CiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmln
aHQgKEMpIDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdo
dCAoQykgMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAg
R1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9k
aWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGlj
ZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9zcGFyYzY0L2ll
ZWUxMjc1L2llZWUxMjc1LmggYi9pbmNsdWRlL2dydWIvc3BhcmM2NC9pZWVlMTI3NS9pZWVlMTI3
NS5oCmluZGV4IDc2MjZlOTMuLmIyNWU5OGEgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9zcGFy
YzY0L2llZWUxMjc1L2llZWUxMjc1LmgKKysrIGIvaW5jbHVkZS9ncnViL3NwYXJjNjQvaWVlZTEy
NzUvaWVlZTEyNzUuaApAQCAtMSw3ICsxLDcgQEAKIC8qIGllZWUxMjc1LmggLSBBY2Nlc3MgdGhl
IE9wZW4gRmlybXdhcmUgY2xpZW50IGludGVyZmFjZS4gICovCiAvKgogICogIEdSVUIgIC0tICBH
UmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDMsMjAwNCwyMDA1
LDIwMDcgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykg
MjAwMywyMDA0LDIwMDUsMjAwNywyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4K
ICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBh
bmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQ
dWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9z
cGFyYzY0L2tlcm5lbC5oIGIvaW5jbHVkZS9ncnViL3NwYXJjNjQva2VybmVsLmgKaW5kZXggOWY0
MDRiMC4uZDlkZmE3YSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL3NwYXJjNjQva2VybmVsLmgK
KysrIGIvaW5jbHVkZS9ncnViL3NwYXJjNjQva2VybmVsLmgKQEAgLTEsNiArMSw2IEBACiAvKgog
ICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMp
IDIwMDUsMjAwNiwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICog
IENvcHlyaWdodCAoQykgMjAwNSwyMDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZv
dW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJl
ZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRo
ZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBh
L2luY2x1ZGUvZ3J1Yi9zcGFyYzY0L2xpYmdjYy5oIGIvaW5jbHVkZS9ncnViL3NwYXJjNjQvbGli
Z2NjLmgKaW5kZXggNGE2YjYxOS4uN2NlYTA3ZCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL3Nw
YXJjNjQvbGliZ2NjLmgKKysrIGIvaW5jbHVkZS9ncnViL3NwYXJjNjQvbGliZ2NjLmgKQEAgLTEs
NiArMSw2IEBACiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAq
ICBDb3B5cmlnaHQgKEMpIDIwMDQsMjAwNyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMu
CisgKiAgQ29weXJpZ2h0IChDKSAyMDA0LDIwMDcsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0
aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3Ry
aWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05V
IEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9pbmNs
dWRlL2dydWIvc3ltYm9sLmggYi9pbmNsdWRlL2dydWIvc3ltYm9sLmgKaW5kZXggZWYxOWE3My4u
NGVhNDZiNiAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL3N5bWJvbC5oCisrKyBiL2luY2x1ZGUv
Z3J1Yi9zeW1ib2wuaApAQCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVu
aWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMTk5OSwyMDAwLDIwMDEsMjAwMiwy
MDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJp
Z2h0IChDKSAxOTk5LDIwMDAsMjAwMSwyMDAyLDIwMDYsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29m
dHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlv
dSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVy
bXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZm
IC0tZ2l0IGEvaW5jbHVkZS9ncnViL3Rlcm0uaCBiL2luY2x1ZGUvZ3J1Yi90ZXJtLmgKaW5kZXgg
ZDEyZDBmMC4uMzk4NWM3ZSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL3Rlcm0uaAorKysgYi9p
bmNsdWRlL2dydWIvdGVybS5oCkBAIC0xLDYgKzEsNiBAQAogLyoKICAqICBHUlVCICAtLSAgR1Jh
bmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDAyLDIwMDMsMjAwNSwy
MDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAo
QykgMjAwMiwyMDAzLDIwMDUsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlv
biwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmli
dXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBH
ZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvaW5jbHVk
ZS9ncnViL3R5cGVzLmggYi9pbmNsdWRlL2dydWIvdHlwZXMuaAppbmRleCAxMTRiNDU2Li45Nzk2
MTE5IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvdHlwZXMuaAorKysgYi9pbmNsdWRlL2dydWIv
dHlwZXMuaApAQCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQg
Qm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwMiwyMDA1LDIwMDYsMjAwNywyMDA4ICBG
cmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAw
NSwyMDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAq
CiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQv
b3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJs
aWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi91c2Iu
aCBiL2luY2x1ZGUvZ3J1Yi91c2IuaAppbmRleCA5YzllNThiLi5iMWViMTg0IDEwMDY0NAotLS0g
YS9pbmNsdWRlL2dydWIvdXNiLmgKKysrIGIvaW5jbHVkZS9ncnViL3VzYi5oCkBAIC0xLDYgKzEs
NiBAQAogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29w
eXJpZ2h0IChDKSAyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5
cmlnaHQgKEMpIDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgog
ICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29y
IG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGlj
IExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvdXNiZGVz
Yy5oIGIvaW5jbHVkZS9ncnViL3VzYmRlc2MuaAppbmRleCA5Nzk0N2RjLi44NWJlNDg5IDEwMDY0
NAotLS0gYS9pbmNsdWRlL2dydWIvdXNiZGVzYy5oCisrKyBiL2luY2x1ZGUvZ3J1Yi91c2JkZXNj
LmgKQEAgLTEsNiArMSw2IEBACiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rs
b2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwg
SW5jLgorICogIENvcHlyaWdodCAoQykgMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRp
b24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJp
YnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUg
R2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2luY2x1
ZGUvZ3J1Yi91c2J0cmFucy5oIGIvaW5jbHVkZS9ncnViL3VzYnRyYW5zLmgKaW5kZXggN2U0YTlk
Ny4uZDViMGYzZCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL3VzYnRyYW5zLmgKKysrIGIvaW5j
bHVkZS9ncnViL3VzYnRyYW5zLmgKQEAgLTEsNiArMSw2IEBACiAvKgogICogIEdSVUIgIC0tICBH
UmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDggIEZyZWUgU29m
dHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwOCwyMDA5ICBGcmVl
IFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJl
OiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhl
IHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkK
ZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi91dGlsL21pc2MuaCBiL2luY2x1ZGUvZ3J1Yi91dGls
L21pc2MuaAppbmRleCA5ZWFlZjg4Li45YzQxZTdlIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIv
dXRpbC9taXNjLmgKKysrIGIvaW5jbHVkZS9ncnViL3V0aWwvbWlzYy5oCkBAIC0xLDYgKzEsNiBA
QAogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJp
Z2h0IChDKSAyMDAyLDIwMDMsMjAwNSwyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3Vu
ZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDAyLDIwMDMsMjAwNSwyMDA2LDIwMDcs
MjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBp
cyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAg
KiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBh
cyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi94ODZfNjQvZWZpL2xvYWRl
ci5oIGIvaW5jbHVkZS9ncnViL3g4Nl82NC9lZmkvbG9hZGVyLmgKaW5kZXggZmFjNjc0Ni4uMTky
OWFhZiAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL3g4Nl82NC9lZmkvbG9hZGVyLmgKKysrIGIv
aW5jbHVkZS9ncnViL3g4Nl82NC9lZmkvbG9hZGVyLmgKQEAgLTEsNiArMSw2IEBACiAvKgogICog
IEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIw
MDIsMjAwMywyMDA0LDIwMDYsMjAwNyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisg
KiAgQ29weXJpZ2h0IChDKSAyMDAyLDIwMDMsMjAwNCwyMDA2LDIwMDcsMjAwOSAgRnJlZSBTb2Z0
d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91
IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJt
cyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYg
LS1naXQgYS9rZXJuL2RldmljZS5jIGIva2Vybi9kZXZpY2UuYwppbmRleCAxODRjM2EyLi4xNWIz
YTI1IDEwMDY0NAotLS0gYS9rZXJuL2RldmljZS5jCisrKyBiL2tlcm4vZGV2aWNlLmMKQEAgLTEs
NyArMSw3IEBACiAvKiBkZXZpY2UuYyAtIGRldmljZSBtYW5hZ2VyICovCiAvKgogICogIEdSVUIg
IC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAw
NSwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdo
dCAoQykgMjAwMiwyMDA1LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24s
IEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0
ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2Vu
ZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2tlcm4vZGlz
ay5jIGIva2Vybi9kaXNrLmMKaW5kZXggOGE5Mjk4OS4uOGIwNWQ3NCAxMDA2NDQKLS0tIGEva2Vy
bi9kaXNrLmMKKysrIGIva2Vybi9kaXNrLmMKQEAgLTEsNiArMSw2IEBACiAvKgogICogIEdSVUIg
IC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAw
MywyMDA0LDIwMDYsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAq
ICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwMywyMDA0LDIwMDYsMjAwNywyMDA4LDIwMDkgIEZyZWUg
U29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6
IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUg
dGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpk
aWZmIC0tZ2l0IGEva2Vybi9kbC5jIGIva2Vybi9kbC5jCmluZGV4IDQ1OGFkNTguLmI4Mjc2OGQg
MTAwNjQ0Ci0tLSBhL2tlcm4vZGwuYworKysgYi9rZXJuL2RsLmMKQEAgLTEsNyArMSw3IEBACiAv
KiBkbC5jIC0gbG9hZGFibGUgbW9kdWxlIHN1cHBvcnQgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdS
YW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwMiwyMDAzLDIwMDQs
MjAwNSwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHly
aWdodCAoQykgMjAwMiwyMDAzLDIwMDQsMjAwNSwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2Fy
ZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNh
biByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBv
ZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1n
aXQgYS9rZXJuL2VmaS9lZmkuYyBiL2tlcm4vZWZpL2VmaS5jCmluZGV4IDI1MDA3ZTMuLjg3MjM1
YTQgMTAwNjQ0Ci0tLSBhL2tlcm4vZWZpL2VmaS5jCisrKyBiL2tlcm4vZWZpL2VmaS5jCkBAIC0x
LDcgKzEsNyBAQAogLyogZWZpLmMgLSBnZW5lcmljIEVGSSBzdXBwb3J0ICovCiAvKgogICogIEdS
VUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDYs
MjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQg
KEMpIDIwMDYsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgog
ICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFu
ZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1
YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEva2Vybi9lZmkvbW0uYyBi
L2tlcm4vZWZpL21tLmMKaW5kZXggNDYzNTc3Ni4uNTY5M2RlMiAxMDA2NDQKLS0tIGEva2Vybi9l
ZmkvbW0uYworKysgYi9rZXJuL2VmaS9tbS5jCkBAIC0xLDcgKzEsNyBAQAogLyogbW0uYyAtIGdl
bmVyaWMgRUZJIG1lbW9yeSBtYW5hZ2VtZW50ICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBV
bmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDYsMjAwNywyMDA4ICBGcmVl
IFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDYsMjAwNywy
MDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlz
IGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAq
ICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFz
IHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEva2Vybi9mcy5jIGIva2Vybi9mcy5jCmluZGV4IGUy
ZTQzMDAuLjA3Yjc3YzQgMTAwNjQ0Ci0tLSBhL2tlcm4vZnMuYworKysgYi9rZXJuL2ZzLmMKQEAg
LTEsNyArMSw3IEBACiAvKiBmcy5jIC0gZmlsZXN5c3RlbSBtYW5hZ2VyICovCiAvKgogICogIEdS
VUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDIs
MjAwNSwyMDA3ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQg
KEMpIDIwMDIsMjAwNSwyMDA3LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgog
ICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFu
ZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1
YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEva2Vybi9pMzg2L2NvcmVi
b290L2luaXQuYyBiL2tlcm4vaTM4Ni9jb3JlYm9vdC9pbml0LmMKaW5kZXggYzEyYWYyYy4uOTI3
NDVlYiAxMDA2NDQKLS0tIGEva2Vybi9pMzg2L2NvcmVib290L2luaXQuYworKysgYi9rZXJuL2kz
ODYvY29yZWJvb3QvaW5pdC5jCkBAIC0xLDYgKzEsNiBAQAogLyoKICAqICBHUlVCICAtLSAgR1Jh
bmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDAyLDIwMDMsMjAwNCwy
MDA1LDIwMDYsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBD
b3B5cmlnaHQgKEMpIDIwMDIsMjAwMywyMDA0LDIwMDUsMjAwNiwyMDA3LDIwMDgsMjAwOSAgRnJl
ZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2Fy
ZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRo
ZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5
CmRpZmYgLS1naXQgYS9rZXJuL2kzODYvZWZpL3N0YXJ0dXAuUyBiL2tlcm4vaTM4Ni9lZmkvc3Rh
cnR1cC5TCmluZGV4IGI4ODYyODAuLjZmYmI2YTcgMTAwNjQ0Ci0tLSBhL2tlcm4vaTM4Ni9lZmkv
c3RhcnR1cC5TCisrKyBiL2tlcm4vaTM4Ni9lZmkvc3RhcnR1cC5TCkBAIC0xLDcgKzEsNyBAQAog
Lyogc3RhcnR1cC5TIC0gYm9vdHN0cmFwIEdSVUIgaXRzZWxmICovCiAvKgogICogIEdSVUIgIC0t
ICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDYsMjAwNyAg
RnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA2LDIw
MDcsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMg
ZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICog
IGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMg
cHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9rZXJuL2kzODYvcGMvaW5pdC5jIGIva2Vybi9pMzg2
L3BjL2luaXQuYwppbmRleCBjNjQ0OTdlLi5lMDE5YjY2IDEwMDY0NAotLS0gYS9rZXJuL2kzODYv
cGMvaW5pdC5jCisrKyBiL2tlcm4vaTM4Ni9wYy9pbml0LmMKQEAgLTEsNiArMSw2IEBACiAvKgog
ICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMp
IDIwMDIsMjAwMywyMDA0LDIwMDUsMjAwNiwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRh
dGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwMiwyMDAzLDIwMDQsMjAwNSwyMDA2LDIw
MDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JV
QiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5
CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5z
ZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2tlcm4vaWVlZTEyNzUvaWVlZTEyNzUuYyBi
L2tlcm4vaWVlZTEyNzUvaWVlZTEyNzUuYwppbmRleCBmNTM3YjExLi5kMDEwZWVmIDEwMDY0NAot
LS0gYS9rZXJuL2llZWUxMjc1L2llZWUxMjc1LmMKKysrIGIva2Vybi9pZWVlMTI3NS9pZWVlMTI3
NS5jCkBAIC0xLDcgKzEsNyBAQAogLyogb2YuYyAtIEFjY2VzcyB0aGUgT3BlbiBGaXJtd2FyZSBj
bGllbnQgaW50ZXJmYWNlLiAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9v
dGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwMywyMDA0LDIwMDUsMjAwNywyMDA4ICBGcmVl
IFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDMsMjAwNCwy
MDA1LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAg
KiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3Ig
bW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMg
TGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2tlcm4vbWFpbi5jIGIva2Vybi9t
YWluLmMKaW5kZXggMWQ4OGI2MC4uYjk3ZTYxMSAxMDA2NDQKLS0tIGEva2Vybi9tYWluLmMKKysr
IGIva2Vybi9tYWluLmMKQEAgLTEsNyArMSw3IEBACiAvKiBtYWluLmMgLSB0aGUga2VybmVsIG1h
aW4gcm91dGluZSAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVy
Ci0gKiAgQ29weXJpZ2h0IChDKSAyMDAyLDIwMDMsMjAwNSwyMDA2LDIwMDggIEZyZWUgU29mdHdh
cmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwMiwyMDAzLDIwMDUsMjAw
NiwyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVC
IGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkK
ICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNl
IGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEva2Vybi9tbS5jIGIva2Vybi9tbS5jCmluZGV4
IGEzMWRjMmUuLjZlZjk3OGQgMTAwNjQ0Ci0tLSBhL2tlcm4vbW0uYworKysgYi9rZXJuL21tLmMK
QEAgLTEsNyArMSw3IEBACiAvKiBtbS5jIC0gZnVuY3Rpb25zIGZvciBtZW1vcnkgbWFuYWdlciAq
LwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJp
Z2h0IChDKSAyMDAyLDIwMDUsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIElu
Yy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwNSwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0
d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91
IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJt
cyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CkBAIC00
Nyw3ICs0Nyw3IEBACiAgIGJlZm9yZSB0aGUgcmV0dXJuZWQgcG9pbnRlciwgdGhhdCBpcywgdGhl
IGhlYWRlciByZXNpZGVzIGF0IHRoZSBwcmV2aW91cwogICBjZWxsLgogCi0gIEZyZWUgYmxvY2tz
IGNvbnN0aXR1dGVzIGEgcmluZywgdXNpbmcgYSBzaW5nbHkgbGlua2VkIGxpc3QuIFRoZSBmaXJz
dCBmcmVlCissMjAwOSAgRnJlZSBibG9ja3MgY29uc3RpdHV0ZXMgYSByaW5nLCB1c2luZyBhIHNp
bmdseSBsaW5rZWQgbGlzdC4gVGhlIGZpcnN0IGZyZWUKICAgYmxvY2sgaXMgcG9pbnRlZCB0byBi
eSB0aGUgbWV0YSBpbmZvcm1hdGlvbiBvZiBhIHJlZ2lvbi4gVGhlIGFsbG9jYXRvcgogICBhdHRl
bXB0cyB0byBwaWNrIHVwIHRoZSBzZWNvbmQgYmxvY2sgaW5zdGVhZCBvZiB0aGUgZmlyc3Qgb25l
LiBUaGlzIGlzCiAgIGEgdHlwaWNhbCBvcHRpbWl6YXRpb24gYWdhaW5zdCBkZWZyYWdtZW50YXRp
b24sIGFuZCBtYWtlcyB0aGUKZGlmZiAtLWdpdCBhL2tlcm4vcG93ZXJwYy9pZWVlMTI3NS9zdGFy
dHVwLlMgYi9rZXJuL3Bvd2VycGMvaWVlZTEyNzUvc3RhcnR1cC5TCmluZGV4IDc1ZTFlZDguLjQx
Nzc2YmEgMTAwNjQ0Ci0tLSBhL2tlcm4vcG93ZXJwYy9pZWVlMTI3NS9zdGFydHVwLlMKKysrIGIv
a2Vybi9wb3dlcnBjL2llZWUxMjc1L3N0YXJ0dXAuUwpAQCAtMSw3ICsxLDcgQEAKIC8qIHN0YXJ0
dXAuUyAtIFN0YXJ0dXAgY29kZSBmb3IgdGhlIFBvd2VyUEMuICAqLwogLyoKICAqICBHUlVCICAt
LSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDAzLDIwMDQs
MjAwNSwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHly
aWdodCAoQykgMjAwMywyMDA0LDIwMDUsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91
bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVk
aXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhl
IEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEv
a2Vybi9zcGFyYzY0L2RsLmMgYi9rZXJuL3NwYXJjNjQvZGwuYwppbmRleCAyOWI4YzhhLi45NmFi
ZGMyIDEwMDY0NAotLS0gYS9rZXJuL3NwYXJjNjQvZGwuYworKysgYi9rZXJuL3NwYXJjNjQvZGwu
YwpAQCAtMSw3ICsxLDcgQEAKIC8qIGRsLmMgLSBhcmNoLWRlcGVuZGVudCBwYXJ0IG9mIGxvYWRh
YmxlIG1vZHVsZSBzdXBwb3J0ICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJv
b3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwNCwyMDA1LDIwMDcgIEZyZWUgU29m
dHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwMiwyMDA0LDIwMDUs
MjAwNywyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBp
cyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAg
KiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBh
cyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2tlcm4veDg2XzY0L2RsLmMgYi9rZXJuL3g4Nl82
NC9kbC5jCmluZGV4IGE2MDY5MDEuLmY2OGE3OGYgMTAwNjQ0Ci0tLSBhL2tlcm4veDg2XzY0L2Rs
LmMKKysrIGIva2Vybi94ODZfNjQvZGwuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIGRsLXg4Nl82NC5j
IC0gYXJjaC1kZXBlbmRlbnQgcGFydCBvZiBsb2FkYWJsZSBtb2R1bGUgc3VwcG9ydCAqLwogLyoK
ICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChD
KSAyMDAyLDIwMDUsMjAwNyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29w
eXJpZ2h0IChDKSAyMDAyLDIwMDUsMjAwNywyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24s
IEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0
ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2Vu
ZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2xpYi9hcmcu
YyBiL2xpYi9hcmcuYwppbmRleCBlNjE0MDQ4Li4yNTdlNWIzIDEwMDY0NAotLS0gYS9saWIvYXJn
LmMKKysrIGIvbGliL2FyZy5jCkBAIC0xLDcgKzEsNyBAQAogLyogYXJnLmMgLSBhcmd1bWVudCBw
YXJzZXIgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICog
IENvcHlyaWdodCAoQykgMjAwMywyMDA0LDIwMDUsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZv
dW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDMsMjAwNCwyMDA1LDIwMDcsMjAw
OCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBm
cmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAg
aXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBw
dWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2xpYi9lZmkvZGF0ZXRpbWUuYyBiL2xpYi9lZmkvZGF0
ZXRpbWUuYwppbmRleCAwYTkxYzM0Li5kZTA2ODU2IDEwMDY0NAotLS0gYS9saWIvZWZpL2RhdGV0
aW1lLmMKKysrIGIvbGliL2VmaS9kYXRldGltZS5jCkBAIC0xLDcgKzEsNyBAQAogLyoga2Vybi9l
ZmkvZGF0ZXRpbWUuYyAtIGVmaSBkYXRldGltZSBmdW5jdGlvbi4KICAqCiAgKiAgR1JVQiAgLS0g
IEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwOCAgRnJlZSBT
b2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA4LDIwMDkgIEZy
ZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdh
cmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0
aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBi
eQpkaWZmIC0tZ2l0IGEvbGliL2hleGR1bXAuYyBiL2xpYi9oZXhkdW1wLmMKaW5kZXggYzY5Y2Iw
OS4uODAwYmViMiAxMDA2NDQKLS0tIGEvbGliL2hleGR1bXAuYworKysgYi9saWIvaGV4ZHVtcC5j
CkBAIC0xLDcgKzEsNyBAQAogLyogaGV4ZHVtcC5jIC0gaGV4ZHVtcCBmdW5jdGlvbiAqLwogLyoK
ICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChD
KSAyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMp
IDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIg
aXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQog
ICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2Ug
YXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9saWIvaTM4Ni9kYXRldGltZS5jIGIvbGliL2kz
ODYvZGF0ZXRpbWUuYwppbmRleCA2Mzg1OGVkLi4wYzI4YjcxIDEwMDY0NAotLS0gYS9saWIvaTM4
Ni9kYXRldGltZS5jCisrKyBiL2xpYi9pMzg2L2RhdGV0aW1lLmMKQEAgLTEsNyArMSw3IEBACiAv
KiBrZXJuL2kzODYvZGF0ZXRpbWUuYyAtIHg4NiBDTU9TIGRhdGV0aW1lIGZ1bmN0aW9uLgogICoK
ICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChD
KSAyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMp
IDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIg
aXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQog
ICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2Ug
YXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9sb2FkZXIvZWZpL2FwcGxlbG9hZGVyLmMgYi9s
b2FkZXIvZWZpL2FwcGxlbG9hZGVyLmMKaW5kZXggOTRkNTAxYi4uMjhhOTQ5MyAxMDA2NDQKLS0t
IGEvbG9hZGVyL2VmaS9hcHBsZWxvYWRlci5jCisrKyBiL2xvYWRlci9lZmkvYXBwbGVsb2FkZXIu
YwpAQCAtMSw3ICsxLDcgQEAKIC8qIGFwcGxlbG9hZGVyLmMgLSBhcHBsZSBsZWdhY3kgYm9vdCBs
b2FkZXIuICAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0g
KiAgQ29weXJpZ2h0IChDKSAyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAq
ICBDb3B5cmlnaHQgKEMpIDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMu
CiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQg
YW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwg
UHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9sb2FkZXIvZWZpL2No
YWlubG9hZGVyLmMgYi9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMKaW5kZXggYTQ2N2VhMy4uNTc1
NTM1MCAxMDA2NDQKLS0tIGEvbG9hZGVyL2VmaS9jaGFpbmxvYWRlci5jCisrKyBiL2xvYWRlci9l
ZmkvY2hhaW5sb2FkZXIuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIGNoYWlubG9hZGVyLmMgLSBib290
IGFub3RoZXIgYm9vdCBsb2FkZXIgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQg
Qm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwMiwyMDA0LDIwMDYsMjAwNywyMDA4ICBG
cmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAw
NCwyMDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAq
CiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQv
b3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJs
aWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2xvYWRlci9pMzg2L2JzZC5j
IGIvbG9hZGVyL2kzODYvYnNkLmMKaW5kZXggZGI3NjM5OS4uMGE1MDAyOSAxMDA2NDQKLS0tIGEv
bG9hZGVyL2kzODYvYnNkLmMKKysrIGIvbG9hZGVyL2kzODYvYnNkLmMKQEAgLTEsNiArMSw2IEBA
CiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmln
aHQgKEMpIDIwMDgsIDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENv
cHlyaWdodCAoQykgMjAwOCwgMjAwOSwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIElu
Yy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBp
dCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJh
bCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2xvYWRlci9pMzg2
L2llZWUxMjc1L2xpbnV4LmMgYi9sb2FkZXIvaTM4Ni9pZWVlMTI3NS9saW51eC5jCmluZGV4IGE1
NjM1NzcuLjI1MTIwYWYgMTAwNjQ0Ci0tLSBhL2xvYWRlci9pMzg2L2llZWUxMjc1L2xpbnV4LmMK
KysrIGIvbG9hZGVyL2kzODYvaWVlZTEyNzUvbGludXguYwpAQCAtMSw3ICsxLDcgQEAKIC8qIGxp
bnV4LmMgLSBib290IExpbnV4IHpJbWFnZSBvciBiekltYWdlICovCiAvKgogICogIEdSVUIgIC0t
ICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDE5OTksMjAwMCwy
MDAxLDIwMDIsMjAwMywyMDA0LDIwMDUsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRp
b24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDE5OTksMjAwMCwyMDAxLDIwMDIsMjAwMywyMDA0
LDIwMDUsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoK
ICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9v
ciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1Ymxp
YyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvbG9hZGVyL2kzODYvcGMvY2hh
aW5sb2FkZXIuYyBiL2xvYWRlci9pMzg2L3BjL2NoYWlubG9hZGVyLmMKaW5kZXggNjBhNDg4NC4u
YjVmNzVjNSAxMDA2NDQKLS0tIGEvbG9hZGVyL2kzODYvcGMvY2hhaW5sb2FkZXIuYworKysgYi9s
b2FkZXIvaTM4Ni9wYy9jaGFpbmxvYWRlci5jCkBAIC0xLDcgKzEsNyBAQAogLyogY2hhaW5sb2Fk
ZXIuYyAtIGJvb3QgYW5vdGhlciBib290IGxvYWRlciAqLwogLyoKICAqICBHUlVCICAtLSAgR1Jh
bmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDAyLDIwMDQsMjAwNyAg
RnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDAyLDIw
MDQsMjAwNywyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JV
QiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5
CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5z
ZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2xvYWRlci9pMzg2L3BjL2xpbnV4LmMgYi9s
b2FkZXIvaTM4Ni9wYy9saW51eC5jCmluZGV4IDM0YTRlYmMuLjNhMDZkYmUgMTAwNjQ0Ci0tLSBh
L2xvYWRlci9pMzg2L3BjL2xpbnV4LmMKKysrIGIvbG9hZGVyL2kzODYvcGMvbGludXguYwpAQCAt
MSw3ICsxLDcgQEAKIC8qIGxpbnV4LmMgLSBib290IExpbnV4IHpJbWFnZSBvciBiekltYWdlICov
CiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmln
aHQgKEMpIDE5OTksMjAwMCwyMDAxLDIwMDIsMjAwMywyMDA0LDIwMDUsMjAwNywyMDA4ICBGcmVl
IFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDE5OTksMjAwMCwy
MDAxLDIwMDIsMjAwMywyMDA0LDIwMDUsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91
bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVk
aXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhl
IEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEv
bG9hZGVyL2kzODYvcGMvbXVsdGlib290Mi5jIGIvbG9hZGVyL2kzODYvcGMvbXVsdGlib290Mi5j
CmluZGV4IGQ1ZmU4ZTMuLjY1ZmE1ZDggMTAwNjQ0Ci0tLSBhL2xvYWRlci9pMzg2L3BjL211bHRp
Ym9vdDIuYworKysgYi9sb2FkZXIvaTM4Ni9wYy9tdWx0aWJvb3QyLmMKQEAgLTEsNyArMSw3IEBA
CiAvKiBtdWx0aWJvb3QyLmMgLSBib290IGEgbXVsdGlib290IDIgT1MgaW1hZ2UuICovCiAvKgog
ICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMp
IDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0
IChDKSAyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgog
ICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29y
IG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGlj
IExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9sb2FkZXIvbXVsdGlib290Mi5j
IGIvbG9hZGVyL211bHRpYm9vdDIuYwppbmRleCBmZDgyODI4Li40M2Y0ODE3IDEwMDY0NAotLS0g
YS9sb2FkZXIvbXVsdGlib290Mi5jCisrKyBiL2xvYWRlci9tdWx0aWJvb3QyLmMKQEAgLTEsNyAr
MSw3IEBACiAvKiBtdWx0aWJvb3QyLmMgLSBib290IGEgbXVsdGlib290IDIgT1MgaW1hZ2UuICov
CiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmln
aHQgKEMpIDIwMDcgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdo
dCAoQykgMjAwNywyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAg
R1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9k
aWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGlj
ZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2xvYWRlci9tdWx0aWJvb3RfbG9hZGVy
LmMgYi9sb2FkZXIvbXVsdGlib290X2xvYWRlci5jCmluZGV4IDExYmE2NjYuLjI0ZmRhMTkgMTAw
NjQ0Ci0tLSBhL2xvYWRlci9tdWx0aWJvb3RfbG9hZGVyLmMKKysrIGIvbG9hZGVyL211bHRpYm9v
dF9sb2FkZXIuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIG11bHRpYm9vdF9sb2FkZXIuYyAtIGJvb3Qg
bXVsdGlib290IDEgb3IgMiBPUyBpbWFnZSAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5p
ZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA3LDIwMDggIEZyZWUgU29mdHdh
cmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNywyMDA4LDIwMDkgIEZy
ZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdh
cmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0
aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBi
eQpkaWZmIC0tZ2l0IGEvbG9hZGVyL3Bvd2VycGMvaWVlZTEyNzUvbGludXguYyBiL2xvYWRlci9w
b3dlcnBjL2llZWUxMjc1L2xpbnV4LmMKaW5kZXggODBkOGIwMy4uYTY4ODM5NiAxMDA2NDQKLS0t
IGEvbG9hZGVyL3Bvd2VycGMvaWVlZTEyNzUvbGludXguYworKysgYi9sb2FkZXIvcG93ZXJwYy9p
ZWVlMTI3NS9saW51eC5jCkBAIC0xLDcgKzEsNyBAQAogLyogbGludXguYyAtIGJvb3QgTGludXgg
Ki8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHly
aWdodCAoQykgMjAwMywgMjAwNCwgMjAwNSwgMjAwNyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9u
LCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDAzLCAyMDA0LCAyMDA1LCAyMDA3LDIwMDkgIEZy
ZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdh
cmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0
aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBi
eQpkaWZmIC0tZ2l0IGEvbm9ybWFsL2NtZGxpbmUuYyBiL25vcm1hbC9jbWRsaW5lLmMKaW5kZXgg
NGVmODg5MC4uOTkzMGI0NiAxMDA2NDQKLS0tIGEvbm9ybWFsL2NtZGxpbmUuYworKysgYi9ub3Jt
YWwvY21kbGluZS5jCkBAIC0xLDYgKzEsNiBAQAogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5p
ZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAxOTk5LDIwMDAsMjAwMSwyMDAyLDIw
MDMsMjAwNCwyMDA1LDIwMDcgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENv
cHlyaWdodCAoQykgMTk5OSwyMDAwLDIwMDEsMjAwMiwyMDAzLDIwMDQsMjAwNSwyMDA3LDIwMDkg
IEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29m
dHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRl
ciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hl
ZCBieQpkaWZmIC0tZ2l0IGEvbm9ybWFsL2NvbXBsZXRpb24uYyBiL25vcm1hbC9jb21wbGV0aW9u
LmMKaW5kZXggMDNlZmZkOC4uMzRmYmQxNiAxMDA2NDQKLS0tIGEvbm9ybWFsL2NvbXBsZXRpb24u
YworKysgYi9ub3JtYWwvY29tcGxldGlvbi5jCkBAIC0xLDcgKzEsNyBAQAogLyogY29tcGxldGlv
bi5jIC0gY29tcGxldGUgYSBjb21tYW5kLCBhIGRpc2ssIGEgcGFydGl0aW9uIG9yIGEgZmlsZSAq
LwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJp
Z2h0IChDKSAxOTk5LDIwMDAsMjAwMSwyMDAyLDIwMDMsMjAwNCwyMDA1LDIwMDcsMjAwOCAgRnJl
ZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAxOTk5LDIwMDAs
MjAwMSwyMDAyLDIwMDMsMjAwNCwyMDA1LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZv
dW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJl
ZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRo
ZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBh
L25vcm1hbC9kYXRldGltZS5jIGIvbm9ybWFsL2RhdGV0aW1lLmMKaW5kZXggMjcyYjcxNi4uNjg3
OTk2YSAxMDA2NDQKLS0tIGEvbm9ybWFsL2RhdGV0aW1lLmMKKysrIGIvbm9ybWFsL2RhdGV0aW1l
LmMKQEAgLTEsNyArMSw3IEBACiAvKiBkYXRldGltZS5jIC0gTW9kdWxlIGZvciBjb21tb24gZGF0
ZXRpbWUgZnVuY3Rpb24uICAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290
bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24s
IEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0
aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3Ry
aWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05V
IEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9ub3Jt
YWwvbWVudV9lbnRyeS5jIGIvbm9ybWFsL21lbnVfZW50cnkuYwppbmRleCA2ZWMwZDYzLi4zYTlj
YjA4IDEwMDY0NAotLS0gYS9ub3JtYWwvbWVudV9lbnRyeS5jCisrKyBiL25vcm1hbC9tZW51X2Vu
dHJ5LmMKQEAgLTEsNiArMSw2IEBACiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJv
b3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDUsMjAwNiwyMDA3LDIwMDggIEZyZWUgU29m
dHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNSwyMDA2LDIwMDcs
MjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBp
cyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAg
KiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBh
cyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL25vcm1hbC9taXNjLmMgYi9ub3JtYWwvbWlzYy5j
CmluZGV4IGJmNjc3ZGIuLjQ1NmQ1MWQgMTAwNjQ0Ci0tLSBhL25vcm1hbC9taXNjLmMKKysrIGIv
bm9ybWFsL21pc2MuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIG1pc2MuYyAtIG1pc2NlbGxhbmVvdXMg
ZnVuY3Rpb25zICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIK
LSAqICBDb3B5cmlnaHQgKEMpIDIwMDUsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRp
b24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDUsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29m
dHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlv
dSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVy
bXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZm
IC0tZ2l0IGEvdGVybS9lZmkvY29uc29sZS5jIGIvdGVybS9lZmkvY29uc29sZS5jCmluZGV4IDMz
MjJiOGYuLjA5ZTUwMzUgMTAwNjQ0Ci0tLSBhL3Rlcm0vZWZpL2NvbnNvbGUuYworKysgYi90ZXJt
L2VmaS9jb25zb2xlLmMKQEAgLTEsNiArMSw2IEBACiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBV
bmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDYsMjAwNywyMDA4ICBGcmVl
IFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDYsMjAwNywy
MDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlz
IGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAq
ICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFz
IHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvdGVybS9pMzg2L3BjL2F0X2tleWJvYXJkLmMgYi90
ZXJtL2kzODYvcGMvYXRfa2V5Ym9hcmQuYwppbmRleCAwYjJhMDZkLi4yMmUyNmMyIDEwMDY0NAot
LS0gYS90ZXJtL2kzODYvcGMvYXRfa2V5Ym9hcmQuYworKysgYi90ZXJtL2kzODYvcGMvYXRfa2V5
Ym9hcmQuYwpAQCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQg
Qm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZv
dW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNv
ZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5
b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRl
cm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlm
ZiAtLWdpdCBhL3Rlcm0vaTM4Ni9wYy9jb25zb2xlLmMgYi90ZXJtL2kzODYvcGMvY29uc29sZS5j
CmluZGV4IGM4ODA1OTUuLmIzM2I1OWEgMTAwNjQ0Ci0tLSBhL3Rlcm0vaTM4Ni9wYy9jb25zb2xl
LmMKKysrIGIvdGVybS9pMzg2L3BjL2NvbnNvbGUuYwpAQCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAg
R1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAw
MiwyMDAzLDIwMDUsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAq
ICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwMywyMDA1LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3
YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3Ug
Y2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1z
IG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAt
LWdpdCBhL3Rlcm0vaTM4Ni9wYy9zZXJpYWwuYyBiL3Rlcm0vaTM4Ni9wYy9zZXJpYWwuYwppbmRl
eCBlYzRkNjE1Li4yZmVmMjZmIDEwMDY0NAotLS0gYS90ZXJtL2kzODYvcGMvc2VyaWFsLmMKKysr
IGIvdGVybS9pMzg2L3BjL3NlcmlhbC5jCkBAIC0xLDYgKzEsNiBAQAogLyoKICAqICBHUlVCICAt
LSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDAwLDIwMDEs
MjAwMiwyMDAzLDIwMDQsMjAwNSwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwg
SW5jLgorICogIENvcHlyaWdodCAoQykgMjAwMCwyMDAxLDIwMDIsMjAwMywyMDA0LDIwMDUsMjAw
NywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVC
IGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkK
ICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNl
IGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvdGVybS9pMzg2L3BjL3ZnYV90ZXh0LmMgYi90
ZXJtL2kzODYvcGMvdmdhX3RleHQuYwppbmRleCAxNzBmNzRkLi43NjhmM2I4IDEwMDY0NAotLS0g
YS90ZXJtL2kzODYvcGMvdmdhX3RleHQuYworKysgYi90ZXJtL2kzODYvcGMvdmdhX3RleHQuYwpA
QCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRl
cgotICogIENvcHlyaWdodCAoQykgMjAwNywgMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9u
LCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA3LCAyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUg
Rm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4g
cmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2Yg
dGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0
IGEvdGVybS9pZWVlMTI3NS9vZmNvbnNvbGUuYyBiL3Rlcm0vaWVlZTEyNzUvb2Zjb25zb2xlLmMK
aW5kZXggMGNjMDkyNC4uN2RkNzIxNyAxMDA2NDQKLS0tIGEvdGVybS9pZWVlMTI3NS9vZmNvbnNv
bGUuYworKysgYi90ZXJtL2llZWUxMjc1L29mY29uc29sZS5jCkBAIC0xLDcgKzEsNyBAQAogLyog
IG9mY29uc29sZS5jIC0tIE9wZW4gRmlybXdhcmUgY29uc29sZSBmb3IgR1JVQi4gICovCiAvKgog
ICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMp
IDIwMDMsMjAwNCwyMDA1LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMu
CisgKiAgQ29weXJpZ2h0IChDKSAyMDAzLDIwMDQsMjAwNSwyMDA3LDIwMDgsMjAwOSAgRnJlZSBT
b2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTog
eW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0
ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRp
ZmYgLS1naXQgYS90ZXJtL3Rlcm1pbmZvLmMgYi90ZXJtL3Rlcm1pbmZvLmMKaW5kZXggZjE4YmU5
ZS4uM2E4ZTNmYyAxMDA2NDQKLS0tIGEvdGVybS90ZXJtaW5mby5jCisrKyBiL3Rlcm0vdGVybWlu
Zm8uYwpAQCAtMSw3ICsxLDcgQEAKIC8qIHRlcm1pbmZvLmMgLSBzaW1wbGUgdGVybWluZm8gbW9k
dWxlICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBD
b3B5cmlnaHQgKEMpIDIwMDMsMjAwNCwyMDA1LDIwMDcgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlv
biwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwMywyMDA0LDIwMDUsMjAwNywyMDA5ICBGcmVl
IFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJl
OiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhl
IHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkK
ZGlmZiAtLWdpdCBhL3V0aWwvY29uc29sZS5jIGIvdXRpbC9jb25zb2xlLmMKaW5kZXggNzBiMDQ0
MC4uYTEzODU1YyAxMDA2NDQKLS0tIGEvdXRpbC9jb25zb2xlLmMKKysrIGIvdXRpbC9jb25zb2xl
LmMKQEAgLTEsNyArMSw3IEBACiAvKiAgY29uc29sZS5jIC0tIE5jdXJzZXMgY29uc29sZSBmb3Ig
R1JVQi4gICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAq
ICBDb3B5cmlnaHQgKEMpIDIwMDMsMjAwNSwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRh
dGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwMywyMDA1LDIwMDcsMjAwOCwyMDA5ICBG
cmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3
YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIg
dGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQg
YnkKZGlmZiAtLWdpdCBhL3V0aWwvZWxmL2dydWItbWtpbWFnZS5jIGIvdXRpbC9lbGYvZ3J1Yi1t
a2ltYWdlLmMKaW5kZXggZjg0MTAzNS4uMzNjODJmNyAxMDA2NDQKLS0tIGEvdXRpbC9lbGYvZ3J1
Yi1ta2ltYWdlLmMKKysrIGIvdXRpbC9lbGYvZ3J1Yi1ta2ltYWdlLmMKQEAgLTEsNiArMSw2IEBA
CiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmln
aHQgKEMpIDIwMDQsMjAwNSwyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9u
LCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA0LDIwMDUsMjAwNiwyMDA3LDIwMDgsMjAwOSAg
RnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0
d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVy
IHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVk
IGJ5CmRpZmYgLS1naXQgYS91dGlsL2dydWItZW11LmMgYi91dGlsL2dydWItZW11LmMKaW5kZXgg
YWRkYmMwOC4uNWZkYjE2YyAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLWVtdS5jCisrKyBiL3V0aWwv
Z3J1Yi1lbXUuYwpAQCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZp
ZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwMywyMDA0LDIwMDUsMjAwNiwyMDA3
LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykg
MjAwMywyMDA0LDIwMDUsMjAwNiwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0
aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3Ry
aWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05V
IEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS91dGls
L2dydWItbWtjb25maWcuaW4gYi91dGlsL2dydWItbWtjb25maWcuaW4KaW5kZXggMTA2NDc2My4u
NTYzZjg3MiAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLW1rY29uZmlnLmluCisrKyBiL3V0aWwvZ3J1
Yi1ta2NvbmZpZy5pbgpAQCAtMSw3ICsxLDcgQEAKICMhIC9iaW4vc2ggLWUKIAogIyBHZW5lcmF0
ZSBncnViLmNmZyBieSBpbnNwZWN0aW5nIC9ib290IGNvbnRlbnRzLgotIyBDb3B5cmlnaHQgKEMp
IDIwMDYsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyMgQ29weXJp
Z2h0IChDKSAyMDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIElu
Yy4KICMKICMgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBh
bmQvb3IgbW9kaWZ5CiAjIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVi
bGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS91dGlsL2dydWIuZC8zMF9v
cy1wcm9iZXIuaW4gYi91dGlsL2dydWIuZC8zMF9vcy1wcm9iZXIuaW4KaW5kZXggYTE0NTI3Ny4u
MDNiNGRjNSAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLmQvMzBfb3MtcHJvYmVyLmluCisrKyBiL3V0
aWwvZ3J1Yi5kLzMwX29zLXByb2Jlci5pbgpAQCAtMSw3ICsxLDcgQEAKICMhIC9iaW4vc2ggLWUK
IAogIyB1cGRhdGUtZ3J1YiBoZWxwZXIgc2NyaXB0LgotIyBDb3B5cmlnaHQgKEMpIDIwMDYsMjAw
NywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyMgQ29weXJpZ2h0IChDKSAy
MDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICMKICMg
R1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9k
aWZ5CiAjIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vu
c2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS91dGlsL2hvc3Rmcy5jIGIvdXRpbC9ob3N0
ZnMuYwppbmRleCBkZTNiY2Q2Li43ZDE1NmVjIDEwMDY0NAotLS0gYS91dGlsL2hvc3Rmcy5jCisr
KyBiL3V0aWwvaG9zdGZzLmMKQEAgLTEsNyArMSw3IEBACiAvKiBob3N0ZnMuYyAtIER1bW15IGZp
bGVzeXN0ZW0gdG8gcHJvdmlkZSBhY2Nlc3MgdG8gdGhlIGhvc3RzIGZpbGVzeXN0ZW0gICovCiAv
KgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQg
KEMpIDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJp
Z2h0IChDKSAyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAg
KgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5k
L29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVi
bGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS91dGlsL2kzODYvcGMvZ3J1
Yi1pbnN0YWxsLmluIGIvdXRpbC9pMzg2L3BjL2dydWItaW5zdGFsbC5pbgppbmRleCBlNDcyNGY5
Li5kODE3YTE3IDEwMDY0NAotLS0gYS91dGlsL2kzODYvcGMvZ3J1Yi1pbnN0YWxsLmluCisrKyBi
L3V0aWwvaTM4Ni9wYy9ncnViLWluc3RhbGwuaW4KQEAgLTEsNyArMSw3IEBACiAjISAvYmluL3No
CiAKICMgSW5zdGFsbCBHUlVCIG9uIHlvdXIgZHJpdmUuCi0jIENvcHlyaWdodCAoQykgMTk5OSwy
MDAwLDIwMDEsMjAwMiwyMDAzLDIwMDQsMjAwNSwyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2Fy
ZSBGb3VuZGF0aW9uLCBJbmMuCisjIENvcHlyaWdodCAoQykgMTk5OSwyMDAwLDIwMDEsMjAwMiwy
MDAzLDIwMDQsMjAwNSwyMDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRp
b24sIEluYy4KICMKICMgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0
ZSBpdCBhbmQvb3IgbW9kaWZ5CiAjIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVy
YWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS91dGlsL2kzODYv
cGMvZ3J1Yi1ta3Jlc2N1ZS5pbiBiL3V0aWwvaTM4Ni9wYy9ncnViLW1rcmVzY3VlLmluCmluZGV4
IGRhOTM3NzYuLmU3MmQ3NWQgMTAwNjQ0Ci0tLSBhL3V0aWwvaTM4Ni9wYy9ncnViLW1rcmVzY3Vl
LmluCisrKyBiL3V0aWwvaTM4Ni9wYy9ncnViLW1rcmVzY3VlLmluCkBAIC0xLDcgKzEsNyBAQAog
IyEgL2Jpbi9zaCAtZQogCiAjIE1ha2UgR1JVQiByZXNjdWUgaW1hZ2UKLSMgQ29weXJpZ2h0IChD
KSAxOTk5LDIwMDAsMjAwMSwyMDAyLDIwMDMsMjAwNCwyMDA1LDIwMDYsMjAwNywyMDA4ICBGcmVl
IFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyMgQ29weXJpZ2h0IChDKSAxOTk5LDIwMDAsMjAw
MSwyMDAyLDIwMDMsMjAwNCwyMDA1LDIwMDYsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUg
Rm91bmRhdGlvbiwgSW5jLgogIwogIyBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVk
aXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICMgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBH
TlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL3V0
aWwvaTM4Ni9wYy9ncnViLXNldHVwLmMgYi91dGlsL2kzODYvcGMvZ3J1Yi1zZXR1cC5jCmluZGV4
IDE0MjEyOTcuLmRmNGU1MWIgMTAwNjQ0Ci0tLSBhL3V0aWwvaTM4Ni9wYy9ncnViLXNldHVwLmMK
KysrIGIvdXRpbC9pMzg2L3BjL2dydWItc2V0dXAuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIGdydWIt
c2V0dXAuYyAtIG1ha2UgR1JVQiB1c2FibGUgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVu
aWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMTk5OSwyMDAwLDIwMDEsMjAwMiwy
MDAzLDIwMDQsMjAwNSwyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJ
bmMuCisgKiAgQ29weXJpZ2h0IChDKSAxOTk5LDIwMDAsMjAwMSwyMDAyLDIwMDMsMjAwNCwyMDA1
LDIwMDYsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoK
ICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9v
ciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1Ymxp
YyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvdXRpbC9sdm0uYyBiL3V0aWwv
bHZtLmMKaW5kZXggZWRkMzFiMC4uN2UzZjI3MCAxMDA2NDQKLS0tIGEvdXRpbC9sdm0uYworKysg
Yi91dGlsL2x2bS5jCkBAIC0xLDcgKzEsNyBAQAogLyogbHZtLmMgLSBMVk0gc3VwcG9ydCBmb3Ig
R1JVQiB1dGlscy4gICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2Fk
ZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDYsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5k
YXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDYsMjAwNywyMDA4LDIwMDkgIEZyZWUg
U29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6
IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUg
dGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpk
aWZmIC0tZ2l0IGEvdXRpbC9yYWlkLmMgYi91dGlsL3JhaWQuYwppbmRleCBhZDZlNDA3Li45OTI2
ZmY0IDEwMDY0NAotLS0gYS91dGlsL3JhaWQuYworKysgYi91dGlsL3JhaWQuYwpAQCAtMSw3ICsx
LDcgQEAKIC8qIHJhaWQuYyAtIFJBSUQgc3VwcG9ydCBmb3IgR1JVQiB1dGlscy4gICovCiAvKgog
ICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMp
IDIwMDYsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5
cmlnaHQgKEMpIDIwMDYsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwg
SW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRl
IGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5l
cmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvdXRpbC91c2Iu
YyBiL3V0aWwvdXNiLmMKaW5kZXggNzQ0YWQ4Ni4uM2I0MjA0YSAxMDA2NDQKLS0tIGEvdXRpbC91
c2IuYworKysgYi91dGlsL3VzYi5jCkBAIC0xLDcgKzEsNyBAQAogLyogIHVzYi5jIC0tIGxpYnVz
YiBVU0Igc3VwcG9ydCBmb3IgR1JVQi4gICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlm
aWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDggIEZyZWUgU29mdHdhcmUgRm91
bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJl
IEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2Fu
IHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9m
IHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdp
dCBhL3ZpZGVvL3JlYWRlcnMvanBlZy5jIGIvdmlkZW8vcmVhZGVycy9qcGVnLmMKaW5kZXggNDVh
NTRjNC4uMDI0ZDVlMyAxMDA2NDQKLS0tIGEvdmlkZW8vcmVhZGVycy9qcGVnLmMKKysrIGIvdmlk
ZW8vcmVhZGVycy9qcGVnLmMKQEAgLTEsNiArMSw2IEBACiAvKgogICogIEdSVUIgIC0tICBHUmFu
ZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDggIEZyZWUgU29mdHdh
cmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwOCwyMDA5ICBGcmVlIFNv
ZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5
b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRl
cm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlm
ZiAtLWdpdCBhL3ZpZGVvL3JlYWRlcnMvcG5nLmMgYi92aWRlby9yZWFkZXJzL3BuZy5jCmluZGV4
IGY5MjQ3YjEuLjU3NWYxMzEgMTAwNjQ0Ci0tLSBhL3ZpZGVvL3JlYWRlcnMvcG5nLmMKKysrIGIv
dmlkZW8vcmVhZGVycy9wbmcuYwpAQCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JVQiAgLS0gIEdS
YW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwOCAgRnJlZSBTb2Z0
d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA4LDIwMDkgIEZyZWUg
U29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6
IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUg
dGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpk
aWZmIC0tZ2l0IGEvdmlkZW8vcmVhZGVycy90Z2EuYyBiL3ZpZGVvL3JlYWRlcnMvdGdhLmMKaW5k
ZXggY2RhYTdkZC4uNGQxMTc2NiAxMDA2NDQKLS0tIGEvdmlkZW8vcmVhZGVycy90Z2EuYworKysg
Yi92aWRlby9yZWFkZXJzL3RnYS5jCkBAIC0xLDYgKzEsNiBAQAogLyoKICAqICBHUlVCICAtLSAg
R1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA2LDIwMDcgIEZy
ZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNiwyMDA3
LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZy
ZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBp
dCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1
Ymxpc2hlZCBieQo=
--000e0cd1fab60ebbb7046919d426--


