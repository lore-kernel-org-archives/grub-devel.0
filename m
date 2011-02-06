Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pm85f-0008JI-Ux
	for mharc-grub-devel@gnu.org; Sun, 06 Feb 2011 12:07:59 -0500
Received: from [140.186.70.92] (port=51540 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pm85d-0008Iq-L7
	for grub-devel@gnu.org; Sun, 06 Feb 2011 12:07:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nweibley@gmail.com>) id 1Pm85a-0000BL-Ja
	for grub-devel@gnu.org; Sun, 06 Feb 2011 12:07:57 -0500
Received: from mail-iw0-f169.google.com ([209.85.214.169]:42125)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nweibley@gmail.com>) id 1Pm85a-0000BA-Cu
	for grub-devel@gnu.org; Sun, 06 Feb 2011 12:07:54 -0500
Received: by iwc10 with SMTP id 10so4403600iwc.0
	for <grub-devel@gnu.org>; Sun, 06 Feb 2011 09:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-type;
	bh=WIoqJmLo4Algrpe+NSot4otZDIWdvypnnfA3FB1gSWM=;
	b=ac9fkhCZskn8dzoBIRNOOoWmxJcQmhglf4MJgzQYRJUHFZMIFQVk81M8EW6FMN+RR1
	VIZRxxMu8vTpdwC8EdIeocwMhjj/sw/RiRPd0MY7E0F7FIRuHDPMOR73wZjd9rLfV1j3
	igzyDGDr9Ywje2/8rZa+FQsGEf1gPFhMPJMFc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=xQo1FXv5HGETUu+FkiUkD79MJpjsTUm6OfZBeDt6t26FZDAPLW6ujm+IJy1nH8M/gv
	ua2ytPPPlUDLI+B2oT+Nei+q/rp3wOZMXoeNZQ65+NjfBNp3jepwFrztq9WX/faohx2j
	M3aPO11jmwhv5ofm0AUlRW3EQhuj/S7nVmicU=
Received: by 10.231.200.139 with SMTP id ew11mr15992057ibb.128.1297012073486; 
	Sun, 06 Feb 2011 09:07:53 -0800 (PST)
MIME-Version: 1.0
Received: by 10.231.75.160 with HTTP; Sun, 6 Feb 2011 09:07:23 -0800 (PST)
In-Reply-To: <4D4E955F.8090004@gmail.com>
References: <AANLkTinGZAy-fucAUeoVA++SXFqDv5zBg3nwC4XeCRbR@mail.gmail.com>
	<4D4E955F.8090004@gmail.com>
From: Nate Weibley <nweibley@gmail.com>
Date: Sun, 6 Feb 2011 12:07:23 -0500
Message-ID: <AANLkTi=x4Qou23dHOpy1k+MovvqYiVo5=hP5QC-521NH@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=90e6ba61537ae8da02049ba02753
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
X-List-Received-Date: Sun, 06 Feb 2011 17:07:59 -0000

--90e6ba61537ae8da02049ba02753
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

2011/2/6 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>

