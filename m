Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RmopH-0005Ev-HR
	for mharc-grub-devel@gnu.org; Mon, 16 Jan 2012 10:50:27 -0500
Received: from eggs.gnu.org ([140.186.70.92]:35887)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cumulusnimbus@gmail.com>) id 1Rmop8-00054l-S5
	for grub-devel@gnu.org; Mon, 16 Jan 2012 10:50:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cumulusnimbus@gmail.com>) id 1Rmop2-0001RX-RV
	for grub-devel@gnu.org; Mon, 16 Jan 2012 10:50:18 -0500
Received: from mail-lpp01m010-f41.google.com ([209.85.215.41]:53335)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cumulusnimbus@gmail.com>) id 1Rmop2-0001RA-Fh
	for grub-devel@gnu.org; Mon, 16 Jan 2012 10:50:12 -0500
Received: by lagj5 with SMTP id j5so1980827lag.0
	for <grub-devel@gnu.org>; Mon, 16 Jan 2012 07:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=cDbfMSkUQjrU3jAGOdqiNggmw9ML4KnHYcQsJXYgNK0=;
	b=xDmZav3zDnyvHDMNAt3BjyYBV13Lu1C3Rwoqnl7tTRYI21WruRX39cGxHOzQLRWzeE
	eSJa2nPhltX041xaggjyhTqw9H7dfOvra6+DybNrl8Il6uQ9e+rWx/IycIq7mX0hfSos
	bQDkxpnbXyw3vq7xmywBmp9yfxlYtva5L7Wz4=
MIME-Version: 1.0
Received: by 10.112.83.133 with SMTP id q5mr3188679lby.27.1326729011410; Mon,
	16 Jan 2012 07:50:11 -0800 (PST)
Received: by 10.152.102.146 with HTTP; Mon, 16 Jan 2012 07:50:11 -0800 (PST)
In-Reply-To: <4F1443C4.5060807@ubuntu.com>
References: <CAHtC_A36sRnXhkABQT+V0nEc3267gg916HOeVDp-8S+qCADa0g@mail.gmail.com>
	<4F143983.7030407@ubuntu.com>
	<CAHtC_A23KN_uOr5TeTkOdYLw-=Db8eXU5QH-tJ9H50_hhAKbFw@mail.gmail.com>
	<4F1443C4.5060807@ubuntu.com>
Date: Mon, 16 Jan 2012 16:50:11 +0100
Message-ID: <CAHtC_A1L4mBoHz3Av+P46LXhz1NGK5=3s+c5ZoXb3uF7pMVYZw@mail.gmail.com>
Subject: Re: Multiboot video mode request on EFI-gop
From: Thomas Nilsen <cumulusnimbus@gmail.com>
To: Phillip Susi <psusi@ubuntu.com>
Content-Type: multipart/alternative; boundary=f46d04016c2d70372504b6a72b3f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.215.41
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 16 Jan 2012 15:50:25 -0000

--f46d04016c2d70372504b6a72b3f
Content-Type: text/plain; charset=UTF-8

Hi again,

Thanks for you help.

That actually means that Grub2 is actually doing what it can and thats it?
The rest is up to the os/kernel to handle directly with the GOP protocol
driver?

So its not possible to have the GOP driver initialize a mode and then
return a LFB address? The GOP protocol in the machine's EFI bios is most
definetly not video-hardware specialized, so between the GOP implementation
and the VIDEO hardware there must be some sort of LFB type interface? Or am
i misunderstanding?

The ideal solution for me would be if grub could initialize mode as it does
very well, then in some way get the LFB pointer and bpp, etc and send as if
it was from a Bios+vbe grub scenario.

regards
Thomas

2012/1/16 Phillip Susi <psusi@ubuntu.com>

> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA1
>
> On 1/16/2012 10:22 AM, Thomas Nilsen wrote:
> > Hi,
> >
> > I think i might have explained myself incorrect.
> >
> > What i mean is:
> >
> > 1. Grub2 runs very well on BIOS & (U)EFI bios. Nice graphics as
> > requested in gfxmode etc.
> >
> > 2. Grub2 loads multiboot kernel and gives it its requested
> > videomode (from the videomode request part of multibootheader)
> >
> > 3. Grub2 does NOT load multiboot kernel and gives it its requested
> > videomode. It seems to give it its mode, but the info is not right
> > in the multiboot parameters.. So the "kernel" cannot tell what mode
> > it is, where its LFB is and bpp etc.
>
> Ahh, yes, this is because gop doesn't set a vesa mode and let you play
> with the flat frame buffer.  You actually  make gop calls to perform
> the IO for you.  Grub can leave the display in that state when passing
> off to the kernel, but the kernel has to have its own KMS video driver
> to take over; it can't just start poking at a frame buffer like it can
> with VESA.
>
> -----BEGIN PGP SIGNATURE-----
> Version: GnuPG v2.0.17 (MingW32)
> Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/
>
> iQEcBAEBAgAGBQJPFEPEAAoJEJrBOlT6nu75SmgIAJq8XvbE8/g/dtwwVOmwLpgW
> ahFS5MQU1CCvkmXE54GteIfMVmdLxiRgBdlLH8VxXr4CW19YpYyAWtoi+ib038QB
> b7DeaReDw2WzYrikw7Ezt1mWejw7t4Ysv1eEjw0ppQlLMm+/Rnwf+qum5nddWeIh
> ognAT03nqcu+AsOv7G++wiSltNLKXfACrjhdr/VRAmibGT1a5/er0z26evGW1U5/
> eXWX5kSpsNDuMQILBKvVkLkACK8cC4apKkhATBGA2pGENPgys+fu7NzTJm/j16dt
> sAuck2a+LpCEJ7os90JwouPVITLeQ05p07LwqJhMMfRkDApoIfgWYXGBFPlTbbE=
> =EUzD
> -----END PGP SIGNATURE-----
>

