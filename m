Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YQGsA-0002te-6Y
	for mharc-grub-devel@gnu.org; Tue, 24 Feb 2015 09:54:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42611)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <craig.topper@gmail.com>) id 1YQB4K-0001qq-9h
	for grub-devel@gnu.org; Tue, 24 Feb 2015 03:42:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <craig.topper@gmail.com>) id 1YQB4I-0006Y9-No
	for grub-devel@gnu.org; Tue, 24 Feb 2015 03:42:16 -0500
Received: from mail-yh0-x233.google.com ([2607:f8b0:4002:c01::233]:44667)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <craig.topper@gmail.com>) id 1YQB4I-0006Xx-Hn
	for grub-devel@gnu.org; Tue, 24 Feb 2015 03:42:14 -0500
Received: by yhaf73 with SMTP id f73so13456819yha.11
	for <grub-devel@gnu.org>; Tue, 24 Feb 2015 00:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=qFy68a2VYW1Mf4+TqzbJy/uUHdoJLIEOpd4xK6pdVGc=;
	b=Mg1XJwiOFMvn3k5LX/9D9yedb8bfziBcNWqDvIwKFHYeecJjKl5eClPF07zE/xL/xJ
	vmPBf37NK1ZIx4MNEcdcQRJU1ZO7Ri+3j9cqgmpWa3vzYL297uvC6EcE3FMIp4OSuxx3
	yztoZVs1WQqYGyJmwIoBCVaXDVLvJJsHmQP21j1tv4oh3YZcP/vXTQTc1+1vpsy1Xspb
	qw6QknBKnahhbweDOFscNwMw//L3rD0wHOPO/40HV7eqlR605+fSOd1nHQt1uYWBIllr
	wz/TLLNELTY+vXexySAdn388bDkvXFM+K+h0iB465ftMXy3OUumqMQG9AOHh5tqLjOHT
	UPlg==
MIME-Version: 1.0
X-Received: by 10.236.63.228 with SMTP id a64mr13387944yhd.41.1424767333815;
	Tue, 24 Feb 2015 00:42:13 -0800 (PST)
Received: by 10.170.120.134 with HTTP; Tue, 24 Feb 2015 00:42:13 -0800 (PST)
In-Reply-To: <1424693273.5437.193.camel@infradead.org>
References: <54E74B9D.8090605@gmail.com>
	<1424446685.5437.52.camel@infradead.org>
	<54E756EE.1030401@gmail.com>
	<1424448308.5437.57.camel@infradead.org>
	<1424449104.5437.64.camel@infradead.org>
	<CAG3jRe+oOLfww-2nvXwZqhC7ykc0i1AuHCrVfp2k0Ax3cKw0=A@mail.gmail.com>
	<1424693273.5437.193.camel@infradead.org>
Date: Tue, 24 Feb 2015 00:42:13 -0800
Message-ID: <CAF7ks-PkzPOgG0oaSQFqmaYawfOSX3goCt9c8-sc9OpznYgOcQ@mail.gmail.com>
Subject: Re: [LLVMdev] clang .code16 with -Os producing larger code that it
	needs to
From: Craig Topper <craig.topper@gmail.com>
To: David Woodhouse <dwmw2@infradead.org>
Content-Type: multipart/alternative; boundary=089e0129440cd1dd24050fd17ebe
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4002:c01::233
X-Mailman-Approved-At: Tue, 24 Feb 2015 09:54:05 -0500
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	LLVM Developers Mailing List <llvmdev@cs.uiuc.edu>,
	=?UTF-8?Q?Rafael_Esp=C3=ADndola?= <rafael.espindola@gmail.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 24 Feb 2015 08:42:18 -0000

--089e0129440cd1dd24050fd17ebe
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Does gas really relax from 16-bit addresses to 32-bit address as necessary?
I played around briefly and it looks like gas will only emit 16-bit
addresses in 16-bit mode unless addr32 is prefixed. Even for an external
symbol it only emitted a 16-bit relocation type until I added addr32.

I wonder if we shouldn't fix the x86 encoder to use 16-bit addresses in
16-bit mode. (Actually I think we're emitting 0x67 prefix because the
displacement size check in Is16BitMemOperand doesn't like cases where
displacement isExpr instead of isImm). And maybe override the mode in
SubTargetInfo around the EmitInstruction call for any that specifies
"addr32" in 16-bit mode or "addr16" in 32-bit mode?

That doesn't help with jumps though since they do need their opcode
switched to JMP_2 instead of JMP_4. Again I can't prove that gas will
further relax 2-byte to 4-byte without addr32. I think we either need to
again change SubTargetInfo and pass it into relaxInstruction OR we could
create new 16-bit mode only 1-byte jumps that we can parse based on mode
and relax to the 2 byte form.

On Mon, Feb 23, 2015 at 4:07 AM, David Woodhouse <dwmw2@infradead.org>
wrote:

> On Fri, 2015-02-20 at 13:47 -0500, Rafael Esp=C3=ADndola wrote:
> > > Your task, should you choose to accept it, is to make it cope with
> other
> > > forms of relaxation where necessary.
> >
> > And if not, please open a bug :-)
>
> http://llvm.org/bugs/show_bug.cgi?id=3D22662
>
> FWIW I could reproduce the 'movl foo, %ebx' one but a relative jump
> *was* using 16 bits (although gas uses 8):
>
>  $ cat foo.S
> .code16
>         jae foo
>         movl (foo), %ebx
> foo:
>  $ gcc -c -oa.out foo.S   ; llvm-objdump -d -triple=3Di686-pc-linux-code1=
6
>
> a.out:  file format ELF64-x86-64
>
> Disassembly of section .text:
> .text:
>        0:       73 05                                           jae     5
>        2:       66 8b 1e 00 00                                  movl    0=
,
> %ebx
>  $ llvm-mc -filetype=3Dobj foo.S | llvm-objdump -d
> -triple=3Di686-pc-linux-code16 -
>
> <stdin>:        file format ELF64-x86-64
>
> Disassembly of section .text:
> .text:
>        0:       0f 83 08 00                                     jae     8
>        4:       67 66 8b 1d 00 00 00 00                         movl    0=
,
> %ebx
>
>
> --
> dwmw2
>
> _______________________________________________
> LLVM Developers mailing list
> LLVMdev@cs.uiuc.edu         http://llvm.cs.uiuc.edu
> http://lists.cs.uiuc.edu/mailman/listinfo/llvmdev
>
>


--=20
~Craig

--089e0129440cd1dd24050fd17ebe
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Does gas really relax from 16-bit addresses to 32-bit addr=
ess as necessary? I played around briefly and it looks like gas will only e=
mit 16-bit addresses in 16-bit mode unless addr32 is prefixed. Even for an =
external symbol it only emitted a 16-bit relocation type until I added addr=
32.<div><br></div><div>I wonder if we shouldn&#39;t fix the x86 encoder to =
use 16-bit addresses in 16-bit mode. (Actually I think we&#39;re emitting 0=
x67 prefix because the displacement size check in Is16BitMemOperand doesn&#=
39;t like cases where displacement isExpr instead of isImm). And maybe over=
ride the mode in SubTargetInfo around the EmitInstruction call for any that=
 specifies &quot;addr32&quot; in 16-bit mode or &quot;addr16&quot; in 32-bi=
t mode?</div><div><br></div><div>That doesn&#39;t help with jumps though si=
nce they do need their opcode switched to JMP_2 instead of JMP_4. Again I c=
an&#39;t prove that gas will further relax 2-byte to 4-byte without addr32.=
 I think we either need to again change SubTargetInfo and pass it into rela=
xInstruction OR we could create new 16-bit mode only 1-byte jumps that we c=
an parse based on mode and relax to the 2 byte form.</div></div><div class=
=3D"gmail_extra"><br><div class=3D"gmail_quote">On Mon, Feb 23, 2015 at 4:0=
7 AM, David Woodhouse <span dir=3D"ltr">&lt;<a href=3D"mailto:dwmw2@infrade=
ad.org" target=3D"_blank">dwmw2@infradead.org</a>&gt;</span> wrote:<br><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #c=
cc solid;padding-left:1ex">On Fri, 2015-02-20 at 13:47 -0500, Rafael Esp=C3=
=ADndola wrote:<br>
&gt; &gt; Your task, should you choose to accept it, is to make it cope wit=
h other<br>
&gt; &gt; forms of relaxation where necessary.<br>
&gt;<br>
&gt; And if not, please open a bug :-)<br>
<br>
<a href=3D"http://llvm.org/bugs/show_bug.cgi?id=3D22662" target=3D"_blank">=
http://llvm.org/bugs/show_bug.cgi?id=3D22662</a><br>
<br>
FWIW I could reproduce the &#39;movl foo, %ebx&#39; one but a relative jump=
<br>
*was* using 16 bits (although gas uses 8):<br>
<br>
=C2=A0$ cat foo.S<br>
.code16<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 jae foo<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 movl (foo), %ebx<br>
foo:<br>
=C2=A0$ gcc -c -oa.out foo.S=C2=A0 =C2=A0; llvm-objdump -d -triple=3Di686-p=
c-linux-code16<br>
<br>
a.out:=C2=A0 file format ELF64-x86-64<br>
<br>
Disassembly of section .text:<br>
.text:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A00:=C2=A0 =C2=A0 =C2=A0 =C2=A073 05=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0jae=C2=A0=
 =C2=A0 =C2=A05<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A02:=C2=A0 =C2=A0 =C2=A0 =C2=A066 8b 1e 00 00=C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 movl=C2=A0 =C2=A0 0, %ebx<br>
=C2=A0$ llvm-mc -filetype=3Dobj foo.S | llvm-objdump -d -triple=3Di686-pc-l=
inux-code16 -<br>
<br>
&lt;stdin&gt;:=C2=A0 =C2=A0 =C2=A0 =C2=A0 file format ELF64-x86-64<br>
<br>
Disassembly of section .text:<br>
.text:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A00:=C2=A0 =C2=A0 =C2=A0 =C2=A00f 83 08 00=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0jae=C2=A0 =C2=A0 =C2=A0=
8<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A04:=C2=A0 =C2=A0 =C2=A0 =C2=A067 66 8b 1d 00 00 0=
0 00=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0movl=C2=A0 =C2=A0 0, %ebx<br>
<span class=3D"HOEnZb"><font color=3D"#888888"><br>
<br>
--<br>
dwmw2<br>
</font></span><br>_______________________________________________<br>
LLVM Developers mailing list<br>
<a href=3D"mailto:LLVMdev@cs.uiuc.edu">LLVMdev@cs.uiuc.edu</a>=C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0<a href=3D"http://llvm.cs.uiuc.edu" target=3D"_blank">=
http://llvm.cs.uiuc.edu</a><br>
<a href=3D"http://lists.cs.uiuc.edu/mailman/listinfo/llvmdev" target=3D"_bl=
ank">http://lists.cs.uiuc.edu/mailman/listinfo/llvmdev</a><br>
<br></blockquote></div><br><br clear=3D"all"><div><br></div>-- <br><div cla=
ss=3D"gmail_signature">~Craig</div>
</div>

--089e0129440cd1dd24050fd17ebe--