> On 02/06/2011 05:57 AM, Nate Weibley wrote:
> > On Fri, Feb 4, 2011 at 12:01 PM, <grub-devel-request@gnu.org
> > <mailto:grub-devel-request@gnu.org>> wrote:
> >
> >     Date: Fri, 04 Feb 2011 19:19:34 +0300
> >     From: Vladimir '?-coder/phcoder' Serbinenko     <phcoder@gmail.com
> >     <mailto:phcoder@gmail.com>>
> >     Subject: Re: AMI Aptio EFI booting problems on ASUS G73SW-A1
> >     To: grub-devel@gnu.org <mailto:grub-devel@gnu.org>
> >     Message-ID: <4D4C2716.7080201@gmail.com
> >     <mailto:4D4C2716.7080201@gmail.com>>
> >     Content-Type: text/plain; charset=3D"utf-8"
> >
> >     On 02/04/2011 04:54 PM, Nate Weibley wrote:
> >     > Hey GRUB devs,
> >     >
> >     > I've been having some trouble getting GRUB2 to load Arch x86_64
> >     on my
> >     > ASUS G73SW-A1. Specifically, if I do not specify noefi on the
> kernel
> >     > command line in my grub.cfg everything stalls at initrd.
> >     I don't think that it gets so far as initrd and actually panics
> early.
> >     > I'm building GRUB2 from the bzr repo, so to my knowledge it
> >     should be
> >     > up-to-date.
> >     >
> >     "noefi" isn't handled at all by GRUB itself. It's just a parameter
> >     that
> >     it transfers to linux. So if it makes a difference. It's either:
> >     a) (most likely) Linux doesn't handle your EFI either because of
> >     EFI or
> >     Linux bugs
> >     b) GRUB passes incorrect EFI pointers. Considering that this
> operation
> >     is trivial, I think this is unlikely.
> >     GRUB can't do anything for (a). Well it could but not anything in
> >     a sane
> >     way. I suggest trying different Linuxes (kernels) E.g. Ubuntu,
> Debian,
> >     Red Hat, git.
> >
> >     > I substituted noefi for add_efi_memmap and added set debug=3Dall
> >     before
> >     > initrd is used.
> >     >
> >     add_efi_memmap should do any difference at all. It just makes
> >     Linux redo
> >     some of GRUB's job.
> >     > The system stalled again, but I did get /some /debugging output. =
A
> >     > link to the output is below; apologies for having to take a pictu=
re
> >     > with my cell phone as the laptop does not have a usable serial po=
rt
> >     > for capture.
> >     > http://imgur.com/40lLO
> >     > I should point out that adding set debug=3Dall appears to stall t=
he
> >     > system at the same point even if noefi is still set for the
> >     kernel...
> >     > so perhaps this stall is not indicative of the initrd failure. I
> >     read
> >     > through the thread suggesting that there was a bug present with
> >     system
> >     > over 8GB, but it was my impression that the bug was patched.
> >     Are you sure? It may be indicative of a failure when printing debug
> >     output. Previously there was such bug when GRUB tried to use alread=
y
> >     finalised EFI services to print debug output but AFAICT it's
> >     already fixed.
> >     > If I can provide any additional info or take any additional
> >     debugging
> >     > steps, please let me know.
> >     >
> >     > --
> >     > --Nate Weibley
> >     >
> >     >
> >     > _______________________________________________
> >     > Grub-devel mailing list
> >     > Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
> >     > http://lists.gnu.org/mailman/listinfo/grub-devel
> >     >
> >
> >
> >     --
> >     Regards
> >     Vladimir '=CF=86-coder/phcoder' Serbinenko
> >
> > Vladimir,
> > Per your suggestion I tried other linux distros with various kernels.
> > So far none of the EFI enabled distros are working. They do work if
> > booted via BIOS though, of course. Windows 7 64bit /does / boot
> > appropriately via EFI, so it's hard to say where the fault is. If
> > Windows is booting though, it seems more likely something is going
> > wrong in the Linux kernel EFI handling, or perhaps as you say GRUB is
> > passing incorrect pointers. Either way, they all exhibit the exact
> > same behavior... the kernel is loaded, and at the point init should be
> > called, the system stalls with no debug or error message.
> On EFI Linux has no early printk other than to a serial. So you receive
> no messages unless you're connected to serial. It makes diagnosis much
> more difficult.
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
> I'll say! I was hoping there would be a way to pass messages back through
grub like some sort of virtual serial port or to virtualize this but allow
interaction with my actual system EFI. Barring that, I can't even fathom ho=
w
I'd approach the next step of debugging. AFAIK this chipset doesn't
even *support
*legacy serial, so I couldn't even open my laptop and tap into some
traces/pads to get RS-232 out. I guess the best I can do is wait and see if
future kernels adhere more closely to the pure EFI spec and hope that's wha=
t
is allowing windows to boot.




--=20
--Nate Weibley

--90e6ba61537ae8da02049ba02753
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote">2011/2/6 Vladimir &#39;=CF=86-coder/phcoder&#39;=
 Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com">phco=
der@gmail.com</a>&gt;</span><br><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;">

