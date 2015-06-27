Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z8pBl-0007Xg-Aq
	for mharc-grub-devel@gnu.org; Sat, 27 Jun 2015 08:26:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37973)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1Z8pBj-0007XZ-3v
	for grub-devel@gnu.org; Sat, 27 Jun 2015 08:26:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1Z8pBh-00010n-TC
	for grub-devel@gnu.org; Sat, 27 Jun 2015 08:26:27 -0400
Received: from mail-la0-x230.google.com ([2a00:1450:4010:c03::230]:34031)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1Z8pBh-00010I-H5
	for grub-devel@gnu.org; Sat, 27 Jun 2015 08:26:25 -0400
Received: by lagx9 with SMTP id x9so81888828lag.1
	for <grub-devel@gnu.org>; Sat, 27 Jun 2015 05:26:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=wyHrThR7oiVFih3GixR9XfkuxQRr5Ipt0ZaICLcEKTk=;
	b=cf+bEwB1WIM+q/tkAFo0iGAq/LvqrXedsvsCHT3PSi5a8fF2rRSvazZv63/U72cepi
	98me5gzoWkTkUqxdt7CLDcWh8vpMKOC8V8hB1geudoZfqXuRDkRfBapw+dQo0EJrleFr
	4t+XhGcabKKjPcV4v6mG7lV8gQUaPcEIMOltBwksleIOAAwfhStRRS+kqmaWJaPogVdM
	aEHa7fMOD0ZTFNdLFQrJvThxpmiYTWtSfqOUpNRPUQr6IWKJjlBxxGTgT6ZuNtAV0sUo
	Fa2bK67zwVnf5wuyTl2qkBnWCjD06/o3dGv3/zwok9wbw8MY+KLN9JbyhecBMZW9QiEc
	1Jfw==
MIME-Version: 1.0
X-Received: by 10.112.39.71 with SMTP id n7mr5846207lbk.44.1435407984127; Sat,
	27 Jun 2015 05:26:24 -0700 (PDT)
Received: by 10.114.186.6 with HTTP; Sat, 27 Jun 2015 05:26:24 -0700 (PDT)
In-Reply-To: <20150626113851.4faf474d@opensuse.site>
References: <BLU437-SMTP62F8809585FEC0CF717EB8F6AF0@phx.gbl>
	<CAN9vWDLqVUYFYW-R9uYFstp6sGXzSCj50+AzeSEHZinvZFb8yQ@mail.gmail.com>
	<20150626113851.4faf474d@opensuse.site>
Date: Sat, 27 Jun 2015 14:26:24 +0200
Message-ID: <CAN9vWDJPeN25cWAKSPCA+ApP97YeNawE1cjGDALWo5m4zfyqNg@mail.gmail.com>
Subject: Re: grub2 and touch screen
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1134be4a00766a05197ef709
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::230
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
X-List-Received-Date: Sat, 27 Jun 2015 12:26:28 -0000

--001a1134be4a00766a05197ef709
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

if this is the case it should actually by kinda easy.
You may want to take a look at this project to get an idea of how to
implement the UI part of this:
https://bitbucket.org/byteit101/grub-mouse.git

On Fri, Jun 26, 2015 at 10:38 AM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

