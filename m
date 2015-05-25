Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yx0VD-0005v0-5S
	for mharc-grub-devel@gnu.org; Mon, 25 May 2015 18:05:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56231)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Yx0V8-0005uB-Um
	for grub-devel@gnu.org; Mon, 25 May 2015 18:05:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Yx0V6-0006RE-JR
	for grub-devel@gnu.org; Mon, 25 May 2015 18:05:38 -0400
Received: from mail-wi0-x231.google.com ([2a00:1450:400c:c05::231]:36821)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Yx0V6-0006Qv-5d
	for grub-devel@gnu.org; Mon, 25 May 2015 18:05:36 -0400
Received: by wizk4 with SMTP id k4so58751083wiz.1
	for <grub-devel@gnu.org>; Mon, 25 May 2015 15:05:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=KXqJ3JSrmm3agyz7Ql65VV/dZaVWuINbQAxUspPCA3A=;
	b=O1QbC8+CLrhmC0gq+o714InM//r4mWiEE4WhVZ5lwRH6hhuXpAofN3hVk6QErb6Kcm
	f27nNCTFKnawPe07Bk5+wKYiGxG1hNDOTwXCWaIpVaVdwkOjezbcdL7fX9RkXc9myQfv
	tRYuS2lI8Zt0deJB6ZAnLbxqIDNWZ01DOuCEguHyqVLf2jEiuXu+HC3wl4Rgyg8JEbqn
	FJqfhyNZVM3uar+SGcMm/9CrozGtD45GbgmQr4c/5BuX6fNdyoUK1yQj3tqkxqy1Vhxy
	AJUyMXOIAoyf1GD/eKJPHgDON48lbRLlZ8DpPq/4YdV0HiHfTSQbGJllygscukbku+5i
	G7Kw==
MIME-Version: 1.0
X-Received: by 10.194.78.14 with SMTP id x14mr34894430wjw.48.1432591535607;
	Mon, 25 May 2015 15:05:35 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 25 May 2015 15:05:35 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 25 May 2015 15:05:35 -0700 (PDT)
In-Reply-To: <CAC5iaNHeZ+NZ8rfu0Y_doZi3Ot2WQpPJXsnU48FCksKa+i4ZZQ@mail.gmail.com>
References: <CAC5iaNHeZ+NZ8rfu0Y_doZi3Ot2WQpPJXsnU48FCksKa+i4ZZQ@mail.gmail.com>
Date: Tue, 26 May 2015 00:05:35 +0200
Message-ID: <CAEaD8JNRiMJuC4bV_sND6ptwnbbAKnqfPr+uOHT7GjKS_BGCqA@mail.gmail.com>
Subject: Re: Was there a Wiki on what we can do with GRUB2? And what happened
	to it?
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bfd05b496978c0516ef35be
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::231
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
X-List-Received-Date: Mon, 25 May 2015 22:05:40 -0000

--047d7bfd05b496978c0516ef35be
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Wiki is gone because of lack of hosting. I still have last dump from it but
at that point all relevant info is probably in the manual
Le 12 mai 2015 05:54, "Gregg Levine" <gregg.drwho8@gmail.com> a =C3=A9crit =
:

> Hello!
> I am revisiting an issue that surfaced on or about the beginning of
> November of 2008. I found the relevant messages in my Google Mail
> store and went over them, I also read the corresponding coreboot
> messages from the same period.
>
> The responding individual then mentions that what I was interested in,
> namely using Grub2 to bring up a payload of coreboot as an Elf file
> was indeed described on a Wiki. It happens I recall studying the pages
> then, but it seems the pages are gone now, although the Archive.org
> site may remember them. But I'm asking here first.
> -----
> Gregg C Levine gregg.drwho8@gmail.com
> "This signature fought the Time Wars, time and again."
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7bfd05b496978c0516ef35be
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Wiki is gone because of lack of hosting. I still have last d=
ump from it but at that point all relevant info is probably in the manual</=
p>
<div class=3D"gmail_quote">Le=C2=A012 mai 2015 05:54, &quot;Gregg Levine&qu=
ot; &lt;<a href=3D"mailto:gregg.drwho8@gmail.com">gregg.drwho8@gmail.com</a=
>&gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex">Hello!<br>
I am revisiting an issue that surfaced on or about the beginning of<br>
November of 2008. I found the relevant messages in my Google Mail<br>
store and went over them, I also read the corresponding coreboot<br>
messages from the same period.<br>
<br>
The responding individual then mentions that what I was interested in,<br>
namely using Grub2 to bring up a payload of coreboot as an Elf file<br>
was indeed described on a Wiki. It happens I recall studying the pages<br>
then, but it seems the pages are gone now, although the Archive.org<br>
site may remember them. But I&#39;m asking here first.<br>
-----<br>
Gregg C Levine <a href=3D"mailto:gregg.drwho8@gmail.com">gregg.drwho8@gmail=
.com</a><br>
&quot;This signature fought the Time Wars, time and again.&quot;<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--047d7bfd05b496978c0516ef35be--

