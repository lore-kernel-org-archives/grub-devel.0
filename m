Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M12S3-0003UP-Fq
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 13:59:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M12S0-0003QW-OP
	for grub-devel@gnu.org; Mon, 04 May 2009 13:59:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M12Rv-0003Iw-C2
	for grub-devel@gnu.org; Mon, 04 May 2009 13:59:36 -0400
Received: from [199.232.76.173] (port=57460 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M12Rv-0003Ii-6T
	for grub-devel@gnu.org; Mon, 04 May 2009 13:59:31 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:47707)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M12Rt-0003q9-Fs
	for grub-devel@gnu.org; Mon, 04 May 2009 13:59:30 -0400
Received: by ewy6 with SMTP id 6so4329531ewy.42
	for <grub-devel@gnu.org>; Mon, 04 May 2009 10:59:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=ARGTcaCzbWxY5Y+K3ZNgZ7hmkB4Nw9JxKd8qITmNVPY=;
	b=TmF5s1O71VFE9RinC0QDZ8CDurOLDChnjKKfy9FlB6JI30/tF+LFfmBfvlkZ9WjHZ/
	cgUGtka7RmGNp95Q/0Fdz1CgoRUcrWAuxLGbMsJa1EbXFvWSmkyWAqFXNANohUgd154r
	Ouu+kuOSOcFb5EoYQ/3S5oepbb9qYuSESTRvs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Jd2hmfwmjLjpNe/ouTDEf6kWKTUr9Ivr1eOEFacrnePrrS3IlDOPlDfi0HDsOxCheD
	mjqgVzmlP1PH3ewLuXvCfFC/jBHFvsgZmRgNwYKCgZ4ka7rsvWDSl0MV3AQoxaCxVcHu
	3WqOceEvhMB11+ZEBufE7nLvnWOdCSBRPEovw=
MIME-Version: 1.0
Received: by 10.210.130.14 with SMTP id c14mr3125962ebd.90.1241459966745; Mon, 
	04 May 2009 10:59:26 -0700 (PDT)
In-Reply-To: <d7ead6de0905041052m5fbd128bn75547f4a15f0fb08@mail.gmail.com>
References: <20090504161048.GA16967@thorin>
	<ca0f59980905041040y5dc9ca70h1482a1d70124a091@mail.gmail.com>
	<d7ead6de0905041052m5fbd128bn75547f4a15f0fb08@mail.gmail.com>
Date: Mon, 4 May 2009 19:59:26 +0200
Message-ID: <d7ead6de0905041059l7bf6f3cfx107750f0c705aed7@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0015174c3d62525f29046919ecc8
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
X-List-Received-Date: Mon, 04 May 2009 17:59:37 -0000

--0015174c3d62525f29046919ecc8
Content-Type: multipart/alternative; boundary=0015174c3d62525f21046919ecc6

--0015174c3d62525f21046919ecc6
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Corrected a false positive and generated changelog with the following
command:

git diff --stat | gawk '{ print "        * " $1 ": Likewise." ; }' >
changelog.add

And some manual editing

On Mon, May 4, 2009 at 7:52 PM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

>
>
> On Mon, May 4, 2009 at 7:40 PM, Bean <bean123ch@gmail.com> wrote:
>
>> Hi,
>>
>> Well, I just write a small script to detect files that needs updating.
>> BTW, I use git to access the svn repository:
>>
> With the following script :
> sed "s/  Free/,2009  Free/g;" < $1 > ./tmp
> cp ./tmp $1
>
> xargs and this list I generated a patch to update all these files
>
>>
>> grep -lie "Copyright (C).*\(199[0-9]\|200[^9]\) *Free" `git diff
>> --stat @{2009-01-01}..HEAD 2>/dev/null | grep '|' | cut -d\  -f2`
>> 2>/dev/null
>>
>> Here are the result:
>> Makefile.in
>> boot/i386/pc/boot.S
>> bus/usb/ohci.c
>> bus/usb/uhci.c
>> bus/usb/usb.c
>> bus/usb/usbhub.c
>> bus/usb/usbtrans.c
>> commands/blocklist.c
>> commands/cat.c
>> commands/cmp.c
>> commands/crc.c
>> commands/date.c
>> commands/echo.c
>> commands/halt.c
>> commands/help.c
>> commands/hexdump.c
>> commands/i386/cpuid.c
>> commands/i386/pc/halt.c
>> commands/i386/pc/play.c
>> commands/i386/pc/pxecmd.c
>> commands/i386/pc/vbeinfo.c
>> commands/i386/pc/vbetest.c
>> commands/ieee1275/suspend.c
>> commands/ls.c
>> commands/lsmmap.c
>> commands/read.c
>> commands/reboot.c
>> commands/search.c
>> commands/sleep.c
>> commands/test.c
>> commands/usbtest.c
>> configure
>> disk/efi/efidisk.c
>> disk/fs_uuid.c
>> disk/i386/pc/biosdisk.c
>> disk/ieee1275/nand.c
>> disk/ieee1275/ofdisk.c
>> disk/loopback.c
>> disk/lvm.c
>> disk/raid.c
>> disk/scsi.c
>> disk/usbms.c
>> fs/affs.c
>> fs/afs.c
>> fs/cpio.c
>> fs/ext2.c
>> fs/fshelp.c
>> fs/hfs.c
>> fs/hfsplus.c
>> fs/i386/pc/pxe.c
>> fs/iso9660.c
>> fs/jfs.c
>> fs/minix.c
>> fs/ntfs.c
>> fs/reiserfs.c
>> fs/sfs.c
>> fs/udf.c
>> fs/ufs.c
>> fs/xfs.c
>> gencmdlist.sh
>> genfslist.sh
>> genkernsyms.sh.in
>> genmk.rb
>> gensymlist.sh.in
>> hello/hello.c
>> hook/datehook.c
>> include/grub/datetime.h
>> include/grub/disk.h
>> include/grub/dl.h
>> include/grub/efi/api.h
>> include/grub/efi/efi.h
>> include/grub/efi/pe32.h
>> include/grub/elf.h
>> include/grub/err.h
>> include/grub/fs.h
>> include/grub/fshelp.h
>> include/grub/gpt_partition.h
>> include/grub/i386/bsd.h
>> include/grub/i386/efi/loader.h
>> include/grub/i386/ieee1275/loader.h
>> include/grub/i386/linux.h
>> include/grub/i386/pc/biosdisk.h
>> include/grub/i386/pc/chainloader.h
>> include/grub/i386/pc/init.h
>> include/grub/i386/pc/memory.h
>> include/grub/i386/pci.h
>> include/grub/i386/pit.h
>> include/grub/ieee1275/ieee1275.h
>> include/grub/lib/arg.h
>> include/grub/memory.h
>> include/grub/misc.h
>> include/grub/pci.h
>> include/grub/powerpc/ieee1275/memory.h
>> include/grub/sparc64/ieee1275/ieee1275.h
>> include/grub/sparc64/kernel.h
>> include/grub/sparc64/libgcc.h
>> include/grub/symbol.h
>> include/grub/term.h
>> include/grub/types.h
>> include/grub/usb.h
>> include/grub/usbdesc.h
>> include/grub/usbtrans.h
>> include/grub/util/misc.h
>> include/grub/x86_64/efi/loader.h
>> kern/device.c
>> kern/disk.c
>> kern/dl.c
>> kern/efi/efi.c
>> kern/efi/mm.c
>> kern/fs.c
>> kern/i386/coreboot/init.c
>> kern/i386/coreboot/startup.S
>> kern/i386/efi/startup.S
>> kern/i386/ieee1275/startup.S
>> kern/i386/loader.S
>> kern/i386/pc/init.c
>> kern/i386/pc/startup.S
>> kern/ieee1275/ieee1275.c
>> kern/ieee1275/init.c
>> kern/ieee1275/mmap.c
>> kern/ieee1275/openfw.c
>> kern/main.c
>> kern/mm.c
>> kern/powerpc/ieee1275/startup.S
>> kern/sparc64/dl.c
>> kern/x86_64/dl.c
>> lib/arg.c
>> lib/efi/datetime.c
>> lib/hexdump.c
>> lib/i386/datetime.c
>> loader/efi/appleloader.c
>> loader/efi/chainloader.c
>> loader/i386/bsd.c
>> loader/i386/ieee1275/linux.c
>> loader/i386/pc/chainloader.c
>> loader/i386/pc/linux.c
>> loader/i386/pc/multiboot2.c
>> loader/multiboot2.c
>> loader/multiboot_loader.c
>> loader/powerpc/ieee1275/linux.c
>> normal/cmdline.c
>> normal/completion.c
>> normal/datetime.c
>> normal/menu_entry.c
>> normal/misc.c
>> term/efi/console.c
>> term/i386/pc/at_keyboard.c
>> term/i386/pc/console.c
>> term/i386/pc/serial.c
>> term/i386/pc/vga_text.c
>> term/ieee1275/ofconsole.c
>> term/terminfo.c
>> util/console.c
>> util/deviceiter.c
>> util/elf/grub-mkimage.c
>> util/grub-emu.c
>> util/grub-fstest.c
>> util/grub-mkconfig.in
>> util/grub-mkdevicemap.c
>> util/grub-pe2elf.c
>> util/grub.d/30_os-prober.in
>> util/hostfs.c
>> util/i386/pc/grub-install.in
>> util/i386/pc/grub-mkrescue.in
>> util/i386/pc/grub-setup.c
>> util/lvm.c
>> util/raid.c
>> util/usb.c
>> video/readers/jpeg.c
>> video/readers/png.c
>> video/readers/tga.c
>>
>>
>> On Tue, May 5, 2009 at 12:10 AM, Robert Millan <rmh@aybabtu.com> wrote:
>> >
>> > Hi all,
>> >
>> > Please remember to update copyright lines in files when you commit
>> > copyright significant changes.  As a general rule of thumb, if your
>> > commit modifies/adds more than 10 lines of code it's likely going to
>> > be copyright-significant.  And if in doubt, it's better to err on the
>> > safe side and update it anyway.
>> >
>> > It becomes a PITA at the end of each year when the full list of modified
>> > files needs to be checked manually.
>> >
>> > --
>> > Robert Millan
>> >
>> >  The DRM opt-in fallacy: "Your data belongs to us. We will decide when
>> (and
>> >  how) you may access your data; but nobody's threatening your freedom:
>> we
>> >  still allow you to remove your data and not access it at all."
>> >
>> >
>> > _______________________________________________
>> > Grub-devel mailing list
>> > Grub-devel@gnu.org
>> > http://lists.gnu.org/mailman/listinfo/grub-devel
>> >
>>
>>
>>
>> --
>> Bean
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

--0015174c3d62525f21046919ecc6
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Corrected a false positive and generated changelog with the following comma=
nd:<br><br>git diff --stat | gawk &#39;{ print &quot;=A0=A0=A0=A0=A0=A0=A0 =
* &quot; $1 &quot;: Likewise.&quot; ; }&#39; &gt; changelog.add<br><br>And =
some manual editing<br>
<br><div class=3D"gmail_quote">On Mon, May 4, 2009 at 7:52 PM, Vladimir &#3=
9;phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@g=
mail.com">phcoder@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"g=
mail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt=
 0pt 0pt 0.8ex; padding-left: 1ex;">
<br><br><div class=3D"gmail_quote"><div class=3D"im">On Mon, May 4, 2009 at=
 7:40 PM, Bean <span dir=3D"ltr">&lt;<a href=3D"mailto:bean123ch@gmail.com"=
 target=3D"_blank">bean123ch@gmail.com</a>&gt;</span> wrote:<br><blockquote=
 class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); =
margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">

Hi,<br>
<br>
Well, I just write a small script to detect files that needs updating.<br>
BTW, I use git to access the svn repository:<br>
</blockquote></div><div>With the following script :<br>sed &quot;s/=A0 Free=
/,2009=A0 Free/g;&quot; &lt; $1 &gt; ./tmp<br>cp ./tmp $1<br><br>xargs and =
this list I generated a patch to update all these files<br></div><div><div>
</div><div class=3D"h5"><blockquote class=3D"gmail_quote" style=3D"border-l=
eft: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left:=
 1ex;">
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
<div><div></div><div><br>
<br>
On Tue, May 5, 2009 at 12:10 AM, Robert Millan &lt;<a href=3D"mailto:rmh@ay=
babtu.com" target=3D"_blank">rmh@aybabtu.com</a>&gt; wrote:<br>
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
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D=
"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
<br>
<br>
<br>
</div></div>--<br>
<font color=3D"#888888">Bean<br>
</font><div><div></div><div><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div></div></div><br><br clear=3D"all"><br>-- <br=
>Regards<br><font color=3D"#888888">Vladimir &#39;phcoder&#39; Serbinenko<b=
r>
</font></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladi=
mir &#39;phcoder&#39; Serbinenko<br>

