Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LaY3R-0004Fz-QC
	for mharc-grub-devel@gnu.org; Fri, 20 Feb 2009 11:16:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LaY3Q-0004Fu-JN
	for grub-devel@gnu.org; Fri, 20 Feb 2009 11:16:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LaY3Q-0004Fe-10
	for grub-devel@gnu.org; Fri, 20 Feb 2009 11:16:44 -0500
Received: from [199.232.76.173] (port=55489 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LaY3P-0004Fb-SL
	for grub-devel@gnu.org; Fri, 20 Feb 2009 11:16:43 -0500
Received: from asmtpout017.mac.com ([17.148.16.92]:38453)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <drewsta@mac.com>) id 1LaY3P-0007uU-5s
	for grub-devel@gnu.org; Fri, 20 Feb 2009 11:16:43 -0500
MIME-version: 1.0
Content-type: multipart/alternative;
	boundary="Boundary_(ID_qvXknMgaX9hV9/nHWPTA+g)"
Received: from new-host.home ([98.112.63.106])
	by asmtp017.mac.com (Sun Java(tm) System Messaging Server 6.3-7.03
	(built Aug
	7 2008; 32bit)) with ESMTPSA id <0KFD0030MH7GIM00@asmtp017.mac.com> for
	grub-devel@gnu.org; Fri, 20 Feb 2009 08:16:29 -0800 (PST)
Message-id: <72845EBE-2E56-454F-9547-8C16A59A9C99@mac.com>
From: Drew Rosen <drewsta@mac.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-reply-to: <48f46e890902200628w20025ec0tc680f64d3e7568b@mail.gmail.com>
Date: Fri, 20 Feb 2009 08:16:28 -0800
References: <ca0f59980902190712r60cc224al8b4c8408ac6f9105@mail.gmail.com>
	<48f46e890902200628w20025ec0tc680f64d3e7568b@mail.gmail.com>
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
X-List-Received-Date: Fri, 20 Feb 2009 16:16:44 -0000


--Boundary_(ID_qvXknMgaX9hV9/nHWPTA+g)
Content-type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-transfer-encoding: 7BIT

Hi Peter / phcoder / all other grub gurus,

I've joined the grub-devel mail list while attempting to get MacIntel  
Xserves to boot linux. I work with a 3d Movie Effects company that has  
25 MacIntel Xserves that are becoming close to as useful as  
paperweights because they can't run Maya at 64bit for rendering. (and  
we can't repurpose them as linux servers).

Any chance we can help test this patch in an xserve environment, and/ 
or do you have any ideas that would help us?

Here's the most discouraging info I've received in my research to date:

The Xserve does not have BIOS compatibility, and so you'll need to  
boot through EFI. The Apple EFI implementation will not boot directly  
off ISO9660 media, so you'll need to find a way to get to the EFI  
console. You'll need a kernel configured with EFI support. There's no  
especially sensible way to get a working framebuffer on this hardware,  
so you'll need to work out what arguments need to be passed to your  
distribution's installer in order to get it to run over the serial  
port. elilo or grub-efi should be able to boot the kernel and initramfs.

I've been catologing my research at:
http://drewsta.com/xserve.html

Thanks!

Drew



On Feb 20, 2009, at 6:28 AM, Peter Cros wrote:

> Tested the patch applied to rev 1996 for grub.efi 64 bit and 32 bit,  
> on Imac81 (4GB ram), MacBookPro41 (4GB and 2GB ram)  MacBook21 (i386)
> with Macosx 10.4 10.5, ubuntu810.
> All good.
>
> 64bit Macs have other ongoing EFI problems with linux kernel  
> initializtion and keyboard.
>
>
> On Fri, Feb 20, 2009 at 2:12 AM, Bean <bean123ch@gmail.com> wrote:
> Hi,
>
> This patch contains several important update for x86_64 efi:
>
> 1, Support memory larger than 2G.
> 2, Fix a bug in efi_call_6 that could cause chainloadering osx to  
> fail.
> 3, Improve the method to detect frame buffer address and line length
> in linux loader.
>
> 2009-02-19  Bean  <bean123ch@gmail.com>
>
>        * configure.ac: Check for -mcmodel=large in x86_64 target.
>
>        * include/grub/efi/api.h (efi_call_10): New macro.
>        (efi_wrap_10): New function.
>
>        * include/grub/efi/pe32.h (GRUB_PE32_REL_BASE_HIGH): New macro.
>        (GRUB_PE32_REL_BASED_HIGH): Likewise.
>        (GRUB_PE32_REL_BASED_LOW): Likewise.
>        (GRUB_PE32_REL_BASED_HIGHLOW): Likewise.
>        (GRUB_PE32_REL_BASED_HIGHADJ): Likewise.
>        (GRUB_PE32_REL_BASED_MIPS_JMPADDR): Likewise.
>        (GRUB_PE32_REL_BASED_SECTION): Likewise.
>        (GRUB_PE32_REL_BASED_REL): Likewise.
>        (GRUB_PE32_REL_BASED_IA64_IMM64): Likewise.
>        (GRUB_PE32_REL_BASED_DIR64): Likewise.
>        (GRUB_PE32_REL_BASED_HIGH3ADJ): Likewise.
>
>        * kern/x86_64/dl.c (grub_arch_dl_relocate_symbols): Fixed  
> relocation
>        issue.
>
>        * kern/x86_64/efi/callwrap.S (efi_wrap_6): Bug fix.
>        (efi_wrap_10): New function.
>
>        * kern/x86_64/efi/startup.S (codestart): Use relative  
> addressing.
>
>        * loader/efi/appleloader.c (devpath_5): Add support for late  
> 2008
>        MB/MBP model (NV chipset).
>        (devdata_devs): Add devpath_5 to the list.
>
>        * load/i386/efi/linux.c (video_base): Remove variable.
>        (RGB_MASK): New macro.
>        (RGB_MAGIC): Likewise.
>        (LINE_MIN): Likewise.
>        (LINE_MAX): Likewise.
>        (FBTEST_STEP): Likewise.
>        (FBTEST_COUNT): Likewise.
>        (fb_list): New variable.
>        (grub_find_video_card): Remove function.
>        (find_framebuf): New function.
>        (grub_linux_setup_video): Use find_framebuf to get frame  
> buffer and
>        line length.
>
>        * util/i386/efi/grub-mkimage.c (grub_reloc_section): Fix  
> relocation
>        problem for x86_64.
>
> --
> Bean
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


