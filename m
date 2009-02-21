Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LakTV-0003hr-KE
	for mharc-grub-devel@gnu.org; Sat, 21 Feb 2009 00:32:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LakTT-0003hZ-F2
	for grub-devel@gnu.org; Sat, 21 Feb 2009 00:32:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LakTS-0003hJ-RR
	for grub-devel@gnu.org; Sat, 21 Feb 2009 00:32:27 -0500
Received: from [199.232.76.173] (port=39001 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LakTS-0003hD-Is
	for grub-devel@gnu.org; Sat, 21 Feb 2009 00:32:26 -0500
Received: from wa-out-1112.google.com ([209.85.146.181]:51598)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LakTR-00051G-UN
	for grub-devel@gnu.org; Sat, 21 Feb 2009 00:32:26 -0500
Received: by wa-out-1112.google.com with SMTP id k17so646257waf.26
	for <grub-devel@gnu.org>; Fri, 20 Feb 2009 21:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=hT51uiozNhHxdyausWkut+VXahB+8iEGUC6RWK+g00g=;
	b=yCu1vuOyL6ZwUWLaa7ax+riupVjGxWsg5eZ1jKuwtSDfl18O82y+mrwDHuyAf8hpgh
	yrXwX4RaSiIN3VRyUejwr1lpj3wPOUrwgvCpiQVejRXxrrJbGcjsrTsMdxrBADJlokpe
	eoVIvaZ9x+h2QW7AnRk/1zOWXVUgKmX6Wo8IY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Uc7a4a+B0gWvm8DNQmvMoq3BwPAZyXk9btzgsANsaX7csP1Z1TDyzIXBCxN/vYsf/O
	LZWQCwHuITj04SADUa3BaSRXcbJD0J8xQmcajenXjosmrkKDwU/opFfvKUPnCGvOl9OL
	1D16YNq+GdRDj8Zaf2f5MDSzVIt1n2hjL6uM4=
MIME-Version: 1.0
Received: by 10.115.91.11 with SMTP id t11mr685932wal.112.1235194344080; Fri, 
	20 Feb 2009 21:32:24 -0800 (PST)
In-Reply-To: <72845EBE-2E56-454F-9547-8C16A59A9C99@mac.com>
References: <ca0f59980902190712r60cc224al8b4c8408ac6f9105@mail.gmail.com>
	<48f46e890902200628w20025ec0tc680f64d3e7568b@mail.gmail.com>
	<72845EBE-2E56-454F-9547-8C16A59A9C99@mac.com>
Date: Sat, 21 Feb 2009 16:32:23 +1100
Message-ID: <48f46e890902202132o74b7451dk2757b7532eb938fc@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=00163646d50c1b875e0463671844
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] bug fix for x86_64 efi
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
X-List-Received-Date: Sat, 21 Feb 2009 05:32:27 -0000

--00163646d50c1b875e0463671844
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

I am just  a  grub.efi user/tester/enthusiast.


I don't know the Xserve but some previous reports in this list of people
getting grub.efi to boot on Xserve, and if so it will boot hd/usb linux on
other Apple intel Macs with varying results .


There are some  grub.efi 64/32 bit test packages on ubuntuforums  that you
might try (include the patch) . Xserve results would be interesting.


grub2 EFI boot loader internal/external
booting<http://ubuntuforums.org/showthread.php?t=995704>


On Sat, Feb 21, 2009 at 3:16 AM, Drew Rosen <drewsta@mac.com> wrote:

