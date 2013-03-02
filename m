Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UBfo4-0005Xs-Ir
	for mharc-grub-devel@gnu.org; Sat, 02 Mar 2013 01:20:28 -0500
Received: from eggs.gnu.org ([208.118.235.92]:59718)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1UBfny-0005Xd-Pk
	for grub-devel@gnu.org; Sat, 02 Mar 2013 01:20:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1UBfns-0000ou-65
	for grub-devel@gnu.org; Sat, 02 Mar 2013 01:20:22 -0500
Received: from mail-oa0-f53.google.com ([209.85.219.53]:38557)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1UBfns-0000ok-0m
	for grub-devel@gnu.org; Sat, 02 Mar 2013 01:20:16 -0500
Received: by mail-oa0-f53.google.com with SMTP id m1so6882694oag.26
	for <grub-devel@gnu.org>; Fri, 01 Mar 2013 22:20:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=WRqfPd/WBO96RO52+1vhLuQaiC3sswvczUXMxAjknR8=;
	b=Kjo9osvwM3SMqqUtjEv+eO93n8XJ3SbEn+uoD6uHEMxofZtuETrf5aNfIW1noudxfn
	VTTqckvc5IMXLTLzCZf9WfQRJkm+Y/f0mHyAE864vcH/SVf3l8whFaEZOlLbsrJGqkzZ
	Ae+pRkDmWGhsTq6MIPmKZAw4VXw+Td5eU6lPmSHsq8Dq5dljieaWM5yJ1ncYmN5d3KVX
	l6bmzmNDKa0gfrugYHXSo1sTaYgDIENYjz5pQ4F+ywa2TtOHLHZeNFiFm78Xb4F8nqJu
	NgHBBcUwFhQLaxzm6P6L+GE/MtgFn7V5hEAPwxvDbdJK6QFf5lm2rguv3K+jeFn6Y8hA
	HtiQ==
MIME-Version: 1.0
X-Received: by 10.60.12.202 with SMTP id a10mr11045479oec.16.1362205215513;
	Fri, 01 Mar 2013 22:20:15 -0800 (PST)
Sender: djringjr@gmail.com
Received: by 10.76.87.5 with HTTP; Fri, 1 Mar 2013 22:20:15 -0800 (PST)
Received: by 10.76.87.5 with HTTP; Fri, 1 Mar 2013 22:20:15 -0800 (PST)
In-Reply-To: <BLU002-W38C02C7D622E3B031DD59CFDF80@phx.gbl>
References: <BLU002-W38C02C7D622E3B031DD59CFDF80@phx.gbl>
Date: Sat, 2 Mar 2013 01:20:15 -0500
X-Google-Sender-Auth: del7yZ6FIUW1HBfRocCFajSqp3w
Message-ID: <CADO5Rbi-zbcqSPzJG=hThG+vZWtp4mA_6QZzZe8DtmJ=_SUeSg@mail.gmail.com>
Subject: RE: Console Resolution with GRUB2
From: "D.J.J. Ring, Jr." <n1ea@arrl.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=e89a8ff1c14afb662404d6eb1de8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.219.53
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
X-List-Received-Date: Sat, 02 Mar 2013 06:20:27 -0000

--e89a8ff1c14afb662404d6eb1de8
Content-Type: text/plain; charset=UTF-8

GB,

Yes, I need grub to have an easy and consistant way to keep low resolution
in the console just as grub-legacy allows.

grub-legacy allowed is to have 640x480 in console while having the X
Desktop running at 1200 resolution at the same time.

We need grub to set console resolution, show the grub menu in that
resolution, keep that resolution while the computer boots up, then when I
type startx I have high resolution in X gui.  If I shell out of X gui with
ctrl, alt, F2, I will see the log in prompt in low resolution.

All the console programs with ncurses and ASCII graphics come out so small
if the console is in high resolution, often taking up only the top left
quarter of the screen.

Bring back the feature that you dropped!

David
On Mar 1, 2013 11:07 PM, "Gerard Butler" <legendary_bibo@hotmail.com> wrote:

> A few things, you can lower the resolution of grub to make the console
> look bigger I guess, or you can use grub-mkfont to generate a larger font
> and set that as your grub font. From the sounds of it you're also having
> issue with the tty font which I googled and found that yjou could
> reconfigure the font size (I don't know what distro you're using, but
> there's stuff on Ask Ubuntu).
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--e89a8ff1c14afb662404d6eb1de8
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p>GB,</p>
<p>Yes, I need grub to have an easy and consistant way to keep low resoluti=
on in the console just as grub-legacy allows.</p>
<p>grub-legacy allowed is to have 640x480 in console while having the X Des=
ktop running at 1200 resolution at the same time.</p>
<p>We need grub to set console resolution, show the grub menu in that resol=
ution, keep that resolution while the computer boots up, then when I type s=
tartx I have high resolution in X gui.=C2=A0 If I shell out of X gui with c=
trl, alt, F2, I will see the log in prompt in low resolution.</p>

<p>All the console programs with ncurses and ASCII graphics come out so sma=
ll if the console is in high resolution, often taking up only the top left =
quarter of the screen.</p>
<p>Bring back the feature that you dropped!</p>
<p>David</p>
<div class=3D"gmail_quote">On Mar 1, 2013 11:07 PM, &quot;Gerard Butler&quo=
t; &lt;<a href=3D"mailto:legendary_bibo@hotmail.com">legendary_bibo@hotmail=
.com</a>&gt; wrote:<br type=3D"attribution"><blockquote class=3D"gmail_quot=
e" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">



<div><div dir=3D"ltr">A few things, you can lower the resolution of grub to=
 make the console look bigger I guess, or you can use grub-mkfont to genera=
te a larger font and set that as your grub font. From the sounds of it you&=
#39;re also having issue with the tty font which I googled and found that y=
jou could reconfigure the font size (I don&#39;t know what distro you&#39;r=
e using, but there&#39;s stuff on Ask Ubuntu).<br>
 		 	   		  </div></div>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div>

--e89a8ff1c14afb662404d6eb1de8--

