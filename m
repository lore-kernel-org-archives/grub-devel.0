Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SbG2M-0005ht-AA
	for mharc-grub-devel@gnu.org; Sun, 03 Jun 2012 15:00:26 -0400
Received: from eggs.gnu.org ([208.118.235.92]:39860)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <parul.aggarwal@sibridgetech.com>) id 1SbG2J-0005hk-An
	for grub-devel@gnu.org; Sun, 03 Jun 2012 15:00:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <parul.aggarwal@sibridgetech.com>) id 1SbG2H-0000sm-63
	for grub-devel@gnu.org; Sun, 03 Jun 2012 15:00:22 -0400
Received: from mail-pb0-f41.google.com ([209.85.160.41]:47748)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <parul.aggarwal@sibridgetech.com>) id 1SbG2G-0000sN-St
	for grub-devel@gnu.org; Sun, 03 Jun 2012 15:00:21 -0400
Received: by pbbrp2 with SMTP id rp2so5303810pbb.0
	for <grub-devel@gnu.org>; Sun, 03 Jun 2012 12:00:17 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:x-gm-message-state;
	bh=cpCFyPyxNVz36acMbkGdnmW2wcH6KtAUWbTHL9xlywc=;
	b=J0ywgHLq3W/LdH5K+hj7yYmU2NaUDjgYzCHsoUbRz43UhpEYsai5nCi0NhCLdpbqXa
	fa/M/G3ZPPBlbTOln64oLa2nz7Ac0cpLWqk247nyLQrZlNgmHF/OVYr4hhCE+gIITiAz
	eMshzg20Vp/3KIWle3Y8/sSSHjMpfRsoaG7enco2tHu5JSeIhI/KO2XEQP0V/lHMI39d
	NIHPSiPuR4wwVzDKIq1jA4jSTigBnJzyj4ycfV1iDn2p6tt65VMmm5xkWGmZLbnj0fY/
	esPI4ye2Rp9o/I9u+/QBqMSYvH2jt2uOf08ne0Ppc/mCt9P5oQe2aNEuCjrEdKU945lv
	jM/Q==
MIME-Version: 1.0
Received: by 10.68.239.228 with SMTP id vv4mr32221456pbc.6.1338750017655; Sun,
	03 Jun 2012 12:00:17 -0700 (PDT)
Received: by 10.68.16.36 with HTTP; Sun, 3 Jun 2012 12:00:17 -0700 (PDT)
In-Reply-To: <4FC74761.6030206@gmail.com>
References: <CAEcpi1KmRTmu22Uhyn2ASLFU=v7wgDri6fYEV5uJke+aZQaqew@mail.gmail.com>
	<4FC73DDD.1000909@gmail.com>
	<CAEcpi1KycuBGHzpx8FoUeN3E=iYUcqusG8TY6+R2y1VFeficLg@mail.gmail.com>
	<4FC74761.6030206@gmail.com>
Date: Mon, 4 Jun 2012 00:30:17 +0530
Message-ID: <CAEcpi1+B-U-OyBsid=93z9fL8eSj_bjXAPwEWmEps54j0=27eg@mail.gmail.com>
Subject: Re: Standalone Application in GRUB
From: Parul Aggarwal <parul.aggarwal@sibridgetech.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b3390173ed21404c19607eb
X-Gm-Message-State: ALoCoQlh84OMd127EKl5Ej8sLqczISyeOxGCM42T4LEO7hb2vLyHZgmV2iyEOXTowEoOjpSkMRXU
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.160.41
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
X-List-Received-Date: Sun, 03 Jun 2012 19:00:25 -0000

--047d7b3390173ed21404c19607eb
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Vladimir,

I understand what you are saying and grub modules seems the right way to
go.

Other two apparoaches I can think of is:

1. Make our standalone appliaction totally independent of GRUB like memtest
application. This way we can go with independent application .bin running.

2. If we statically link the grub libraries to our standalone
application. We tried hello world program using grub_printf, and linked few
grup static libraries. When we run the program the application got hanged.
Seems its because of few undefined symbols used in grub_printf(). Now we
are trying to link glibc (as grub_printf uses this library interally)
static library which should resolve the hang issue.

What do you think on above approaches. Especially point 2 to link static
grub libraries is that way right approach and should be followed?

Appreciate your response.

Regards,
Parul




On Thu, May 31, 2012 at 3:56 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko=
 <
phcoder@gmail.com> wrote:

> On 31.05.2012 12:03, Parul Aggarwal wrote:
>
> > Thanks Vladimir.
> >
> > 1. In uboot we can have standalone application (which uses uboot
> > functions) compiled and run independently on uboot prompt. As I
> > understand from your comments that in GRUB this is not possible. We
> > wanted to run the application in a way similar to memtest in GRUB. But
> > our application wants to use GRUB functions.
>
> It's not possible because of 3 factors:
> - On all platforms except EFI (and EMU) GRUB is prelinked at
> predetermined address.
> - All protocols except appleloader, EFI chainloader, newer linux, ia64
> linux, ppc linux and sparc64 linux also load at predetermined address.
> - We don't have a complete control over memory map.
> Under such circumstances there is no way to ensure that there is no
> overlap between GRUB and payload.
> So you can't use GRUB functions.
>
> >
> > 2. If I use dynamically loaded GRUB module for my application, does tha=
t
> > mean that also I cannot compile module independently. Do i need to
> > compile the whole GRUB for that?
>
> Currently dependency tracking is done at compile time and there is no
> way to dependency-track 2 sets of modules at the same time. Patches are
> welcome.--
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--047d7b3390173ed21404c19607eb
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div>Hi Vladimir,</div>
<div>=C2=A0</div>
<div>I understand what you are saying and grub=C2=A0modules seems the right=
 way to go. </div>
<div>=C2=A0</div>
<div>Other two apparoaches I can think of is:</div>
<div>=C2=A0</div>
<div>1. Make our standalone appliaction totally independent of GRUB like me=
mtest application. This way we can go with independent application .bin run=
ning.</div>
<div>=C2=A0</div>
<div>2.=C2=A0If we statically link the grub libraries to our standalone app=
lication.=C2=A0We tried=C2=A0hello world program using grub_printf, and lin=
ked few grup static libraries. When we run the program the application got =
hanged.=C2=A0 Seems its because of few undefined symbols used in grub_print=
f(). Now we are trying to link glibc (as grub_printf uses this library inte=
rally) static library which should resolve the hang issue.</div>

<div>=C2=A0</div>
<div>What do you think on above approaches. Especially point 2 to link stat=
ic grub libraries is that way right approach and should be followed?</div>
<div>=C2=A0</div>
<div>Appreciate your response.</div>
<div>=C2=A0</div>
<div>Regards,</div>
<div>Parul</div>
<div>=C2=A0</div>
<div><br><br>=C2=A0</div>
<div class=3D"gmail_quote">On Thu, May 31, 2012 at 3:56 PM, Vladimir &#39;=
=CF=86-coder/phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailt=
o:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.com</a>&gt;</span> wro=
te:<br>
<blockquote style=3D"BORDER-LEFT:#ccc 1px solid;MARGIN:0px 0px 0px 0.8ex;PA=
DDING-LEFT:1ex" class=3D"gmail_quote">
<div>On 31.05.2012 12:03, Parul Aggarwal wrote:<br><br>&gt; Thanks Vladimir=
.<br>&gt;<br>&gt; 1. In uboot we can have standalone application (which use=
s uboot<br>&gt; functions) compiled and run independently on uboot prompt. =
As I<br>
&gt; understand from your comments that in GRUB this is not possible. We<br=
>&gt; wanted to run the application in a way similar to memtest in GRUB. Bu=
t<br>&gt; our application wants to use GRUB functions.<br><br></div>It&#39;=
s not possible because of 3 factors:<br>
- On all platforms except EFI (and EMU) GRUB is prelinked at<br>predetermin=
ed address.<br>- All protocols except appleloader, EFI chainloader, newer l=
inux, ia64<br>linux, ppc linux and sparc64 linux also load at predetermined=
 address.<br>
- We don&#39;t have a complete control over memory map.<br>Under such circu=
mstances there is no way to ensure that there is no<br>overlap between GRUB=
 and payload.<br>So you can&#39;t use GRUB functions.<br>
<div><br>&gt;<br>&gt; 2. If I use dynamically loaded GRUB module for my app=
lication, does that<br>&gt; mean that also I cannot compile module independ=
ently. Do i need to<br>&gt; compile the whole GRUB for that?<br><br></div>
Currently dependency tracking is done at compile time and there is no<br>wa=
y to dependency-track 2 sets of modules at the same time. Patches are<br>we=
lcome.--<br>Regards<br><span><font color=3D"#888888">Vladimir &#39;=CF=86-c=
oder/phcoder&#39; Serbinenko<br>
<br></font></span><br>_______________________________________________<br>Gr=
ub-devel mailing list<br><a href=3D"mailto:Grub-devel@gnu.org" target=3D"_b=
lank">Grub-devel@gnu.org</a><br><a href=3D"https://lists.gnu.org/mailman/li=
stinfo/grub-devel" target=3D"_blank">https://lists.gnu.org/mailman/listinfo=
/grub-devel</a><br>
<br></blockquote></div><br>

--047d7b3390173ed21404c19607eb--

