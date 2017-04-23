Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d2Clj-0003iZ-6n
	for mharc-grub-devel@gnu.org; Sun, 23 Apr 2017 04:21:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38206)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1d2Clg-0003iR-RU
	for grub-devel@gnu.org; Sun, 23 Apr 2017 04:21:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1d2Clf-00086R-F8
	for grub-devel@gnu.org; Sun, 23 Apr 2017 04:21:16 -0400
Received: from mail-yb0-x235.google.com ([2607:f8b0:4002:c09::235]:35926)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <adrian15sgd@gmail.com>)
	id 1d2Clf-00086G-8p
	for grub-devel@gnu.org; Sun, 23 Apr 2017 04:21:15 -0400
Received: by mail-yb0-x235.google.com with SMTP id s22so54465305ybe.3
	for <grub-devel@gnu.org>; Sun, 23 Apr 2017 01:21:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=4ySie0LHAmwmJ/txXElgBVzS8qZ/50DmN/+6GJGGIF4=;
	b=BjcoxSBWlISWhDbYy6Gbmtp5UyQpZ4ynApyKPrFXzYrUfnPJ182vi49AeneZdNmA0g
	pTZo+bNpc92O/QfzoJooIXPxxBDSr10l+rS/g+tKdpl55rgxbKILx2BE+TN0ObiSLkNR
	UOy4SPHUGoZfvhPOO3AZlA0f+Km3TpBb1b7o8J3GwpUF+2xPw74kA31Tz+MPf0lGNqvv
	4jpWmbSfZsvAJ1n5G+sLULJmyoVPz8sLGsxRC7BJ/kyYErUCmNGbsMzSLDHxs97zZRe5
	GoZpV0hqNQEaFemhb4lOm+Xh4VLWXuPuMkOk2oGv0U0Y5teDdK/dCv0HUxJn6GnfIbwv
	FOEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=4ySie0LHAmwmJ/txXElgBVzS8qZ/50DmN/+6GJGGIF4=;
	b=APfFeKDHqTiavzp6sSIPbi5dXov+MQiuz9km9pu2Wiq8v8hYuGgzRrXd1WEM1nSv3R
	8sqfM/NOn8iTWI1KVo2aICMw8/amvpf4ARLI6MSe43kBBaEAFF0mmKCUy1y4zm0cg/5r
	EVEto7iVAMaHgTWjL+AGvrM9TcvlSh2ETuygFTtLTeTZcj4XOCrwF/rTrfjAiCu3CvYl
	5mKBA7L5jHymuWOZ4gfuZvExa7SSavP6qA/mC8YGNMsXnLw0j7XwSZush2AkinHbVxFE
	bQoHbSsqiahNtu0G3FTxnxWItXTEWOOYbrUtmUPQhVpjTMXznk28D9as1dGYCIl8oqlo
	ugCg==
X-Gm-Message-State: AN3rC/6HxFFH/9G0JMsRU3OCdl5V9lK+OHe/LRvOT44tG3oFz9ZPHWw3
	P+0/GKJb8gikaBWKXkHEN3bfzL4pIvOgPeA=
X-Received: by 10.37.2.22 with SMTP id 22mr611765ybc.167.1492935674513; Sun,
	23 Apr 2017 01:21:14 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.129.50.205 with HTTP; Sun, 23 Apr 2017 01:21:14 -0700 (PDT)
In-Reply-To: <f4dc97c5-f2a4-b7b6-2a04-db06434a28f0@gmail.com>
References: <58FBFB47.80603@gmail.com>
	<f4dc97c5-f2a4-b7b6-2a04-db06434a28f0@gmail.com>
From: adrian15 adrian15 <adrian15sgd@gmail.com>
Date: Sun, 23 Apr 2017 10:21:14 +0200
Message-ID: <CAGkQCM2M81SSeqHdKN=Z26KBnZuXSX-gGos-fcPNU7764fNFNA@mail.gmail.com>
Subject: Re: grub-install deleting long UEFI entries bug ?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a113d421c8d6808054dd12c87
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c09::235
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
X-List-Received-Date: Sun, 23 Apr 2017 08:21:18 -0000

--001a113d421c8d6808054dd12c87
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

2017-04-23 6:36 GMT+02:00 Andrei Borzenkov <arvidjaar@gmail.com>:

> 23.04.2017 03:54, adrian15 =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > grub-install seems to be deleting long UEFI entries
> >
> > (*) What the bug is
> >
> > * Add an UEFI entry with this label (Remove the single quotes):
> >  '(Rescapp added) \EFI\ubuntu\MokManager.efi'
> >
> > Example:
> >
> > efibootmgr -c \
> >  -d /dev/sda \
> >  -p 2 \
> >  -L '(Rescapp added) \EFI\ubuntu\MokManager.efi' \
> >  -l '\EFI\ubuntu\MokManager.efi'
> >
> > * Run grub-install /dev/sda or maybe just grub-install
> >
> > I expect the newly added uefi entry to be there.
> > What I find is that the entry has been lost or deleted!
> >
>
> What is value of GRUB_DISTRIBUTOR in /etc/default/grub?
>

After evaluating the bash expression the GRUB_DISTRIBUTOR value is Ubuntu.

> ...
> >
> > Maybe grub-install uses efibootmgr as an auxiliar tool and the problem
> > is in Ubuntu's efibootmgr?
> >
>
> Yes.
>

Yeah, I see it right in the source code. More to come.

>
> > It would be nice if someone could point us on where does grub-install
> > handles the uefi boot entries so that we can take a deeper look into it=
.
> >
>
> grub-core/osdep/unix/platform.c
>
Thank you.

I've taken a look at: grub-core/osdep/unix/platform.c file (on 2.02-rc2
tag) and I have some comments about it.

There's the function: grub_install_remove_efi_entries_by_distributor which
has some interesting snippets:

1) First of all this matches all the line:

if (!strcasestr (line, efi_distributor))
continue;

That means that if you add a custom label which matches the efi distributor
then it gets removed. I think that's what happened to me. I would prefer
something more precise that would check the complete efi file path agains
e.g. EFI/vendor/ .

2) Then there's:

      if (grub_memcmp (line, "Boot", sizeof ("Boot") - 1) !=3D 0
 || line[sizeof ("Boot") - 1] < '0'
 || line[sizeof ("Boot") - 1] > '9')
continue;

which might be wrong because of 0 and 9 and maybe not because of the array
indexes.

Let's go into details about that.

2.1) Boot0000 First entry
BootA000 Second entry

Shouldn't the look for A to F hexadecimal letters too?

And...

2.2) line[sizeof ("Boot") - 1] < '0'

Am I doing it right?

sizeof ("Boot") =3D 4

So it's line [4 - 1] and therefore: line [3] .
And as a consequence... line[3] =3D 't'.

line[3] is always going to be 't' when the first OR condition is not
true...so no need of the third or the fourth condition then.

Or is there  something about indexes or character size (unicode being
16bit?) that I am missing?



Thank you.

adrian15
--=20
Support free software. Donate to Super Grub Disk. Apoya el software libre.
Dona a Super Grub Disk. http://www.supergrubdisk.org/donate/ .

