Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lb6Ly-0000bZ-O8
	for mharc-grub-devel@gnu.org; Sat, 21 Feb 2009 23:54:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lb6Lw-0000bU-H1
	for grub-devel@gnu.org; Sat, 21 Feb 2009 23:54:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lb6Lu-0000b3-S6
	for grub-devel@gnu.org; Sat, 21 Feb 2009 23:54:07 -0500
Received: from [199.232.76.173] (port=46859 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lb6Lu-0000b0-MF
	for grub-devel@gnu.org; Sat, 21 Feb 2009 23:54:06 -0500
Received: from wf-out-1314.google.com ([209.85.200.175]:28857)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1Lb6Lt-0000co-Pp
	for grub-devel@gnu.org; Sat, 21 Feb 2009 23:54:06 -0500
Received: by wf-out-1314.google.com with SMTP id 28so1635235wfc.24
	for <grub-devel@gnu.org>; Sat, 21 Feb 2009 20:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=9BTOxHoTHiYekCS6vAMcBNyXpPkPZ2oOVGGoTkMLg6A=;
	b=dIv/ILKGo8Jo1DFb895w0wINTY5u2nGC6lfWbDEfWq4inEqjkNZTbvqP12oGKVDK/u
	OFcR5ScqdFhK11jt/kHxg2osnJlhfZxGmPv3QZ/i77ox9DjUryyQyZ1JuaxX0YjdXDSv
	ODaqNHImI2Ndz6c1IHe8s47Gi358TesFv2fjg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=hPhK+7PgEG6nz4ifdLw+ZPbWV14CC+mwZYP/3hoj42wYCHoko/ASD/Ym/fYi9HH/fZ
	xSZmYZltWRv8Eel7lAsZZICl4xLIvlBBLGb/GQuTD2jekbnrJh26otn3jtKqh5OwcnQi
	uOGRuqSB/luN9BHo6JujR0bDrC+VZJHnsUCi4=
MIME-Version: 1.0
Received: by 10.142.238.4 with SMTP id l4mr1272115wfh.242.1235278443852; Sat, 
	21 Feb 2009 20:54:03 -0800 (PST)
In-Reply-To: <71F6312F-7D75-4814-857E-D75862A180C9@mac.com>
References: <ca0f59980902190712r60cc224al8b4c8408ac6f9105@mail.gmail.com>
	<48f46e890902200628w20025ec0tc680f64d3e7568b@mail.gmail.com>
	<72845EBE-2E56-454F-9547-8C16A59A9C99@mac.com>
	<48f46e890902202132o74b7451dk2757b7532eb938fc@mail.gmail.com>
	<71F6312F-7D75-4814-857E-D75862A180C9@mac.com>
Date: Sun, 22 Feb 2009 15:54:03 +1100
Message-ID: <48f46e890902212054x4722b128u3e8727a9f5599b1d@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd2449ad8324604637aac60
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
X-List-Received-Date: Sun, 22 Feb 2009 04:54:09 -0000

--000e0cd2449ad8324604637aac60
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi,

True we don't have any grub.efi Apple intel Xserve hardware tests so far, at
the apple intel ubuntu forum, but the grub-efi test packages there could be
used to test.
Seems you will need to get some current grub.efi test result to point to
problems specific to the Xserve, sufficient to attract help at developer
level.

There are also some graphics limitations (use of framebuffer driver) after
EFI linux booting for other intel macs, might be important for your
application.


On Sun, Feb 22, 2009 at 2:16 PM, Drew Rosen <drewsta@mac.com> wrote:

> Thanks for your interest in helping Peter. At first look, the ubuntu forum
> looks like we're seeing xserver info, but no one using MacIntel Xserve
> hardware to test grub. If you know anyone who could help us push thru what
> is causing the Xserve to not work like the MacIntel Mac Pro Desktops, I'M
> LOOKING FOR THAT PERSON...
> Cheers.
>
>
> On Feb 20, 2009, at 9:32 PM, Peter Cros wrote:
>
> I am just  a  grub.efi user/tester/enthusiast.
>
> I don't know the Xserve but some previous reports in this list of people
> getting grub.efi to boot on Xserve, and if so it will boot hd/usb linux on
> other Apple intel Macs with varying results .
>
> There are some  grub.efi 64/32 bit test packages on ubuntuforums  that you
> might try (include the patch) . Xserve results would be interesting.
>
> grub2 EFI boot loader internal/external booting<http://ubuntuforums.org/showthread.php?t=995704>
>
>
> On Sat, Feb 21, 2009 at 3:16 AM, Drew Rosen <drewsta@mac.com> wrote:
>
>> Hi Peter / phcoder / all other grub gurus,
>> I've joined the grub-devel mail list while attempting to get MacIntel
>> Xserves to boot linux. I work with a 3d Movie Effects company that has 25
>> MacIntel Xserves that are becoming close to as useful as paperweights
>> because they can't run Maya at 64bit for rendering. (and we can't repurpose
>> them as linux servers).
>>
>> Any chance we can help test this patch in an xserve environment, and/or do
>> you have any ideas that would help us?
>>
>> Here's the most discouraging info I've received in my research to date:
>>
>> The Xserve does not have BIOS compatibility, and so you'll need to boot
>> through EFI. The Apple EFI implementation will not boot directly off ISO9660
>> media, so you'll need to find a way to get to the EFI console. You'll need a
>> kernel configured with EFI support. There's no especially sensible way to
>> get a working framebuffer on this hardware, so you'll need to work out what
>> arguments need to be passed to your distribution's installer in order to get
>> it to run over the serial port. elilo or grub-efi should be able to boot the
>> kernel and initramfs.
>>
>> I've been catologing my research at:
>> http://drewsta.com/xserve.html
>>
>> Thanks!
>>
>> Drew
>>
>>
>>
>> On Feb 20, 2009, at 6:28 AM, Peter Cros wrote:
>>
>> Tested the patch applied to rev 1996 for grub.efi 64 bit and 32 bit, on
>> Imac81 (4GB ram), MacBookPro41 (4GB and 2GB ram)  MacBook21 (i386)
>> with Macosx 10.4 10.5, ubuntu810.
>> All good.
>>
>> 64bit Macs have other ongoing EFI problems with linux kernel initializtion
>> and keyboard.
>>
>>
>> On Fri, Feb 20, 2009 at 2:12 AM, Bean <bean123ch@gmail.com> wrote:
>>
>>> Hi,
>>>
>>> This patch contains several important update for x86_64 efi:
>>>
>>> 1, Support memory larger than 2G.
>>> 2, Fix a bug in efi_call_6 that could cause chainloadering osx to fail.
>>> 3, Improve the method to detect frame buffer address and line length
>>> in linux loader.
>>>
>>> 2009-02-19  Bean  <bean123ch@gmail.com>
>>>
>>>        * configure.ac: Check for -mcmodel=large in x86_64 target.
>>>
>>>        * include/grub/efi/api.h (efi_call_10): New macro.
>>>        (efi_wrap_10): New function.
>>>
>>>        * include/grub/efi/pe32.h (GRUB_PE32_REL_BASE_HIGH): New macro.
>>>        (GRUB_PE32_REL_BASED_HIGH): Likewise.
>>>        (GRUB_PE32_REL_BASED_LOW): Likewise.
>>>        (GRUB_PE32_REL_BASED_HIGHLOW): Likewise.
>>>        (GRUB_PE32_REL_BASED_HIGHADJ): Likewise.
>>>        (GRUB_PE32_REL_BASED_MIPS_JMPADDR): Likewise.
>>>        (GRUB_PE32_REL_BASED_SECTION): Likewise.
>>>        (GRUB_PE32_REL_BASED_REL): Likewise.
>>>        (GRUB_PE32_REL_BASED_IA64_IMM64): Likewise.
>>>        (GRUB_PE32_REL_BASED_DIR64): Likewise.
>>>        (GRUB_PE32_REL_BASED_HIGH3ADJ): Likewise.
>>>
>>>        * kern/x86_64/dl.c (grub_arch_dl_relocate_symbols): Fixed
>>> relocation
>>>        issue.
>>>
>>>        * kern/x86_64/efi/callwrap.S (efi_wrap_6): Bug fix.
>>>        (efi_wrap_10): New function.
>>>
>>>        * kern/x86_64/efi/startup.S (codestart): Use relative addressing.
>>>
>>>        * loader/efi/appleloader.c (devpath_5): Add support for late 2008
>>>        MB/MBP model (NV chipset).
>>>        (devdata_devs): Add devpath_5 to the list.
>>>
>>>        * load/i386/efi/linux.c (video_base): Remove variable.
>>>        (RGB_MASK): New macro.
>>>        (RGB_MAGIC): Likewise.
>>>        (LINE_MIN): Likewise.
>>>        (LINE_MAX): Likewise.
>>>        (FBTEST_STEP): Likewise.
>>>        (FBTEST_COUNT): Likewise.
>>>        (fb_list): New variable.
>>>        (grub_find_video_card): Remove function.
>>>        (find_framebuf): New function.
>>>        (grub_linux_setup_video): Use find_framebuf to get frame buffer
>>> and
>>>        line length.
>>>
>>>        * util/i386/efi/grub-mkimage.c (grub_reloc_section): Fix
>>> relocation
>>>        problem for x86_64.
>>>
>>> --
>>> Bean
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>>
>>
>>
>> --
>> Cros (pxw)
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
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