> Hi Peter / phcoder / all other grub gurus,
> I've joined the grub-devel mail list while attempting to get MacIntel
> Xserves to boot linux. I work with a 3d Movie Effects company that has 25
> MacIntel Xserves that are becoming close to as useful as paperweights
> because they can't run Maya at 64bit for rendering. (and we can't repurpose
> them as linux servers).
>
> Any chance we can help test this patch in an xserve environment, and/or do
> you have any ideas that would help us?
>
> Here's the most discouraging info I've received in my research to date:
>
> The Xserve does not have BIOS compatibility, and so you'll need to boot
> through EFI. The Apple EFI implementation will not boot directly off ISO9660
> media, so you'll need to find a way to get to the EFI console. You'll need a
> kernel configured with EFI support. There's no especially sensible way to
> get a working framebuffer on this hardware, so you'll need to work out what
> arguments need to be passed to your distribution's installer in order to get
> it to run over the serial port. elilo or grub-efi should be able to boot the
> kernel and initramfs.
>
> I've been catologing my research at:
> http://drewsta.com/xserve.html
>
> Thanks!
>
> Drew
>
>
>
> On Feb 20, 2009, at 6:28 AM, Peter Cros wrote:
>
> Tested the patch applied to rev 1996 for grub.efi 64 bit and 32 bit, on
> Imac81 (4GB ram), MacBookPro41 (4GB and 2GB ram)  MacBook21 (i386)
> with Macosx 10.4 10.5, ubuntu810.
> All good.
>
> 64bit Macs have other ongoing EFI problems with linux kernel initializtion
> and keyboard.
>
>
> On Fri, Feb 20, 2009 at 2:12 AM, Bean <bean123ch@gmail.com> wrote:
>
>> Hi,
>>
>> This patch contains several important update for x86_64 efi:
>>
>> 1, Support memory larger than 2G.
>> 2, Fix a bug in efi_call_6 that could cause chainloadering osx to fail.
>> 3, Improve the method to detect frame buffer address and line length
>> in linux loader.
>>
>> 2009-02-19  Bean  <bean123ch@gmail.com>
>>
>>        * configure.ac: Check for -mcmodel=large in x86_64 target.
>>
>>        * include/grub/efi/api.h (efi_call_10): New macro.
>>        (efi_wrap_10): New function.
>>
>>        * include/grub/efi/pe32.h (GRUB_PE32_REL_BASE_HIGH): New macro.
>>        (GRUB_PE32_REL_BASED_HIGH): Likewise.
>>        (GRUB_PE32_REL_BASED_LOW): Likewise.
>>        (GRUB_PE32_REL_BASED_HIGHLOW): Likewise.
>>        (GRUB_PE32_REL_BASED_HIGHADJ): Likewise.
>>        (GRUB_PE32_REL_BASED_MIPS_JMPADDR): Likewise.
>>        (GRUB_PE32_REL_BASED_SECTION): Likewise.
>>        (GRUB_PE32_REL_BASED_REL): Likewise.
>>        (GRUB_PE32_REL_BASED_IA64_IMM64): Likewise.
>>        (GRUB_PE32_REL_BASED_DIR64): Likewise.
>>        (GRUB_PE32_REL_BASED_HIGH3ADJ): Likewise.
>>
>>        * kern/x86_64/dl.c (grub_arch_dl_relocate_symbols): Fixed
>> relocation
>>        issue.
>>
>>        * kern/x86_64/efi/callwrap.S (efi_wrap_6): Bug fix.
>>        (efi_wrap_10): New function.
>>
>>        * kern/x86_64/efi/startup.S (codestart): Use relative addressing.
>>
>>        * loader/efi/appleloader.c (devpath_5): Add support for late 2008
>>        MB/MBP model (NV chipset).
>>        (devdata_devs): Add devpath_5 to the list.
>>
>>        * load/i386/efi/linux.c (video_base): Remove variable.
>>        (RGB_MASK): New macro.
>>        (RGB_MAGIC): Likewise.
>>        (LINE_MIN): Likewise.
>>        (LINE_MAX): Likewise.
>>        (FBTEST_STEP): Likewise.
>>        (FBTEST_COUNT): Likewise.
>>        (fb_list): New variable.
>>        (grub_find_video_card): Remove function.
>>        (find_framebuf): New function.
>>        (grub_linux_setup_video): Use find_framebuf to get frame buffer and
>>        line length.
>>
>>        * util/i386/efi/grub-mkimage.c (grub_reloc_section): Fix relocation
>>        problem for x86_64.
>>
>> --
>> Bean
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>
>
> --
> Cros (pxw)
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


-- 
Cros (pxw)

--00163646d50c1b875e0463671844
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 17.0px Helvetica">I am j=
ust&nbsp; a&nbsp; grub.efi user/tester/enthusiast.</p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 17.0px Helvetica; min-he=
ight: 20.0px"><br></p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 17.0px Helvetica">I don&=
#39;t know the Xserve but some previous reports in this list of people gett=
ing grub.efi to boot on Xserve, and if so it will boot hd/usb linux on othe=
r Apple intel Macs with varying results .</p>

<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 17.0px Helvetica; min-he=
ight: 20.0px"><br></p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 17.0px Helvetica">There =
are some&nbsp; grub.efi 64/32 bit test packages on ubuntuforums &nbsp;that =
you might try (include the patch) . Xserve results would be interesting.</p=
>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 17.0px Helvetica; min-he=
ight: 20.0px"><br></p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 17.0px Helvetica"><a hre=
f=3D"http://ubuntuforums.org/showthread.php?t=3D995704">grub2 EFI boot load=
er internal/external booting</a></p><div><span class=3D"Apple-style-span" s=
tyle=3D"font-family: Helvetica; font-size: 17px;"><br>
</span></div><br><div class=3D"gmail_quote">On Sat, Feb 21, 2009 at 3:16 AM=
, Drew Rosen <span dir=3D"ltr">&lt;<a href=3D"mailto:drewsta@mac.com">drews=
ta@mac.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;">
<div style=3D"word-wrap:break-word">Hi Peter / phcoder / all other grub gur=
us,<div><br></div><div>I&#39;ve joined the grub-devel mail list while attem=
pting to get MacIntel Xserves to boot linux. I work with a 3d Movie Effects=
 company that has 25 MacIntel Xserves that are becoming close to as useful =
