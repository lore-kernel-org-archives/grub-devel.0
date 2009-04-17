Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LuxfN-0006li-Dn
	for mharc-grub-devel@gnu.org; Fri, 17 Apr 2009 19:40:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LuxfL-0006kZ-Ua
	for grub-devel@gnu.org; Fri, 17 Apr 2009 19:40:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LuxfG-0006ev-Vd
	for grub-devel@gnu.org; Fri, 17 Apr 2009 19:40:15 -0400
Received: from [199.232.76.173] (port=58759 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LuxfG-0006eh-Nx
	for grub-devel@gnu.org; Fri, 17 Apr 2009 19:40:10 -0400
Received: from mail-ew0-f160.google.com ([209.85.219.160]:44743)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LuxfG-0006sN-3z
	for grub-devel@gnu.org; Fri, 17 Apr 2009 19:40:10 -0400
Received: by ewy4 with SMTP id 4so1100902ewy.42
	for <grub-devel@gnu.org>; Fri, 17 Apr 2009 16:40:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=zIgDZfzD2rvIuX20ugs72OhkAWdH66Y7UpKKGw7W8EE=;
	b=Y8AVSZ26j444eZNm0c+HoX4wneMTgGqd30W0qzEht1tpXPTwdFZFrzDCkcVI7KF+X4
	OqlLCz3Xra6w+FjiObOkhekaFYcC0OQmv/x1cS7q3jzos3AnBZ/UWqPh6RVHM0Hrsbs1
	jPlWOAPGKHnxbpMl+3fYQ72gbMoY/y3fWrtsQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=KxOxIqsT7V00TPk6G84Dh9F0PQ/oFROlKSQRIHxj6lXXk8Hz4PEkp0sDg6QKeP5adj
	qBZdt7zU47gpeqsq+UH4r3RCWqokXMJ6qqndBEX4xmHTCqqGmP0jL10nL4sNFp3sLVyD
	9XDHkYeEwm+2bIVYkLat5czIOEI1G0ezmSlzs=
MIME-Version: 1.0
Received: by 10.210.82.13 with SMTP id f13mr2444215ebb.56.1240011608995; Fri, 
	17 Apr 2009 16:40:08 -0700 (PDT)
In-Reply-To: <cone.1240010570.620934.3361.1000@toolshiner.phx1.kidfixit.com>
References: <49E51246.8070606@gmail.com>
	<cone.1240010570.620934.3361.1000@toolshiner.phx1.kidfixit.com>
Date: Sat, 18 Apr 2009 01:40:08 +0200
Message-ID: <d7ead6de0904171640g1175c0aka4146647a0f056b1@mail.gmail.com>
From: Vladimir Serbinenko <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174c17b478b9440467c8b33f
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] xnu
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
X-List-Received-Date: Fri, 17 Apr 2009 23:40:16 -0000

--0015174c17b478b9440467c8b33f
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Sat, Apr 18, 2009 at 1:22 AM, Joey Korkames
<joey+lists@kidfixit.com<joey%2Blists@kidfixit.com>
> wrote:

> I have your whole patch series applied and have been trying to use this to
> boot the PureDarwin 9 kernel (on various x86 32 & 64 bit machines):
>
> menuentry "PureDarwin 9 (phcoder efiemu)" {
>       #efiemu_loadcore /osstore/STAGE1a/grub2/efiemu32.o
>       efiemu_loadcore /osstore/STAGE1a/grub2/efiemu64.o

efiemu64.o works on x64 machines only. efiemu32.o works everywhere and I
recommends using it.

>
>       efiemu_pnvram /osstore/STAGE2/DARWIN/pnvram_vars
>       efiemu_acpi

This command is eliminated in the last patch.

>
>       efiemu_prepare
>        set fsb=667
>       xnu_kernel /osstore/STAGE2/DARWIN/live/mach_kernel -v -s rd=md0
>       xnu_mkext /osstore/STAGE2/DARWIN/live/System/Library/Extensions.mkext
>       xnu_ramdisk /osstore/STAGE2/DARWIN/darwin1.img
>
> }
>
> where darwin files are from:
> http://xref.puredarwin.org/puredarwinnano0df46.tbz2
>
> where pnvram_vars is a blank file

You may also just do efiemu_pnvram with no file as an argument

> and darwin1.img is an disk image with an hfs partition in it (still working
> the layout of that fs per
> http://www.insanelymac.com/forum/index.php?showtopic=144128&p=1023069&#entry1023069
> )
>
I haven't checked you image but notice it must be a pure filesystem