--000e0cd2449ad8324604637aac60
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi, <br><br>True we don&#39;t have any grub.efi Apple intel Xserve hardware=
 tests so far, at the apple intel ubuntu forum, but the grub-efi test packa=
ges there could be used to test. <br>Seems you will need to get some curren=
t grub.efi test result to point to problems specific to the Xserve, suffici=
ent to attract help at developer level. <br>
<br>There are also some graphics limitations (use of framebuffer driver) af=
ter EFI linux booting for other intel macs, might be important for your app=
lication.<br><br><br><div class=3D"gmail_quote">On Sun, Feb 22, 2009 at 2:1=
6 PM, Drew Rosen <span dir=3D"ltr">&lt;<a href=3D"mailto:drewsta@mac.com">d=
rewsta@mac.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div style=3D"">T=
hanks for your interest in helping Peter. At first look, the ubuntu forum l=
ooks like we&#39;re seeing xserver info, but no one using MacIntel Xserve h=
ardware to test grub. If you know anyone who could help us push thru what i=
s causing the Xserve to not work like the MacIntel Mac Pro Desktops, I&#39;=
M LOOKING FOR THAT PERSON...<div>
<br></div><div>Cheers.</div><div><div></div><div class=3D"Wj3C7c"><div><br>=
</div><div><br><div><div>On Feb 20, 2009, at 9:32 PM, Peter Cros wrote:</di=
v><br><blockquote type=3D"cite"><div style=3D"margin: 0px;">I am just&nbsp;=
 a&nbsp; grub.efi user/tester/enthusiast.</div>