as paperweights because they can&#39;t run Maya at 64bit for rendering. (an=
d we can&#39;t repurpose them as linux servers).</div>
<div><br></div><div>Any chance we can help test this patch in an xserve env=
ironment, and/or do you have any ideas that would help us?&nbsp;</div><div>=
<br></div><div>Here&#39;s the most discouraging info I&#39;ve received in m=
y research to date:</div>
<div><br></div><div>The Xserve does not have BIOS compatibility, and so you=
&#39;ll need to boot through EFI. The Apple EFI implementation will not boo=
t directly off ISO9660 media, so you&#39;ll need to find a way to get to th=
e EFI console. You&#39;ll need a kernel configured with EFI support. There&=
#39;s no especially sensible way to get a working framebuffer on this hardw=
are, so you&#39;ll need to work out what arguments need to be passed to you=
r distribution&#39;s installer in order to get it to run over the serial po=
rt. elilo or grub-efi should be able to boot the kernel and initramfs.</div=
>
<div><br></div><div>I&#39;ve been catologing my research at:</div><div><a h=
ref=3D"http://drewsta.com/xserve.html" target=3D"_blank">http://drewsta.com=
/xserve.html</a></div><div><br></div><div>Thanks!</div><div><br></div><font=
 color=3D"#888888"><div>
Drew</div></font><div><div></div><div class=3D"Wj3C7c"><div><br></div><div>=
<br></div><div><br></div><div><div><div>On Feb 20, 2009, at 6:28 AM, Peter =
Cros wrote:</div><br><blockquote type=3D"cite"><div>Tested the patch applie=
d to rev 1996 for grub.efi 64 bit and 32 bit, on Imac81 (4GB ram), MacBookP=
ro41 (4GB and 2GB ram) &nbsp;MacBook21 (i386)</div>
<div>with Macosx 10.4 10.5, ubuntu810.</div><div>All good.</div><div><br> <=
/div><div>64bit Macs have other ongoing EFI problems with linux kernel init=
ializtion and keyboard.</div><div><br></div><br><div class=3D"gmail_quote">
On Fri, Feb 20, 2009 at 2:12 AM, Bean <span dir=3D"ltr">&lt;<a href=3D"mail=
to:bean123ch@gmail.com" target=3D"_blank">bean123ch@gmail.com</a>&gt;</span=
> wrote:<br> <blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;b=
order-left:1px #ccc solid;padding-left:1ex">
Hi,<br> <br> This patch contains several important update for x86_64 efi:<b=
r> <br> 1, Support memory larger than 2G.<br> 2, Fix a bug in efi_call_6 th=
at could cause chainloadering osx to fail.<br> 3, Improve the method to det=
ect frame buffer address and line length<br>
 in linux loader.<br> <br> 2009-02-19 &nbsp;Bean &nbsp;&lt;<a href=3D"mailt=
o:bean123ch@gmail.com" target=3D"_blank">bean123ch@gmail.com</a>&gt;<br> <b=
r> &nbsp; &nbsp; &nbsp; &nbsp;* <a href=3D"http://configure.ac" target=3D"_=
blank">configure.ac</a>: Check for -mcmodel=3Dlarge in x86_64 target.<br>
 <br> &nbsp; &nbsp; &nbsp; &nbsp;* include/grub/efi/api.h (efi_call_10): Ne=
w macro.<br> &nbsp; &nbsp; &nbsp; &nbsp;(efi_wrap_10): New function.<br> <b=
r> &nbsp; &nbsp; &nbsp; &nbsp;* include/grub/efi/pe32.h (GRUB_PE32_REL_BASE=
_HIGH): New macro.<br> &nbsp; &nbsp; &nbsp; &nbsp;(GRUB_PE32_REL_BASED_HIGH=
): Likewise.<br>
 &nbsp; &nbsp; &nbsp; &nbsp;(GRUB_PE32_REL_BASED_LOW): Likewise.<br> &nbsp;=
 &nbsp; &nbsp; &nbsp;(GRUB_PE32_REL_BASED_HIGHLOW): Likewise.<br> &nbsp; &n=
