Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M3iaV-0005aT-4G
	for mharc-grub-devel@gnu.org; Mon, 11 May 2009 23:23:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M3iaS-0005a1-5g
	for grub-devel@gnu.org; Mon, 11 May 2009 23:23:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M3iaM-0005Zb-Gb
	for grub-devel@gnu.org; Mon, 11 May 2009 23:23:22 -0400
Received: from [199.232.76.173] (port=55313 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M3iaM-0005ZY-Aq
	for grub-devel@gnu.org; Mon, 11 May 2009 23:23:18 -0400
Received: from mail-qy0-f116.google.com ([209.85.221.116]:49281)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1M3iaL-0004Mw-U6
	for grub-devel@gnu.org; Mon, 11 May 2009 23:23:18 -0400
Received: by qyk14 with SMTP id 14so4827729qyk.14
	for <grub-devel@gnu.org>; Mon, 11 May 2009 20:23:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=L8DsPTCsyPmYRNDi2UJTbkVK1Xamvjy/K11E8NqyAuI=;
	b=TfSgfvoqwrZ7YSin2vgyxQApHzIRj5cplNLVJ/gdBP+udigVKcbvt88my+5lNmg8+J
	g1yr+GyJV6AJMGizo/8vcO5X+QYPO+aMaG+UdrucTGOsluWBoOm7gJlcSFxLbsB4CUfU
	1B5AlwsPuFdsrbcm6vSqNcgQ3hh1CaCEXP+J0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Kqkqn3Hfk4qM3aD4U/ZR6/JFf9srC9lQ8TDvba1v8GeOco3mT0dkRck8zEdte+N4Tv
	RHaHUaPr36Js9RRpLVq6BjBLm61tGH+vx8GRSMiFIrS47H7R5eiu8TJvEWEq4Ol3UT1o
	+vdLZKnxsGYu4le8nMNvImhlwpV1rGgViQ2Bw=
MIME-Version: 1.0
Received: by 10.220.95.135 with SMTP id d7mr10521344vcn.8.1242098597273; Mon, 
	11 May 2009 20:23:17 -0700 (PDT)
In-Reply-To: <d7ead6de0905111854u1583f0daua7ced6083094261f@mail.gmail.com>
References: <d7ead6de0905100946q561ce8bcgab880b6efcd22d0a@mail.gmail.com>
	<48f46e890905110348u23ca548bh68b068cb4cc9008@mail.gmail.com>
	<d7ead6de0905110930o26f8aa8cu489e5f4f0923e32c@mail.gmail.com>
	<d7ead6de0905110945rf897e8exa7869954ab28dec6@mail.gmail.com>
	<acc911d90905111104m3d976968h16d8e71d30e2e472@mail.gmail.com>
	<d7ead6de0905111854u1583f0daua7ced6083094261f@mail.gmail.com>
Date: Tue, 12 May 2009 13:23:17 +1000
Message-ID: <48f46e890905112023l7411a75s8d3a411d368d430e@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e645b9f0aaa1620469ae9d84
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Make grub2 compile with Apple's gcc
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
X-List-Received-Date: Tue, 12 May 2009 03:23:24 -0000

--0016e645b9f0aaa1620469ae9d84
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

All good now, with the addition of grub-mkimage.c prefix workaround and
apple2.diff. (grub2 rev2202)

(x86_64 grub.efi booting ubuntu904 2.6.28-amd64 on MBP4,1).


On Tue, May 12, 2009 at 11:54 AM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> On Mon, May 11, 2009 at 8:04 PM, step21 <flo@terrorpop.de> wrote:
> > It compiles for me, but even with outcommented line in grub-mkimage.c
> > it does not start.
> It's a bug in objconv with 64-bit images. Add this patch workaround
> (prefix workaround still applies). Also this patch-on-patch contains
> another improvement for 64-bit apple compiler
> >
> > On Mon, May 11, 2009 at 6:45 PM, Vladimir 'phcoder' Serbinenko
> > <phcoder@gmail.com> wrote:
> >> On Mon, May 11, 2009 at 6:30 PM, Vladimir 'phcoder' Serbinenko
> >> <phcoder@gmail.com> wrote:
> >>> On Mon, May 11, 2009 at 12:48 PM, Peter Cros <pxwpxw8@gmail.com>
> wrote:
> >>>>
> >>>> Hi,
> >>>> patches were applied with grub2 rev 2202, compiles and builds grub.efi
> in Mac OSX 10.5.6 , i686-apple-darwin9-gcc-4.0.1, with no errors, but fails
> to run grub.efi.
> >>>> ./configure  --with-platform=efi --target=x86_64
> >>>> ./grub-mkimage -d . -o grubosx.efi appleldr boot cat cmp chain
> configfile crc date echo ext2 fixvideo fat fs_uuid gpt gptsync halt help
> hexdump hfs  hfsplus iso9660 linux loopback loadbios lspci ls minicmd memrw
> ntfs pc pci reboot reiserfs read scsi sleep search sh video videotest xfs
> >>>> rEFIt then gives -
> >>>>     Starting grubosx.efi
> >>>> and hangs there (i.e. before the Welcome to GRUB).
> >>>
> >> Also it looks like the problems are limited to kernel.mod. If you take
> >> this file from linux build rest should be fine
> >>> It's a bug in grub-mkimage - it inappropriately assumes that text is a
> >>> first segment. I'll fix it. Temporarily you can just comment out the
> >>> following line:
> >>> util/i386/efi/grub-mkimage.c: line 104: strcpy (kernel_image + sizeof
> >>> (Elf_Ehdr) + GRUB_KERNEL_MACHINE_PREFIX, prefix);
> >>>>
> >>>> Attempt to compile macho2img.c gave error, but is this needed for
> x86_64?
> >>>>
> >>>> On Mon, May 11, 2009 at 2:46 AM, Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
> >>>>>
> >>>>> Hello. With this patch you can compile grub2 using Apple's gcc. Only
> partially tested. You need objconv available from
> http://www.agner.org/optimize/ licensed under GPL and additionally patched
> with attached patch
> >>>>> Then you need to patch grub2 with attached patch. If you compile for
> i386-pcbefore you begin you need to compile execute:
> >>>>> gcc -o macho2img util/macho2img.c -Iinclude
> >>>>> Then just compile grub2 normally. I will look how to automatise the
> compilation of macho2img
> >>>>> --
> >>>>> Regards
> >>>>> Vladimir 'phcoder' Serbinenko
> >>>>>
> >>>>> _______________________________________________
> >>>>> Grub-devel mailing list
> >>>>> Grub-devel@gnu.org
> >>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
> >>>>>
> >>>>
> >>>>
> >>>>
> >>>> --
> >>>> Cros (pxw)
> >>>>
> >>>>
> >>>>
> >>>> _______________________________________________
> >>>> Grub-devel mailing list
> >>>> Grub-devel@gnu.org
> >>>> http://lists.gnu.org/mailman/listinfo/grub-devel
> >>>>
> >>>
> >>>
> >>>
> >>> --
> >>> Regards
> >>> Vladimir 'phcoder' Serbinenko
> >>>
> >>
> >>
> >>
> >> --
> >> Regards
> >> Vladimir 'phcoder' Serbinenko
> >>
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> http://lists.gnu.org/mailman/listinfo/grub-devel
> >>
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
> Regards
> Vladimir 'phcoder' Serbinenko
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


-- 
Cros (pxw)

--0016e645b9f0aaa1620469ae9d84
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div><br></div><div>All good now, with the addition of grub-mkimage.c prefi=
x workaround and apple2.diff. (grub2 rev2202)</div><div><br></div><div>(x86=
_64 grub.efi booting ubuntu904 2.6.28-amd64 on MBP4,1).</div><div><br></div=
>
<br><div class=3D"gmail_quote">On Tue, May 12, 2009 at 11:54 AM, Vladimir &=
#39;phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder=
@gmail.com">phcoder@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D=
"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding=
-left:1ex;">
<div class=3D"im">On Mon, May 11, 2009 at 8:04 PM, step21 &lt;<a href=3D"ma=
ilto:flo@terrorpop.de">flo@terrorpop.de</a>&gt; wrote:<br>
&gt; It compiles for me, but even with outcommented line in grub-mkimage.c<=
br>
&gt; it does not start.<br>
</div>It&#39;s a bug in objconv with 64-bit images. Add this patch workarou=
nd<br>
(prefix workaround still applies). Also this patch-on-patch contains<br>
another improvement for 64-bit apple compiler<br>
<div><div></div><div class=3D"h5">&gt;<br>
&gt; On Mon, May 11, 2009 at 6:45 PM, Vladimir &#39;phcoder&#39; Serbinenko=
<br>
&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wro=
te:<br>
&gt;&gt; On Mon, May 11, 2009 at 6:30 PM, Vladimir &#39;phcoder&#39; Serbin=
enko<br>
&gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;=
 wrote:<br>
&gt;&gt;&gt; On Mon, May 11, 2009 at 12:48 PM, Peter Cros &lt;<a href=3D"ma=
ilto:pxwpxw8@gmail.com">pxwpxw8@gmail.com</a>&gt; wrote:<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; Hi,<br>
&gt;&gt;&gt;&gt; patches were applied with grub2 rev 2202, compiles and bui=
lds grub.efi in Mac OSX 10.5.6 , i686-apple-darwin9-gcc-4.0.1, with no erro=
rs, but fails to run grub.efi.<br>
&gt;&gt;&gt;&gt; ./configure =A0--with-platform=3Defi --target=3Dx86_64<br>
&gt;&gt;&gt;&gt; ./grub-mkimage -d . -o grubosx.efi appleldr boot cat cmp c=
hain configfile crc date echo ext2 fixvideo fat fs_uuid gpt gptsync halt he=
lp hexdump hfs =A0hfsplus iso9660 linux loopback loadbios lspci ls minicmd =
memrw ntfs pc pci reboot reiserfs read scsi sleep search sh video videotest=
 xfs<br>

&gt;&gt;&gt;&gt; rEFIt then gives -<br>
&gt;&gt;&gt;&gt; =A0=A0 =A0Starting grubosx.efi<br>
&gt;&gt;&gt;&gt; and hangs there (i.e. before the Welcome to GRUB).<br>
&gt;&gt;&gt;<br>
&gt;&gt; Also it looks like the problems are limited to kernel.mod. If you =
take<br>
&gt;&gt; this file from linux build rest should be fine<br>
&gt;&gt;&gt; It&#39;s a bug in grub-mkimage - it inappropriately assumes th=
at text is a<br>
&gt;&gt;&gt; first segment. I&#39;ll fix it. Temporarily you can just comme=
nt out the<br>
&gt;&gt;&gt; following line:<br>
&gt;&gt;&gt; util/i386/efi/grub-mkimage.c: line 104: strcpy (kernel_image +=
 sizeof<br>
&gt;&gt;&gt; (Elf_Ehdr) + GRUB_KERNEL_MACHINE_PREFIX, prefix);<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; Attempt to compile macho2img.c gave error, but is this nee=
ded for x86_64?<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; On Mon, May 11, 2009 at 2:46 AM, Vladimir &#39;phcoder&#39=
; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>=
&gt; wrote:<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; Hello. With this patch you can compile grub2 using App=
le&#39;s gcc. Only partially tested. You need objconv available from <a hre=
f=3D"http://www.agner.org/optimize/" target=3D"_blank">http://www.agner.org=
/optimize/</a> licensed under GPL and additionally patched with attached pa=
tch<br>

&gt;&gt;&gt;&gt;&gt; Then you need to patch grub2 with attached patch. If y=
ou compile for i386-pcbefore you begin you need to compile execute:<br>
&gt;&gt;&gt;&gt;&gt; gcc -o macho2img util/macho2img.c -Iinclude<br>
&gt;&gt;&gt;&gt;&gt; Then just compile grub2 normally. I will look how to a=
utomatise the compilation of macho2img<br>
&gt;&gt;&gt;&gt;&gt; --<br>
&gt;&gt;&gt;&gt;&gt; Regards<br>
&gt;&gt;&gt;&gt;&gt; Vladimir &#39;phcoder&#39; Serbinenko<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; _______________________________________________<br>
&gt;&gt;&gt;&gt;&gt; Grub-devel mailing list<br>
&gt;&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.o=
rg</a><br>
&gt;&gt;&gt;&gt;&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-=
devel" target=3D"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; --<br>
&gt;&gt;&gt;&gt; Cros (pxw)<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; _______________________________________________<br>
&gt;&gt;&gt;&gt; Grub-devel mailing list<br>
&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</=
a><br>
&gt;&gt;&gt;&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-deve=
l" target=3D"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><b=
r>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; --<br>
&gt;&gt;&gt; Regards<br>
&gt;&gt;&gt; Vladimir &#39;phcoder&#39; Serbinenko<br>
&gt;&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; --<br>
&gt;&gt; Regards<br>
&gt;&gt; Vladimir &#39;phcoder&#39; Serbinenko<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; _______________________________________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt;&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" targe=
t=3D"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;&gt;<br>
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
Regards<br>
<font color=3D"#888888">Vladimir &#39;phcoder&#39; Serbinenko<br>
</font><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<br><br><=
br>

--0016e645b9f0aaa1620469ae9d84--