<div class=3D"im">On 02/06/2011 05:57 AM, Nate Weibley wrote:<br>
&gt; On Fri, Feb 4, 2011 at 12:01 PM, &lt;<a href=3D"mailto:grub-devel-requ=
est@gnu.org">grub-devel-request@gnu.org</a><br>
</div><div class=3D"im">&gt; &lt;mailto:<a href=3D"mailto:grub-devel-reques=
t@gnu.org">grub-devel-request@gnu.org</a>&gt;&gt; wrote:<br>
&gt;<br>
&gt; =C2=A0 =C2=A0 Date: Fri, 04 Feb 2011 19:19:34 +0300<br>
&gt; =C2=A0 =C2=A0 From: Vladimir &#39;?-coder/phcoder&#39; Serbinenko =C2=
=A0 =C2=A0 &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a><b=
r>
</div>&gt; =C2=A0 =C2=A0 &lt;mailto:<a href=3D"mailto:phcoder@gmail.com">ph=
coder@gmail.com</a>&gt;&gt;<br>
<div class=3D"im">&gt; =C2=A0 =C2=A0 Subject: Re: AMI Aptio EFI booting pro=
blems on ASUS G73SW-A1<br>
</div>&gt; =C2=A0 =C2=A0 To: <a href=3D"mailto:grub-devel@gnu.org">grub-dev=
el@gnu.org</a> &lt;mailto:<a href=3D"mailto:grub-devel@gnu.org">grub-devel@=
gnu.org</a>&gt;<br>
<div class=3D"im">&gt; =C2=A0 =C2=A0 Message-ID: &lt;<a href=3D"mailto:4D4C=
2716.7080201@gmail.com">4D4C2716.7080201@gmail.com</a><br>
</div>&gt; =C2=A0 =C2=A0 &lt;mailto:<a href=3D"mailto:4D4C2716.7080201@gmai=
l.com">4D4C2716.7080201@gmail.com</a>&gt;&gt;<br>
<div><div></div><div class=3D"h5">&gt; =C2=A0 =C2=A0 Content-Type: text/pla=
in; charset=3D&quot;utf-8&quot;<br>
&gt;<br>
&gt; =C2=A0 =C2=A0 On 02/04/2011 04:54 PM, Nate Weibley wrote:<br>
&gt; =C2=A0 =C2=A0 &gt; Hey GRUB devs,<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt; I&#39;ve been having some trouble getting GRUB2 to =
load Arch x86_64<br>
&gt; =C2=A0 =C2=A0 on my<br>
&gt; =C2=A0 =C2=A0 &gt; ASUS G73SW-A1. Specifically, if I do not specify no=
efi on the kernel<br>
&gt; =C2=A0 =C2=A0 &gt; command line in my grub.cfg everything stalls at in=
itrd.<br>
&gt; =C2=A0 =C2=A0 I don&#39;t think that it gets so far as initrd and actu=
ally panics early.<br>
&gt; =C2=A0 =C2=A0 &gt; I&#39;m building GRUB2 from the bzr repo, so to my =
knowledge it<br>
&gt; =C2=A0 =C2=A0 should be<br>
&gt; =C2=A0 =C2=A0 &gt; up-to-date.<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &quot;noefi&quot; isn&#39;t handled at all by GRUB itsel=
f. It&#39;s just a parameter<br>
&gt; =C2=A0 =C2=A0 that<br>
&gt; =C2=A0 =C2=A0 it transfers to linux. So if it makes a difference. It&#=
39;s either:<br>
&gt; =C2=A0 =C2=A0 a) (most likely) Linux doesn&#39;t handle your EFI eithe=
r because of<br>
&gt; =C2=A0 =C2=A0 EFI or<br>
&gt; =C2=A0 =C2=A0 Linux bugs<br>
&gt; =C2=A0 =C2=A0 b) GRUB passes incorrect EFI pointers. Considering that =
this operation<br>
&gt; =C2=A0 =C2=A0 is trivial, I think this is unlikely.<br>
&gt; =C2=A0 =C2=A0 GRUB can&#39;t do anything for (a). Well it could but no=
t anything in<br>
&gt; =C2=A0 =C2=A0 a sane<br>
&gt; =C2=A0 =C2=A0 way. I suggest trying different Linuxes (kernels) E.g. U=
buntu, Debian,<br>
&gt; =C2=A0 =C2=A0 Red Hat, git.<br>
&gt;<br>
&gt; =C2=A0 =C2=A0 &gt; I substituted noefi for add_efi_memmap and added se=
t debug=3Dall<br>
&gt; =C2=A0 =C2=A0 before<br>
&gt; =C2=A0 =C2=A0 &gt; initrd is used.<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 add_efi_memmap should do any difference at all. It just =
makes<br>
&gt; =C2=A0 =C2=A0 Linux redo<br>
&gt; =C2=A0 =C2=A0 some of GRUB&#39;s job.<br>
&gt; =C2=A0 =C2=A0 &gt; The system stalled again, but I did get /some /debu=
gging output. A<br>
&gt; =C2=A0 =C2=A0 &gt; link to the output is below; apologies for having t=
o take a picture<br>
&gt; =C2=A0 =C2=A0 &gt; with my cell phone as the laptop does not have a us=
able serial port<br>
&gt; =C2=A0 =C2=A0 &gt; for capture.<br>
&gt; =C2=A0 =C2=A0 &gt; <a href=3D"http://imgur.com/40lLO" target=3D"_blank=
">http://imgur.com/40lLO</a><br>
&gt; =C2=A0 =C2=A0 &gt; I should point out that adding set debug=3Dall appe=
ars to stall the<br>
&gt; =C2=A0 =C2=A0 &gt; system at the same point even if noefi is still set=
 for the<br>