--0015174c3d62525f21046919ecc6--
--0015174c3d62525f29046919ecc8
Content-Type: text/x-diff; charset=US-ASCII; name="copy2009.diff"
Content-Disposition: attachment; filename="copy2009.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fubh7dbf1

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCAyZjdkNzkwLi4yYzAwMmIw
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDMgKzEsMTYwIEBA
CisyMDA5LTA1LTA0ICBCZWFuICA8YmVhbjEyM2NoQGdtYWlsLmNvbT4gVmxhZGltaXIgU2VyYmlu
ZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+CisKKwlVcGRhdGUgY29weXJpZ2h0IHllYXJzCisJCisg
ICAgICAgICogYm9vdC9pMzg2L3BjL2Jvb3QuUzogVXBkYXRlIGNvcHlyaWdodCB5ZWFyCisgICAg
ICAgICogYnVzL3VzYi9vaGNpLmM6IExpa2V3aXNlLgorICAgICAgICAqIGJ1cy91c2IvdWhjaS5j
OiBMaWtld2lzZS4KKyAgICAgICAgKiBidXMvdXNiL3VzYi5jOiBMaWtld2lzZS4KKyAgICAgICAg
KiBidXMvdXNiL3VzYmh1Yi5jOiBMaWtld2lzZS4KKyAgICAgICAgKiBidXMvdXNiL3VzYnRyYW5z
LmM6IExpa2V3aXNlLgorICAgICAgICAqIGNvbW1hbmRzL2Jsb2NrbGlzdC5jOiBMaWtld2lzZS4K
KyAgICAgICAgKiBjb21tYW5kcy9jYXQuYzogTGlrZXdpc2UuCisgICAgICAgICogY29tbWFuZHMv
Y21wLmM6IExpa2V3aXNlLgorICAgICAgICAqIGNvbW1hbmRzL2NyYy5jOiBMaWtld2lzZS4KKyAg
ICAgICAgKiBjb21tYW5kcy9kYXRlLmM6IExpa2V3aXNlLgorICAgICAgICAqIGNvbW1hbmRzL2Vj
aG8uYzogTGlrZXdpc2UuCisgICAgICAgICogY29tbWFuZHMvaGFsdC5jOiBMaWtld2lzZS4KKyAg
ICAgICAgKiBjb21tYW5kcy9oZWxwLmM6IExpa2V3aXNlLgorICAgICAgICAqIGNvbW1hbmRzL2hl
eGR1bXAuYzogTGlrZXdpc2UuCisgICAgICAgICogY29tbWFuZHMvaTM4Ni9jcHVpZC5jOiBMaWtl
d2lzZS4KKyAgICAgICAgKiBjb21tYW5kcy9pMzg2L3BjL2hhbHQuYzogTGlrZXdpc2UuCisgICAg
ICAgICogY29tbWFuZHMvaTM4Ni9wYy9wbGF5LmM6IExpa2V3aXNlLgorICAgICAgICAqIGNvbW1h
bmRzL2kzODYvcGMvcHhlY21kLmM6IExpa2V3aXNlLgorICAgICAgICAqIGNvbW1hbmRzL2kzODYv
cGMvdmJlaW5mby5jOiBMaWtld2lzZS4KKyAgICAgICAgKiBjb21tYW5kcy9pMzg2L3BjL3ZiZXRl
c3QuYzogTGlrZXdpc2UuCisgICAgICAgICogY29tbWFuZHMvaWVlZTEyNzUvc3VzcGVuZC5jOiBM
aWtld2lzZS4KKyAgICAgICAgKiBjb21tYW5kcy9scy5jOiBMaWtld2lzZS4KKyAgICAgICAgKiBj
b21tYW5kcy9sc21tYXAuYzogTGlrZXdpc2UuCisgICAgICAgICogY29tbWFuZHMvcmVhZC5jOiBM
aWtld2lzZS4KKyAgICAgICAgKiBjb21tYW5kcy9yZWJvb3QuYzogTGlrZXdpc2UuCisgICAgICAg
ICogY29tbWFuZHMvc2VhcmNoLmM6IExpa2V3aXNlLgorICAgICAgICAqIGNvbW1hbmRzL3NsZWVw
LmM6IExpa2V3aXNlLgorICAgICAgICAqIGNvbW1hbmRzL3Rlc3QuYzogTGlrZXdpc2UuCisgICAg
ICAgICogY29tbWFuZHMvdXNidGVzdC5jOiBMaWtld2lzZS4KKyAgICAgICAgKiBkaXNrL2VmaS9l
ZmlkaXNrLmM6IExpa2V3aXNlLgorICAgICAgICAqIGRpc2svZnNfdXVpZC5jOiBMaWtld2lzZS4K
KyAgICAgICAgKiBkaXNrL2kzODYvcGMvYmlvc2Rpc2suYzogTGlrZXdpc2UuCisgICAgICAgICog
ZGlzay9pZWVlMTI3NS9vZmRpc2suYzogTGlrZXdpc2UuCisgICAgICAgICogZGlzay9sb29wYmFj
ay5jOiBMaWtld2lzZS4KKyAgICAgICAgKiBkaXNrL2x2bS5jOiBMaWtld2lzZS4KKyAgICAgICAg
KiBkaXNrL3JhaWQuYzogTGlrZXdpc2UuCisgICAgICAgICogZGlzay9zY3NpLmM6IExpa2V3aXNl
LgorICAgICAgICAqIGRpc2svdXNibXMuYzogTGlrZXdpc2UuCisgICAgICAgICogZnMvYWZmcy5j
OiBMaWtld2lzZS4KKyAgICAgICAgKiBmcy9hZnMuYzogTGlrZXdpc2UuCisgICAgICAgICogZnMv
ZXh0Mi5jOiBMaWtld2lzZS4KKyAgICAgICAgKiBmcy9mc2hlbHAuYzogTGlrZXdpc2UuCisgICAg
ICAgICogZnMvaGZzLmM6IExpa2V3aXNlLgorICAgICAgICAqIGZzL2hmc3BsdXMuYzogTGlrZXdp
c2UuCisgICAgICAgICogZnMvaTM4Ni9wYy9weGUuYzogTGlrZXdpc2UuCisgICAgICAgICogZnMv
aXNvOTY2MC5jOiBMaWtld2lzZS4KKyAgICAgICAgKiBmcy9qZnMuYzogTGlrZXdpc2UuCisgICAg
ICAgICogZnMvbWluaXguYzogTGlrZXdpc2UuCisgICAgICAgICogZnMvcmVpc2VyZnMuYzogTGlr
ZXdpc2UuCisgICAgICAgICogZnMvc2ZzLmM6IExpa2V3aXNlLgorICAgICAgICAqIGZzL3VkZi5j
OiBMaWtld2lzZS4KKyAgICAgICAgKiBmcy91ZnMuYzogTGlrZXdpc2UuCisgICAgICAgICogZnMv
eGZzLmM6IExpa2V3aXNlLgorICAgICAgICAqIGdlbmNtZGxpc3Quc2g6IExpa2V3aXNlLgorICAg
ICAgICAqIGdlbmZzbGlzdC5zaDogTGlrZXdpc2UuCisgICAgICAgICogZ2Vua2VybnN5bXMuc2gu
aW46IExpa2V3aXNlLgorICAgICAgICAqIGdlbm1rLnJiOiBMaWtld2lzZS4KKyAgICAgICAgKiBn
ZW5zeW1saXN0LnNoLmluOiBMaWtld2lzZS4KKyAgICAgICAgKiBoZWxsby9oZWxsby5jOiBMaWtl
d2lzZS4KKyAgICAgICAgKiBob29rL2RhdGVob29rLmM6IExpa2V3aXNlLgorICAgICAgICAqIGlu
Y2x1ZGUvZ3J1Yi9kYXRldGltZS5oOiBMaWtld2lzZS4KKyAgICAgICAgKiBpbmNsdWRlL2dydWIv
ZGlzay5oOiBMaWtld2lzZS4KKyAgICAgICAgKiBpbmNsdWRlL2dydWIvZGwuaDogTGlrZXdpc2Uu
CisgICAgICAgICogaW5jbHVkZS9ncnViL2VmaS9hcGkuaDogTGlrZXdpc2UuCisgICAgICAgICog
aW5jbHVkZS9ncnViL2VmaS9lZmkuaDogTGlrZXdpc2UuCisgICAgICAgICogaW5jbHVkZS9ncnVi
L2VmaS9wZTMyLmg6IExpa2V3aXNlLgorICAgICAgICAqIGluY2x1ZGUvZ3J1Yi9mcy5oOiBMaWtl
d2lzZS4KKyAgICAgICAgKiBpbmNsdWRlL2dydWIvZnNoZWxwLmg6IExpa2V3aXNlLgorICAgICAg
ICAqIGluY2x1ZGUvZ3J1Yi9ncHRfcGFydGl0aW9uLmg6IExpa2V3aXNlLgorICAgICAgICAqIGlu
Y2x1ZGUvZ3J1Yi9pMzg2L2JzZC5oOiBMaWtld2lzZS4KKyAgICAgICAgKiBpbmNsdWRlL2dydWIv
aTM4Ni9lZmkvbG9hZGVyLmg6IExpa2V3aXNlLgorICAgICAgICAqIGluY2x1ZGUvZ3J1Yi9pMzg2
L2llZWUxMjc1L2xvYWRlci5oOiBMaWtld2lzZS4KKyAgICAgICAgKiBpbmNsdWRlL2dydWIvaTM4
Ni9saW51eC5oOiBMaWtld2lzZS4KKyAgICAgICAgKiBpbmNsdWRlL2dydWIvaTM4Ni9wYy9iaW9z
ZGlzay5oOiBMaWtld2lzZS4KKyAgICAgICAgKiBpbmNsdWRlL2dydWIvaTM4Ni9wYy9jaGFpbmxv
YWRlci5oOiBMaWtld2lzZS4KKyAgICAgICAgKiBpbmNsdWRlL2dydWIvaTM4Ni9wYy9pbml0Lmg6
IExpa2V3aXNlLgorICAgICAgICAqIGluY2x1ZGUvZ3J1Yi9pMzg2L3BjL21lbW9yeS5oOiBMaWtl
d2lzZS4KKyAgICAgICAgKiBpbmNsdWRlL2dydWIvaTM4Ni9wY2kuaDogTGlrZXdpc2UuCisgICAg
ICAgICogaW5jbHVkZS9ncnViL2kzODYvcGl0Lmg6IExpa2V3aXNlLgorICAgICAgICAqIGluY2x1
ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oOiBMaWtld2lzZS4KKyAgICAgICAgKiBpbmNsdWRl
L2dydWIvbGliL2FyZy5oOiBMaWtld2lzZS4KKyAgICAgICAgKiBpbmNsdWRlL2dydWIvbWVtb3J5
Lmg6IExpa2V3aXNlLgorICAgICAgICAqIGluY2x1ZGUvZ3J1Yi9taXNjLmg6IExpa2V3aXNlLgor
ICAgICAgICAqIGluY2x1ZGUvZ3J1Yi9wY2kuaDogTGlrZXdpc2UuCisgICAgICAgICogaW5jbHVk
ZS9ncnViL3NwYXJjNjQvaWVlZTEyNzUvaWVlZTEyNzUuaDogTGlrZXdpc2UuCisgICAgICAgICog
aW5jbHVkZS9ncnViL3NwYXJjNjQva2VybmVsLmg6IExpa2V3aXNlLgorICAgICAgICAqIGluY2x1
ZGUvZ3J1Yi9zcGFyYzY0L2xpYmdjYy5oOiBMaWtld2lzZS4KKyAgICAgICAgKiBpbmNsdWRlL2dy
dWIvc3ltYm9sLmg6IExpa2V3aXNlLgorICAgICAgICAqIGluY2x1ZGUvZ3J1Yi90ZXJtLmg6IExp
a2V3aXNlLgorICAgICAgICAqIGluY2x1ZGUvZ3J1Yi90eXBlcy5oOiBMaWtld2lzZS4KKyAgICAg
ICAgKiBpbmNsdWRlL2dydWIvdXNiLmg6IExpa2V3aXNlLgorICAgICAgICAqIGluY2x1ZGUvZ3J1
Yi91c2JkZXNjLmg6IExpa2V3aXNlLgorICAgICAgICAqIGluY2x1ZGUvZ3J1Yi91c2J0cmFucy5o
OiBMaWtld2lzZS4KKyAgICAgICAgKiBpbmNsdWRlL2dydWIvdXRpbC9taXNjLmg6IExpa2V3aXNl
LgorICAgICAgICAqIGluY2x1ZGUvZ3J1Yi94ODZfNjQvZWZpL2xvYWRlci5oOiBMaWtld2lzZS4K
KyAgICAgICAgKiBrZXJuL2RldmljZS5jOiBMaWtld2lzZS4KKyAgICAgICAgKiBrZXJuL2Rpc2su
YzogTGlrZXdpc2UuCisgICAgICAgICoga2Vybi9kbC5jOiBMaWtld2lzZS4KKyAgICAgICAgKiBr
ZXJuL2VmaS9lZmkuYzogTGlrZXdpc2UuCisgICAgICAgICoga2Vybi9lZmkvbW0uYzogTGlrZXdp
c2UuCisgICAgICAgICoga2Vybi9mcy5jOiBMaWtld2lzZS4KKyAgICAgICAgKiBrZXJuL2kzODYv
Y29yZWJvb3QvaW5pdC5jOiBMaWtld2lzZS4KKyAgICAgICAgKiBrZXJuL2kzODYvZWZpL3N0YXJ0
dXAuUzogTGlrZXdpc2UuCisgICAgICAgICoga2Vybi9pMzg2L3BjL2luaXQuYzogTGlrZXdpc2Uu
CisgICAgICAgICoga2Vybi9pZWVlMTI3NS9pZWVlMTI3NS5jOiBMaWtld2lzZS4KKyAgICAgICAg
KiBrZXJuL21haW4uYzogTGlrZXdpc2UuCisgICAgICAgICoga2Vybi9tbS5jOiBMaWtld2lzZS4K
KyAgICAgICAgKiBrZXJuL3Bvd2VycGMvaWVlZTEyNzUvc3RhcnR1cC5TOiBMaWtld2lzZS4KKyAg
ICAgICAgKiBrZXJuL3NwYXJjNjQvZGwuYzogTGlrZXdpc2UuCisgICAgICAgICoga2Vybi94ODZf
NjQvZGwuYzogTGlrZXdpc2UuCisgICAgICAgICogbGliL2FyZy5jOiBMaWtld2lzZS4KKyAgICAg
ICAgKiBsaWIvZWZpL2RhdGV0aW1lLmM6IExpa2V3aXNlLgorICAgICAgICAqIGxpYi9oZXhkdW1w
LmM6IExpa2V3aXNlLgorICAgICAgICAqIGxpYi9pMzg2L2RhdGV0aW1lLmM6IExpa2V3aXNlLgor
ICAgICAgICAqIGxvYWRlci9lZmkvYXBwbGVsb2FkZXIuYzogTGlrZXdpc2UuCisgICAgICAgICog
bG9hZGVyL2VmaS9jaGFpbmxvYWRlci5jOiBMaWtld2lzZS4KKyAgICAgICAgKiBsb2FkZXIvaTM4
Ni9ic2QuYzogTGlrZXdpc2UuCisgICAgICAgICogbG9hZGVyL2kzODYvaWVlZTEyNzUvbGludXgu
YzogTGlrZXdpc2UuCisgICAgICAgICogbG9hZGVyL2kzODYvcGMvY2hhaW5sb2FkZXIuYzogTGlr
ZXdpc2UuCisgICAgICAgICogbG9hZGVyL2kzODYvcGMvbGludXguYzogTGlrZXdpc2UuCisgICAg
ICAgICogbG9hZGVyL2kzODYvcGMvbXVsdGlib290Mi5jOiBMaWtld2lzZS4KKyAgICAgICAgKiBs
b2FkZXIvbXVsdGlib290Mi5jOiBMaWtld2lzZS4KKyAgICAgICAgKiBsb2FkZXIvbXVsdGlib290
X2xvYWRlci5jOiBMaWtld2lzZS4KKyAgICAgICAgKiBsb2FkZXIvcG93ZXJwYy9pZWVlMTI3NS9s
aW51eC5jOiBMaWtld2lzZS4KKyAgICAgICAgKiBub3JtYWwvY21kbGluZS5jOiBMaWtld2lzZS4K
KyAgICAgICAgKiBub3JtYWwvY29tcGxldGlvbi5jOiBMaWtld2lzZS4KKyAgICAgICAgKiBub3Jt
YWwvZGF0ZXRpbWUuYzogTGlrZXdpc2UuCisgICAgICAgICogbm9ybWFsL21lbnVfZW50cnkuYzog
TGlrZXdpc2UuCisgICAgICAgICogbm9ybWFsL21pc2MuYzogTGlrZXdpc2UuCisgICAgICAgICog
dGVybS9lZmkvY29uc29sZS5jOiBMaWtld2lzZS4KKyAgICAgICAgKiB0ZXJtL2kzODYvcGMvYXRf
a2V5Ym9hcmQuYzogTGlrZXdpc2UuCisgICAgICAgICogdGVybS9pMzg2L3BjL2NvbnNvbGUuYzog
TGlrZXdpc2UuCisgICAgICAgICogdGVybS9pMzg2L3BjL3NlcmlhbC5jOiBMaWtld2lzZS4KKyAg
ICAgICAgKiB0ZXJtL2kzODYvcGMvdmdhX3RleHQuYzogTGlrZXdpc2UuCisgICAgICAgICogdGVy
bS9pZWVlMTI3NS9vZmNvbnNvbGUuYzogTGlrZXdpc2UuCisgICAgICAgICogdGVybS90ZXJtaW5m
by5jOiBMaWtld2lzZS4KKyAgICAgICAgKiB1dGlsL2NvbnNvbGUuYzogTGlrZXdpc2UuCisgICAg
ICAgICogdXRpbC9lbGYvZ3J1Yi1ta2ltYWdlLmM6IExpa2V3aXNlLgorICAgICAgICAqIHV0aWwv
Z3J1Yi1lbXUuYzogTGlrZXdpc2UuCisgICAgICAgICogdXRpbC9ncnViLW1rY29uZmlnLmluOiBM
aWtld2lzZS4KKyAgICAgICAgKiB1dGlsL2dydWIuZC8zMF9vcy1wcm9iZXIuaW46IExpa2V3aXNl
LgorICAgICAgICAqIHV0aWwvaG9zdGZzLmM6IExpa2V3aXNlLgorICAgICAgICAqIHV0aWwvaTM4
Ni9wYy9ncnViLWluc3RhbGwuaW46IExpa2V3aXNlLgorICAgICAgICAqIHV0aWwvaTM4Ni9wYy9n
cnViLW1rcmVzY3VlLmluOiBMaWtld2lzZS4KKyAgICAgICAgKiB1dGlsL2kzODYvcGMvZ3J1Yi1z
ZXR1cC5jOiBMaWtld2lzZS4KKyAgICAgICAgKiB1dGlsL2x2bS5jOiBMaWtld2lzZS4KKyAgICAg
ICAgKiB1dGlsL3JhaWQuYzogTGlrZXdpc2UuCisgICAgICAgICogdXRpbC91c2IuYzogTGlrZXdp
c2UuCisgICAgICAgICogdmlkZW8vcmVhZGVycy9qcGVnLmM6IExpa2V3aXNlLgorICAgICAgICAq
IHZpZGVvL3JlYWRlcnMvcG5nLmM6IExpa2V3aXNlLgorICAgICAgICAqIHZpZGVvL3JlYWRlcnMv
dGdhLmM6IExpa2V3aXNlLgorCiAyMDA5LTA1LTAzICBQYXZlbCBSb3NraW4gIDxwcm9za2lAZ251
Lm9yZz4KIAogCSogZGlzay9hdGEuYzogRG9uJ3QgY2FzdCBtb2QgdG8gdm9pZCBpbiBHUlVCX01P
RF9JTklUIHRvCmRpZmYgLS1naXQgYS9ib290L2kzODYvcGMvYm9vdC5TIGIvYm9vdC9pMzg2L3Bj
L2Jvb3QuUwppbmRleCA4MDU2NzMxLi44NDEyOTQ4IDEwMDY0NAotLS0gYS9ib290L2kzODYvcGMv
Ym9vdC5TCisrKyBiL2Jvb3QvaTM4Ni9wYy9ib290LlMKQEAgLTEsNyArMSw3IEBACiAvKiAtKi1B
c20tKi0gKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICog
IENvcHlyaWdodCAoQykgMTk5OSwyMDAwLDIwMDEsMjAwMiwyMDA1LDIwMDYsMjAwNywyMDA4ICBG
cmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDE5OTksMjAw
MCwyMDAxLDIwMDIsMjAwNSwyMDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5k
YXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlz
dHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBH
TlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2J1
cy91c2Ivb2hjaS5jIGIvYnVzL3VzYi9vaGNpLmMKaW5kZXggNmZmYTg0Yi4uNjM1YWM5NiAxMDA2
NDQKLS0tIGEvYnVzL3VzYi9vaGNpLmMKKysrIGIvYnVzL3VzYi9vaGNpLmMKQEAgLTEsNyArMSw3
IEBACiAvKiBvaGNpLmMgLSBPSENJIFN1cHBvcnQuICAqLwogLyoKICAqICBHUlVCICAtLSAgR1Jh
bmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA4ICBGcmVlIFNvZnR3
YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDgsMjAwOSAgRnJlZSBT
b2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTog
eW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0
ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRp
ZmYgLS1naXQgYS9idXMvdXNiL3VoY2kuYyBiL2J1cy91c2IvdWhjaS5jCmluZGV4IDg0MDZhZWQu
LmVlMTc4ZWIgMTAwNjQ0Ci0tLSBhL2J1cy91c2IvdWhjaS5jCisrKyBiL2J1cy91c2IvdWhjaS5j
CkBAIC0xLDcgKzEsNyBAQAogLyogdWhjaS5jIC0gVUhDSSBTdXBwb3J0LiAgKi8KIC8qCiAgKiAg
R1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAw
OCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA4
LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZy
ZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBp
dCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1
Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvYnVzL3VzYi91c2IuYyBiL2J1cy91c2IvdXNiLmMKaW5k
ZXggYTMwNTk4Zi4uZjg3ODY2NSAxMDA2NDQKLS0tIGEvYnVzL3VzYi91c2IuYworKysgYi9idXMv
dXNiL3VzYi5jCkBAIC0xLDcgKzEsNyBAQAogLyogdXNiLmMgLSBHZW5lcmljIFVTQiBpbnRlcmZh
Y2VzLiAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICog
IENvcHlyaWdodCAoQykgMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAg
Q29weXJpZ2h0IChDKSAyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgog
ICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFu
ZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1
YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvYnVzL3VzYi91c2JodWIu
YyBiL2J1cy91c2IvdXNiaHViLmMKaW5kZXggYmEwOTI1YS4uMTg4ZDIxYyAxMDA2NDQKLS0tIGEv
YnVzL3VzYi91c2JodWIuYworKysgYi9idXMvdXNiL3VzYmh1Yi5jCkBAIC0xLDcgKzEsNyBAQAog
LyogdXNiLmMgLSBVU0IgSHViIFN1cHBvcnQuICAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQg
VW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA4ICBGcmVlIFNvZnR3YXJl
IEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDgsMjAwOSAgRnJlZSBTb2Z0
d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91
IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJt
cyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYg
LS1naXQgYS9idXMvdXNiL3VzYnRyYW5zLmMgYi9idXMvdXNiL3VzYnRyYW5zLmMKaW5kZXggZmQ4
Mjk1Ny4uZDE2YjQ4MCAxMDA2NDQKLS0tIGEvYnVzL3VzYi91c2J0cmFucy5jCisrKyBiL2J1cy91
c2IvdXNidHJhbnMuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIHVzYnRyYW5zLmMgLSBVU0IgVHJhbnNm
ZXJzIGFuZCBUcmFuc2FjdGlvbnMuICAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmll
ZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5k
YXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBG
b3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiBy
ZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0
aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQg
YS9jb21tYW5kcy9ibG9ja2xpc3QuYyBiL2NvbW1hbmRzL2Jsb2NrbGlzdC5jCmluZGV4IDIwNTcy
OTEuLjFhZGU4YTQgMTAwNjQ0Ci0tLSBhL2NvbW1hbmRzL2Jsb2NrbGlzdC5jCisrKyBiL2NvbW1h
bmRzL2Jsb2NrbGlzdC5jCkBAIC0xLDcgKzEsNyBAQAogLyogYmxvY2tsaXN0LmMgLSBwcmludCB0
aGUgYmxvY2sgbGlzdCBvZiBhIGZpbGUgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZp
ZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwNiwyMDA3ICBGcmVlIFNvZnR3YXJl
IEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDYsMjAwNywyMDA5ICBGcmVl
IFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJl
OiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhl
IHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkK
ZGlmZiAtLWdpdCBhL2NvbW1hbmRzL2NhdC5jIGIvY29tbWFuZHMvY2F0LmMKaW5kZXggZjJkNWYx
Yy4uYzkwZDc4YiAxMDA2NDQKLS0tIGEvY29tbWFuZHMvY2F0LmMKKysrIGIvY29tbWFuZHMvY2F0
LmMKQEAgLTEsNyArMSw3IEBACiAvKiBjYXQuYyAtIGNvbW1hbmQgdG8gc2hvdyB0aGUgY29udGVu
dHMgb2YgYSBmaWxlICAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9h
ZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDAzLDIwMDUsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJl
IEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDMsMjAwNSwyMDA3LDIwMDgs
MjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJl
ZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0
IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVi
bGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9jb21tYW5kcy9jbXAuYyBiL2NvbW1hbmRzL2NtcC5jCmlu
ZGV4IGI1ZDRmOGQuLjc1YjVhMjYgMTAwNjQ0Ci0tLSBhL2NvbW1hbmRzL2NtcC5jCisrKyBiL2Nv
bW1hbmRzL2NtcC5jCkBAIC0xLDcgKzEsNyBAQAogLyogY21kLmMgLSBjb21tYW5kIHRvIGNtcCBh
biBvcGVyYXRpbmcgc3lzdGVtICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJv
b3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDMsMjAwNSwyMDA2LDIwMDcgIEZyZWUgU29m
dHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwMywyMDA1LDIwMDYs
MjAwNywyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBp
cyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAg
KiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBh
cyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2NvbW1hbmRzL2NyYy5jIGIvY29tbWFuZHMvY3Jj
LmMKaW5kZXggNmI0YjFkMS4uN2IxOTJlYSAxMDA2NDQKLS0tIGEvY29tbWFuZHMvY3JjLmMKKysr
IGIvY29tbWFuZHMvY3JjLmMKQEAgLTEsNyArMSw3IEBACiAvKiBjcmMuYyAtIGNvbW1hbmQgdG8g
Y2FsY3VsYXRlIHRoZSBjcmMzMiBjaGVja3N1bSBvZiBhIGZpbGUgICovCiAvKgogICogIEdSVUIg
IC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDggIEZy
ZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwOCwyMDA5
ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNv
ZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5k
ZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNo
ZWQgYnkKZGlmZiAtLWdpdCBhL2NvbW1hbmRzL2RhdGUuYyBiL2NvbW1hbmRzL2RhdGUuYwppbmRl
eCAxZDYwOTY0Li5jMzZhN2I0IDEwMDY0NAotLS0gYS9jb21tYW5kcy9kYXRlLmMKKysrIGIvY29t
bWFuZHMvZGF0ZS5jCkBAIC0xLDcgKzEsNyBAQAogLyogZGF0ZS5jIC0gY29tbWFuZCB0byBkaXNw
bGF5L3NldCBjdXJyZW50IGRhdGV0aW1lLiAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVu
aWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwOCAgRnJlZSBTb2Z0d2FyZSBG
b3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA4LDIwMDkgIEZyZWUgU29mdHdh
cmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBj
YW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMg
b2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0t
Z2l0IGEvY29tbWFuZHMvZWNoby5jIGIvY29tbWFuZHMvZWNoby5jCmluZGV4IGYzYjVmODcuLmJh
MDY2NDQgMTAwNjQ0Ci0tLSBhL2NvbW1hbmRzL2VjaG8uYworKysgYi9jb21tYW5kcy9lY2hvLmMK
QEAgLTEsNyArMSw3IEBACiAvKiBlY2hvLmMgLSBDb21tYW5kIHRvIGRpc3BsYXkgYSBsaW5lIG9m
IHRleHQgICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAq
ICBDb3B5cmlnaHQgKEMpIDIwMDYsMjAwNyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMu
CisgKiAgQ29weXJpZ2h0IChDKSAyMDA2LDIwMDcsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0
aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3Ry
aWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05V
IEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9jb21t
YW5kcy9oYWx0LmMgYi9jb21tYW5kcy9oYWx0LmMKaW5kZXggYjkwMjQxOC4uNmIwMzUyZSAxMDA2
NDQKLS0tIGEvY29tbWFuZHMvaGFsdC5jCisrKyBiL2NvbW1hbmRzL2hhbHQuYwpAQCAtMSw3ICsx
LDcgQEAKIC8qIGhhbHQuYyAtIGNvbW1hbmQgdG8gaGFsdCB0aGUgY29tcHV0ZXIuICAqLwogLyoK
ICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChD
KSAyMDA1LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29w
eXJpZ2h0IChDKSAyMDA1LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24s
IEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0
ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2Vu
ZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2NvbW1hbmRz
L2hlbHAuYyBiL2NvbW1hbmRzL2hlbHAuYwppbmRleCA2MTU5YTYzLi43YjE5NzdlIDEwMDY0NAot
LS0gYS9jb21tYW5kcy9oZWxwLmMKKysrIGIvY29tbWFuZHMvaGVscC5jCkBAIC0xLDcgKzEsNyBA
QAogLyogaGVscC5jIC0gY29tbWFuZCB0byBzaG93IGEgaGVscCB0ZXh0LiAgKi8KIC8qCiAgKiAg
R1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAw
NSwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdo
dCAoQykgMjAwNSwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMu
CiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQg
YW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwg
UHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9jb21tYW5kcy9oZXhk
dW1wLmMgYi9jb21tYW5kcy9oZXhkdW1wLmMKaW5kZXggMGU1NjBjMC4uMTI0ZDkxYiAxMDA2NDQK
LS0tIGEvY29tbWFuZHMvaGV4ZHVtcC5jCisrKyBiL2NvbW1hbmRzL2hleGR1bXAuYwpAQCAtMSw3
ICsxLDcgQEAKIC8qIGhleGR1bXAuYyAtIGNvbW1hbmQgdG8gZHVtcCB0aGUgY29udGVudHMgb2Yg
YSBmaWxlIG9yIG1lbW9yeSAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290
bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRh
dGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdh
cmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBj
YW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMg
b2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0t
Z2l0IGEvY29tbWFuZHMvaTM4Ni9jcHVpZC5jIGIvY29tbWFuZHMvaTM4Ni9jcHVpZC5jCmluZGV4
IGI4MGIxNGMuLjBhZGNiNDkgMTAwNjQ0Ci0tLSBhL2NvbW1hbmRzL2kzODYvY3B1aWQuYworKysg
Yi9jb21tYW5kcy9pMzg2L2NwdWlkLmMKQEAgLTEsNyArMSw3IEBACiAvKiBjcHVpZC5jIC0gdGVz
dCBmb3IgQ1BVIGZlYXR1cmVzICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJv
b3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDYsIDIwMDcgIEZyZWUgU29mdHdhcmUgRm91
bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNiwgMjAwNywyMDA5ICBGcmVlIFNv
ZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqICBCYXNlZCBvbiBnY2MvZ2NjL2NvbmZpZy9pMzg2
L2RyaXZlci1pMzg2LmMKICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJl
ZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CmRpZmYgLS1naXQgYS9jb21tYW5kcy9pMzg2L3Bj
L2hhbHQuYyBiL2NvbW1hbmRzL2kzODYvcGMvaGFsdC5jCmluZGV4IGFkZDg2MzEuLjhiMWMxYWUg
MTAwNjQ0Ci0tLSBhL2NvbW1hbmRzL2kzODYvcGMvaGFsdC5jCisrKyBiL2NvbW1hbmRzL2kzODYv
cGMvaGFsdC5jCkBAIC0xLDcgKzEsNyBAQAogLyogaGFsdC5jIC0gY29tbWFuZCB0byBoYWx0IHRo
ZSBjb21wdXRlci4gICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2Fk
ZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDUsMjAwNyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9u
LCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA1LDIwMDcsMjAwOSAgRnJlZSBTb2Z0d2FyZSBG
b3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiBy
ZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0
aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQg
YS9jb21tYW5kcy9pMzg2L3BjL3BsYXkuYyBiL2NvbW1hbmRzL2kzODYvcGMvcGxheS5jCmluZGV4
IGY5NTEyY2UuLjE4MzViOGYgMTAwNjQ0Ci0tLSBhL2NvbW1hbmRzL2kzODYvcGMvcGxheS5jCisr
KyBiL2NvbW1hbmRzL2kzODYvcGMvcGxheS5jCkBAIC0xLDcgKzEsNyBAQAogLyogcGxheS5jIC0g
Y29tbWFuZCB0byBwbGF5IGEgdHVuZSAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZp
ZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwNSwyMDA3ICBGcmVlIFNvZnR3YXJl
IEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDUsMjAwNywyMDA5ICBGcmVl
IFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJl
OiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhl
IHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkK
ZGlmZiAtLWdpdCBhL2NvbW1hbmRzL2kzODYvcGMvcHhlY21kLmMgYi9jb21tYW5kcy9pMzg2L3Bj
L3B4ZWNtZC5jCmluZGV4IGRmNTM4NzAuLjhlZDhkMWMgMTAwNjQ0Ci0tLSBhL2NvbW1hbmRzL2kz
ODYvcGMvcHhlY21kLmMKKysrIGIvY29tbWFuZHMvaTM4Ni9wYy9weGVjbWQuYwpAQCAtMSw3ICsx
LDcgQEAKIC8qIHB4ZS5jIC0gY29tbWFuZCB0byBjb250cm9sIHRoZSBweGUgZHJpdmVyICAqLwog
LyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0
IChDKSAyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQg
KEMpIDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdS
VUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlm
eQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vu
c2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9jb21tYW5kcy9pMzg2L3BjL3ZiZWluZm8u
YyBiL2NvbW1hbmRzL2kzODYvcGMvdmJlaW5mby5jCmluZGV4IDNjMzk3YTEuLjVhMDNhNGQgMTAw
NjQ0Ci0tLSBhL2NvbW1hbmRzL2kzODYvcGMvdmJlaW5mby5jCisrKyBiL2NvbW1hbmRzL2kzODYv
cGMvdmJlaW5mby5jCkBAIC0xLDcgKzEsNyBAQAogLyogdmJlaW5mby5jIC0gY29tbWFuZCB0byBs
aXN0IGNvbXBhdGlibGUgVkJFIHZpZGVvIG1vZGVzLiAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdS
YW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwNSwyMDA3LDIwMDgg
IEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNSwy
MDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdS
VUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlm
eQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vu
c2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9jb21tYW5kcy9pMzg2L3BjL3ZiZXRlc3Qu
YyBiL2NvbW1hbmRzL2kzODYvcGMvdmJldGVzdC5jCmluZGV4IGJmY2YyMTUuLjRhY2E5N2QgMTAw
NjQ0Ci0tLSBhL2NvbW1hbmRzL2kzODYvcGMvdmJldGVzdC5jCisrKyBiL2NvbW1hbmRzL2kzODYv
cGMvdmJldGVzdC5jCkBAIC0xLDcgKzEsNyBAQAogLyogdmJldGVzdC5jIC0gY29tbWFuZCB0byB0
ZXN0IFZFU0EgQklPUyBFeHRlbnNpb24gMi4wKyBzdXBwb3J0LiAgKi8KIC8qCiAgKiAgR1JVQiAg
LS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwNSwyMDA3
ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDUs
MjAwNywyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBp
cyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAg
KiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBh
cyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2NvbW1hbmRzL2llZWUxMjc1L3N1c3BlbmQuYyBi
L2NvbW1hbmRzL2llZWUxMjc1L3N1c3BlbmQuYwppbmRleCAwMjhkZDNjLi44ODZkYmFjIDEwMDY0
NAotLS0gYS9jb21tYW5kcy9pZWVlMTI3NS9zdXNwZW5kLmMKKysrIGIvY29tbWFuZHMvaWVlZTEy
NzUvc3VzcGVuZC5jCkBAIC0xLDcgKzEsNyBAQAogLyogc3VzcGVuZC5jIC0gY29tbWFuZCB0byBz
dXNwZW5kIEdSVUIgYW5kIHJldHVybiB0byBPcGVuIEZpcm13YXJlICAqLwogLyoKICAqICBHUlVC
ICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA1LDIw
MDcgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAw
NSwyMDA3LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVC
IGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkK
ICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNl
IGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvY29tbWFuZHMvbHMuYyBiL2NvbW1hbmRzL2xz
LmMKaW5kZXggZmIzOGZhYi4uZjY0Y2UxNCAxMDA2NDQKLS0tIGEvY29tbWFuZHMvbHMuYworKysg
Yi9jb21tYW5kcy9scy5jCkBAIC0xLDcgKzEsNyBAQAogLyogbHMuYyAtIGNvbW1hbmQgdG8gbGlz
dCBmaWxlcyBhbmQgZGV2aWNlcyAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBC
b290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDAzLDIwMDUsMjAwNywyMDA4ICBGcmVlIFNv
ZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDMsMjAwNSwyMDA3
LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIg
aXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQog
ICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2Ug
YXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9jb21tYW5kcy9sc21tYXAuYyBiL2NvbW1hbmRz
L2xzbW1hcC5jCmluZGV4IDA5ZjE0MWUuLjk2YTI2NjIgMTAwNjQ0Ci0tLSBhL2NvbW1hbmRzL2xz
bW1hcC5jCisrKyBiL2NvbW1hbmRzL2xzbW1hcC5jCkBAIC0xLDYgKzEsNiBAQAogLyoKICAqICBH
UlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA4
ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDgs
MjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJl
ZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0
IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVi
bGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9jb21tYW5kcy9yZWFkLmMgYi9jb21tYW5kcy9yZWFkLmMK
aW5kZXggODJiMzBiNC4uNmI3YTBlYiAxMDA2NDQKLS0tIGEvY29tbWFuZHMvcmVhZC5jCisrKyBi
L2NvbW1hbmRzL3JlYWQuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIHJlYWQuYyAtIENvbW1hbmQgdG8g
cmVhZCB2YXJpYWJsZXMgZnJvbSB1c2VyLiAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVu
aWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwNiwyMDA3LDIwMDggIEZyZWUg
U29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNiwyMDA3LDIw
MDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMg
ZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICog
IGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMg
cHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9jb21tYW5kcy9yZWJvb3QuYyBiL2NvbW1hbmRzL3Jl
Ym9vdC5jCmluZGV4IDExYmNlZWIuLmYxZmY4NjMgMTAwNjQ0Ci0tLSBhL2NvbW1hbmRzL3JlYm9v
dC5jCisrKyBiL2NvbW1hbmRzL3JlYm9vdC5jCkBAIC0xLDcgKzEsNyBAQAogLyogcmVib290LmMg
LSBjb21tYW5kIHRvIHJlYm9vdCB0aGUgY29tcHV0ZXIuICAqLwogLyoKICAqICBHUlVCICAtLSAg
R1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA1LDIwMDcsMjAw
OCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA1
LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAg
R1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9k
aWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGlj
ZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2NvbW1hbmRzL3NlYXJjaC5jIGIvY29t
bWFuZHMvc2VhcmNoLmMKaW5kZXggMDM4ODRhOS4uNmFiNGVkNSAxMDA2NDQKLS0tIGEvY29tbWFu
ZHMvc2VhcmNoLmMKKysrIGIvY29tbWFuZHMvc2VhcmNoLmMKQEAgLTEsNyArMSw3IEBACiAvKiBz
ZWFyY2guYyAtIHNlYXJjaCBkZXZpY2VzIGJhc2VkIG9uIGEgZmlsZSBvciBhIGZpbGVzeXN0ZW0g
bGFiZWwgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICog
IENvcHlyaWdodCAoQykgMjAwNSwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwg
SW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNSwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2Fy
ZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNh
biByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBv
ZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1n
aXQgYS9jb21tYW5kcy9zbGVlcC5jIGIvY29tbWFuZHMvc2xlZXAuYwppbmRleCBjOWQ1MzMzLi44
MDJjYWU1IDEwMDY0NAotLS0gYS9jb21tYW5kcy9zbGVlcC5jCisrKyBiL2NvbW1hbmRzL3NsZWVw
LmMKQEAgLTEsNyArMSw3IEBACiAvKiBzbGVlcC5jIC0gQ29tbWFuZCB0byB3YWl0IGEgc3BlY2lm
aWVkIG51bWJlciBvZiBzZWNvbmRzLiAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZp
ZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwNiwyMDA3LDIwMDggIEZyZWUgU29m
dHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNiwyMDA3LDIwMDgs
MjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJl
ZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0
IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVi
bGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9jb21tYW5kcy90ZXN0LmMgYi9jb21tYW5kcy90ZXN0LmMK
aW5kZXggNjhiNWVmZS4uM2M3MDZiYyAxMDA2NDQKLS0tIGEvY29tbWFuZHMvdGVzdC5jCisrKyBi
L2NvbW1hbmRzL3Rlc3QuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIHRlc3QuYyAtLSBUaGUgdGVzdCBj
b21tYW5kLi4gICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIK
LSAqICBDb3B5cmlnaHQgKEMpIDIwMDUsMjAwNyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJ
bmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA1LDIwMDcsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3Vu
ZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRp
c3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUg
R05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9j
b21tYW5kcy91c2J0ZXN0LmMgYi9jb21tYW5kcy91c2J0ZXN0LmMKaW5kZXggMDE5ZDNmZS4uZjA0
OTQyYSAxMDA2NDQKLS0tIGEvY29tbWFuZHMvdXNidGVzdC5jCisrKyBiL2NvbW1hbmRzL3VzYnRl
c3QuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIHVzYnRlc3QuYyAtIHRlc3QgbW9kdWxlIGZvciBVU0Ig
Ki8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHly
aWdodCAoQykgMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJp
Z2h0IChDKSAyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAq
ICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBt
b2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBM
aWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvZGlzay9lZmkvZWZpZGlzay5jIGIv
ZGlzay9lZmkvZWZpZGlzay5jCmluZGV4IDc2N2ViZjguLmU1ZmI0MTQgMTAwNjQ0Ci0tLSBhL2Rp
c2svZWZpL2VmaWRpc2suYworKysgYi9kaXNrL2VmaS9lZmlkaXNrLmMKQEAgLTEsNiArMSw2IEBA
CiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmln
aHQgKEMpIDIwMDYsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAq
ICBDb3B5cmlnaHQgKEMpIDIwMDYsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRh
dGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0
cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdO
VSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvZGlz
ay9mc191dWlkLmMgYi9kaXNrL2ZzX3V1aWQuYwppbmRleCBlOTg4OGE3Li4wMTU5MjYwIDEwMDY0
NAotLS0gYS9kaXNrL2ZzX3V1aWQuYworKysgYi9kaXNrL2ZzX3V1aWQuYwpAQCAtMSw3ICsxLDcg
QEAKIC8qIGZzX3V1aWQuYyAtIEFjY2VzcyBkaXNrcyBieSB0aGVpciBmaWxlc3lzdGVtIFVVSUQu
ICAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29w
eXJpZ2h0IChDKSAyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICog
IENvcHlyaWdodCAoQykgMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwg
SW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRl
IGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5l
cmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvZGlzay9pMzg2
L3BjL2Jpb3NkaXNrLmMgYi9kaXNrL2kzODYvcGMvYmlvc2Rpc2suYwppbmRleCBiYTFlYjc3Li5i
ZThlNjQ4IDEwMDY0NAotLS0gYS9kaXNrL2kzODYvcGMvYmlvc2Rpc2suYworKysgYi9kaXNrL2kz
ODYvcGMvYmlvc2Rpc2suYwpAQCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5k
IFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMTk5OSwyMDAwLDIwMDEsMjAw
MiwyMDAzLDIwMDQsMjAwNSwyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9u
LCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAxOTk5LDIwMDAsMjAwMSwyMDAyLDIwMDMsMjAwNCwy
MDA1LDIwMDYsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgog
ICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFu
ZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1
YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvZGlzay9pZWVlMTI3NS9v
ZmRpc2suYyBiL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMKaW5kZXggZTJjNzg2Ny4uNWJhNTA1NyAx
MDA2NDQKLS0tIGEvZGlzay9pZWVlMTI3NS9vZmRpc2suYworKysgYi9kaXNrL2llZWUxMjc1L29m
ZGlzay5jCkBAIC0xLDcgKzEsNyBAQAogLyogb2ZkaXNrLmMgLSBPcGVuIEZpcm13YXJlIGRpc2sg
YWNjZXNzLiAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgot
ICogIENvcHlyaWdodCAoQykgMjAwNCwyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3Vu
ZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA0LDIwMDYsMjAwNywyMDA4LDIwMDkg
IEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29m
dHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRl
ciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hl
ZCBieQpkaWZmIC0tZ2l0IGEvZGlzay9sb29wYmFjay5jIGIvZGlzay9sb29wYmFjay5jCmluZGV4
IDNjYjJiZjAuLjU3ZDJjNzIgMTAwNjQ0Ci0tLSBhL2Rpc2svbG9vcGJhY2suYworKysgYi9kaXNr
L2xvb3BiYWNrLmMKQEAgLTEsNyArMSw3IEBACiAvKiBsb29wYmFjay5jIC0gY29tbWFuZCB0byBh
ZGQgbG9vcGJhY2sgZGV2aWNlcy4gICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVk
IEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDUsMjAwNiwyMDA3ICBGcmVlIFNvZnR3
YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDUsMjAwNiwyMDA3LDIw
MDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUg
c29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1
bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxp
c2hlZCBieQpkaWZmIC0tZ2l0IGEvZGlzay9sdm0uYyBiL2Rpc2svbHZtLmMKaW5kZXggOWY2YzE5
Ny4uOGUzMDY2NCAxMDA2NDQKLS0tIGEvZGlzay9sdm0uYworKysgYi9kaXNrL2x2bS5jCkBAIC0x
LDcgKzEsNyBAQAogLyogbHZtLmMgLSBtb2R1bGUgdG8gcmVhZCBMb2dpY2FsIFZvbHVtZXMuICAq
LwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJp
Z2h0IChDKSAyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisg
KiAgQ29weXJpZ2h0IChDKSAyMDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5k
YXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlz
dHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBH
TlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2Rp
c2svcmFpZC5jIGIvZGlzay9yYWlkLmMKaW5kZXggMmIzMTMwYi4uZjEwZGJjNyAxMDA2NDQKLS0t
IGEvZGlzay9yYWlkLmMKKysrIGIvZGlzay9yYWlkLmMKQEAgLTEsNyArMSw3IEBACiAvKiByYWlk
LmMgLSBtb2R1bGUgdG8gcmVhZCBSQUlEIGFycmF5cy4gICovCiAvKgogICogIEdSVUIgIC0tICBH
UmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDYsMjAwNywyMDA4
ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDYs
MjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBH
UlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2Rp
ZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNl
bnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvZGlzay9zY3NpLmMgYi9kaXNrL3Njc2ku
YwppbmRleCAwODFkOWM2Li45NWEwMTBlIDEwMDY0NAotLS0gYS9kaXNrL3Njc2kuYworKysgYi9k
aXNrL3Njc2kuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIHNjc2kuYyAtIHNjc2kgc3VwcG9ydC4gICov
CiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmln
aHQgKEMpIDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdo
dCAoQykgMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAg
R1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9k
aWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGlj
ZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2Rpc2svdXNibXMuYyBiL2Rpc2svdXNi
bXMuYwppbmRleCBkMDgyNTZiLi40ZDhlNTUwIDEwMDY0NAotLS0gYS9kaXNrL3VzYm1zLmMKKysr
IGIvZGlzay91c2Jtcy5jCkBAIC0xLDcgKzEsNyBAQAogLyogdXNibXMuYyAtIFVTQiBNYXNzIFN0
b3JhZ2UgU3VwcG9ydC4gICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rs
b2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwg
SW5jLgorICogIENvcHlyaWdodCAoQykgMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRp
b24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJp
YnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUg
R2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2ZzL2Fm
ZnMuYyBiL2ZzL2FmZnMuYwppbmRleCA0ZGRjMzQ3Li40NWQwNzhiIDEwMDY0NAotLS0gYS9mcy9h
ZmZzLmMKKysrIGIvZnMvYWZmcy5jCkBAIC0xLDcgKzEsNyBAQAogLyogYWZmcy5jIC0gQW1pZ2Eg
RmFzdCBGaWxlU3lzdGVtLiAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9v
dGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwNSwyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0
d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA1LDIwMDYsMjAwNywy
MDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlz
IGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAq
ICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFz
IHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvZnMvYWZzLmMgYi9mcy9hZnMuYwppbmRleCA5MGQ4
ODY0Li5jOTJhZWJhIDEwMDY0NAotLS0gYS9mcy9hZnMuYworKysgYi9mcy9hZnMuYwpAQCAtMSw3
ICsxLDcgQEAKIC8qIGFmcy5jIC0gVGhlIG5hdGl2ZSBBdGhlT1MgZmlsZS1zeXN0ZW0uICAqLwog
LyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0
IChDKSAyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQg
KEMpIDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdS
VUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlm
eQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vu
c2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9mcy9leHQyLmMgYi9mcy9leHQyLmMKaW5k
ZXggYWI1MGRiMC4uMGJlNDMxYSAxMDA2NDQKLS0tIGEvZnMvZXh0Mi5jCisrKyBiL2ZzL2V4dDIu
YwpAQCAtMSw3ICsxLDcgQEAKIC8qIGV4dDIuYyAtIFNlY29uZCBFeHRlbmRlZCBmaWxlc3lzdGVt
ICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5
cmlnaHQgKEMpIDIwMDMsMjAwNCwyMDA1LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0
aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDAzLDIwMDQsMjAwNSwyMDA3LDIwMDgsMjAw
OSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBz
b2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVu
ZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlz
aGVkIGJ5CmRpZmYgLS1naXQgYS9mcy9mc2hlbHAuYyBiL2ZzL2ZzaGVscC5jCmluZGV4IDg5YjYy
MzguLjIxMDU0ZGUgMTAwNjQ0Ci0tLSBhL2ZzL2ZzaGVscC5jCisrKyBiL2ZzL2ZzaGVscC5jCkBA
IC0xLDcgKzEsNyBAQAogLyogZnNoZWxwLmMgLS0gRmlsZXN5c3RlbSBoZWxwZXIgZnVuY3Rpb25z
ICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5
cmlnaHQgKEMpIDIwMDQsMjAwNSwyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0
aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA0LDIwMDUsMjAwNiwyMDA3LDIwMDgsMjAw
OSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBz
b2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVu
ZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlz
aGVkIGJ5CmRpZmYgLS1naXQgYS9mcy9oZnMuYyBiL2ZzL2hmcy5jCmluZGV4IDI4M2M2YmMuLjJm
NzMyMjggMTAwNjQ0Ci0tLSBhL2ZzL2hmcy5jCisrKyBiL2ZzL2hmcy5jCkBAIC0xLDcgKzEsNyBA
QAogLyogaGZzLmMgLSBIRlMuICAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBC
b290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA0LDIwMDUsMjAwNiwyMDA3LDIwMDggIEZy
ZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNCwyMDA1
LDIwMDYsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoK
ICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9v
ciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1Ymxp
YyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvZnMvaGZzcGx1cy5jIGIvZnMv
aGZzcGx1cy5jCmluZGV4IDgyZWM4ODAuLjIyMmQ2MWYgMTAwNjQ0Ci0tLSBhL2ZzL2hmc3BsdXMu
YworKysgYi9mcy9oZnNwbHVzLmMKQEAgLTEsNyArMSw3IEBACiAvKiBoZnNwbHVzLmMgLSBIRlMr
IEZpbGVzeXN0ZW0uICAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9h
ZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA1LDIwMDYsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJl
IEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDUsMjAwNiwyMDA3LDIwMDgs
MjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJl
ZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0
IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVi
bGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9mcy9pMzg2L3BjL3B4ZS5jIGIvZnMvaTM4Ni9wYy9weGUu
YwppbmRleCA5Njc2YmU0Li5kMjg0ODNmIDEwMDY0NAotLS0gYS9mcy9pMzg2L3BjL3B4ZS5jCisr
KyBiL2ZzL2kzODYvcGMvcHhlLmMKQEAgLTEsNyArMSw3IEBACiAvKiBweGUuYyAtIERyaXZlciB0
byBwcm92aWRlIGFjY2VzcyB0byB0aGUgcHhlIGZpbGVzeXN0ZW0gICovCiAvKgogICogIEdSVUIg
IC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDggIEZy
ZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwOCwyMDA5
ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNv
ZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5k
ZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNo
ZWQgYnkKZGlmZiAtLWdpdCBhL2ZzL2lzbzk2NjAuYyBiL2ZzL2lzbzk2NjAuYwppbmRleCAyMjc4
ZmRjLi4yY2NjN2JhIDEwMDY0NAotLS0gYS9mcy9pc285NjYwLmMKKysrIGIvZnMvaXNvOTY2MC5j
CkBAIC0yLDcgKzIsNyBAQAogICAgU1VTUCwgUm9jayBSaWRnZS4gICovCiAvKgogICogIEdSVUIg
IC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDQsMjAw
NSwyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29w
eXJpZ2h0IChDKSAyMDA0LDIwMDUsMjAwNiwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBG
b3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiBy
ZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0
aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQg
YS9mcy9qZnMuYyBiL2ZzL2pmcy5jCmluZGV4IDNiNTUyMGYuLmQ2MWE5MTAgMTAwNjQ0Ci0tLSBh
L2ZzL2pmcy5jCisrKyBiL2ZzL2pmcy5jCkBAIC0xLDcgKzEsNyBAQAogLyogamZzLmMgLSBKRlMu
ICAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29w
eXJpZ2h0IChDKSAyMDA0LDIwMDUsMjAwNiwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRh
dGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNCwyMDA1LDIwMDYsMjAwNywyMDA4LDIw
MDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUg
c29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1
bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxp
c2hlZCBieQpkaWZmIC0tZ2l0IGEvZnMvbWluaXguYyBiL2ZzL21pbml4LmMKaW5kZXggMDc4OTcx
OC4uMWQxOGI3NiAxMDA2NDQKLS0tIGEvZnMvbWluaXguYworKysgYi9mcy9taW5peC5jCkBAIC0x
LDcgKzEsNyBAQAogLyogbWluaXguYyAtIFRoZSBtaW5peCBmaWxlc3lzdGVtLCB2ZXJzaW9uIDEg
YW5kIDIuICAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0g
KiAgQ29weXJpZ2h0IChDKSAyMDA0LDIwMDUsMjAwNiwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUg
Rm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNCwyMDA1LDIwMDYsMjAwNywy
MDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlz
IGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAq
ICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFz
IHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvZnMvcmVpc2VyZnMuYyBiL2ZzL3JlaXNlcmZzLmMK
aW5kZXggNDMzZTg5Yi4uNDM5N2JmYiAxMDA2NDQKLS0tIGEvZnMvcmVpc2VyZnMuYworKysgYi9m
cy9yZWlzZXJmcy5jCkBAIC0xLDcgKzEsNyBAQAogLyogcmVpc2VyZnMuYyAtIFJlaXNlckZTIHZl
cnNpb25zIHVwIHRvIDMuNiAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290
bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDAzLDIwMDQsMjAwNSwyMDA4ICBGcmVlIFNvZnR3
YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDMsMjAwNCwyMDA1LDIw
MDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMg
ZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICog
IGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMg
cHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9mcy9zZnMuYyBiL2ZzL3Nmcy5jCmluZGV4IDMxNGE2
ZmQuLjY5YjgxODQgMTAwNjQ0Ci0tLSBhL2ZzL3Nmcy5jCisrKyBiL2ZzL3Nmcy5jCkBAIC0xLDcg
KzEsNyBAQAogLyogc2ZzLmMgLSBBbWlnYSBTbWFydCBGaWxlU3lzdGVtLiAgKi8KIC8qCiAgKiAg
R1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAw
NSwyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29w
eXJpZ2h0IChDKSAyMDA1LDIwMDYsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRh
dGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0
cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdO
VSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvZnMv
dWRmLmMgYi9mcy91ZGYuYwppbmRleCBhYmU5OTJlLi5mZTEyNjA0IDEwMDY0NAotLS0gYS9mcy91
ZGYuYworKysgYi9mcy91ZGYuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIHVkZi5jIC0gVW5pdmVyc2Fs
IERpc2sgRm9ybWF0IGZpbGVzeXN0ZW0uICAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5p
ZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA4ICBGcmVlIFNvZnR3YXJlIEZv
dW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2Fy
ZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNh
biByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBv
ZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1n
aXQgYS9mcy91ZnMuYyBiL2ZzL3Vmcy5jCmluZGV4IGI3OTk0NDkuLmVhMzE2MDQgMTAwNjQ0Ci0t
LSBhL2ZzL3Vmcy5jCisrKyBiL2ZzL3Vmcy5jCkBAIC0xLDcgKzEsNyBAQAogLyogdWZzLmMgLSBV
bml4IEZpbGUgU3lzdGVtICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rs
b2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDQsMjAwNSwyMDA3LDIwMDggIEZyZWUgU29mdHdh
cmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNCwyMDA1LDIwMDcsMjAw
OCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBm
cmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAg
aXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBw
dWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2ZzL3hmcy5jIGIvZnMveGZzLmMKaW5kZXggYTVjMmQ0
Mi4uYjI4N2UwZCAxMDA2NDQKLS0tIGEvZnMveGZzLmMKKysrIGIvZnMveGZzLmMKQEAgLTEsNyAr
MSw3IEBACiAvKiB4ZnMuYyAtIFhGUy4gICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlm
aWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDUsMjAwNiwyMDA3LDIwMDggIEZy
ZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNSwyMDA2
LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAg
R1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9k
aWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGlj
ZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2dlbmNtZGxpc3Quc2ggYi9nZW5jbWRs
aXN0LnNoCmluZGV4IDVkMzg5N2MuLjU0Mjc0NjEgMTAwNjQ0Ci0tLSBhL2dlbmNtZGxpc3Quc2gK
KysrIGIvZ2VuY21kbGlzdC5zaApAQCAtMSw2ICsxLDYgQEAKICMhIC9iaW4vc2gKICMKLSMgQ29w
eXJpZ2h0IChDKSAyMDA1ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyMgQ29weXJp
Z2h0IChDKSAyMDA1LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogIwogIyBU
aGlzIGdlbnN5bWxpc3Quc2ggaXMgZnJlZSBzb2Z0d2FyZTsgdGhlIGF1dGhvcgogIyBnaXZlcyB1
bmxpbWl0ZWQgcGVybWlzc2lvbiB0byBjb3B5IGFuZC9vciBkaXN0cmlidXRlIGl0LApkaWZmIC0t
Z2l0IGEvZ2VuZnNsaXN0LnNoIGIvZ2VuZnNsaXN0LnNoCmluZGV4IDZmYTdlOTIuLjhmYTdlY2Ig
MTAwNjQ0Ci0tLSBhL2dlbmZzbGlzdC5zaAorKysgYi9nZW5mc2xpc3Quc2gKQEAgLTEsNiArMSw2
IEBACiAjISAvYmluL3NoCiAjCi0jIENvcHlyaWdodCAoQykgMjAwNSwyMDA4ICBGcmVlIFNvZnR3
YXJlIEZvdW5kYXRpb24sIEluYy4KKyMgQ29weXJpZ2h0IChDKSAyMDA1LDIwMDgsMjAwOSAgRnJl
ZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAjCiAjIFRoaXMgZ2Vuc3ltbGlzdC5zaCBpcyBm
cmVlIHNvZnR3YXJlOyB0aGUgYXV0aG9yCiAjIGdpdmVzIHVubGltaXRlZCBwZXJtaXNzaW9uIHRv
IGNvcHkgYW5kL29yIGRpc3RyaWJ1dGUgaXQsCmRpZmYgLS1naXQgYS9nZW5rZXJuc3ltcy5zaC5p
biBiL2dlbmtlcm5zeW1zLnNoLmluCmluZGV4IDNkZWM1ODIuLmRjNjNjNzEgMTAwNjQ0Ci0tLSBh
L2dlbmtlcm5zeW1zLnNoLmluCisrKyBiL2dlbmtlcm5zeW1zLnNoLmluCkBAIC0xLDYgKzEsNiBA
QAogIyEgL2Jpbi9zaAogIwotIyBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwNiwyMDA4ICBGcmVlIFNv
ZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyMgQ29weXJpZ2h0IChDKSAyMDAyLDIwMDYsMjAwOCwy
MDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICMKICMgVGhpcyBnZW5zeW1saXN0
LnNoIGlzIGZyZWUgc29mdHdhcmU7IHRoZSBhdXRob3IKICMgZ2l2ZXMgdW5saW1pdGVkIHBlcm1p
c3Npb24gdG8gY29weSBhbmQvb3IgZGlzdHJpYnV0ZSBpdCwKZGlmZiAtLWdpdCBhL2dlbm1rLnJi
IGIvZ2VubWsucmIKaW5kZXggMzUzMmNkOC4uZDc0OGE0OCAxMDA2NDQKLS0tIGEvZ2VubWsucmIK
KysrIGIvZ2VubWsucmIKQEAgLTEsNiArMSw2IEBACiAjISAvdXNyL2Jpbi9ydWJ5IC13CiAjCi0j
IENvcHlyaWdodCAoQykgMjAwMiwyMDAzLDIwMDQsMjAwNSwyMDA2LDIwMDcsMjAwOCAgRnJlZSBT
b2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisjIENvcHlyaWdodCAoQykgMjAwMiwyMDAzLDIwMDQs
MjAwNSwyMDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4K
ICMKICMgVGhpcyBnZW5tay5yYiBpcyBmcmVlIHNvZnR3YXJlOyB0aGUgYXV0aG9yCiAjIGdpdmVz
IHVubGltaXRlZCBwZXJtaXNzaW9uIHRvIGNvcHkgYW5kL29yIGRpc3RyaWJ1dGUgaXQsCmRpZmYg
LS1naXQgYS9nZW5zeW1saXN0LnNoLmluIGIvZ2Vuc3ltbGlzdC5zaC5pbgppbmRleCA4ZjUwYjk5
Li4wZTY5NWU2IDEwMDY0NAotLS0gYS9nZW5zeW1saXN0LnNoLmluCisrKyBiL2dlbnN5bWxpc3Qu
c2guaW4KQEAgLTEsNiArMSw2IEBACiAjISAvYmluL3NoCiAjCi0jIENvcHlyaWdodCAoQykgMjAw
MiwyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisjIENvcHly
aWdodCAoQykgMjAwMiwyMDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRp
b24sIEluYy4KICMKICMgVGhpcyBnZW5zeW1saXN0LnNoLmluIGlzIGZyZWUgc29mdHdhcmU7IHRo
ZSBhdXRob3IKICMgZ2l2ZXMgdW5saW1pdGVkIHBlcm1pc3Npb24gdG8gY29weSBhbmQvb3IgZGlz
dHJpYnV0ZSBpdCwKQEAgLTIxLDcgKzIxLDcgQEAgY2F0IDw8RU9GCiAvKiBUaGlzIGZpbGUgaXMg
YXV0b21hdGljYWxseSBnZW5lcmF0ZWQgYnkgZ2Vuc3ltbGlzdC5zaC4gRE8gTk9UIEVESVQhICov
CiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmln
aHQgKEMpIDIwMDIsMjAwNiwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5j
LgorICogIENvcHlyaWdodCAoQykgMjAwMiwyMDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3
YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3Ug
Y2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1z
IG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAt
LWdpdCBhL2hlbGxvL2hlbGxvLmMgYi9oZWxsby9oZWxsby5jCmluZGV4IGJlNjA3NjEuLjQxOWU0
MzEgMTAwNjQ0Ci0tLSBhL2hlbGxvL2hlbGxvLmMKKysrIGIvaGVsbG8vaGVsbG8uYwpAQCAtMSw3
ICsxLDcgQEAKIC8qIGhlbGxvLmMgLSB0ZXN0IG1vZHVsZSBmb3IgZHluYW1pYyBsb2FkaW5nICov
CiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmln
aHQgKEMpIDIwMDMsMjAwNyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29w
eXJpZ2h0IChDKSAyMDAzLDIwMDcsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMu
CiAgKiAgQ29weXJpZ2h0IChDKSAyMDAzICBOSUlCRSBZdXRha2EgPGduaWliZUBtMTduLm9yZz4K
ICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBh
bmQvb3IgbW9kaWZ5CmRpZmYgLS1naXQgYS9ob29rL2RhdGVob29rLmMgYi9ob29rL2RhdGVob29r
LmMKaW5kZXggYjc2NjNjYy4uNGJjYWFjMyAxMDA2NDQKLS0tIGEvaG9vay9kYXRlaG9vay5jCisr
KyBiL2hvb2svZGF0ZWhvb2suYwpAQCAtMSw3ICsxLDcgQEAKIC8qIGRhdGVob29rLmMgLSBNb2R1
bGUgdG8gaW5zdGFsbCBkYXRldGltZSBob29rcy4gICovCiAvKgogICogIEdSVUIgIC0tICBHUmFu
ZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDggIEZyZWUgU29mdHdh
cmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwOCwyMDA5ICBGcmVlIFNv
ZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5
b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRl
cm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlm
ZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9kYXRldGltZS5oIGIvaW5jbHVkZS9ncnViL2RhdGV0aW1l
LmgKaW5kZXggZjRiZGFlMi4uZGZhMWYxNyAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2RhdGV0
aW1lLmgKKysrIGIvaW5jbHVkZS9ncnViL2RhdGV0aW1lLmgKQEAgLTEsNiArMSw2IEBACiAvKgog
ICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMp
IDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykg
MjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBp
cyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAg
KiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBh
cyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9kaXNrLmggYi9pbmNsdWRl
L2dydWIvZGlzay5oCmluZGV4IDFlODA0NmEuLjJkNGI4NDggMTAwNjQ0Ci0tLSBhL2luY2x1ZGUv
Z3J1Yi9kaXNrLmgKKysrIGIvaW5jbHVkZS9ncnViL2Rpc2suaApAQCAtMSw2ICsxLDYgQEAKIC8q
CiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAo
QykgMjAwMiwyMDAzLDIwMDQsMjAwNSwyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3Vu
ZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDAyLDIwMDMsMjAwNCwyMDA1LDIwMDYs
MjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBH
UlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2Rp
ZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNl
bnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2RsLmggYi9pbmNs
dWRlL2dydWIvZGwuaAppbmRleCA1ZTQ2Mzc0Li40YjA5NzlkIDEwMDY0NAotLS0gYS9pbmNsdWRl
L2dydWIvZGwuaAorKysgYi9pbmNsdWRlL2dydWIvZGwuaApAQCAtMSw3ICsxLDcgQEAKIC8qIGRs
LmggLSB0eXBlcyBhbmQgcHJvdG90eXBlcyBmb3IgbG9hZGFibGUgbW9kdWxlIHN1cHBvcnQgKi8K
IC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdo
dCAoQykgMjAwMiwyMDA0LDIwMDUsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24s
IEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwNCwyMDA1LDIwMDcsMjAwOCwyMDA5ICBG
cmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3
YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIg
dGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQg
YnkKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmggYi9pbmNsdWRlL2dydWIvZWZp
L2FwaS5oCmluZGV4IDQzMjI2NmIuLmUzZWU5ODEgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9l
ZmkvYXBpLmgKKysrIGIvaW5jbHVkZS9ncnViL2VmaS9hcGkuaApAQCAtMSw3ICsxLDcgQEAKIC8q
IGVmaS5oIC0gZGVjbGFyZSBFRkkgdHlwZXMgYW5kIGZ1bmN0aW9ucyAqLwogLyoKICAqICBHUlVC
ICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA2LDIw
MDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChD
KSAyMDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAq
CiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQv
b3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJs
aWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9lZmkv
ZWZpLmggYi9pbmNsdWRlL2dydWIvZWZpL2VmaS5oCmluZGV4IDkxNmY5ZDYuLjc0ZjE3OGUgMTAw
NjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9lZmkvZWZpLmgKKysrIGIvaW5jbHVkZS9ncnViL2VmaS9l
ZmkuaApAQCAtMSw3ICsxLDcgQEAKIC8qIGVmaS5oIC0gZGVjbGFyZSB2YXJpYWJsZXMgYW5kIGZ1
bmN0aW9ucyBmb3IgRUZJIHN1cHBvcnQgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZp
ZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwNiwyMDA3LDIwMDggIEZyZWUgU29m
dHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNiwyMDA3LDIwMDgs
MjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJl
ZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0
IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVi
bGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZWZpL3BlMzIuaCBiL2luY2x1ZGUv
Z3J1Yi9lZmkvcGUzMi5oCmluZGV4IDE1ZGU3OTAuLmM2NTI3NDAgMTAwNjQ0Ci0tLSBhL2luY2x1
ZGUvZ3J1Yi9lZmkvcGUzMi5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9lZmkvcGUzMi5oCkBAIC0xLDYg
KzEsNiBAQAogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAg
Q29weXJpZ2h0IChDKSAyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJ
bmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJl
IEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2Fu
IHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9m
IHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdp
dCBhL2luY2x1ZGUvZ3J1Yi9mcy5oIGIvaW5jbHVkZS9ncnViL2ZzLmgKaW5kZXggZmEyYzA3MC4u
ODAzYjMxYyAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2ZzLmgKKysrIGIvaW5jbHVkZS9ncnVi
L2ZzLmgKQEAgLTEsNyArMSw3IEBACiAvKiBmcy5oIC0gZmlsZXN5c3RlbSBtYW5hZ2VyICovCiAv
KgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQg
KEMpIDIwMDIsMjAwMywyMDA0LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJ
bmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDAyLDIwMDMsMjAwNCwyMDA3LDIwMDgsMjAwOSAgRnJl
ZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2Fy
ZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRo
ZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5
CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZnNoZWxwLmggYi9pbmNsdWRlL2dydWIvZnNoZWxw
LmgKaW5kZXggNDJkOGRhNS4uMTcyNTgyOSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2ZzaGVs
cC5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9mc2hlbHAuaApAQCAtMSw3ICsxLDcgQEAKIC8qIGZzaGVs
cC5oIC0tIEZpbGVzeXN0ZW0gaGVscGVyIGZ1bmN0aW9ucyAqLwogLyoKICAqICBHUlVCICAtLSAg
R1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA0LDIwMDUsMjAw
NiwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdo
dCAoQykgMjAwNCwyMDA1LDIwMDYsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRh
dGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0
cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdO
VSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvaW5j
bHVkZS9ncnViL2dwdF9wYXJ0aXRpb24uaCBiL2luY2x1ZGUvZ3J1Yi9ncHRfcGFydGl0aW9uLmgK
aW5kZXggNDI4Y2ViMS4uZThjOTk4OSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2dwdF9wYXJ0
aXRpb24uaAorKysgYi9pbmNsdWRlL2dydWIvZ3B0X3BhcnRpdGlvbi5oCkBAIC0xLDYgKzEsNiBA
QAogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJp
Z2h0IChDKSAyMDAyLDIwMDUsMjAwNiwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlv
biwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwMiwyMDA1LDIwMDYsMjAwNywyMDA4LDIwMDkg
IEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29m
dHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRl
ciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hl
ZCBieQpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2kzODYvYnNkLmggYi9pbmNsdWRlL2dydWIv
aTM4Ni9ic2QuaAppbmRleCAzMjFiMzFmLi5iZGFiYjkxIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dy
dWIvaTM4Ni9ic2QuaAorKysgYi9pbmNsdWRlL2dydWIvaTM4Ni9ic2QuaApAQCAtMSw2ICsxLDYg
QEAKIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHly
aWdodCAoQykgMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJp
Z2h0IChDKSAyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAq
ICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBt
b2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBM
aWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2kzODYvZWZp
L2xvYWRlci5oIGIvaW5jbHVkZS9ncnViL2kzODYvZWZpL2xvYWRlci5oCmluZGV4IDIyMmRhZTgu
LjBhMWI2ZGEgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9pMzg2L2VmaS9sb2FkZXIuaAorKysg
Yi9pbmNsdWRlL2dydWIvaTM4Ni9lZmkvbG9hZGVyLmgKQEAgLTEsNiArMSw2IEBACiAvKgogICog
IEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIw
MDIsMjAwMywyMDA0LDIwMDYsMjAwNyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisg
KiAgQ29weXJpZ2h0IChDKSAyMDAyLDIwMDMsMjAwNCwyMDA2LDIwMDcsMjAwOSAgRnJlZSBTb2Z0
d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91
IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJt
cyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYg
LS1naXQgYS9pbmNsdWRlL2dydWIvaTM4Ni9pZWVlMTI3NS9sb2FkZXIuaCBiL2luY2x1ZGUvZ3J1
Yi9pMzg2L2llZWUxMjc1L2xvYWRlci5oCmluZGV4IDIwZGYyZTEuLmQzNDg1MDQgMTAwNjQ0Ci0t
LSBhL2luY2x1ZGUvZ3J1Yi9pMzg2L2llZWUxMjc1L2xvYWRlci5oCisrKyBiL2luY2x1ZGUvZ3J1
Yi9pMzg2L2llZWUxMjc1L2xvYWRlci5oCkBAIC0xLDYgKzEsNiBAQAogLyoKICAqICBHUlVCICAt
LSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDAyLDIwMDMs
MjAwNCwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHly
aWdodCAoQykgMjAwMiwyMDAzLDIwMDQsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91
bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVk
aXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhl
IEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEv
aW5jbHVkZS9ncnViL2kzODYvbGludXguaCBiL2luY2x1ZGUvZ3J1Yi9pMzg2L2xpbnV4LmgKaW5k
ZXggZGFkMzhlNS4uOWFhZWUyMSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2kzODYvbGludXgu
aAorKysgYi9pbmNsdWRlL2dydWIvaTM4Ni9saW51eC5oCkBAIC0xLDYgKzEsNiBAQAogLyoKICAq
ICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAx
OTk5LDIwMDAsMjAwMSwyMDAyLDIwMDMsMjAwNCwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91
bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMTk5OSwyMDAwLDIwMDEsMjAwMiwyMDAz
LDIwMDQsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoK
ICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9v
ciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1Ymxp
YyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2kzODYv
cGMvYmlvc2Rpc2suaCBiL2luY2x1ZGUvZ3J1Yi9pMzg2L3BjL2Jpb3NkaXNrLmgKaW5kZXggNjRk
NGYyMS4uODJhZWEyMiAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2kzODYvcGMvYmlvc2Rpc2su
aAorKysgYi9pbmNsdWRlL2dydWIvaTM4Ni9wYy9iaW9zZGlzay5oCkBAIC0xLDYgKzEsNiBAQAog
LyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0
IChDKSAyMDAyLDIwMDUsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4K
KyAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwNSwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2Fy
ZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNh
biByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBv
ZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1n
aXQgYS9pbmNsdWRlL2dydWIvaTM4Ni9wYy9jaGFpbmxvYWRlci5oIGIvaW5jbHVkZS9ncnViL2kz
ODYvcGMvY2hhaW5sb2FkZXIuaAppbmRleCBjYTFkYTIzLi5lOTQ2YThlIDEwMDY0NAotLS0gYS9p
bmNsdWRlL2dydWIvaTM4Ni9wYy9jaGFpbmxvYWRlci5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9pMzg2
L3BjL2NoYWlubG9hZGVyLmgKQEAgLTEsNiArMSw2IEBACiAvKgogICogIEdSVUIgIC0tICBHUmFu
ZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDQsMjAwNyAgRnJlZSBT
b2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA0LDIwMDcsMjAw
OSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBz
b2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVu
ZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlz
aGVkIGJ5CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvaTM4Ni9wYy9pbml0LmggYi9pbmNsdWRl
L2dydWIvaTM4Ni9wYy9pbml0LmgKaW5kZXggMDAyOTk1OS4uMTlkZGNkMyAxMDA2NDQKLS0tIGEv
aW5jbHVkZS9ncnViL2kzODYvcGMvaW5pdC5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9pMzg2L3BjL2lu
aXQuaApAQCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9v
dGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwMiwyMDA0LDIwMDUsMjAwNywyMDA4ICBGcmVl
IFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwNCwy
MDA1LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAg
KiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3Ig
bW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMg
TGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9pMzg2L3Bj
L21lbW9yeS5oIGIvaW5jbHVkZS9ncnViL2kzODYvcGMvbWVtb3J5LmgKaW5kZXggYzk1ZWFlMC4u
NWUyNDY3ZSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2kzODYvcGMvbWVtb3J5LmgKKysrIGIv
aW5jbHVkZS9ncnViL2kzODYvcGMvbWVtb3J5LmgKQEAgLTEsNyArMSw3IEBACiAvKiBtZW1vcnku
aCAtIGRlc2NyaWJlIHRoZSBtZW1vcnkgbWFwICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBV
bmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwNywyMDA4ICBGcmVl
IFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwNywy
MDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlz
IGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAq
ICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFz
IHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2kzODYvcGNpLmggYi9pbmNs
dWRlL2dydWIvaTM4Ni9wY2kuaAppbmRleCA5OTZmNjQyLi41ZWUxYjYxIDEwMDY0NAotLS0gYS9p
bmNsdWRlL2dydWIvaTM4Ni9wY2kuaAorKysgYi9pbmNsdWRlL2dydWIvaTM4Ni9wY2kuaApAQCAt
MSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgot
ICogIENvcHlyaWdodCAoQykgMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisg
KiAgQ29weXJpZ2h0IChDKSAyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5j
LgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0
IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFs
IFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnVi
L2kzODYvcGl0LmggYi9pbmNsdWRlL2dydWIvaTM4Ni9waXQuaAppbmRleCBmZjliOWE2Li5lNTBj
ZDY2IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvaTM4Ni9waXQuaAorKysgYi9pbmNsdWRlL2dy
dWIvaTM4Ni9waXQuaApAQCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVu
aWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwOCAgRnJlZSBTb2Z0d2FyZSBG
b3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA4LDIwMDkgIEZyZWUgU29mdHdh
cmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBj
YW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMg
b2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0t
Z2l0IGEvaW5jbHVkZS9ncnViL2llZWUxMjc1L2llZWUxMjc1LmggYi9pbmNsdWRlL2dydWIvaWVl
ZTEyNzUvaWVlZTEyNzUuaAppbmRleCA3NTEwNTVmLi4zOTI5YzAwIDEwMDY0NAotLS0gYS9pbmNs
dWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaAorKysgYi9pbmNsdWRlL2dydWIvaWVlZTEyNzUv
aWVlZTEyNzUuaApAQCAtMSw3ICsxLDcgQEAKIC8qIGllZWUxMjc1LmggLSBBY2Nlc3MgdGhlIE9w
ZW4gRmlybXdhcmUgY2xpZW50IGludGVyZmFjZS4gICovCiAvKgogICogIEdSVUIgIC0tICBHUmFu
ZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDMsMjAwNCwyMDA1LDIw
MDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChD
KSAyMDAzLDIwMDQsMjAwNSwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9u
LCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1
dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdl
bmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9pbmNsdWRl
L2dydWIvbGliL2FyZy5oIGIvaW5jbHVkZS9ncnViL2xpYi9hcmcuaAppbmRleCBlNmFmNjBjLi44
MjYzZGJmIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvbGliL2FyZy5oCisrKyBiL2luY2x1ZGUv
Z3J1Yi9saWIvYXJnLmgKQEAgLTEsNiArMSw2IEBACiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBV
bmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDMsMjAwNSwyMDA3ICBGcmVl
IFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDMsMjAwNSwy
MDA3LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlz
IGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAq
ICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFz
IHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL21lbW9yeS5oIGIvaW5jbHVk
ZS9ncnViL21lbW9yeS5oCmluZGV4IGY3ZmUyYmUuLjJlODU3ODcgMTAwNjQ0Ci0tLSBhL2luY2x1
ZGUvZ3J1Yi9tZW1vcnkuaAorKysgYi9pbmNsdWRlL2dydWIvbWVtb3J5LmgKQEAgLTEsNyArMSw3
IEBACiAvKiBtZW1vcnkuaCAtIGRlc2NyaWJlIHRoZSBtZW1vcnkgbWFwICovCiAvKgogICogIEdS
VUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDIs
MjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQg
KEMpIDIwMDIsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgog
ICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFu
ZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1
YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL21p
c2MuaCBiL2luY2x1ZGUvZ3J1Yi9taXNjLmgKaW5kZXggMzQ5MGRiMC4uZGM4M2M5YSAxMDA2NDQK
LS0tIGEvaW5jbHVkZS9ncnViL21pc2MuaAorKysgYi9pbmNsdWRlL2dydWIvbWlzYy5oCkBAIC0x
LDcgKzEsNyBAQAogLyogbWlzYy5oIC0gcHJvdG90eXBlcyBmb3IgbWlzYyBmdW5jdGlvbnMgKi8K
IC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdo
dCAoQykgMjAwMiwyMDAzLDIwMDUsMjAwNiwyMDA3LDIwMDgsMjAwOSwyMDA4ICBGcmVlIFNvZnR3
YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwMywyMDA1LDIw
MDYsMjAwNywyMDA4LDIwMDksMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIElu
Yy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBp
dCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJh
bCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1
Yi9wY2kuaCBiL2luY2x1ZGUvZ3J1Yi9wY2kuaAppbmRleCA3YzhiNTA1Li4wM2M5ZDZiIDEwMDY0
NAotLS0gYS9pbmNsdWRlL2dydWIvcGNpLmgKKysrIGIvaW5jbHVkZS9ncnViL3BjaS5oCkBAIC0x
LDYgKzEsNiBAQAogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0g
KiAgQ29weXJpZ2h0IChDKSAyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAq
ICBDb3B5cmlnaHQgKEMpIDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMu
CiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQg
YW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwg
UHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIv
c3BhcmM2NC9pZWVlMTI3NS9pZWVlMTI3NS5oIGIvaW5jbHVkZS9ncnViL3NwYXJjNjQvaWVlZTEy
NzUvaWVlZTEyNzUuaAppbmRleCA3NjI2ZTkzLi5iMjVlOThhIDEwMDY0NAotLS0gYS9pbmNsdWRl
L2dydWIvc3BhcmM2NC9pZWVlMTI3NS9pZWVlMTI3NS5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9zcGFy
YzY0L2llZWUxMjc1L2llZWUxMjc1LmgKQEAgLTEsNyArMSw3IEBACiAvKiBpZWVlMTI3NS5oIC0g
QWNjZXNzIHRoZSBPcGVuIEZpcm13YXJlIGNsaWVudCBpbnRlcmZhY2UuICAqLwogLyoKICAqICBH
UlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDAz
LDIwMDQsMjAwNSwyMDA3ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5
cmlnaHQgKEMpIDIwMDMsMjAwNCwyMDA1LDIwMDcsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0
aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3Ry
aWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05V
IEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9pbmNs
dWRlL2dydWIvc3BhcmM2NC9rZXJuZWwuaCBiL2luY2x1ZGUvZ3J1Yi9zcGFyYzY0L2tlcm5lbC5o
CmluZGV4IDlmNDA0YjAuLmQ5ZGZhN2EgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9zcGFyYzY0
L2tlcm5lbC5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9zcGFyYzY0L2tlcm5lbC5oCkBAIC0xLDYgKzEs
NiBAQAogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29w
eXJpZ2h0IChDKSAyMDA1LDIwMDYsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24s
IEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDUsMjAwNiwyMDA3LDIwMDgsMjAwOSAgRnJlZSBT
b2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTog
eW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0
ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRp
ZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvc3BhcmM2NC9saWJnY2MuaCBiL2luY2x1ZGUvZ3J1Yi9z
cGFyYzY0L2xpYmdjYy5oCmluZGV4IDRhNmI2MTkuLjdjZWEwN2QgMTAwNjQ0Ci0tLSBhL2luY2x1
ZGUvZ3J1Yi9zcGFyYzY0L2xpYmdjYy5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9zcGFyYzY0L2xpYmdj
Yy5oCkBAIC0xLDYgKzEsNiBAQAogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290
bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA0LDIwMDcgIEZyZWUgU29mdHdhcmUgRm91bmRh
dGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNCwyMDA3LDIwMDkgIEZyZWUgU29mdHdh
cmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBj
YW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMg
b2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0t
Z2l0IGEvaW5jbHVkZS9ncnViL3N5bWJvbC5oIGIvaW5jbHVkZS9ncnViL3N5bWJvbC5oCmluZGV4
IGVmMTlhNzMuLjRlYTQ2YjYgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9zeW1ib2wuaAorKysg
Yi9pbmNsdWRlL2dydWIvc3ltYm9sLmgKQEAgLTEsNiArMSw2IEBACiAvKgogICogIEdSVUIgIC0t
ICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDE5OTksMjAwMCwy
MDAxLDIwMDIsMjAwNiwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgor
ICogIENvcHlyaWdodCAoQykgMTk5OSwyMDAwLDIwMDEsMjAwMiwyMDA2LDIwMDcsMjAwOCwyMDA5
ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNv
ZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5k
ZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNo
ZWQgYnkKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi90ZXJtLmggYi9pbmNsdWRlL2dydWIvdGVy
bS5oCmluZGV4IGQxMmQwZjAuLjM5ODVjN2UgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi90ZXJt
LmgKKysrIGIvaW5jbHVkZS9ncnViL3Rlcm0uaApAQCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JV
QiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwMiwy
MDAzLDIwMDUsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBD
b3B5cmlnaHQgKEMpIDIwMDIsMjAwMywyMDA1LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJl
IEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2Fu
IHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9m
IHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdp
dCBhL2luY2x1ZGUvZ3J1Yi90eXBlcy5oIGIvaW5jbHVkZS9ncnViL3R5cGVzLmgKaW5kZXggMTE0
YjQ1Ni4uOTc5NjExOSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL3R5cGVzLmgKKysrIGIvaW5j
bHVkZS9ncnViL3R5cGVzLmgKQEAgLTEsNiArMSw2IEBACiAvKgogICogIEdSVUIgIC0tICBHUmFu
ZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwNSwyMDA2LDIw
MDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChD
KSAyMDAyLDIwMDUsMjAwNiwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9u
LCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1
dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdl
bmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9pbmNsdWRl
L2dydWIvdXNiLmggYi9pbmNsdWRlL2dydWIvdXNiLmgKaW5kZXggOWM5ZTU4Yi4uYjFlYjE4NCAx
MDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL3VzYi5oCisrKyBiL2luY2x1ZGUvZ3J1Yi91c2IuaApA
QCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRl
cgotICogIENvcHlyaWdodCAoQykgMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMu
CisgKiAgQ29weXJpZ2h0IChDKSAyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwg
SW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRl
IGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5l
cmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9n
cnViL3VzYmRlc2MuaCBiL2luY2x1ZGUvZ3J1Yi91c2JkZXNjLmgKaW5kZXggOTc5NDdkYy4uODVi
ZTQ4OSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL3VzYmRlc2MuaAorKysgYi9pbmNsdWRlL2dy
dWIvdXNiZGVzYy5oCkBAIC0xLDYgKzEsNiBAQAogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5p
ZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA4ICBGcmVlIFNvZnR3YXJlIEZv
dW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2Fy
ZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNh
biByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBv
ZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1n
aXQgYS9pbmNsdWRlL2dydWIvdXNidHJhbnMuaCBiL2luY2x1ZGUvZ3J1Yi91c2J0cmFucy5oCmlu
ZGV4IDdlNGE5ZDcuLmQ1YjBmM2QgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi91c2J0cmFucy5o
CisrKyBiL2luY2x1ZGUvZ3J1Yi91c2J0cmFucy5oCkBAIC0xLDYgKzEsNiBAQAogLyoKICAqICBH
UlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA4
ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDgs
MjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJl
ZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0
IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVi
bGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvdXRpbC9taXNjLmggYi9pbmNsdWRl
L2dydWIvdXRpbC9taXNjLmgKaW5kZXggOWVhZWY4OC4uOWM0MWU3ZSAxMDA2NDQKLS0tIGEvaW5j
bHVkZS9ncnViL3V0aWwvbWlzYy5oCisrKyBiL2luY2x1ZGUvZ3J1Yi91dGlsL21pc2MuaApAQCAt
MSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgot
ICogIENvcHlyaWdodCAoQykgMjAwMiwyMDAzLDIwMDUsMjAwNiwyMDA3LDIwMDggIEZyZWUgU29m
dHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwMiwyMDAzLDIwMDUs
MjAwNiwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgog
ICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29y
IG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGlj
IExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIveDg2XzY0
L2VmaS9sb2FkZXIuaCBiL2luY2x1ZGUvZ3J1Yi94ODZfNjQvZWZpL2xvYWRlci5oCmluZGV4IGZh
YzY3NDYuLjE5MjlhYWYgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi94ODZfNjQvZWZpL2xvYWRl
ci5oCisrKyBiL2luY2x1ZGUvZ3J1Yi94ODZfNjQvZWZpL2xvYWRlci5oCkBAIC0xLDYgKzEsNiBA
QAogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJp
Z2h0IChDKSAyMDAyLDIwMDMsMjAwNCwyMDA2LDIwMDcgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlv
biwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwMiwyMDAzLDIwMDQsMjAwNiwyMDA3LDIwMDkg
IEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29m
dHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRl
ciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hl
ZCBieQpkaWZmIC0tZ2l0IGEva2Vybi9kZXZpY2UuYyBiL2tlcm4vZGV2aWNlLmMKaW5kZXggMTg0
YzNhMi4uMTViM2EyNSAxMDA2NDQKLS0tIGEva2Vybi9kZXZpY2UuYworKysgYi9rZXJuL2Rldmlj
ZS5jCkBAIC0xLDcgKzEsNyBAQAogLyogZGV2aWNlLmMgLSBkZXZpY2UgbWFuYWdlciAqLwogLyoK
ICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChD
KSAyMDAyLDIwMDUsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAq
ICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwNSwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBG
b3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiBy
ZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0
aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQg
YS9rZXJuL2Rpc2suYyBiL2tlcm4vZGlzay5jCmluZGV4IDhhOTI5ODkuLjhiMDVkNzQgMTAwNjQ0
Ci0tLSBhL2tlcm4vZGlzay5jCisrKyBiL2tlcm4vZGlzay5jCkBAIC0xLDYgKzEsNiBAQAogLyoK
ICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChD
KSAyMDAyLDIwMDMsMjAwNCwyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9u
LCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDAyLDIwMDMsMjAwNCwyMDA2LDIwMDcsMjAwOCwy
MDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVl
IHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQg
dW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJs
aXNoZWQgYnkKZGlmZiAtLWdpdCBhL2tlcm4vZGwuYyBiL2tlcm4vZGwuYwppbmRleCA0NThhZDU4
Li5iODI3NjhkIDEwMDY0NAotLS0gYS9rZXJuL2RsLmMKKysrIGIva2Vybi9kbC5jCkBAIC0xLDcg
KzEsNyBAQAogLyogZGwuYyAtIGxvYWRhYmxlIG1vZHVsZSBzdXBwb3J0ICovCiAvKgogICogIEdS
VUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDIs
MjAwMywyMDA0LDIwMDUsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4K
KyAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwMywyMDA0LDIwMDUsMjAwNywyMDA4LDIwMDkgIEZy
ZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdh
cmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0
aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBi
eQpkaWZmIC0tZ2l0IGEva2Vybi9lZmkvZWZpLmMgYi9rZXJuL2VmaS9lZmkuYwppbmRleCAyNTAw
N2UzLi44NzIzNWE0IDEwMDY0NAotLS0gYS9rZXJuL2VmaS9lZmkuYworKysgYi9rZXJuL2VmaS9l
ZmkuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIGVmaS5jIC0gZ2VuZXJpYyBFRkkgc3VwcG9ydCAqLwog
LyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0
IChDKSAyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAg
Q29weXJpZ2h0IChDKSAyMDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRp
b24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJp
YnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUg
R2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2tlcm4v
ZWZpL21tLmMgYi9rZXJuL2VmaS9tbS5jCmluZGV4IDQ2MzU3NzYuLjU2OTNkZTIgMTAwNjQ0Ci0t
LSBhL2tlcm4vZWZpL21tLmMKKysrIGIva2Vybi9lZmkvbW0uYwpAQCAtMSw3ICsxLDcgQEAKIC8q
IG1tLmMgLSBnZW5lcmljIEVGSSBtZW1vcnkgbWFuYWdlbWVudCAqLwogLyoKICAqICBHUlVCICAt
LSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA2LDIwMDcs
MjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAy
MDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAg
KiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3Ig
bW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMg
TGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2tlcm4vZnMuYyBiL2tlcm4vZnMu
YwppbmRleCBlMmU0MzAwLi4wN2I3N2M0IDEwMDY0NAotLS0gYS9rZXJuL2ZzLmMKKysrIGIva2Vy
bi9mcy5jCkBAIC0xLDcgKzEsNyBAQAogLyogZnMuYyAtIGZpbGVzeXN0ZW0gbWFuYWdlciAqLwog
LyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0
IChDKSAyMDAyLDIwMDUsMjAwNyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAg
Q29weXJpZ2h0IChDKSAyMDAyLDIwMDUsMjAwNywyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRp
b24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJp
YnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUg
R2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2tlcm4v
aTM4Ni9jb3JlYm9vdC9pbml0LmMgYi9rZXJuL2kzODYvY29yZWJvb3QvaW5pdC5jCmluZGV4IGMx
MmFmMmMuLjkyNzQ1ZWIgMTAwNjQ0Ci0tLSBhL2tlcm4vaTM4Ni9jb3JlYm9vdC9pbml0LmMKKysr
IGIva2Vybi9pMzg2L2NvcmVib290L2luaXQuYwpAQCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JV
QiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwMiwy
MDAzLDIwMDQsMjAwNSwyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJ
bmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDAyLDIwMDMsMjAwNCwyMDA1LDIwMDYsMjAwNywyMDA4
LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZy
ZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBp
dCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1
Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEva2Vybi9pMzg2L2VmaS9zdGFydHVwLlMgYi9rZXJuL2kz
ODYvZWZpL3N0YXJ0dXAuUwppbmRleCBiODg2MjgwLi42ZmJiNmE3IDEwMDY0NAotLS0gYS9rZXJu
L2kzODYvZWZpL3N0YXJ0dXAuUworKysgYi9rZXJuL2kzODYvZWZpL3N0YXJ0dXAuUwpAQCAtMSw3
ICsxLDcgQEAKIC8qIHN0YXJ0dXAuUyAtIGJvb3RzdHJhcCBHUlVCIGl0c2VsZiAqLwogLyoKICAq
ICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAy
MDA2LDIwMDcgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAo
QykgMjAwNiwyMDA3LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAq
ICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBt
b2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBM
aWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEva2Vybi9pMzg2L3BjL2luaXQuYyBi
L2tlcm4vaTM4Ni9wYy9pbml0LmMKaW5kZXggYzY0NDk3ZS4uZTAxOWI2NiAxMDA2NDQKLS0tIGEv
a2Vybi9pMzg2L3BjL2luaXQuYworKysgYi9rZXJuL2kzODYvcGMvaW5pdC5jCkBAIC0xLDYgKzEs
NiBAQAogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29w
eXJpZ2h0IChDKSAyMDAyLDIwMDMsMjAwNCwyMDA1LDIwMDYsMjAwNywyMDA4ICBGcmVlIFNvZnR3
YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwMywyMDA0LDIw
MDUsMjAwNiwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAg
KgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5k
L29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVi
bGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9rZXJuL2llZWUxMjc1L2ll
ZWUxMjc1LmMgYi9rZXJuL2llZWUxMjc1L2llZWUxMjc1LmMKaW5kZXggZjUzN2IxMS4uZDAxMGVl
ZiAxMDA2NDQKLS0tIGEva2Vybi9pZWVlMTI3NS9pZWVlMTI3NS5jCisrKyBiL2tlcm4vaWVlZTEy
NzUvaWVlZTEyNzUuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIG9mLmMgLSBBY2Nlc3MgdGhlIE9wZW4g
RmlybXdhcmUgY2xpZW50IGludGVyZmFjZS4gICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBV
bmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDMsMjAwNCwyMDA1LDIwMDcs
MjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAy
MDAzLDIwMDQsMjAwNSwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJ
bmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUg
aXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVy
YWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9rZXJuL21haW4u
YyBiL2tlcm4vbWFpbi5jCmluZGV4IDFkODhiNjAuLmI5N2U2MTEgMTAwNjQ0Ci0tLSBhL2tlcm4v
bWFpbi5jCisrKyBiL2tlcm4vbWFpbi5jCkBAIC0xLDcgKzEsNyBAQAogLyogbWFpbi5jIC0gdGhl
IGtlcm5lbCBtYWluIHJvdXRpbmUgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQg
Qm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwMiwyMDAzLDIwMDUsMjAwNiwyMDA4ICBG
cmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAw
MywyMDA1LDIwMDYsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAq
CiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQv
b3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJs
aWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2tlcm4vbW0uYyBiL2tlcm4v
bW0uYwppbmRleCBhMzFkYzJlLi4xMmY1NjdmIDEwMDY0NAotLS0gYS9rZXJuL21tLmMKKysrIGIv
a2Vybi9tbS5jCkBAIC0xLDcgKzEsNyBAQAogLyogbW0uYyAtIGZ1bmN0aW9ucyBmb3IgbWVtb3J5
IG1hbmFnZXIgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgot
ICogIENvcHlyaWdodCAoQykgMjAwMiwyMDA1LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3Vu
ZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDAyLDIwMDUsMjAwNywyMDA4LDIwMDkg
IEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29m
dHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRl
ciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hl
ZCBieQpkaWZmIC0tZ2l0IGEva2Vybi9wb3dlcnBjL2llZWUxMjc1L3N0YXJ0dXAuUyBiL2tlcm4v
cG93ZXJwYy9pZWVlMTI3NS9zdGFydHVwLlMKaW5kZXggNzVlMWVkOC4uNDE3NzZiYSAxMDA2NDQK
LS0tIGEva2Vybi9wb3dlcnBjL2llZWUxMjc1L3N0YXJ0dXAuUworKysgYi9rZXJuL3Bvd2VycGMv
aWVlZTEyNzUvc3RhcnR1cC5TCkBAIC0xLDcgKzEsNyBAQAogLyogc3RhcnR1cC5TIC0gU3RhcnR1
cCBjb2RlIGZvciB0aGUgUG93ZXJQQy4gICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlm
aWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDMsMjAwNCwyMDA1LDIwMDcsMjAw
OCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDAz
LDIwMDQsMjAwNSwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMu
CiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQg
YW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwg
UHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9rZXJuL3NwYXJjNjQv
ZGwuYyBiL2tlcm4vc3BhcmM2NC9kbC5jCmluZGV4IDI5YjhjOGEuLjk2YWJkYzIgMTAwNjQ0Ci0t
LSBhL2tlcm4vc3BhcmM2NC9kbC5jCisrKyBiL2tlcm4vc3BhcmM2NC9kbC5jCkBAIC0xLDcgKzEs
NyBAQAogLyogZGwuYyAtIGFyY2gtZGVwZW5kZW50IHBhcnQgb2YgbG9hZGFibGUgbW9kdWxlIHN1
cHBvcnQgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICog
IENvcHlyaWdodCAoQykgMjAwMiwyMDA0LDIwMDUsMjAwNyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0
aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDAyLDIwMDQsMjAwNSwyMDA3LDIwMDkgIEZy
ZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdh
cmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0
aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBi
eQpkaWZmIC0tZ2l0IGEva2Vybi94ODZfNjQvZGwuYyBiL2tlcm4veDg2XzY0L2RsLmMKaW5kZXgg
YTYwNjkwMS4uZjY4YTc4ZiAxMDA2NDQKLS0tIGEva2Vybi94ODZfNjQvZGwuYworKysgYi9rZXJu
L3g4Nl82NC9kbC5jCkBAIC0xLDcgKzEsNyBAQAogLyogZGwteDg2XzY0LmMgLSBhcmNoLWRlcGVu
ZGVudCBwYXJ0IG9mIGxvYWRhYmxlIG1vZHVsZSBzdXBwb3J0ICovCiAvKgogICogIEdSVUIgIC0t
ICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwNSwy
MDA3ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIw
MDIsMjAwNSwyMDA3LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAq
ICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBt
b2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBM
aWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvbGliL2FyZy5jIGIvbGliL2FyZy5j
CmluZGV4IGU2MTQwNDguLjI1N2U1YjMgMTAwNjQ0Ci0tLSBhL2xpYi9hcmcuYworKysgYi9saWIv
YXJnLmMKQEAgLTEsNyArMSw3IEBACiAvKiBhcmcuYyAtIGFyZ3VtZW50IHBhcnNlciAqLwogLyoK
ICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChD
KSAyMDAzLDIwMDQsMjAwNSwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5j
LgorICogIENvcHlyaWdodCAoQykgMjAwMywyMDA0LDIwMDUsMjAwNywyMDA4LDIwMDkgIEZyZWUg
U29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6
IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUg
dGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpk
aWZmIC0tZ2l0IGEvbGliL2VmaS9kYXRldGltZS5jIGIvbGliL2VmaS9kYXRldGltZS5jCmluZGV4
IDBhOTFjMzQuLmRlMDY4NTYgMTAwNjQ0Ci0tLSBhL2xpYi9lZmkvZGF0ZXRpbWUuYworKysgYi9s
aWIvZWZpL2RhdGV0aW1lLmMKQEAgLTEsNyArMSw3IEBACiAvKiBrZXJuL2VmaS9kYXRldGltZS5j
IC0gZWZpIGRhdGV0aW1lIGZ1bmN0aW9uLgogICoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmll
ZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5k
YXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBG
b3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiBy
ZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0
aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQg
YS9saWIvaGV4ZHVtcC5jIGIvbGliL2hleGR1bXAuYwppbmRleCBjNjljYjA5Li44MDBiZWIyIDEw
MDY0NAotLS0gYS9saWIvaGV4ZHVtcC5jCisrKyBiL2xpYi9oZXhkdW1wLmMKQEAgLTEsNyArMSw3
IEBACiAvKiBoZXhkdW1wLmMgLSBoZXhkdW1wIGZ1bmN0aW9uICovCiAvKgogICogIEdSVUIgIC0t
ICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDggIEZyZWUg
U29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwOCwyMDA5ICBG
cmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3
YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIg
dGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQg
YnkKZGlmZiAtLWdpdCBhL2xpYi9pMzg2L2RhdGV0aW1lLmMgYi9saWIvaTM4Ni9kYXRldGltZS5j
CmluZGV4IDYzODU4ZWQuLjBjMjhiNzEgMTAwNjQ0Ci0tLSBhL2xpYi9pMzg2L2RhdGV0aW1lLmMK
KysrIGIvbGliL2kzODYvZGF0ZXRpbWUuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIGtlcm4vaTM4Ni9k
YXRldGltZS5jIC0geDg2IENNT1MgZGF0ZXRpbWUgZnVuY3Rpb24uCiAgKgogICogIEdSVUIgIC0t
ICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDggIEZyZWUg
U29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwOCwyMDA5ICBG
cmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3
YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIg
dGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQg
YnkKZGlmZiAtLWdpdCBhL2xvYWRlci9lZmkvYXBwbGVsb2FkZXIuYyBiL2xvYWRlci9lZmkvYXBw
bGVsb2FkZXIuYwppbmRleCA5NGQ1MDFiLi4yOGE5NDkzIDEwMDY0NAotLS0gYS9sb2FkZXIvZWZp
L2FwcGxlbG9hZGVyLmMKKysrIGIvbG9hZGVyL2VmaS9hcHBsZWxvYWRlci5jCkBAIC0xLDcgKzEs
NyBAQAogLyogYXBwbGVsb2FkZXIuYyAtIGFwcGxlIGxlZ2FjeSBib290IGxvYWRlci4gICovCiAv
KgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQg
KEMpIDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAo
QykgMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JV
QiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5
CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5z
ZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYyBi
L2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYwppbmRleCBhNDY3ZWEzLi41NzU1MzUwIDEwMDY0NAot
LS0gYS9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMKKysrIGIvbG9hZGVyL2VmaS9jaGFpbmxvYWRl
ci5jCkBAIC0xLDcgKzEsNyBAQAogLyogY2hhaW5sb2FkZXIuYyAtIGJvb3QgYW5vdGhlciBib290
IGxvYWRlciAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0g
KiAgQ29weXJpZ2h0IChDKSAyMDAyLDIwMDQsMjAwNiwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUg
Rm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwMiwyMDA0LDIwMDYsMjAwNywy
MDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlz
IGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAq
ICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFz
IHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvbG9hZGVyL2kzODYvYnNkLmMgYi9sb2FkZXIvaTM4
Ni9ic2QuYwppbmRleCBkYjc2Mzk5Li4wYTUwMDI5IDEwMDY0NAotLS0gYS9sb2FkZXIvaTM4Ni9i
c2QuYworKysgYi9sb2FkZXIvaTM4Ni9ic2QuYwpAQCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JV
QiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwOCwg
MjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAy
MDA4LCAyMDA5LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBH
UlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2Rp
ZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNl
bnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvbG9hZGVyL2kzODYvaWVlZTEyNzUvbGlu
dXguYyBiL2xvYWRlci9pMzg2L2llZWUxMjc1L2xpbnV4LmMKaW5kZXggYTU2MzU3Ny4uMjUxMjBh
ZiAxMDA2NDQKLS0tIGEvbG9hZGVyL2kzODYvaWVlZTEyNzUvbGludXguYworKysgYi9sb2FkZXIv
aTM4Ni9pZWVlMTI3NS9saW51eC5jCkBAIC0xLDcgKzEsNyBAQAogLyogbGludXguYyAtIGJvb3Qg
TGludXggekltYWdlIG9yIGJ6SW1hZ2UgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZp
ZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMTk5OSwyMDAwLDIwMDEsMjAwMiwyMDAz
LDIwMDQsMjAwNSwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICog
IENvcHlyaWdodCAoQykgMTk5OSwyMDAwLDIwMDEsMjAwMiwyMDAzLDIwMDQsMjAwNSwyMDA3LDIw
MDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMg
ZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICog
IGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMg
cHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9sb2FkZXIvaTM4Ni9wYy9jaGFpbmxvYWRlci5jIGIv
bG9hZGVyL2kzODYvcGMvY2hhaW5sb2FkZXIuYwppbmRleCA2MGE0ODg0Li5iNWY3NWM1IDEwMDY0
NAotLS0gYS9sb2FkZXIvaTM4Ni9wYy9jaGFpbmxvYWRlci5jCisrKyBiL2xvYWRlci9pMzg2L3Bj
L2NoYWlubG9hZGVyLmMKQEAgLTEsNyArMSw3IEBACiAvKiBjaGFpbmxvYWRlci5jIC0gYm9vdCBh
bm90aGVyIGJvb3QgbG9hZGVyICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJv
b3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwNCwyMDA3ICBGcmVlIFNvZnR3YXJl
IEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwNCwyMDA3LDIwMDkg
IEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29m
dHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRl
ciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hl
ZCBieQpkaWZmIC0tZ2l0IGEvbG9hZGVyL2kzODYvcGMvbGludXguYyBiL2xvYWRlci9pMzg2L3Bj
L2xpbnV4LmMKaW5kZXggMzRhNGViYy4uM2EwNmRiZSAxMDA2NDQKLS0tIGEvbG9hZGVyL2kzODYv
cGMvbGludXguYworKysgYi9sb2FkZXIvaTM4Ni9wYy9saW51eC5jCkBAIC0xLDcgKzEsNyBAQAog
LyogbGludXguYyAtIGJvb3QgTGludXggekltYWdlIG9yIGJ6SW1hZ2UgKi8KIC8qCiAgKiAgR1JV
QiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMTk5OSwy
MDAwLDIwMDEsMjAwMiwyMDAzLDIwMDQsMjAwNSwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91
bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMTk5OSwyMDAwLDIwMDEsMjAwMiwyMDAz
LDIwMDQsMjAwNSwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMu
CiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQg
YW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwg
UHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS9sb2FkZXIvaTM4Ni9w
Yy9tdWx0aWJvb3QyLmMgYi9sb2FkZXIvaTM4Ni9wYy9tdWx0aWJvb3QyLmMKaW5kZXggZDVmZThl
My4uNjVmYTVkOCAxMDA2NDQKLS0tIGEvbG9hZGVyL2kzODYvcGMvbXVsdGlib290Mi5jCisrKyBi
L2xvYWRlci9pMzg2L3BjL211bHRpYm9vdDIuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIG11bHRpYm9v
dDIuYyAtIGJvb3QgYSBtdWx0aWJvb3QgMiBPUyBpbWFnZS4gKi8KIC8qCiAgKiAgR1JVQiAgLS0g
IEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwNywyMDA4ICBG
cmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDcsMjAw
OCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBm
cmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAg
aXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBw
dWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL2xvYWRlci9tdWx0aWJvb3QyLmMgYi9sb2FkZXIvbXVs
dGlib290Mi5jCmluZGV4IGZkODI4MjguLjQzZjQ4MTcgMTAwNjQ0Ci0tLSBhL2xvYWRlci9tdWx0
aWJvb3QyLmMKKysrIGIvbG9hZGVyL211bHRpYm9vdDIuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIG11
bHRpYm9vdDIuYyAtIGJvb3QgYSBtdWx0aWJvb3QgMiBPUyBpbWFnZS4gKi8KIC8qCiAgKiAgR1JV
QiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwNyAg
RnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA3LDIw
MDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUg
c29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1
bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxp
c2hlZCBieQpkaWZmIC0tZ2l0IGEvbG9hZGVyL211bHRpYm9vdF9sb2FkZXIuYyBiL2xvYWRlci9t
dWx0aWJvb3RfbG9hZGVyLmMKaW5kZXggMTFiYTY2Ni4uMjRmZGExOSAxMDA2NDQKLS0tIGEvbG9h
ZGVyL211bHRpYm9vdF9sb2FkZXIuYworKysgYi9sb2FkZXIvbXVsdGlib290X2xvYWRlci5jCkBA
IC0xLDcgKzEsNyBAQAogLyogbXVsdGlib290X2xvYWRlci5jIC0gYm9vdCBtdWx0aWJvb3QgMSBv
ciAyIE9TIGltYWdlICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2Fk
ZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9u
LCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBG
b3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiBy
ZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0
aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQg
YS9sb2FkZXIvcG93ZXJwYy9pZWVlMTI3NS9saW51eC5jIGIvbG9hZGVyL3Bvd2VycGMvaWVlZTEy
NzUvbGludXguYwppbmRleCA4MGQ4YjAzLi5hNjg4Mzk2IDEwMDY0NAotLS0gYS9sb2FkZXIvcG93
ZXJwYy9pZWVlMTI3NS9saW51eC5jCisrKyBiL2xvYWRlci9wb3dlcnBjL2llZWUxMjc1L2xpbnV4
LmMKQEAgLTEsNyArMSw3IEBACiAvKiBsaW51eC5jIC0gYm9vdCBMaW51eCAqLwogLyoKICAqICBH
UlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDAz
LCAyMDA0LCAyMDA1LCAyMDA3ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBD
b3B5cmlnaHQgKEMpIDIwMDMsIDIwMDQsIDIwMDUsIDIwMDcsMjAwOSAgRnJlZSBTb2Z0d2FyZSBG
b3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiBy
ZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0
aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQg
YS9ub3JtYWwvY21kbGluZS5jIGIvbm9ybWFsL2NtZGxpbmUuYwppbmRleCA0ZWY4ODkwLi45OTMw
YjQ2IDEwMDY0NAotLS0gYS9ub3JtYWwvY21kbGluZS5jCisrKyBiL25vcm1hbC9jbWRsaW5lLmMK
QEAgLTEsNiArMSw2IEBACiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2Fk
ZXIKLSAqICBDb3B5cmlnaHQgKEMpIDE5OTksMjAwMCwyMDAxLDIwMDIsMjAwMywyMDA0LDIwMDUs
MjAwNyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAx
OTk5LDIwMDAsMjAwMSwyMDAyLDIwMDMsMjAwNCwyMDA1LDIwMDcsMjAwOSAgRnJlZSBTb2Z0d2Fy
ZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNh
biByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBv
ZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1n
aXQgYS9ub3JtYWwvY29tcGxldGlvbi5jIGIvbm9ybWFsL2NvbXBsZXRpb24uYwppbmRleCAwM2Vm
ZmQ4Li4zNGZiZDE2IDEwMDY0NAotLS0gYS9ub3JtYWwvY29tcGxldGlvbi5jCisrKyBiL25vcm1h
bC9jb21wbGV0aW9uLmMKQEAgLTEsNyArMSw3IEBACiAvKiBjb21wbGV0aW9uLmMgLSBjb21wbGV0
ZSBhIGNvbW1hbmQsIGEgZGlzaywgYSBwYXJ0aXRpb24gb3IgYSBmaWxlICovCiAvKgogICogIEdS
VUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDE5OTks
MjAwMCwyMDAxLDIwMDIsMjAwMywyMDA0LDIwMDUsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZv
dW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDE5OTksMjAwMCwyMDAxLDIwMDIsMjAw
MywyMDA0LDIwMDUsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5j
LgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0
IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFs
IFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvbm9ybWFsL2RhdGV0
aW1lLmMgYi9ub3JtYWwvZGF0ZXRpbWUuYwppbmRleCAyNzJiNzE2Li42ODc5OTZhIDEwMDY0NAot
LS0gYS9ub3JtYWwvZGF0ZXRpbWUuYworKysgYi9ub3JtYWwvZGF0ZXRpbWUuYwpAQCAtMSw3ICsx
LDcgQEAKIC8qIGRhdGV0aW1lLmMgLSBNb2R1bGUgZm9yIGNvbW1vbiBkYXRldGltZSBmdW5jdGlv
bi4gICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKLSAqICBD
b3B5cmlnaHQgKEMpIDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENv
cHlyaWdodCAoQykgMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAq
CiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQv
b3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJs
aWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL25vcm1hbC9tZW51X2VudHJ5
LmMgYi9ub3JtYWwvbWVudV9lbnRyeS5jCmluZGV4IDZlYzBkNjMuLjNhOWNiMDggMTAwNjQ0Ci0t
LSBhL25vcm1hbC9tZW51X2VudHJ5LmMKKysrIGIvbm9ybWFsL21lbnVfZW50cnkuYwpAQCAtMSw2
ICsxLDYgQEAKIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICog
IENvcHlyaWdodCAoQykgMjAwNSwyMDA2LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0
aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA1LDIwMDYsMjAwNywyMDA4LDIwMDkgIEZy
ZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdh
cmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0
aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBi
eQpkaWZmIC0tZ2l0IGEvbm9ybWFsL21pc2MuYyBiL25vcm1hbC9taXNjLmMKaW5kZXggYmY2Nzdk
Yi4uNDU2ZDUxZCAxMDA2NDQKLS0tIGEvbm9ybWFsL21pc2MuYworKysgYi9ub3JtYWwvbWlzYy5j
CkBAIC0xLDcgKzEsNyBAQAogLyogbWlzYy5jIC0gbWlzY2VsbGFuZW91cyBmdW5jdGlvbnMgKi8K
IC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdo
dCAoQykgMjAwNSwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICog
IENvcHlyaWdodCAoQykgMjAwNSwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0
aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3Ry
aWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05V
IEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS90ZXJt
L2VmaS9jb25zb2xlLmMgYi90ZXJtL2VmaS9jb25zb2xlLmMKaW5kZXggMzMyMmI4Zi4uMDllNTAz
NSAxMDA2NDQKLS0tIGEvdGVybS9lZmkvY29uc29sZS5jCisrKyBiL3Rlcm0vZWZpL2NvbnNvbGUu
YwpAQCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxv
YWRlcgotICogIENvcHlyaWdodCAoQykgMjAwNiwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91
bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAwNiwyMDA3LDIwMDgsMjAwOSAgRnJl
ZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2Fy
ZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRo
ZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5
CmRpZmYgLS1naXQgYS90ZXJtL2kzODYvcGMvYXRfa2V5Ym9hcmQuYyBiL3Rlcm0vaTM4Ni9wYy9h
dF9rZXlib2FyZC5jCmluZGV4IDBiMmEwNmQuLjIyZTI2YzIgMTAwNjQ0Ci0tLSBhL3Rlcm0vaTM4
Ni9wYy9hdF9rZXlib2FyZC5jCisrKyBiL3Rlcm0vaTM4Ni9wYy9hdF9rZXlib2FyZC5jCkBAIC0x
LDYgKzEsNiBAQAogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0g
KiAgQ29weXJpZ2h0IChDKSAyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5j
LgorICogIENvcHlyaWdodCAoQykgMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRh
dGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0
cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdO
VSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvdGVy
bS9pMzg2L3BjL2NvbnNvbGUuYyBiL3Rlcm0vaTM4Ni9wYy9jb25zb2xlLmMKaW5kZXggYzg4MDU5
NS4uYjMzYjU5YSAxMDA2NDQKLS0tIGEvdGVybS9pMzg2L3BjL2NvbnNvbGUuYworKysgYi90ZXJt
L2kzODYvcGMvY29uc29sZS5jCkBAIC0xLDYgKzEsNiBAQAogLyoKICAqICBHUlVCICAtLSAgR1Jh
bmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDAyLDIwMDMsMjAwNSwy
MDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAo
QykgMjAwMiwyMDAzLDIwMDUsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlv
biwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmli
dXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBH
ZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvdGVybS9p
Mzg2L3BjL3NlcmlhbC5jIGIvdGVybS9pMzg2L3BjL3NlcmlhbC5jCmluZGV4IGVjNGQ2MTUuLjJm
ZWYyNmYgMTAwNjQ0Ci0tLSBhL3Rlcm0vaTM4Ni9wYy9zZXJpYWwuYworKysgYi90ZXJtL2kzODYv
cGMvc2VyaWFsLmMKQEAgLTEsNiArMSw2IEBACiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlm
aWVkIEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDAsMjAwMSwyMDAyLDIwMDMsMjAw
NCwyMDA1LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29w
eXJpZ2h0IChDKSAyMDAwLDIwMDEsMjAwMiwyMDAzLDIwMDQsMjAwNSwyMDA3LDIwMDgsMjAwOSAg
RnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0
d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVy
IHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVk
IGJ5CmRpZmYgLS1naXQgYS90ZXJtL2kzODYvcGMvdmdhX3RleHQuYyBiL3Rlcm0vaTM4Ni9wYy92
Z2FfdGV4dC5jCmluZGV4IDE3MGY3NGQuLjc2OGYzYjggMTAwNjQ0Ci0tLSBhL3Rlcm0vaTM4Ni9w
Yy92Z2FfdGV4dC5jCisrKyBiL3Rlcm0vaTM4Ni9wYy92Z2FfdGV4dC5jCkBAIC0xLDYgKzEsNiBA
QAogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAgQ29weXJp
Z2h0IChDKSAyMDA3LCAyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBD
b3B5cmlnaHQgKEMpIDIwMDcsIDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJ
bmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUg
aXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVy
YWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS90ZXJtL2llZWUx
Mjc1L29mY29uc29sZS5jIGIvdGVybS9pZWVlMTI3NS9vZmNvbnNvbGUuYwppbmRleCAwY2MwOTI0
Li43ZGQ3MjE3IDEwMDY0NAotLS0gYS90ZXJtL2llZWUxMjc1L29mY29uc29sZS5jCisrKyBiL3Rl
cm0vaWVlZTEyNzUvb2Zjb25zb2xlLmMKQEAgLTEsNyArMSw3IEBACiAvKiAgb2Zjb25zb2xlLmMg
LS0gT3BlbiBGaXJtd2FyZSBjb25zb2xlIGZvciBHUlVCLiAgKi8KIC8qCiAgKiAgR1JVQiAgLS0g
IEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwMywyMDA0LDIw
MDUsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmln
aHQgKEMpIDIwMDMsMjAwNCwyMDA1LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5k
YXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlz
dHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBH
TlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL3Rl
cm0vdGVybWluZm8uYyBiL3Rlcm0vdGVybWluZm8uYwppbmRleCBmMThiZTllLi4zYThlM2ZjIDEw
MDY0NAotLS0gYS90ZXJtL3Rlcm1pbmZvLmMKKysrIGIvdGVybS90ZXJtaW5mby5jCkBAIC0xLDcg
KzEsNyBAQAogLyogdGVybWluZm8uYyAtIHNpbXBsZSB0ZXJtaW5mbyBtb2R1bGUgKi8KIC8qCiAg
KiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykg
MjAwMywyMDA0LDIwMDUsMjAwNyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAg
Q29weXJpZ2h0IChDKSAyMDAzLDIwMDQsMjAwNSwyMDA3LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91
bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVk
aXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhl
IEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEv
dXRpbC9jb25zb2xlLmMgYi91dGlsL2NvbnNvbGUuYwppbmRleCA3MGIwNDQwLi5hMTM4NTVjIDEw
MDY0NAotLS0gYS91dGlsL2NvbnNvbGUuYworKysgYi91dGlsL2NvbnNvbGUuYwpAQCAtMSw3ICsx
LDcgQEAKIC8qICBjb25zb2xlLmMgLS0gTmN1cnNlcyBjb25zb2xlIGZvciBHUlVCLiAgKi8KIC8q
CiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAo
QykgMjAwMywyMDA1LDIwMDcsMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisg
KiAgQ29weXJpZ2h0IChDKSAyMDAzLDIwMDUsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUg
Rm91bmRhdGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4g
cmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2Yg
dGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0
IGEvdXRpbC9lbGYvZ3J1Yi1ta2ltYWdlLmMgYi91dGlsL2VsZi9ncnViLW1raW1hZ2UuYwppbmRl
eCBmODQxMDM1Li4zM2M4MmY3IDEwMDY0NAotLS0gYS91dGlsL2VsZi9ncnViLW1raW1hZ2UuYwor
KysgYi91dGlsL2VsZi9ncnViLW1raW1hZ2UuYwpAQCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JV
QiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwNCwy
MDA1LDIwMDYsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBD
b3B5cmlnaHQgKEMpIDIwMDQsMjAwNSwyMDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJl
IEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2Fu
IHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9m
IHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdp
dCBhL3V0aWwvZ3J1Yi1lbXUuYyBiL3V0aWwvZ3J1Yi1lbXUuYwppbmRleCBhZGRiYzA4Li41ZmRi
MTZjIDEwMDY0NAotLS0gYS91dGlsL2dydWItZW11LmMKKysrIGIvdXRpbC9ncnViLWVtdS5jCkBA
IC0xLDYgKzEsNiBAQAogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVy
Ci0gKiAgQ29weXJpZ2h0IChDKSAyMDAzLDIwMDQsMjAwNSwyMDA2LDIwMDcsMjAwOCAgRnJlZSBT
b2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDAzLDIwMDQsMjAw
NSwyMDA2LDIwMDcsMjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAq
CiAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQv
b3IgbW9kaWZ5CiAgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJs
aWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta2NvbmZp
Zy5pbiBiL3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbgppbmRleCAxMDY0NzYzLi41NjNmODcyIDEwMDY0
NAotLS0gYS91dGlsL2dydWItbWtjb25maWcuaW4KKysrIGIvdXRpbC9ncnViLW1rY29uZmlnLmlu
CkBAIC0xLDcgKzEsNyBAQAogIyEgL2Jpbi9zaCAtZQogCiAjIEdlbmVyYXRlIGdydWIuY2ZnIGJ5
IGluc3BlY3RpbmcgL2Jvb3QgY29udGVudHMuCi0jIENvcHlyaWdodCAoQykgMjAwNiwyMDA3LDIw
MDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorIyBDb3B5cmlnaHQgKEMpIDIwMDYs
MjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogIwogIyBHUlVC
IGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkK
ICMgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBh
cyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi5kLzMwX29zLXByb2Jlci5pbiBi
L3V0aWwvZ3J1Yi5kLzMwX29zLXByb2Jlci5pbgppbmRleCBhMTQ1Mjc3Li4wM2I0ZGM1IDEwMDY0
NAotLS0gYS91dGlsL2dydWIuZC8zMF9vcy1wcm9iZXIuaW4KKysrIGIvdXRpbC9ncnViLmQvMzBf
b3MtcHJvYmVyLmluCkBAIC0xLDcgKzEsNyBAQAogIyEgL2Jpbi9zaCAtZQogCiAjIHVwZGF0ZS1n
cnViIGhlbHBlciBzY3JpcHQuCi0jIENvcHlyaWdodCAoQykgMjAwNiwyMDA3LDIwMDggIEZyZWUg
U29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorIyBDb3B5cmlnaHQgKEMpIDIwMDYsMjAwNywyMDA4
LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogIwogIyBHUlVCIGlzIGZyZWUg
c29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICMgaXQgdW5k
ZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNo
ZWQgYnkKZGlmZiAtLWdpdCBhL3V0aWwvaG9zdGZzLmMgYi91dGlsL2hvc3Rmcy5jCmluZGV4IGRl
M2JjZDYuLjdkMTU2ZWMgMTAwNjQ0Ci0tLSBhL3V0aWwvaG9zdGZzLmMKKysrIGIvdXRpbC9ob3N0
ZnMuYwpAQCAtMSw3ICsxLDcgQEAKIC8qIGhvc3Rmcy5jIC0gRHVtbXkgZmlsZXN5c3RlbSB0byBw
cm92aWRlIGFjY2VzcyB0byB0aGUgaG9zdHMgZmlsZXN5c3RlbSAgKi8KIC8qCiAgKiAgR1JVQiAg
LS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwNywyMDA4
ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDcs
MjAwOCwyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KICAqCiAgKiAgR1JVQiBp
cyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAg
KiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBh
cyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL3V0aWwvaTM4Ni9wYy9ncnViLWluc3RhbGwuaW4g
Yi91dGlsL2kzODYvcGMvZ3J1Yi1pbnN0YWxsLmluCmluZGV4IGU0NzI0ZjkuLmQ4MTdhMTcgMTAw
NjQ0Ci0tLSBhL3V0aWwvaTM4Ni9wYy9ncnViLWluc3RhbGwuaW4KKysrIGIvdXRpbC9pMzg2L3Bj
L2dydWItaW5zdGFsbC5pbgpAQCAtMSw3ICsxLDcgQEAKICMhIC9iaW4vc2gKIAogIyBJbnN0YWxs
IEdSVUIgb24geW91ciBkcml2ZS4KLSMgQ29weXJpZ2h0IChDKSAxOTk5LDIwMDAsMjAwMSwyMDAy
LDIwMDMsMjAwNCwyMDA1LDIwMDYsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24s
IEluYy4KKyMgQ29weXJpZ2h0IChDKSAxOTk5LDIwMDAsMjAwMSwyMDAyLDIwMDMsMjAwNCwyMDA1
LDIwMDYsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogIwog
IyBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBt
b2RpZnkKICMgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGlj
ZW5zZSBhcyBwdWJsaXNoZWQgYnkKZGlmZiAtLWdpdCBhL3V0aWwvaTM4Ni9wYy9ncnViLW1rcmVz
Y3VlLmluIGIvdXRpbC9pMzg2L3BjL2dydWItbWtyZXNjdWUuaW4KaW5kZXggZGE5Mzc3Ni4uZTcy
ZDc1ZCAxMDA2NDQKLS0tIGEvdXRpbC9pMzg2L3BjL2dydWItbWtyZXNjdWUuaW4KKysrIGIvdXRp
bC9pMzg2L3BjL2dydWItbWtyZXNjdWUuaW4KQEAgLTEsNyArMSw3IEBACiAjISAvYmluL3NoIC1l
CiAKICMgTWFrZSBHUlVCIHJlc2N1ZSBpbWFnZQotIyBDb3B5cmlnaHQgKEMpIDE5OTksMjAwMCwy
MDAxLDIwMDIsMjAwMywyMDA0LDIwMDUsMjAwNiwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91
bmRhdGlvbiwgSW5jLgorIyBDb3B5cmlnaHQgKEMpIDE5OTksMjAwMCwyMDAxLDIwMDIsMjAwMywy
MDA0LDIwMDUsMjAwNiwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJ
bmMuCiAjCiAjIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQg
YW5kL29yIG1vZGlmeQogIyBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1
YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvdXRpbC9pMzg2L3BjL2dy
dWItc2V0dXAuYyBiL3V0aWwvaTM4Ni9wYy9ncnViLXNldHVwLmMKaW5kZXggMTQyMTI5Ny4uZGY0
ZTUxYiAxMDA2NDQKLS0tIGEvdXRpbC9pMzg2L3BjL2dydWItc2V0dXAuYworKysgYi91dGlsL2kz
ODYvcGMvZ3J1Yi1zZXR1cC5jCkBAIC0xLDcgKzEsNyBAQAogLyogZ3J1Yi1zZXR1cC5jIC0gbWFr
ZSBHUlVCIHVzYWJsZSAqLwogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9h
ZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAxOTk5LDIwMDAsMjAwMSwyMDAyLDIwMDMsMjAwNCwyMDA1
LDIwMDYsMjAwNywyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5
cmlnaHQgKEMpIDE5OTksMjAwMCwyMDAxLDIwMDIsMjAwMywyMDA0LDIwMDUsMjAwNiwyMDA3LDIw
MDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMg
ZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICog
IGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMg
cHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS91dGlsL2x2bS5jIGIvdXRpbC9sdm0uYwppbmRleCBl
ZGQzMWIwLi43ZTNmMjcwIDEwMDY0NAotLS0gYS91dGlsL2x2bS5jCisrKyBiL3V0aWwvbHZtLmMK
QEAgLTEsNyArMSw3IEBACiAvKiBsdm0uYyAtIExWTSBzdXBwb3J0IGZvciBHUlVCIHV0aWxzLiAg
Ki8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHly
aWdodCAoQykgMjAwNiwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgor
ICogIENvcHlyaWdodCAoQykgMjAwNiwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3Vu
ZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRp
c3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUg
R05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS91
dGlsL3JhaWQuYyBiL3V0aWwvcmFpZC5jCmluZGV4IGFkNmU0MDcuLjk5MjZmZjQgMTAwNjQ0Ci0t
LSBhL3V0aWwvcmFpZC5jCisrKyBiL3V0aWwvcmFpZC5jCkBAIC0xLDcgKzEsNyBAQAogLyogcmFp
ZC5jIC0gUkFJRCBzdXBwb3J0IGZvciBHUlVCIHV0aWxzLiAgKi8KIC8qCiAgKiAgR1JVQiAgLS0g
IEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwNiwyMDA3LDIw
MDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAw
NiwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICog
IEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1v
ZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExp
Y2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS91dGlsL3VzYi5jIGIvdXRpbC91c2Iu
YwppbmRleCA3NDRhZDg2Li4zYjQyMDRhIDEwMDY0NAotLS0gYS91dGlsL3VzYi5jCisrKyBiL3V0
aWwvdXNiLmMKQEAgLTEsNyArMSw3IEBACiAvKiAgdXNiLmMgLS0gbGlidXNiIFVTQiBzdXBwb3J0
IGZvciBHUlVCLiAgKi8KIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRl
cgotICogIENvcHlyaWdodCAoQykgMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMu
CisgKiAgQ29weXJpZ2h0IChDKSAyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwg
SW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRl
IGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5l
cmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvdmlkZW8vcmVh
ZGVycy9qcGVnLmMgYi92aWRlby9yZWFkZXJzL2pwZWcuYwppbmRleCA0NWE1NGM0Li4wMjRkNWUz
IDEwMDY0NAotLS0gYS92aWRlby9yZWFkZXJzL2pwZWcuYworKysgYi92aWRlby9yZWFkZXJzL2pw
ZWcuYwpAQCAtMSw2ICsxLDYgQEAKIC8qCiAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9v
dGxvYWRlcgotICogIENvcHlyaWdodCAoQykgMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9u
LCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRh
dGlvbiwgSW5jLgogICoKICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0
cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdO
VSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpkaWZmIC0tZ2l0IGEvdmlk
ZW8vcmVhZGVycy9wbmcuYyBiL3ZpZGVvL3JlYWRlcnMvcG5nLmMKaW5kZXggZjkyNDdiMS4uNTc1
ZjEzMSAxMDA2NDQKLS0tIGEvdmlkZW8vcmVhZGVycy9wbmcuYworKysgYi92aWRlby9yZWFkZXJz
L3BuZy5jCkBAIC0xLDYgKzEsNiBAQAogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBC
b290bG9hZGVyCi0gKiAgQ29weXJpZ2h0IChDKSAyMDA4ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRp
b24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3Vu
ZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRp
c3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUg
R05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CmRpZmYgLS1naXQgYS92
aWRlby9yZWFkZXJzL3RnYS5jIGIvdmlkZW8vcmVhZGVycy90Z2EuYwppbmRleCBjZGFhN2RkLi40
ZDExNzY2IDEwMDY0NAotLS0gYS92aWRlby9yZWFkZXJzL3RnYS5jCisrKyBiL3ZpZGVvL3JlYWRl
cnMvdGdhLmMKQEAgLTEsNiArMSw2IEBACiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVk
IEJvb3Rsb2FkZXIKLSAqICBDb3B5cmlnaHQgKEMpIDIwMDYsMjAwNyAgRnJlZSBTb2Z0d2FyZSBG
b3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDA2LDIwMDcsMjAwOSAgRnJlZSBT
b2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCiAgKgogICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTog
eW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogICogIGl0IHVuZGVyIHRoZSB0
ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5Cg==
--0015174c3d62525f29046919ecc8--


