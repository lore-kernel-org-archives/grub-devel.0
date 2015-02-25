Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YQgta-0001f2-1q
	for mharc-grub-devel@gnu.org; Wed, 25 Feb 2015 13:41:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32900)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YQgtX-0001d8-Dp
	for grub-devel@gnu.org; Wed, 25 Feb 2015 13:41:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YQgtW-0005YS-5Z
	for grub-devel@gnu.org; Wed, 25 Feb 2015 13:41:15 -0500
Received: from mail-wg0-x229.google.com ([2a00:1450:400c:c00::229]:34314)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YQgtV-0005W8-U0
	for grub-devel@gnu.org; Wed, 25 Feb 2015 13:41:14 -0500
Received: by wghn12 with SMTP id n12so5549936wgh.1
	for <grub-devel@gnu.org>; Wed, 25 Feb 2015 10:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=zjA71tPA+CM+NXj+kAHEmxF8Dct9Y+CUQJYb2BtGLug=;
	b=JQMm7+xi+n6plIa2MWcoeE8Rwz0Sc8DapYseuzhVKtZQAigJwAEn/5VJq7zMXuL1fZ
	UQ9azijbASuKktNlzbXk1KBEuEXQsIgM3HYoFbpQ/eaU6Fc1HSoxXm4Uzc4cDV5/wA9A
	d4CyRCXyrUt+9IEX6k4hPvRINXs4McVfnaKQ9ThwZwZXMmwHa13JF7NnxM27gO1MI3Ws
	PkylUHxaaQES6qPfWuFgoG+KEZ2dW3sbR+qkkmkEsdB9iTDLD1mrefGbbQMqfNbKGF60
	ZA2p/KieROYGRuRLBplFk3biWgmj3094zoP6wVN6u2FlWZ7OjcqT7ZxFnAhUdZH8W66Q
	DHEQ==
MIME-Version: 1.0
X-Received: by 10.194.108.162 with SMTP id hl2mr8634783wjb.81.1424889672713;
	Wed, 25 Feb 2015 10:41:12 -0800 (PST)
Received: by 10.27.175.86 with HTTP; Wed, 25 Feb 2015 10:41:12 -0800 (PST)
Received: by 10.27.175.86 with HTTP; Wed, 25 Feb 2015 10:41:12 -0800 (PST)
In-Reply-To: <CAN9vWDJpRWdmu1e54=x5X887PHHPMrR7wFyru46HR4AjD+uVCQ@mail.gmail.com>
References: <CAN9vWDK5aEEuBiBV+pCHikA5gmibc10zH4z0W+iJaKNfTpqO3Q@mail.gmail.com>
	<CAEaD8JNmJNqsAa6S65+e4azZMrOdb62yCHqP=YzSSxGLCeYunw@mail.gmail.com>
	<CAN9vWDK-RCPaBZONVbkChOsqL0G7AuTdeux4ZWx+Dg9RsYh=UQ@mail.gmail.com>
	<20150225154540.GR4278@bivouac.eciton.net>
	<20150225162352.GT4278@bivouac.eciton.net>
	<CAN9vWDJpRWdmu1e54=x5X887PHHPMrR7wFyru46HR4AjD+uVCQ@mail.gmail.com>
Date: Wed, 25 Feb 2015 19:41:12 +0100
Message-ID: <CAEaD8JPUMrRGEHqz0-QU2T9QX69Nx6ixAdW3e+MjWWoyYcAHxQ@mail.gmail.com>
Subject: Re: Image scaling performance
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e0102f212c94a69050fedfa3e
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::229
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
X-List-Received-Date: Wed, 25 Feb 2015 18:41:16 -0000

--089e0102f212c94a69050fedfa3e
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

ARMv7 doesn't mandate div instructions. It's a separate flag in features.
GRUB supports earlier CPUs as well and we use them for testing. My only
test machine is armv6
Le 2015-02-25 19:38, "Michael Zimmermann" <sigmaepsilon92@gmail.com> a
=C3=A9crit :

> Why u think the native div code would crash on most devices? I support
> ARMv7+ only anyway.
>
> On Wed, Feb 25, 2015 at 5:23 PM, Leif Lindholm <leif.lindholm@linaro.org>
> wrote:
> > On Wed, Feb 25, 2015 at 03:45:40PM +0000, Leif Lindholm wrote:
> >> > >> Some technical info:
> >> > >> ARMv7
> >> > >> Linaro GCC 4.9
> >>
> >> I don't see any calls to any of the __aeabi helpers generated for this
> >> file with current head. Which specific Linaro toolchain are you using?
> >> (mine is"Linaro GCC 4.9-2014.09").
> >
> > Scratch that, I do see them. Just failing to drive the tools properly.
> >
> > /
> >     Leif
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e0102f212c94a69050fedfa3e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">ARMv7 doesn&#39;t mandate div instructions. It&#39;s a separ=
ate flag in features. GRUB supports earlier CPUs as well and we use them fo=
r testing. My only test machine is armv6</p>
<div class=3D"gmail_quote">Le 2015-02-25 19:38, &quot;Michael Zimmermann&qu=
ot; &lt;<a href=3D"mailto:sigmaepsilon92@gmail.com">sigmaepsilon92@gmail.co=
m</a>&gt; a =C3=A9crit :<br type=3D"attribution"><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">Why u think the native div code would crash on most devices? I support=
<br>
ARMv7+ only anyway.<br>
<br>
On Wed, Feb 25, 2015 at 5:23 PM, Leif Lindholm &lt;<a href=3D"mailto:leif.l=
indholm@linaro.org">leif.lindholm@linaro.org</a>&gt; wrote:<br>
&gt; On Wed, Feb 25, 2015 at 03:45:40PM +0000, Leif Lindholm wrote:<br>
&gt;&gt; &gt; &gt;&gt; Some technical info:<br>
&gt;&gt; &gt; &gt;&gt; ARMv7<br>
&gt;&gt; &gt; &gt;&gt; Linaro GCC 4.9<br>
&gt;&gt;<br>
&gt;&gt; I don&#39;t see any calls to any of the __aeabi helpers generated =
for this<br>
&gt;&gt; file with current head. Which specific Linaro toolchain are you us=
ing?<br>
&gt;&gt; (mine is&quot;Linaro GCC 4.9-2014.09&quot;).<br>
&gt;<br>
&gt; Scratch that, I do see them. Just failing to drive the tools properly.=
<br>
&gt;<br>
&gt; /<br>
&gt;=C2=A0 =C2=A0 =C2=A0Leif<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=
=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--089e0102f212c94a69050fedfa3e--