bsp; &nbsp; &nbsp;(GRUB_PE32_REL_BASED_HIGHADJ): Likewise.<br> &nbsp; &nbsp=
; &nbsp; &nbsp;(GRUB_PE32_REL_BASED_MIPS_JMPADDR): Likewise.<br> &nbsp; &nb=
sp; &nbsp; &nbsp;(GRUB_PE32_REL_BASED_SECTION): Likewise.<br>
 &nbsp; &nbsp; &nbsp; &nbsp;(GRUB_PE32_REL_BASED_REL): Likewise.<br> &nbsp;=
 &nbsp; &nbsp; &nbsp;(GRUB_PE32_REL_BASED_IA64_IMM64): Likewise.<br> &nbsp;=
 &nbsp; &nbsp; &nbsp;(GRUB_PE32_REL_BASED_DIR64): Likewise.<br> &nbsp; &nbs=
p; &nbsp; &nbsp;(GRUB_PE32_REL_BASED_HIGH3ADJ): Likewise.<br> <br> &nbsp; &=
nbsp; &nbsp; &nbsp;* kern/x86_64/dl.c (grub_arch_dl_relocate_symbols): Fixe=
d relocation<br>
 &nbsp; &nbsp; &nbsp; &nbsp;issue.<br> <br> &nbsp; &nbsp; &nbsp; &nbsp;* ke=
rn/x86_64/efi/callwrap.S (efi_wrap_6): Bug fix.<br> &nbsp; &nbsp; &nbsp; &n=
bsp;(efi_wrap_10): New function.<br> <br> &nbsp; &nbsp; &nbsp; &nbsp;* kern=
/x86_64/efi/startup.S (codestart): Use relative addressing.<br> <br> &nbsp;=
 &nbsp; &nbsp; &nbsp;* loader/efi/appleloader.c (devpath_5): Add support fo=
r late 2008<br>
 &nbsp; &nbsp; &nbsp; &nbsp;MB/MBP model (NV chipset).<br> &nbsp; &nbsp; &n=
bsp; &nbsp;(devdata_devs): Add devpath_5 to the list.<br> <br> &nbsp; &nbsp=
; &nbsp; &nbsp;* load/i386/efi/linux.c (video_base): Remove variable.<br> &=
nbsp; &nbsp; &nbsp; &nbsp;(RGB_MASK): New macro.<br> &nbsp; &nbsp; &nbsp; &=
nbsp;(RGB_MAGIC): Likewise.<br>
 &nbsp; &nbsp; &nbsp; &nbsp;(LINE_MIN): Likewise.<br> &nbsp; &nbsp; &nbsp; =
&nbsp;(LINE_MAX): Likewise.<br> &nbsp; &nbsp; &nbsp; &nbsp;(FBTEST_STEP): L=
ikewise.<br> &nbsp; &nbsp; &nbsp; &nbsp;(FBTEST_COUNT): Likewise.<br> &nbsp=
; &nbsp; &nbsp; &nbsp;(fb_list): New variable.<br> &nbsp; &nbsp; &nbsp; &nb=
sp;(grub_find_video_card): Remove function.<br>
 &nbsp; &nbsp; &nbsp; &nbsp;(find_framebuf): New function.<br> &nbsp; &nbsp=
; &nbsp; &nbsp;(grub_linux_setup_video): Use find_framebuf to get frame buf=
fer and<br> &nbsp; &nbsp; &nbsp; &nbsp;line length.<br> <br> &nbsp; &nbsp; =
&nbsp; &nbsp;* util/i386/efi/grub-mkimage.c (grub_reloc_section): Fix reloc=
ation<br>
 &nbsp; &nbsp; &nbsp; &nbsp;problem for x86_64.<br> <br> --<br> <font color=
=3D"#888888">Bean<br> </font><br>__________________________________________=
_____<br> Grub-devel mailing list<br> <a href=3D"mailto:Grub-devel@gnu.org"=
 target=3D"_blank">Grub-devel@gnu.org</a><br>
 <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br> <br></blockqu=
ote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<br><br><br> _________=
______________________________________<br>
Grub-devel mailing list<br><a href=3D"mailto:Grub-devel@gnu.org" target=3D"=
_blank">Grub-devel@gnu.org</a><br><a href=3D"http://lists.gnu.org/mailman/l=
istinfo/grub-devel" target=3D"_blank">http://lists.gnu.org/mailman/listinfo=
/grub-devel</a><br>
</blockquote></div><br></div></div></div></div><br>________________________=
_______________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<br><br><=
br>

--00163646d50c1b875e0463671844--