--f46d04016c2d70372504b6a72b3f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi again,<br><br>Thanks for you help.<br><br>That actually means that Grub2=
 is actually doing what it can and thats it? The rest is up to the os/kerne=
l to handle directly with the GOP protocol driver?<br><br>So its not possib=
le to have the GOP driver initialize a mode and then return a LFB address? =
The GOP protocol in the machine&#39;s EFI bios is most definetly not video-=
hardware specialized, so between the GOP implementation and the VIDEO hardw=
are there must be some sort of LFB type interface? Or am i misunderstanding=
?<br>
<br>The ideal solution for me would be if grub could initialize mode as it =
does very well, then in some way get the LFB pointer and bpp, etc and send =
as if it was from a Bios+vbe grub scenario.<br><br>regards<br>Thomas<br>
<br><div class=3D"gmail_quote">2012/1/16 Phillip Susi <span dir=3D"ltr">&lt=
;<a href=3D"mailto:psusi@ubuntu.com">psusi@ubuntu.com</a>&gt;</span><br><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #=
ccc solid;padding-left:1ex">
<div class=3D"im">-----BEGIN PGP SIGNED MESSAGE-----<br>
Hash: SHA1<br>
<br>
</div><div class=3D"im">On 1/16/2012 10:22 AM, Thomas Nilsen wrote:<br>
&gt; Hi,<br>
&gt;<br>
&gt; I think i might have explained myself incorrect.<br>
&gt;<br>
&gt; What i mean is:<br>
&gt;<br>
&gt; 1. Grub2 runs very well on BIOS &amp; (U)EFI bios. Nice graphics as<br=
>
&gt; requested in gfxmode etc.<br>
&gt;<br>
&gt; 2. Grub2 loads multiboot kernel and gives it its requested<br>
&gt; videomode (from the videomode request part of multibootheader)<br>
&gt;<br>
&gt; 3. Grub2 does NOT load multiboot kernel and gives it its requested<br>
&gt; videomode. It seems to give it its mode, but the info is not right<br>
&gt; in the multiboot parameters.. So the &quot;kernel&quot; cannot tell wh=
at mode<br>
&gt; it is, where its LFB is and bpp etc.<br>
<br>
</div>Ahh, yes, this is because gop doesn&#39;t set a vesa mode and let you=
 play<br>
with the flat frame buffer. =C2=A0You actually =C2=A0make gop calls to perf=
orm<br>
the IO for you. =C2=A0Grub can leave the display in that state when passing=
<br>
off to the kernel, but the kernel has to have its own KMS video driver<br>
to take over; it can&#39;t just start poking at a frame buffer like it can<=
br>
with VESA.<br>
<div class=3D"im"><br>
-----BEGIN PGP SIGNATURE-----<br>
Version: GnuPG v2.0.17 (MingW32)<br>
Comment: Using GnuPG with Mozilla - <a href=3D"http://enigmail.mozdev.org/"=
 target=3D"_blank">http://enigmail.mozdev.org/</a><br>
<br>
</div>iQEcBAEBAgAGBQJPFEPEAAoJEJrBOlT6nu75SmgIAJq8XvbE8/g/dtwwVOmwLpgW<br>
ahFS5MQU1CCvkmXE54GteIfMVmdLxiRgBdlLH8VxXr4CW19YpYyAWtoi+ib038QB<br>
b7DeaReDw2WzYrikw7Ezt1mWejw7t4Ysv1eEjw0ppQlLMm+/Rnwf+qum5nddWeIh<br>
ognAT03nqcu+AsOv7G++wiSltNLKXfACrjhdr/VRAmibGT1a5/er0z26evGW1U5/<br>
eXWX5kSpsNDuMQILBKvVkLkACK8cC4apKkhATBGA2pGENPgys+fu7NzTJm/j16dt<br>
sAuck2a+LpCEJ7os90JwouPVITLeQ05p07LwqJhMMfRkDApoIfgWYXGBFPlTbbE=3D<br>
=3DEUzD<br>
-----END PGP SIGNATURE-----<br>
</blockquote></div><br>

--f46d04016c2d70372504b6a72b3f--

