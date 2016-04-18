Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1as0dY-0006K6-Li
	for mharc-grub-devel@gnu.org; Mon, 18 Apr 2016 00:18:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40707)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1as0dV-0006EA-I4
	for grub-devel@gnu.org; Mon, 18 Apr 2016 00:18:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1as0dT-0001dA-Tz
	for grub-devel@gnu.org; Mon, 18 Apr 2016 00:18:09 -0400
Received: from mail-wm0-x22b.google.com ([2a00:1450:400c:c09::22b]:37711)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1as0dT-0001br-KO
	for grub-devel@gnu.org; Mon, 18 Apr 2016 00:18:07 -0400
Received: by mail-wm0-x22b.google.com with SMTP id n3so105524461wmn.0
	for <grub-devel@gnu.org>; Sun, 17 Apr 2016 21:18:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=V0Z/LgJ8kjfHKf4pHNb7BoPXqyMNTFwvQN7YlC4QmX8=;
	b=R4qBvPlqj7KjmSQI6YQhIIH++2cAnkh3iYd/fplH7o61z5piRtNFNoimAEvELAcwBR
	wqLIOIfxMjzSlkATAG9lFMRSzFJy+4CQGoUMGoekSIP94mNKCqMB16tj/pgoZVrQJ1nW
	1hN2o62ibXg3aCQwr5HplJJ/3M8VDQJBW9aZSg+U8AWhdzvkt+EWMnAYxMvZnaP+0ii+
	Uj/5/A/cISRie5gdwXgjyrX+D9ag26umgWsVS/YrNXCRmszf6H4XNLYqr2zHUWXYMFfw
	4ArVnUryJAo0CDDTTy1LyBaiERQvh724bdYIOQQkKCY0GDSjK7E8NZpR5FcGUxwM5hIm
	q2Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=V0Z/LgJ8kjfHKf4pHNb7BoPXqyMNTFwvQN7YlC4QmX8=;
	b=LQKlLd7IkVdv1ndbYqVkB6Rbtb02SW3hh4WLtylvpOSoAyeBCcsaoWQidArvUGbrYm
	bYQg1y/hMYiqOryK0uBoNRb9JsviADu950G4eG1p3WCVFR5e8ASg4l7Xwl4vSk9Zcqbt
	epjSAiyNi3/ffaIu2vQiY4y4PgZS1v2OrpHdP0XgDn1DUGkv+RZ9uGG2/bceR/DQp8Wl
	NFwYeMZFxCDVp/BsPr9wiFMB4m96BTzCFf72g4gzGBdxf4ZzpuaXgx1+xGbU2HZOL53M
	GgYVPWYy60JEXLGxDAUVU42brC8taDZe9JjaQd2drmIaVVXHsRRwbPt8IihNZcNl80i7
	gv2Q==
X-Gm-Message-State: AOPr4FU8GU1v7wvNrssUvQ5x7aRuuGriAZA9oR4knQwObhNo1vkQR0z60/YN7VpIHbTFKLTWaR80RNIZ/LzHFg==
MIME-Version: 1.0
X-Received: by 10.194.121.136 with SMTP id lk8mr35610514wjb.92.1460953086514; 
	Sun, 17 Apr 2016 21:18:06 -0700 (PDT)
Received: by 10.28.139.194 with HTTP; Sun, 17 Apr 2016 21:18:06 -0700 (PDT)
In-Reply-To: <56F1A243.2010800@gmail.com>
References: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
	<CAEaD8JPfxD4ToeYjkapUK-CkyFrQ-3XL8yK3aEoBC2QbeXvLtQ@mail.gmail.com>
	<56F1A243.2010800@gmail.com>
Date: Mon, 18 Apr 2016 06:18:06 +0200
Message-ID: <CAEaD8JO5+S1imeNWF4HGOeCzkYfdo7M_SevfWpT++GR+pOcXYQ@mail.gmail.com>
Subject: Bugs and tasks for 2.02[~rc1]
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GRUB 2 <grub-devel@gnu.org>, 
	Colin Watson <cjwatson@debian.org>, Peter Jones <pjones@redhat.com>
Content-Type: multipart/alternative; boundary=089e01227f42c15e4c0530baa570
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22b
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 18 Apr 2016 04:18:11 -0000

--089e01227f42c15e4c0530baa570
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

 Le mar. 22 mars 2016 20:51, Andrei Borzenkov <arvidjaar@gmail.com
