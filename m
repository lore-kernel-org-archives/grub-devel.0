Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pluop-0001Io-Mt
	for mharc-grub-devel@gnu.org; Sat, 05 Feb 2011 21:57:43 -0500
Received: from [140.186.70.92] (port=40677 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pluom-0001II-Lo
	for grub-devel@gnu.org; Sat, 05 Feb 2011 21:57:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nweibley@gmail.com>) id 1Pluol-0005vy-0c
	for grub-devel@gnu.org; Sat, 05 Feb 2011 21:57:40 -0500
Received: from mail-iw0-f169.google.com ([209.85.214.169]:39114)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nweibley@gmail.com>) id 1Pluok-0005vo-RO
	for grub-devel@gnu.org; Sat, 05 Feb 2011 21:57:38 -0500
Received: by iwc10 with SMTP id 10so3961139iwc.0
	for <grub-devel@gnu.org>; Sat, 05 Feb 2011 18:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:from:date:message-id:subject:to
	:content-type; bh=j1u7NHd/IQg1CaZ/vyIkyTJBJrSYWLYDikplC+VzLlE=;
	b=vdV5kqvaYP+NWxhAJPcx/px1MsTEFI8OA0I5kpL/1WnGZhxY3JbJryXlNYrmFnAV+c
	tAjfptfobVdcluMGbEJ5HCEt1w6Jm9Dl0kUkcaQA1T4W7ACpk8YtTBWks4xV1LXrAYnE
	rY6yCoRZgp10QyrzovLv6R5qZEGyI7J94+sq8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=tdrYxyk2THur3OyVa2zcY4eNYLCpmE0a2JylETWiajSoS4qLLzOaJcxeqsRtTcWVbw
	kr6C0jd5vmSZ6UPBUiqKMrJhhDNoN5F4VmkhH4Ih3fn0SfMhTtRTDbzJtQEa3jbQRu+i
	lrcx2SpG64abAiXAL0ZR4gcxaeee5B+R6LZGM=
Received: by 10.231.200.139 with SMTP id ew11mr15228392ibb.128.1296961056619; 
	Sat, 05 Feb 2011 18:57:36 -0800 (PST)
MIME-Version: 1.0
Received: by 10.231.75.160 with HTTP; Sat, 5 Feb 2011 18:57:06 -0800 (PST)
From: Nate Weibley <nweibley@gmail.com>
Date: Sat, 5 Feb 2011 21:57:06 -0500
Message-ID: <AANLkTinGZAy-fucAUeoVA++SXFqDv5zBg3nwC4XeCRbR@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=90e6ba61537a113d4d049b9447a0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.169
Subject: Re: AMI Aptio EFI booting problems on ASUS G73SW-A1
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 06 Feb 2011 02:57:42 -0000

--90e6ba61537a113d4d049b9447a0
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

On Fri, Feb 4, 2011 at 12:01 PM, <grub-devel-request@gnu.org> wrote:

> Date: Fri, 04 Feb 2011 19:19:34 +0300
> From: Vladimir '?-coder/phcoder' Serbinenko     <phcoder@gmail.com>
> Subject: Re: AMI Aptio EFI booting problems on ASUS G73SW-A1
> To: grub-devel@gnu.org
> Message-ID: <4D4C2716.7080201@gmail.com>
> Content-Type: text/plain; charset=3D"utf-8"
>
> On 02/04/2011 04:54 PM, Nate Weibley wrote:
> > Hey GRUB devs,
> >
> > I've been having some trouble getting GRUB2 to load Arch x86_64 on my
> > ASUS G73SW-A1. Specifically, if I do not specify noefi on the kernel
> > command line in my grub.cfg everything stalls at initrd.
> I don't think that it gets so far as initrd and actually panics early.
> > I'm building GRUB2 from the bzr repo, so to my knowledge it should be
> > up-to-date.
> >
> "noefi" isn't handled at all by GRUB itself. It's just a parameter that
> it transfers to linux. So if it makes a difference. It's either:
> a) (most likely) Linux doesn't handle your EFI either because of EFI or
> Linux bugs
> b) GRUB passes incorrect EFI pointers. Considering that this operation
> is trivial, I think this is unlikely.
> GRUB can't do anything for (a). Well it could but not anything in a sane
> way. I suggest trying different Linuxes (kernels) E.g. Ubuntu, Debian,
> Red Hat, git.
>
> > I substituted noefi for add_efi_memmap and added set debug=3Dall before
> > initrd is used.
> >
> add_efi_memmap should do any difference at all. It just makes Linux redo
> some of GRUB's job.
> > The system stalled again, but I did get /some /debugging output. A
> > link to the output is below; apologies for having to take a picture
> > with my cell phone as the laptop does not have a usable serial port
> > for capture.
> > http://imgur.com/40lLO
> > I should point out that adding set debug=3Dall appears to stall the
> > system at the same point even if noefi is still set for the kernel...
> > so perhaps this stall is not indicative of the initrd failure. I read
> > through the thread suggesting that there was a bug present with system
> > over 8GB, but it was my impression that the bug was patched.
> Are you sure? It may be indicative of a failure when printing debug
> output. Previously there was such bug when GRUB tried to use already
> finalised EFI services to print debug output but AFAICT it's already fixe=
d.
> > If I can provide any additional info or take any additional debugging
> > steps, please let me know.
> >
> > --
> > --Nate Weibley
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
Vladimir,
Per your suggestion I tried other linux distros with various kernels. So fa=
r
none of the EFI enabled distros are working. They do work if booted via BIO=
S
though, of course. Windows 7 64bit *does * boot appropriately via EFI, so
it's hard to say where the fault is. If Windows is booting though, it seems
more likely something is going wrong in the Linux kernel EFI handling, or
perhaps as you say GRUB is passing incorrect pointers. Either way, they all
exhibit the exact same behavior... the kernel is loaded, and at the point
init should be called, the system stalls with no debug or error message.

