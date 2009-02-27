Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ld4f5-0000S9-J4
	for mharc-grub-devel@gnu.org; Fri, 27 Feb 2009 10:30:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ld4f2-0000Rs-UZ
	for grub-devel@gnu.org; Fri, 27 Feb 2009 10:30:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ld4f1-0000Rc-7j
	for grub-devel@gnu.org; Fri, 27 Feb 2009 10:29:59 -0500
Received: from [199.232.76.173] (port=58059 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ld4f1-0000RZ-1i
	for grub-devel@gnu.org; Fri, 27 Feb 2009 10:29:59 -0500
Received: from asmtpout013.mac.com ([17.148.16.88]:33663)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <drewsta@mac.com>) id 1Ld4f0-0006Zb-EA
	for grub-devel@gnu.org; Fri, 27 Feb 2009 10:29:58 -0500
MIME-version: 1.0
Content-type: multipart/alternative;
	boundary="Boundary_(ID_TINEnUYXChlapX1vonkFZQ)"
Received: from drewsta.home ([98.112.63.106])
	by asmtp013.mac.com (Sun Java(tm) System Messaging Server 6.3-7.03
	(built Aug
	7 2008; 32bit)) with ESMTPSA id <0KFQ000LTDPHOV20@asmtp013.mac.com> for
	grub-devel@gnu.org; Fri, 27 Feb 2009 07:29:42 -0800 (PST)
Message-id: <E6C0E0CA-3D10-454A-B7B8-C2CAEB851B25@mac.com>
From: Drew Rosen <drewsta@mac.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-reply-to: <48f46e890902212054x4722b128u3e8727a9f5599b1d@mail.gmail.com>
Date: Fri, 27 Feb 2009 07:29:41 -0800
References: <ca0f59980902190712r60cc224al8b4c8408ac6f9105@mail.gmail.com>
	<48f46e890902200628w20025ec0tc680f64d3e7568b@mail.gmail.com>
	<72845EBE-2E56-454F-9547-8C16A59A9C99@mac.com>
	<48f46e890902202132o74b7451dk2757b7532eb938fc@mail.gmail.com>
	<71F6312F-7D75-4814-857E-D75862A180C9@mac.com>
	<48f46e890902212054x4722b128u3e8727a9f5599b1d@mail.gmail.com>
X-Mailer: Apple Mail (2.930.3)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (1203?)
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
X-List-Received-Date: Fri, 27 Feb 2009 15:30:01 -0000


--Boundary_(ID_TINEnUYXChlapX1vonkFZQ)
Content-type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-transfer-encoding: 7BIT

I'd be happy to document errors and such if someone can recommend what  
the best path of target is.

Maya rendering doesn't actually touch the video cards (some of our  
linux systems don't even have video cards), and general usage servers  
don't care much so drivers for the systems aren't a huge concern as  
long as the systems don't crash.

i'll try to setup a dev system this weekend and get some feedback  
posted. are there any critical steps and/or locations for submitting  
data for this project that i should know? or just post on a web wiki  
and send an email?

thanks!!!



On Feb 21, 2009, at 8:54 PM, Peter Cros wrote:

> Hi,
>
> True we don't have any grub.efi Apple intel Xserve hardware tests so  
> far, at the apple intel ubuntu forum, but the grub-efi test packages  
> there could be used to test.
> Seems you will need to get some current grub.efi test result to  
> point to problems specific to the Xserve, sufficient to attract help  
> at developer level.
>
> There are also some graphics limitations (use of framebuffer driver)  
> after EFI linux booting for other intel macs, might be important for  
> your application.
>
>
> On Sun, Feb 22, 2009 at 2:16 PM, Drew Rosen <drewsta@mac.com> wrote:
> Thanks for your interest in helping Peter. At first look, the ubuntu  
> forum looks like we're seeing xserver info, but no one using  
> MacIntel Xserve hardware to test grub. If you know anyone who could  
> help us push thru what is causing the Xserve to not work like the  
> MacIntel Mac Pro Desktops, I'M LOOKING FOR THAT PERSON...
>
> Cheers.
>
>
> On Feb 20, 2009, at 9:32 PM, Peter Cros wrote:
>
>> I am just  a  grub.efi user/tester/enthusiast.
>>
>> I don't know the Xserve but some previous reports in this list of  
>> people getting grub.efi to boot on Xserve, and if so it will boot  
>> hd/usb linux on other Apple intel Macs with varying results .
>>
>> There are some  grub.efi 64/32 bit test packages on ubuntuforums   
>> that you might try (include the patch) . Xserve results would be  
>> interesting.
>>
>> grub2 EFI boot loader internal/external booting
>>
>>
>> On Sat, Feb 21, 2009 at 3:16 AM, Drew Rosen <drewsta@mac.com> wrote:
>> Hi Peter / phcoder / all other grub gurus,
>>
>> I've joined the grub-devel mail list while attempting to get  
>> MacIntel Xserves to boot linux. I work with a 3d Movie Effects  
>> company that has 25 MacIntel Xserves that are becoming close to as  
>> useful as paperweights because they can't run Maya at 64bit for  
>> rendering. (and we can't repurpose them as linux servers).
>>
>> Any chance we can help test this patch in an xserve environment,  
>> and/or do you have any ideas that would help us?
>>
>> Here's the most discouraging info I've received in my research to  
>> date:
>>
>> The Xserve does not have BIOS compatibility, and so you'll need to  
>> boot through EFI. The Apple EFI implementation will not boot  
>> directly off ISO9660 media, so you'll need to find a way to get to  
>> the EFI console. You'll need a kernel configured with EFI support.  
>> There's no especially sensible way to get a working framebuffer on  
>> this hardware, so you'll need to work out what arguments need to be  
>> passed to your distribution's installer in order to get it to run  
>> over the serial port. elilo or grub-efi should be able to boot the  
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
>>> Tested the patch applied to rev 1996 for grub.efi 64 bit and 32  
>>> bit, on Imac81 (4GB ram), MacBookPro41 (4GB and 2GB ram)   
>>> MacBook21 (i386)
>>> with Macosx 10.4 10.5, ubuntu810.
>>> All good.
>>>
>>> 64bit Macs have other ongoing EFI problems with linux kernel  
>>> initializtion and keyboard.
>>>
>>>
>>> On Fri, Feb 20, 2009 at 2:12 AM, Bean <bean123ch@gmail.com> wrote:
>>> Hi,
>>>
>>> This patch contains several important update for x86_64 efi:
>>>
>>> 1, Support memory larger than 2G.
>>> 2, Fix a bug in efi_call_6 that could cause chainloadering osx to  
>>> fail.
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
>>>        * include/grub/efi/pe32.h (GRUB_PE32_REL_BASE_HIGH): New  
>>> macro.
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
>>>        * kern/x86_64/efi/startup.S (codestart): Use relative  
>>> addressing.
>>>
>>>        * loader/efi/appleloader.c (devpath_5): Add support for  
>>> late 2008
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
>>>        (grub_linux_setup_video): Use find_framebuf to get frame  
>>> buffer and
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
>>>
>>>
>>> -- 
>>> Cros (pxw)
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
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
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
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


--Boundary_(ID_TINEnUYXChlapX1vonkFZQ)
Content-type: text/html; charset=US-ASCII
Content-transfer-encoding: quoted-printable

<html><body style=3D"word-wrap: break-word; -webkit-nbsp-mode: space; =
-webkit-line-break: after-white-space; ">I'd be happy to document errors =
and such if someone can recommend what the best path of target =
is.<div><br></div><div>Maya rendering doesn't&nbsp;actually&nbsp;touch =
the video cards (some of our linux systems don't even have video cards), =
and general usage servers don't care much so drivers for the systems =
aren't a huge concern as long as the systems don't =
crash.</div><div><br></div><div>i'll try to setup a dev system this =
weekend and get some feedback posted. are there any critical steps =
and/or locations for submitting data for this project that i should =
know? or just post on a web wiki and send an =
email?</div><div><br></div><div>thanks!!!</div><div><br></div><div><br></d=
iv><div><br></div><div><div><div>On Feb 21, 2009, at 8:54 PM, Peter Cros =
wrote:</div><br class=3D"Apple-interchange-newline"><blockquote =
type=3D"cite">Hi, <br><br>True we don't have any grub.efi Apple intel =
Xserve hardware tests so far, at the apple intel ubuntu forum, but the =
grub-efi test packages there could be used to test. <br>Seems you will =
need to get some current grub.efi test result to point to problems =
specific to the Xserve, sufficient to attract help at developer level. =
<br> <br>There are also some graphics limitations (use of framebuffer =
driver) after EFI linux booting for other intel macs, might be important =
for your application.<br><br><br><div class=3D"gmail_quote">On Sun, Feb =
22, 2009 at 2:16 PM, Drew Rosen <span dir=3D"ltr">&lt;<a =
href=3D"mailto:drewsta@mac.com">drewsta@mac.com</a>></span> wrote:<br> =
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid =
rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div =
style=3D"">Thanks for your interest in helping Peter. At first look, the =
ubuntu forum looks like we're seeing xserver info, but no one using =
MacIntel Xserve hardware to test grub. If you know anyone who could help =
us push thru what is causing the Xserve to not work like the MacIntel =
Mac Pro Desktops, I'M LOOKING FOR THAT PERSON...<div> =
<br></div><div>Cheers.</div><div><div></div><div =
class=3D"Wj3C7c"><div><br></div><div><br><div><div>On Feb 20, 2009, at =
9:32 PM, Peter Cros wrote:</div><br><blockquote type=3D"cite"><div =
style=3D"margin: 0px;">I am just&nbsp; a&nbsp; grub.efi =
user/tester/enthusiast.</div> <div style=3D"margin: 0px; min-height: =
20px;"><br></div><div style=3D"margin: 0px;">I don't know the Xserve but =
some previous reports in this list of people getting grub.efi to boot on =
Xserve, and if so it will boot hd/usb linux on other Apple intel Macs =
with varying results .</div> <div style=3D"margin: 0px; min-height: =
20px;"><br></div><div style=3D"margin: 0px;">There are some&nbsp; =
grub.efi 64/32 bit test packages on ubuntuforums &nbsp;that you might =
try (include the patch) . Xserve results would be interesting.</div> =
<div style=3D"margin: 0px; min-height: 20px;"><br></div><div =
style=3D"margin: 0px;"><a =
href=3D"http://ubuntuforums.org/showthread.php?t=3D995704" =
target=3D"_blank">grub2 EFI boot loader internal/external =
booting</a></div><div><span style=3D"font-family: Helvetica; font-size: =
17px;"><br> </span></div><br><div class=3D"gmail_quote">On Sat, Feb 21, =
2009 at 3:16 AM, Drew Rosen <span dir=3D"ltr">&lt;<a =
href=3D"mailto:drewsta@mac.com" =
target=3D"_blank">drewsta@mac.com</a>></span> wrote:<br><blockquote =
class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, =
204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"> <div style=3D"">Hi =
Peter / phcoder / all other grub gurus,<div><br></div><div>I've joined =
the grub-devel mail list while attempting to get MacIntel Xserves to =
boot linux. I work with a 3d Movie Effects company that has 25 MacIntel =
Xserves that are becoming close to as useful as paperweights because =
they can't run Maya at 64bit for rendering. (and we can't repurpose them =
as linux servers).</div> <div><br></div><div>Any chance we can help test =
this patch in an xserve environment, and/or do you have any ideas that =
would help us?&nbsp;</div><div><br></div><div>Here's the most =
discouraging info I've received in my research to date:</div> =
<div><br></div><div>The Xserve does not have BIOS compatibility, and so =
you'll need to boot through EFI. The Apple EFI implementation will not =
boot directly off ISO9660 media, so you'll need to find a way to get to =
the EFI console. You'll need a kernel configured with EFI support. =
There's no especially sensible way to get a working framebuffer on this =
hardware, so you'll need to work out what arguments need to be passed to =
your distribution's installer in order to get it to run over the serial =
port. elilo or grub-efi should be able to boot the kernel and =
initramfs.</div> <div><br></div><div>I've been catologing my research =
at:</div><div><a href=3D"http://drewsta.com/xserve.html" =
target=3D"_blank">http://drewsta.com/xserve.html</a></div><div><br></div><=
div>Thanks!</div><div><br></div><font color=3D"#888888"><div> =
Drew</div></font><div><div></div><div><div><br></div><div><br></div><div><=
br></div><div><div><div>On Feb 20, 2009, at 6:28 AM, Peter Cros =
wrote:</div><br><blockquote type=3D"cite"><div>Tested the patch applied =
to rev 1996 for grub.efi 64 bit and 32 bit, on Imac81 (4GB ram), =
MacBookPro41 (4GB and 2GB ram) &nbsp;MacBook21 (i386)</div> <div>with =
Macosx 10.4 10.5, ubuntu810.</div><div>All good.</div><div><br> =
</div><div>64bit Macs have other ongoing EFI problems with linux kernel =
initializtion and keyboard.</div><div><br></div><br><div =
class=3D"gmail_quote"> On Fri, Feb 20, 2009 at 2:12 AM, Bean <span =
dir=3D"ltr">&lt;<a href=3D"mailto:bean123ch@gmail.com" =
target=3D"_blank">bean123ch@gmail.com</a>></span> wrote:<br> <blockquote =
class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, =
204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"> Hi,<br> <br> This =
patch contains several important update for x86_64 efi:<br> <br> 1, =
Support memory larger than 2G.<br> 2, Fix a bug in efi_call_6 that could =
cause chainloadering osx to fail.<br> 3, Improve the method to detect =
frame buffer address and line length<br> in linux loader.<br> <br> =
2009-02-19 &nbsp;Bean &nbsp;&lt;<a href=3D"mailto:bean123ch@gmail.com" =
target=3D"_blank">bean123ch@gmail.com</a>><br> <br> &nbsp; &nbsp; &nbsp; =
&nbsp;* <a href=3D"http://configure.ac" =
target=3D"_blank">configure.ac</a>: Check for -mcmodel=3Dlarge in x86_64 =
target.<br> <br> &nbsp; &nbsp; &nbsp; &nbsp;* include/grub/efi/api.h =
(efi_call_10): New macro.<br> &nbsp; &nbsp; &nbsp; &nbsp;(efi_wrap_10): =
New function.<br> <br> &nbsp; &nbsp; &nbsp; &nbsp;* =
include/grub/efi/pe32.h (GRUB_PE32_REL_BASE_HIGH): New macro.<br> &nbsp; =
&nbsp; &nbsp; &nbsp;(GRUB_PE32_REL_BASED_HIGH): Likewise.<br> &nbsp; =
&nbsp; &nbsp; &nbsp;(GRUB_PE32_REL_BASED_LOW): Likewise.<br> &nbsp; =
&nbsp; &nbsp; &nbsp;(GRUB_PE32_REL_BASED_HIGHLOW): Likewise.<br> &nbsp; =
&nbsp; &nbsp; &nbsp;(GRUB_PE32_REL_BASED_HIGHADJ): Likewise.<br> &nbsp; =
&nbsp; &nbsp; &nbsp;(GRUB_PE32_REL_BASED_MIPS_JMPADDR): Likewise.<br> =
&nbsp; &nbsp; &nbsp; &nbsp;(GRUB_PE32_REL_BASED_SECTION): Likewise.<br> =
&nbsp; &nbsp; &nbsp; &nbsp;(GRUB_PE32_REL_BASED_REL): Likewise.<br> =
&nbsp; &nbsp; &nbsp; &nbsp;(GRUB_PE32_REL_BASED_IA64_IMM64): =
Likewise.<br> &nbsp; &nbsp; &nbsp; &nbsp;(GRUB_PE32_REL_BASED_DIR64): =
Likewise.<br> &nbsp; &nbsp; &nbsp; &nbsp;(GRUB_PE32_REL_BASED_HIGH3ADJ): =
Likewise.<br> <br> &nbsp; &nbsp; &nbsp; &nbsp;* kern/x86_64/dl.c =
(grub_arch_dl_relocate_symbols): Fixed relocation<br> &nbsp; &nbsp; =
&nbsp; &nbsp;issue.<br> <br> &nbsp; &nbsp; &nbsp; &nbsp;* =
kern/x86_64/efi/callwrap.S (efi_wrap_6): Bug fix.<br> &nbsp; &nbsp; =
&nbsp; &nbsp;(efi_wrap_10): New function.<br> <br> &nbsp; &nbsp; &nbsp; =
&nbsp;* kern/x86_64/efi/startup.S (codestart): Use relative =
addressing.<br> <br> &nbsp; &nbsp; &nbsp; &nbsp;* =
loader/efi/appleloader.c (devpath_5): Add support for late 2008<br> =
&nbsp; &nbsp; &nbsp; &nbsp;MB/MBP model (NV chipset).<br> &nbsp; &nbsp; =
&nbsp; &nbsp;(devdata_devs): Add devpath_5 to the list.<br> <br> &nbsp; =
&nbsp; &nbsp; &nbsp;* load/i386/efi/linux.c (video_base): Remove =
variable.<br> &nbsp; &nbsp; &nbsp; &nbsp;(RGB_MASK): New macro.<br> =
&nbsp; &nbsp; &nbsp; &nbsp;(RGB_MAGIC): Likewise.<br> &nbsp; &nbsp; =
&nbsp; &nbsp;(LINE_MIN): Likewise.<br> &nbsp; &nbsp; &nbsp; =
&nbsp;(LINE_MAX): Likewise.<br> &nbsp; &nbsp; &nbsp; =
&nbsp;(FBTEST_STEP): Likewise.<br> &nbsp; &nbsp; &nbsp; =
&nbsp;(FBTEST_COUNT): Likewise.<br> &nbsp; &nbsp; &nbsp; =
&nbsp;(fb_list): New variable.<br> &nbsp; &nbsp; &nbsp; =
&nbsp;(grub_find_video_card): Remove function.<br> &nbsp; &nbsp; &nbsp; =
&nbsp;(find_framebuf): New function.<br> &nbsp; &nbsp; &nbsp; =
&nbsp;(grub_linux_setup_video): Use find_framebuf to get frame buffer =
and<br> &nbsp; &nbsp; &nbsp; &nbsp;line length.<br> <br> &nbsp; &nbsp; =
&nbsp; &nbsp;* util/i386/efi/grub-mkimage.c (grub_reloc_section): Fix =
relocation<br> &nbsp; &nbsp; &nbsp; &nbsp;problem for x86_64.<br> <br> =
--<br> <font color=3D"#888888">Bean<br> =
</font><br>_______________________________________________<br> =
Grub-devel mailing list<br> <a href=3D"mailto:Grub-devel@gnu.org" =
target=3D"_blank">Grub-devel@gnu.org</a><br> <a =
href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" =
target=3D"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>=
 <br></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros =
(pxw)<br><br><br> _______________________________________________<br> =
Grub-devel mailing list<br><a href=3D"mailto:Grub-devel@gnu.org" =
target=3D"_blank">Grub-devel@gnu.org</a><br><a =
href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" =
target=3D"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>=
 =
</blockquote></div><br></div></div></div></div><br>_______________________=
________________________<br> Grub-devel mailing list<br> <a =
href=3D"mailto:Grub-devel@gnu.org" =
target=3D"_blank">Grub-devel@gnu.org</a><br> <a =
href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" =
target=3D"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>=
 <br></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros =
(pxw)<br><br><br> =
_______________________________________________<br>Grub-devel mailing =
list<br><a href=3D"mailto:Grub-devel@gnu.org" =
target=3D"_blank">Grub-devel@gnu.org</a><br> <a =
href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" =
target=3D"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>=
</blockquote></div><br></div></div></div></div><br>_______________________=
________________________<br> Grub-devel mailing list<br> <a =
href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br> <a =
href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" =
target=3D"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>=
 <br></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros =
(pxw)<br><br><br> =
_______________________________________________<br>Grub-devel mailing =
list<br><a =
href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>http://lists.=
gnu.org/mailman/listinfo/grub-devel<br></blockquote></div><br></div></body=
></html>=

--Boundary_(ID_TINEnUYXChlapX1vonkFZQ)--