>
> I doesn't matter if I set gfxterm/vbe_mode/fsb or not, the best I get is an
> immediately panic'ed kernel.
> I can only see the output on a CRT monitor of a 2CPU(x4 core) EM64T server
> (black text on a _dark_ blue background - very hard to read).
>
> A Xen HVM freezes up and the text (if any) is invisible, as well as on
> several laptop LCDs (hard to really test these platforms since can't "see"
> the crash).
>
> It seems xnu_mkext works because the output differs when that line is
> ommited (complains abount not having an /Extensions for ACPI)
>
> Do you have any pointers to improve the video output?
>
Unfortunately there is no consensus yet as to how graphics should be for now
it's the following interface:
[on pc only:] vbe_mode=0xYYY # desired vga mode
 The blind mode in this patch doesn't work correctly, you are likely to get
a mysterious panic due to memory overwrite
I have done some improvements on the patch and will send it after few tests

>
> -joey
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--0015174c17b478b9440467c8b33f
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Sat, Apr 18, 2009 at 1:22 AM, Joey Ko=
rkames <span dir=3D"ltr">&lt;<a href=3D"mailto:joey%2Blists@kidfixit.com">j=
oey+lists@kidfixit.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_=
quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt =
0pt 0.8ex; padding-left: 1ex;">
I have your whole patch series applied and have been trying to use this to =
boot the PureDarwin 9 kernel (on various x86 32 &amp; 64 bit machines):<br>
<br>
menuentry &quot;PureDarwin 9 (phcoder efiemu)&quot; {<br>
 =A0 =A0 =A0 #efiemu_loadcore /osstore/STAGE1a/grub2/efiemu32.o<br>
 =A0 =A0 =A0 efiemu_loadcore /osstore/STAGE1a/grub2/efiemu64.o</blockquote>=
<div>efiemu64.o works on x64 machines only. efiemu32.o works everywhere and=
 I recommends using it. <br></div><blockquote class=3D"gmail_quote" style=
=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; p=
adding-left: 1ex;">
<br>
 =A0 =A0 =A0 efiemu_pnvram /osstore/STAGE2/DARWIN/pnvram_vars<br>
 =A0 =A0 =A0 efiemu_acpi</blockquote><div>This command is eliminated in the=
 last patch. <br></div><blockquote class=3D"gmail_quote" style=3D"border-le=
ft: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: =
1ex;">
<br>
 =A0 =A0 =A0 efiemu_prepare<br>
 =A0 =A0 =A0 =A0set fsb=3D667<br>
 =A0 =A0 =A0 xnu_kernel /osstore/STAGE2/DARWIN/live/mach_kernel -v -s rd=3D=
md0<br>
 =A0 =A0 =A0 xnu_mkext /osstore/STAGE2/DARWIN/live/System/Library/Extension=
s.mkext<br>
 =A0 =A0 =A0 xnu_ramdisk /osstore/STAGE2/DARWIN/darwin1.img<br>
<br>
}<br>
<br>
where darwin files are from:<br>
<a href=3D"http://xref.puredarwin.org/puredarwinnano0df46.tbz2" target=3D"_=
blank">http://xref.puredarwin.org/puredarwinnano0df46.tbz2</a><br>
<br>
where pnvram_vars is a blank file </blockquote><div>You may also just do ef=
iemu_pnvram with no file as an argument <br></div><blockquote class=3D"gmai=
l_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0p=
t 0pt 0.8ex; padding-left: 1ex;">
and darwin1.img is an disk image with an hfs partition in it (still working=
 the layout of that fs per <a href=3D"http://www.insanelymac.com/forum/inde=
x.php?showtopic=3D144128&amp;p=3D1023069&amp;#entry1023069" target=3D"_blan=
k">http://www.insanelymac.com/forum/index.php?showtopic=3D144128&amp;p=3D10=
23069&amp;#entry1023069</a>)<br>

</blockquote><div>I haven&#39;t checked you image but notice it must be a p=
ure filesystem <br></div><blockquote class=3D"gmail_quote" style=3D"border-=
left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left=
: 1ex;">
<br>
I doesn&#39;t matter if I set gfxterm/vbe_mode/fsb or not, the best I get i=
s an immediately panic&#39;ed kernel.<br>
I can only see the output on a CRT monitor of a 2CPU(x4 core) EM64T server =
(black text on a _dark_ blue background - very hard to read).<br>
<br>
A Xen HVM freezes up and the text (if any) is invisible, as well as on seve=
ral laptop LCDs (hard to really test these platforms since can&#39;t &quot;=
see&quot; the crash).<br>
<br>
It seems xnu_mkext works because the output differs when that line is ommit=
ed (complains abount not having an /Extensions for ACPI)<br>
<br>
Do you have any pointers to improve the video output?<br>
</blockquote><div>Unfortunately there is no consensus yet as to how graphic=
s should be for now it&#39;s the following interface:<br>[on pc only:] vbe_=
mode=3D0xYYY # desired vga mode<br>=A0The blind mode in this patch doesn&#3=
9;t work correctly, you are likely to get a mysterious panic due to memory =
overwrite<br>
I have done some improvements on the patch and will send it after few tests=
<br></div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid=
 rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br>
-joey<br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br>

--0015174c17b478b9440467c8b33f--