--001a113d421c8d6808054dd12c87
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">2017=
-04-23 6:36 GMT+02:00 Andrei Borzenkov <span dir=3D"ltr">&lt;<a href=3D"mai=
lto:arvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt;</spa=
n>:<br><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;=
border-left-width:1px;border-left-color:rgb(204,204,204);border-left-style:=
solid;padding-left:1ex">23.04.2017 03:54, adrian15 =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:<br>
<span class=3D"gmail-">&gt; grub-install seems to be deleting long UEFI ent=
ries<br>
&gt;<br>
&gt; (*) What the bug is<br>
&gt;<br>
&gt; * Add an UEFI entry with this label (Remove the single quotes):<br>
&gt;=C2=A0 &#39;(Rescapp added) \EFI\ubuntu\MokManager.efi&#39;<br>
&gt;<br>
&gt; Example:<br>
&gt;<br>
&gt; efibootmgr -c \<br>
&gt;=C2=A0 -d /dev/sda \<br>
&gt;=C2=A0 -p 2 \<br>
&gt;=C2=A0 -L &#39;(Rescapp added) \EFI\ubuntu\MokManager.efi&#39; \<br>
&gt;=C2=A0 -l &#39;\EFI\ubuntu\MokManager.efi&#39;<br>
&gt;<br>
&gt; * Run grub-install /dev/sda or maybe just grub-install<br>
&gt;<br>
&gt; I expect the newly added uefi entry to be there.<br>
&gt; What I find is that the entry has been lost or deleted!<br>
&gt;<br>
<br>
</span>What is value of GRUB_DISTRIBUTOR in /etc/default/grub?<br></blockqu=
ote><div><br></div><div>After evaluating the bash expression the GRUB_DISTR=
IBUTOR value is Ubuntu.=C2=A0</div><blockquote class=3D"gmail_quote" style=
=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border-left-color:rgb(20=
4,204,204);border-left-style:solid;padding-left:1ex">
...<br>
<span class=3D"gmail-">&gt;<br>
&gt; Maybe grub-install uses efibootmgr as an auxiliar tool and the problem=
<br>
&gt; is in Ubuntu&#39;s efibootmgr?<br>
&gt;<br>
<br>
</span>Yes.<br></blockquote><div>=C2=A0</div><div>Yeah, I see it right in t=
he source code. More to come.</div><blockquote class=3D"gmail_quote" style=
=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border-left-color:rgb(20=
4,204,204);border-left-style:solid;padding-left:1ex">
<span class=3D"gmail-"><br>
&gt; It would be nice if someone could point us on where does grub-install<=
br>
&gt; handles the uefi boot entries so that we can take a deeper look into i=
t.<br>
&gt;<br>
<br>
</span>grub-core/osdep/unix/platform.<wbr>c<br></blockquote><div>Thank you.=
=C2=A0</div></div><div class=3D"gmail_extra"><br></div>I&#39;ve taken a loo=
k at:=C2=A0<span style=3D"font-size:12.8000001907349px">grub-core/osdep/uni=
x/platform.</span><wbr style=3D"font-size:12.8000001907349px"><span style=
=3D"font-size:12.8000001907349px">c file (on 2.02-rc2 tag) and I have some =
comments about it.</span><br><br clear=3D"all"><div>There&#39;s the functio=
n:=C2=A0grub_install_remove_efi_entries_by_distributor which has some inter=
esting snippets:</div><div><br></div><div>1) First of all this matches all =
the line:</div><div><br></div><div><div>if (!strcasestr (line, efi_distribu=
tor))</div><div><span class=3D"gmail-Apple-tab-span" style=3D"white-space:p=
re">	</span>continue;</div></div><div><br></div><div>That means that if you=
 add a custom label which matches the efi distributor then it gets removed.=
 I think that&#39;s what happened to me. I would prefer something more prec=
ise that would check the complete efi file path agains e.g. EFI/vendor/ .</=
div><div><br></div><div>2) Then there&#39;s:</div><div><br></div><div><div>=
=C2=A0 =C2=A0 =C2=A0 if (grub_memcmp (line, &quot;Boot&quot;, sizeof (&quot=
;Boot&quot;) - 1) !=3D 0</div><div><span class=3D"gmail-Apple-tab-span" sty=
le=3D"white-space:pre">	</span> =C2=A0|| line[sizeof (&quot;Boot&quot;) - 1=
] &lt; &#39;0&#39;</div><div><span class=3D"gmail-Apple-tab-span" style=3D"=
white-space:pre">	</span> =C2=A0|| line[sizeof (&quot;Boot&quot;) - 1] &gt;=
 &#39;9&#39;)</div><div><span class=3D"gmail-Apple-tab-span" style=3D"white=
-space:pre">	</span>continue;</div></div><div><br></div><div>which might be=
 wrong because of 0 and 9 and maybe not because of the array indexes.</div>=
<div><br></div><div>Let&#39;s go into details about that.</div><div><br></d=
iv><div>2.1) Boot0000 First entry</div><div>BootA000 Second entry</div><div=
><br></div><div>Shouldn&#39;t the look for A to F hexadecimal letters too?<=
/div><div><br></div><div>And...=C2=A0</div><div><br></div><div>2.2) line[si=
zeof (&quot;Boot&quot;) - 1] &lt; &#39;0&#39;<br></div><div><br></div><div>=
Am I doing it right?</div><div><br></div><div>sizeof (&quot;Boot&quot;) =3D=
 4=C2=A0</div><div><br></div><div>So it&#39;s line [4 - 1] and therefore: l=
ine [3] .</div><div>And as a consequence... line[3] =3D &#39;t&#39;.</div><=
div><br></div><div>line[3] is always going to be &#39;t&#39; when the first=
 OR condition is not true...so no need of the third or the fourth condition=
 then.</div><div><br></div><div>Or is there =C2=A0something about indexes o=
r character size (unicode being 16bit?) that I am missing?</div><div><br></=
div><div><br></div><div><br></div><div>Thank you.</div><div><br></div><div>=
adrian15</div>-- <br><div class=3D"gmail_signature">Support free software. =
Donate to Super Grub Disk. Apoya el software libre. Dona a Super Grub Disk.=
 <a href=3D"http://www.supergrubdisk.org/donate/">http://www.supergrubdisk.=
org/donate/</a> .</div>
</div></div>

--001a113d421c8d6808054dd12c87--