> =D0=92 Wed, 24 Jun 2015 20:15:23 +0200
> Michael Zimmermann <sigmaepsilon92@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:
>
> > doesn't your device have any buttons(volume?) without the keyboad?
> > That would be way easier then adding touchscreen support especially if
> UEFI
> > doesn't provide a API for that(which I guess it doesn't).
> >
>
> Actually UEFI defines both relative and absolute pointer protocols.
> Writing driver for it would be interesting project (not sure of GSoC is
> still relevant, related pages on grub web site were not updated for
> years; I also do not know who is responsible for content).
>
> > On Wed, Jun 24, 2015 at 2:06 PM, Theodore Christophe <
> > mission_theodore@hotmail.com> wrote:
> >
> > > hello all,
> > >
> > > First of all, thank-you for your works.
> > >
> > > I have installed Fedora21 on my laptop (Medion all in one) with dual
> boot,
> > > and every-thing is working fine.
> > > Grub2 give me the choice between win8.1 and FC21, and other rescue.
> > >
> > > BUT when I use my laptop as touch pad (by removing the screen), with =
no
> > > keyboard, I could not select the boot I want to use. Fedora is the
> default
> > > and the touch screen is working fine after.
> > >
> > > Do you think that grub can manage the touch screen (something like tw=
o
> > > button win81 and FC21) ?
> > >
> > > Thank you for your attention,
> > > Christophe
> > >
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > https://lists.gnu.org/mailman/listinfo/grub-devel
> > >
>
>

--001a1134be4a00766a05197ef709
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">if this is the case it should actually by kinda easy.<div>=
You may want to take a look at this project to get an idea of how to implem=
ent the UI part of this:=C2=A0</div><div><a href=3D"https://bitbucket.org/b=
yteit101/grub-mouse.git">https://bitbucket.org/byteit101/grub-mouse.git</a>=
<br></div></div><div class=3D"gmail_extra"><br><div class=3D"gmail_quote">O=
n Fri, Jun 26, 2015 at 10:38 AM, Andrei Borzenkov <span dir=3D"ltr">&lt;<a =
href=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</=
a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">=D0=92 Wed, 24 Jun 2=
015 20:15:23 +0200<br>
Michael Zimmermann &lt;<a href=3D"mailto:sigmaepsilon92@gmail.com">sigmaeps=
ilon92@gmail.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<span class=3D""><br>
&gt; doesn&#39;t your device have any buttons(volume?) without the keyboad?=
<br>
&gt; That would be way easier then adding touchscreen support especially if=
 UEFI<br>
&gt; doesn&#39;t provide a API for that(which I guess it doesn&#39;t).<br>
&gt;<br>
<br>
</span>Actually UEFI defines both relative and absolute pointer protocols.<=
br>
Writing driver for it would be interesting project (not sure of GSoC is<br>
still relevant, related pages on grub web site were not updated for<br>
years; I also do not know who is responsible for content).<br>
<div class=3D"HOEnZb"><div class=3D"h5"><br>
&gt; On Wed, Jun 24, 2015 at 2:06 PM, Theodore Christophe &lt;<br>
&gt; <a href=3D"mailto:mission_theodore@hotmail.com">mission_theodore@hotma=
il.com</a>&gt; wrote:<br>
&gt;<br>
&gt; &gt; hello all,<br>
&gt; &gt;<br>
&gt; &gt; First of all, thank-you for your works.<br>
&gt; &gt;<br>
&gt; &gt; I have installed Fedora21 on my laptop (Medion all in one) with d=
ual boot,<br>
&gt; &gt; and every-thing is working fine.<br>
&gt; &gt; Grub2 give me the choice between win8.1 and FC21, and other rescu=
e.<br>
&gt; &gt;<br>
&gt; &gt; BUT when I use my laptop as touch pad (by removing the screen), w=
ith no<br>
&gt; &gt; keyboard, I could not select the boot I want to use. Fedora is th=
e default<br>
&gt; &gt; and the touch screen is working fine after.<br>
&gt; &gt;<br>
&gt; &gt; Do you think that grub can manage the touch screen (something lik=
e two<br>
&gt; &gt; button win81 and FC21) ?<br>
&gt; &gt;<br>
&gt; &gt; Thank you for your attention,<br>
&gt; &gt; Christophe<br>
&gt; &gt;<br>
&gt; &gt; _______________________________________________<br>
&gt; &gt; Grub-devel mailing list<br>
&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/gr=
ub-devel</a><br>
&gt; &gt;<br>
<br>
</div></div></blockquote></div><br></div>

--001a1134be4a00766a05197ef709--