--Boundary_(ID_qvXknMgaX9hV9/nHWPTA+g)
Content-type: text/html; charset=US-ASCII
Content-transfer-encoding: quoted-printable

<html><body style=3D"word-wrap: break-word; -webkit-nbsp-mode: space; =
-webkit-line-break: after-white-space; ">Hi Peter / phcoder / all other =
grub gurus,<div><br></div><div>I've joined the grub-devel mail list =
while attempting to get MacIntel Xserves to boot linux. I work with a 3d =
Movie Effects company that has 25 MacIntel Xserves that are becoming =
close to as useful as paperweights because they can't run Maya at 64bit =
for rendering. (and we can't repurpose them as linux =
servers).</div><div><br></div><div>Any chance we can help test this =
patch in an xserve environment, and/or do you have any ideas that would =
help us?&nbsp;</div><div><br></div><div>Here's the most discouraging =
info I've received in my research to date:</div><div><br></div><div>The =
Xserve does not have BIOS compatibility, and so you'll need to boot =
through EFI. The Apple EFI implementation will not boot directly off =
ISO9660 media, so you'll need to find a way to get to the EFI console. =
You'll need a kernel configured with EFI support. There's no especially =
sensible way to get a working framebuffer on this hardware, so you'll =
need to work out what arguments need to be passed to your distribution's =
installer in order to get it to run over the serial port. elilo or =
grub-efi should be able to boot the kernel and =
initramfs.</div><div><br></div><div>I've been catologing my research =
at:</div><div><a =
href=3D"http://drewsta.com/xserve.html">http://drewsta.com/xserve.html</a>=
</div><div><br></div><div>Thanks!</div><div><br></div><div>Drew</div><div>=
<br></div><div><br></div><div><br></div><div><div><div>On Feb 20, 2009, =
at 6:28 AM, Peter Cros wrote:</div><br =
class=3D"Apple-interchange-newline"><blockquote type=3D"cite"><div>Tested =
the patch applied to rev 1996 for grub.efi 64 bit and 32 bit, on Imac81 =
(4GB ram), MacBookPro41 (4GB and 2GB ram) &nbsp;MacBook21 =
(i386)</div><div>with Macosx 10.4 10.5, ubuntu810.</div><div>All =
good.</div><div><br> </div><div>64bit Macs have other ongoing EFI =
problems with linux kernel initializtion and =
keyboard.</div><div><br></div><br><div class=3D"gmail_quote">On Fri, Feb =
20, 2009 at 2:12 AM, Bean <span dir=3D"ltr">&lt;<a =
href=3D"mailto:bean123ch@gmail.com">bean123ch@gmail.com</a>></span> =
wrote:<br> <blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex;">Hi,<br> <br> This =
patch contains several important update for x86_64 efi:<br> <br> 1, =
Support memory larger than 2G.<br> 2, Fix a bug in efi_call_6 that could =
cause chainloadering osx to fail.<br> 3, Improve the method to detect =
frame buffer address and line length<br> in linux loader.<br> <br> =
2009-02-19 &nbsp;Bean &nbsp;&lt;<a =
href=3D"mailto:bean123ch@gmail.com">bean123ch@gmail.com</a>><br> <br> =
&nbsp; &nbsp; &nbsp; &nbsp;* <a href=3D"http://configure.ac" =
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
Grub-devel mailing list<br> <a =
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

--Boundary_(ID_qvXknMgaX9hV9/nHWPTA+g)--