<javascript:_e(%7B%7D,'cvml','arvidjaar@gmail.com');>> a =C3=A9crit :

> 22.03.2016 21:48, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
> > Sorry, for delay. We have a busy period at work but it should end soon.
> > I've put up the list of tasks for 2.02 in a doc:
> >
> https://docs.google.com/document/d/1O6wveo1_WsAyEHMD041xMYvhDTDp3jQYzmqkg=
Bx57HM/edit?usp=3Dsharing
> > .
> > If some of them turn out too much work or too tricky, they can still be
> > removed. If your task is not in the list, you have asked for 2.02 and I
> > haven't specifically replied to you that it's not ok for 2.02, then I'v=
e
> > forgotten it. In this case please email me privately.
> >
>
> > Coverity fixes
> > Bug reports marked with targhet release 2.02
> > [not a blocker] Hardware-specific bugs
> > multiboot2+EFI
> > EFI linux protocol
> > multiboot2 relocatable
> > Huge PV domains
> > [openbsd] 2.02-beta3: build fails - getroot.c:(.text+0x2b): undefined
> reference to `getrawpartition'
>
> Two build fixes are committed. autogen.sh is nice to have but not urgent
> for 2.02
>
> > 2.02-beta3 remove attempt to free stack space and initialize variable
> before possible use
>
> iso9660 part committed. zfs not sure, it is triggered by non-standard
> build options; it needs some discussion how to solve it generically -
> there are many places where static analyzer is confused by checking for
> grub_errno.
>
> > [PATCH 2/2] arm efi: Use fdt from firmware when available
> > [PATCH 1/3] push/pop errno in initrd read file path
> > [PATCH 3/3] pxenet: process transmit interrupts when out of resources
> > Fedora patches [was Re: Bugs and tasks for 2.02[~rc1]]
> > verifier framework
>
> That's too late for 2.02, really.
>
> Agreed, let's move it to 2.03

> > [PATCH] efidisk: prevent errors from diskfilter scan of removable drive=
s
>
> Is applied.
>
> > linux16/linux/linuxefi mess
>
> Support for EFI handover will make linuxefi redundant. But I'm not sure
> how you suggest eliminating linux16 vs. linux.
>
I'm not sure but we have a problem with RH on coreboot because of it.

>
> > [2.02][PATCH] bootp: export server IP as environment variable
>
> Should I commit it?
>
Please do

>
>
> What about
>
> - disk IO buffer alignment for small read (I personally prefer the first
> version of Leif's patch that exposes alignment in core, it also allows
> us to print it in ls output)
>
a version which just makes a small optimization out of it is fine. Full
revamp if this code is a big no.

>
> - F2FS support
>
> A feature. Can wait 2.03.

> - SMBIOS patches
>
> A feature. Can wait 2.03.

> - getroot: Correctly handle missing btrfs device identifiers.=E2=80=8B
>
> this is a bug fix, 2.02

> - arm64,xen: add xen_boot support into grup-mkconfig
>
 2.02

>
> - [RFC] Add exitcode support=E2=80=8B (or, better, suggestion in this thr=
ead to
> change default exit code on EFI)
>
> Changing default is good. It's a bug really. 2.02

> - something also needs to be done about
> [PATCH] broken ESC navigation if authentication is used=E2=80=8B
>
 Adding to the list


--=20
Regards
Vladimir 'phcoder' Serbinenko

--089e01227f42c15e4c0530baa570
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"></p>
<p dir=3D"ltr">=C2=A0Le mar. 22 mars 2016 20:51, Andrei Borzenkov &lt;<a hr=
ef=3D"javascript:_e(%7B%7D,&#39;cvml&#39;,&#39;arvidjaar@gmail.com&#39;);" =
target=3D"_blank">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:</p><div c=
lass=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">22.03.2016 21:48, Vladi=
mir &#39;phcoder&#39; Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; Sorry, for delay. We have a busy period at work but it should end soon=
.<br>
&gt; I&#39;ve put up the list of tasks for 2.02 in a doc:<br>
&gt; <a href=3D"https://docs.google.com/document/d/1O6wveo1_WsAyEHMD041xMYv=
hDTDp3jQYzmqkgBx57HM/edit?usp=3Dsharing" rel=3D"noreferrer" target=3D"_blan=
k">https://docs.google.com/document/d/1O6wveo1_WsAyEHMD041xMYvhDTDp3jQYzmqk=
gBx57HM/edit?usp=3Dsharing</a><br>
&gt; .<br>
&gt; If some of them turn out too much work or too tricky, they can still b=
e<br>
&gt; removed. If your task is not in the list, you have asked for 2.02 and =
I<br>
&gt; haven&#39;t specifically replied to you that it&#39;s not ok for 2.02,=
 then I&#39;ve<br>
&gt; forgotten it. In this case please email me privately.<br>
&gt;<br>
<br>
&gt; Coverity fixes<br>
&gt; Bug reports marked with targhet release 2.02<br>
&gt; [not a blocker] Hardware-specific bugs<br>
&gt; multiboot2+EFI<br>
&gt; EFI linux protocol<br>
&gt; multiboot2 relocatable<br>
&gt; Huge PV domains<br>
&gt; [openbsd] 2.02-beta3: build fails - getroot.c:(.text+0x2b): undefined =
reference to `getrawpartition&#39;<br>
<br>
Two build fixes are committed. autogen.sh is nice to have but not urgent<br=
>
for 2.02<br>
<br>
&gt; 2.02-beta3 remove attempt to free stack space and initialize variable =
before possible use<br>
<br>
iso9660 part committed. zfs not sure, it is triggered by non-standard<br>
build options; it needs some discussion how to solve it generically -<br>
there are many places where static analyzer is confused by checking for<br>
grub_errno.<br>
<br>
&gt; [PATCH 2/2] arm efi: Use fdt from firmware when available<br>
&gt; [PATCH 1/3] push/pop errno in initrd read file path<br>
&gt; [PATCH 3/3] pxenet: process transmit interrupts when out of resources<=
br>
&gt; Fedora patches [was Re: Bugs and tasks for 2.02[~rc1]]<br>
&gt; verifier framework<br>
<br>
That&#39;s too late for 2.02, really.<br>
<br></blockquote><div>Agreed, let&#39;s move it to 2.03=C2=A0</div><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc s=
olid;padding-left:1ex">
&gt; [PATCH] efidisk: prevent errors from diskfilter scan of removable driv=
es<br>
<br>
Is applied.<br>
<br>
&gt; linux16/linux/linuxefi mess<br>
<br>
Support for EFI handover will make linuxefi redundant. But I&#39;m not sure=
<br>
how you suggest eliminating linux16 vs. linux.<br></blockquote><div>I&#39;m=
 not sure but we have a problem with RH on coreboot because of it.=C2=A0</d=