&gt; =C2=A0 =C2=A0 kernel...<br>
&gt; =C2=A0 =C2=A0 &gt; so perhaps this stall is not indicative of the init=
rd failure. I<br>
&gt; =C2=A0 =C2=A0 read<br>
&gt; =C2=A0 =C2=A0 &gt; through the thread suggesting that there was a bug =
present with<br>
&gt; =C2=A0 =C2=A0 system<br>
&gt; =C2=A0 =C2=A0 &gt; over 8GB, but it was my impression that the bug was=
 patched.<br>
&gt; =C2=A0 =C2=A0 Are you sure? It may be indicative of a failure when pri=
nting debug<br>
&gt; =C2=A0 =C2=A0 output. Previously there was such bug when GRUB tried to=
 use already<br>
&gt; =C2=A0 =C2=A0 finalised EFI services to print debug output but AFAICT =
it&#39;s<br>
&gt; =C2=A0 =C2=A0 already fixed.<br>
&gt; =C2=A0 =C2=A0 &gt; If I can provide any additional info or take any ad=
ditional<br>
&gt; =C2=A0 =C2=A0 debugging<br>
&gt; =C2=A0 =C2=A0 &gt; steps, please let me know.<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt; --<br>
&gt; =C2=A0 =C2=A0 &gt; --Nate Weibley<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt; _______________________________________________<br>
&gt; =C2=A0 =C2=A0 &gt; Grub-devel mailing list<br>
</div></div>&gt; =C2=A0 =C2=A0 &gt; <a href=3D"mailto:Grub-devel@gnu.org">G=
rub-devel@gnu.org</a> &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.org">Grub=
-devel@gnu.org</a>&gt;<br>
<div class=3D"im">&gt; =C2=A0 =C2=A0 &gt; <a href=3D"http://lists.gnu.org/m=
ailman/listinfo/grub-devel" target=3D"_blank">http://lists.gnu.org/mailman/=
listinfo/grub-devel</a><br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt;<br>
&gt;<br>
&gt; =C2=A0 =C2=A0 --<br>
&gt; =C2=A0 =C2=A0 Regards<br>
&gt; =C2=A0 =C2=A0 Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko<br>
&gt;<br>
&gt; Vladimir,<br>
&gt; Per your suggestion I tried other linux distros with various kernels.<=
br>
&gt; So far none of the EFI enabled distros are working. They do work if<br=
>
&gt; booted via BIOS though, of course. Windows 7 64bit /does / boot<br>
&gt; appropriately via EFI, so it&#39;s hard to say where the fault is. If<=
br>
&gt; Windows is booting though, it seems more likely something is going<br>
&gt; wrong in the Linux kernel EFI handling, or perhaps as you say GRUB is<=
br>
&gt; passing incorrect pointers. Either way, they all exhibit the exact<br>
&gt; same behavior... the kernel is loaded, and at the point init should be=
<br>
&gt; called, the system stalls with no debug or error message.<br>
</div>On EFI Linux has no early printk other than to a serial. So you recei=
ve<br>
no messages unless you&#39;re connected to serial. It makes diagnosis much<=
br>
more difficult.<br>
<div class=3D"im">--</div><div><div class=3D"h5">
Regards<br>
Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko<br>
<br><br></div></div></blockquote></div>I&#39;ll say! I was hoping there wou=
ld be a way to pass messages back through grub like some sort of virtual se=
rial port or to virtualize this but allow interaction with my actual system=
 EFI. Barring that, I can&#39;t even fathom how I&#39;d approach the next s=
tep of debugging. AFAIK this chipset doesn&#39;t even <i>support </i>legacy=
 serial, so I couldn&#39;t even open my laptop and tap into some traces/pad=
s to get RS-232 out. I guess the best I can do is wait and see if future ke=
rnels adhere more closely to the pure EFI spec and hope that&#39;s what is =
allowing windows to boot.<div>

<br><div><div><br></div><div><br clear=3D"all"><br>-- <br>--Nate Weibley<br=
>
</div></div></div>

--90e6ba61537ae8da02049ba02753--