I will continue testing as kernel revisions are released, but I'm not sure
how else I can bang away at trying to get EFI to boot without any sort of
error message or debugging info.

--=20
--Nate Weibley

--90e6ba61537a113d4d049b9447a0
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote">On Fri, Feb 4, 2011 at 12:01 PM,  <span dir=3D"l=
tr">&lt;<a href=3D"mailto:grub-devel-request@gnu.org">grub-devel-request@gn=
u.org</a>&gt;</span> wrote:</div><div class=3D"gmail_quote"><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex;">


Date: Fri, 04 Feb 2011 19:19:34 +0300<br>
From: Vladimir &#39;?-coder/phcoder&#39; Serbinenko =C2=A0 =C2=A0 &lt;<a hr=
ef=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;<br>
Subject: Re: AMI Aptio EFI booting problems on ASUS G73SW-A1<br>
To: <a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a><br>
Message-ID: &lt;<a href=3D"mailto:4D4C2716.7080201@gmail.com">4D4C2716.7080=
201@gmail.com</a>&gt;<br>
Content-Type: text/plain; charset=3D&quot;utf-8&quot;<br>
<br>
On 02/04/2011 04:54 PM, Nate Weibley wrote:<br>
&gt; Hey GRUB devs,<br>
&gt;<br>
&gt; I&#39;ve been having some trouble getting GRUB2 to load Arch x86_64 on=
 my<br>
&gt; ASUS G73SW-A1. Specifically, if I do not specify noefi on the kernel<b=
r>
&gt; command line in my grub.cfg everything stalls at initrd.<br>
I don&#39;t think that it gets so far as initrd and actually panics early.<=
br>
&gt; I&#39;m building GRUB2 from the bzr repo, so to my knowledge it should=
 be<br>
&gt; up-to-date.<br>
&gt;<br>
&quot;noefi&quot; isn&#39;t handled at all by GRUB itself. It&#39;s just a =
parameter that<br>
it transfers to linux. So if it makes a difference. It&#39;s either:<br>
a) (most likely) Linux doesn&#39;t handle your EFI either because of EFI or=
<br>
Linux bugs<br>
b) GRUB passes incorrect EFI pointers. Considering that this operation<br>
is trivial, I think this is unlikely.<br>
GRUB can&#39;t do anything for (a). Well it could but not anything in a san=
e<br>
way. I suggest trying different Linuxes (kernels) E.g. Ubuntu, Debian,<br>
Red Hat, git.<br>
<br>
&gt; I substituted noefi for add_efi_memmap and added set debug=3Dall befor=
e<br>
&gt; initrd is used.<br>
&gt;<br>
add_efi_memmap should do any difference at all. It just makes Linux redo<br=
>
some of GRUB&#39;s job.<br>
&gt; The system stalled again, but I did get /some /debugging output. A<br>
&gt; link to the output is below; apologies for having to take a picture<br=
>
&gt; with my cell phone as the laptop does not have a usable serial port<br=
>
&gt; for capture.<br>
&gt; <a href=3D"http://imgur.com/40lLO" target=3D"_blank">http://imgur.com/=
40lLO</a><br>
&gt; I should point out that adding set debug=3Dall appears to stall the<br=
>
&gt; system at the same point even if noefi is still set for the kernel...<=
br>
&gt; so perhaps this stall is not indicative of the initrd failure. I read<=
br>
&gt; through the thread suggesting that there was a bug present with system=
<br>
&gt; over 8GB, but it was my impression that the bug was patched.<br>
Are you sure? It may be indicative of a failure when printing debug<br>
output. Previously there was such bug when GRUB tried to use already<br>
finalised EFI services to print debug output but AFAICT it&#39;s already fi=
xed.<br>
&gt; If I can provide any additional info or take any additional debugging<=
br>
&gt; steps, please let me know.<br>
&gt;<br>
&gt; --<br>
&gt; --Nate Weibley<br>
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
--<br>
Regards<br>
Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko<br>
</blockquote></div>Vladimir,<div>Per your suggestion I tried other linux di=
stros with various kernels. So far none of the EFI enabled distros are work=
ing. They do work if booted via BIOS though, of course. Windows 7 64bit <i>=
does </i>=C2=A0boot appropriately via EFI, so it&#39;s hard to say where th=
e fault is. If Windows is booting though, it seems more likely something is=
 going wrong in the Linux kernel EFI handling, or perhaps as you say GRUB i=
s passing incorrect pointers. Either way, they all exhibit the exact same b=
ehavior... the kernel is loaded, and at the point init should be called, th=
e system stalls with no debug or error message.=C2=A0</div>

<div><br></div><div>I will continue testing as kernel revisions are release=
d, but I&#39;m not sure how else I can bang away at trying to get EFI to bo=
ot without any sort of error message or debugging info.</div><div><br>
</div>
<div>--=C2=A0</div><div>--Nate Weibley<br>
</div>

--90e6ba61537a113d4d049b9447a0--