iv><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left=
:1px #ccc solid;padding-left:1ex">
<br>
&gt; [2.02][PATCH] bootp: export server IP as environment variable<br>
<br>
Should I commit it?<br></blockquote><div>Please do=C2=A0</div><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex">
<br>
<br>
What about<br>
<br>
- disk IO buffer alignment for small read (I personally prefer the first<br=
>
version of Leif&#39;s patch that exposes alignment in core, it also allows<=
br>
us to print it in ls output)<br></blockquote><div>a version which just make=
s a small optimization out of it is fine. Full revamp if this code is a big=
 no.=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8e=
x;border-left:1px #ccc solid;padding-left:1ex">
<br>
- F2FS support<br>
<br></blockquote><div>A feature. Can wait 2.03.=C2=A0</div><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pad=
ding-left:1ex">
- SMBIOS patches<br>
<br></blockquote><div>A feature. Can wait 2.03. =C2=A0</div><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex">
- getroot: Correctly handle missing btrfs device identifiers.=E2=80=8B<br>
<br></blockquote><div>this is a bug fix, 2.02</div><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex">
- arm64,xen: add xen_boot support into grup-mkconfig<br></blockquote><div>=
=C2=A02.02</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8e=
x;border-left:1px #ccc solid;padding-left:1ex">
<br>
- [RFC] Add exitcode support=E2=80=8B (or, better, suggestion in this threa=
d to<br>
change default exit code on EFI)<br>
<br></blockquote><div>Changing default is good. It&#39;s a bug really. 2.02=
=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bo=
rder-left:1px #ccc solid;padding-left:1ex">
- something also needs to be done about<br>
[PATCH] broken ESC navigation if authentication is used=E2=80=8B<br></block=
quote><div>=C2=A0Adding to the list</div></div><br><br>-- <br>Regards<br>Vl=
adimir &#39;phcoder&#39; Serbinenko<br><br>

--089e01227f42c15e4c0530baa570--