<div style=3D"margin: 0px; min-height: 20px;"><br></div><div style=3D"margi=
n: 0px;">I don&#39;t know the Xserve but some previous reports in this list=
 of people getting grub.efi to boot on Xserve, and if so it will boot hd/us=
b linux on other Apple intel Macs with varying results .</div>
<div style=3D"margin: 0px; min-height: 20px;"><br></div><div style=3D"margi=
n: 0px;">There are some&nbsp; grub.efi 64/32 bit test packages on ubuntufor=
ums &nbsp;that you might try (include the patch) . Xserve results would be =
interesting.</div>
<div style=3D"margin: 0px; min-height: 20px;"><br></div><div style=3D"margi=
n: 0px;"><a href=3D"http://ubuntuforums.org/showthread.php?t=3D995704" targ=
et=3D"_blank">grub2 EFI boot loader internal/external booting</a></div><div=
><span style=3D"font-family: Helvetica; font-size: 17px;"><br>
 </span></div><br><div class=3D"gmail_quote">On Sat, Feb 21, 2009 at 3:16 A=
M, Drew Rosen <span dir=3D"ltr">&lt;<a href=3D"mailto:drewsta@mac.com" targ=
et=3D"_blank">drewsta@mac.com</a>&gt;</span> wrote:<br><blockquote class=3D=
"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0=
pt 0pt 0pt 0.8ex; padding-left: 1ex;">
 <div style=3D"">Hi Peter / phcoder / all other grub gurus,<div><br></div><=
div>I&#39;ve joined the grub-devel mail list while attempting to get MacInt=
el Xserves to boot linux. I work with a 3d Movie Effects company that has 2=
5 MacIntel Xserves that are becoming close to as useful as paperweights bec=
ause they can&#39;t run Maya at 64bit for rendering. (and we can&#39;t repu=
rpose them as linux servers).</div>
 <div><br></div><div>Any chance we can help test this patch in an xserve en=
vironment, and/or do you have any ideas that would help us?&nbsp;</div><div=
><br></div><div>Here&#39;s the most discouraging info I&#39;ve received in =
my research to date:</div>
 <div><br></div><div>The Xserve does not have BIOS compatibility, and so yo=
u&#39;ll need to boot through EFI. The Apple EFI implementation will not bo=
ot directly off ISO9660 media, so you&#39;ll need to find a way to get to t=
he EFI console. You&#39;ll need a kernel configured with EFI support. There=
&#39;s no especially sensible way to get a working framebuffer on this hard=
ware, so you&#39;ll need to work out what arguments need to be passed to yo=
ur distribution&#39;s installer in order to get it to run over the serial p=
ort. elilo or grub-efi should be able to boot the kernel and initramfs.</di=
v>
 <div><br></div><div>I&#39;ve been catologing my research at:</div><div><a =
href=3D"http://drewsta.com/xserve.html" target=3D"_blank">http://drewsta.co=
m/xserve.html</a></div><div><br></div><div>Thanks!</div><div><br></div><fon=
t color=3D"#888888"><div>
 Drew</div></font><div><div></div><div><div><br></div><div><br></div><div><=
br></div><div><div><div>On Feb 20, 2009, at 6:28 AM, Peter Cros wrote:</div=
><br><blockquote type=3D"cite"><div>Tested the patch applied to rev 1996 fo=
r grub.efi 64 bit and 32 bit, on Imac81 (4GB ram), MacBookPro41 (4GB and 2G=
B ram) &nbsp;MacBook21 (i386)</div>
 <div>with Macosx 10.4 10.5, ubuntu810.</div><div>All good.</div><div><br> =
</div><div>64bit Macs have other ongoing EFI problems with linux kernel ini=
tializtion and keyboard.</div><div><br></div><br><div class=3D"gmail_quote"=
>
 On Fri, Feb 20, 2009 at 2:12 AM, Bean <span dir=3D"ltr">&lt;<a href=3D"mai=
lto:bean123ch@gmail.com" target=3D"_blank">bean123ch@gmail.com</a>&gt;</spa=
n> wrote:<br> <blockquote class=3D"gmail_quote" style=3D"border-left: 1px s=
olid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
 Hi,<br> <br> This patch contains several important update for x86_64 efi:<=
br> <br> 1, Support memory larger than 2G.<br> 2, Fix a bug in efi_call_6 t=
hat could cause chainloadering osx to fail.<br> 3, Improve the method to de=
tect frame buffer address and line length<br>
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
 Grub-devel mailing list<br><a href=3D"mailto:Grub-devel@gnu.org" target=3D=
"_blank">Grub-devel@gnu.org</a><br><a href=3D"http://lists.gnu.org/mailman/=
listinfo/grub-devel" target=3D"_blank">http://lists.gnu.org/mailman/listinf=
o/grub-devel</a><br>
 </blockquote></div><br></div></div></div></div><br>_______________________=
________________________<br> Grub-devel mailing list<br> <a href=3D"mailto:=
Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org</a><br> <a href=3D=
"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_blank">http:/=
/lists.gnu.org/mailman/listinfo/grub-devel</a><br>
 <br></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<br><br>=
<br> _______________________________________________<br>Grub-devel mailing =
list<br><a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@=
gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br></blockquote></=
div><br></div></div></div></div><br>_______________________________________=
________<br>

Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<br><br><=
br>

--000e0cd2449ad8324604637aac60--


