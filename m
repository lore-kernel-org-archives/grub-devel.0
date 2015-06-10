Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z2jOm-0002a8-2J
	for mharc-grub-devel@gnu.org; Wed, 10 Jun 2015 13:02:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38462)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Z2jOg-0002Zf-E0
	for grub-devel@gnu.org; Wed, 10 Jun 2015 13:02:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Z2jOa-0000y8-MK
	for grub-devel@gnu.org; Wed, 10 Jun 2015 13:02:38 -0400
Received: from mail-wg0-x234.google.com ([2a00:1450:400c:c00::234]:34222)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Z2jOa-0000y0-GD
	for grub-devel@gnu.org; Wed, 10 Jun 2015 13:02:32 -0400
Received: by wgv5 with SMTP id 5so40600236wgv.1
	for <grub-devel@gnu.org>; Wed, 10 Jun 2015 10:02:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=ltkIPcpo6bN2EPIu/uCUeYyODBqzd9Vz73MvD+kTG/M=;
	b=Q4DPwJCU/ZFTLdUe+pB6SJvp1c4hH6zQv3+a6radSqBTD9Z2kVZtk9DI1qkLUl4byR
	ykDmHoycsvfoW9R7x3C3U2VTJ5N6cYrUVweVRfLTG8hOzl4Xc0l0g52qchx0ceyQ836+
	fnWWaNja8YgxvceyomU3i9NkqVQk8Df68ov0+0UMskWx9VH0BaQpA/F+Ck9p7STDyicK
	otz68GWRbMZ4SBvmbkDqTnA8/V22hGiKuEJ7X/DQIAW8P6FkEkv8zB48/hN+5Fvur5Pi
	h8vRjR+hI4N3l2AvytIQOBGYBI6Olr5bYfIkcNwnXdMg5/ny3YxLvJUftt+ZR5OJ71Ty
	MTuA==
MIME-Version: 1.0
X-Received: by 10.194.78.14 with SMTP id x14mr7792715wjw.48.1433955751300;
	Wed, 10 Jun 2015 10:02:31 -0700 (PDT)
Received: by 10.27.85.79 with HTTP; Wed, 10 Jun 2015 10:02:30 -0700 (PDT)
Received: by 10.27.85.79 with HTTP; Wed, 10 Jun 2015 10:02:30 -0700 (PDT)
In-Reply-To: <201506101829.59882.florian_kaiser@genua.de>
References: <201506101829.59882.florian_kaiser@genua.de>
Date: Wed, 10 Jun 2015 19:02:30 +0200
Message-ID: <CAEaD8JNi97-3jAzCQORmbp=st+t5cgnjn=P4AED7yN1NKJt8rA@mail.gmail.com>
Subject: Re: [PATCH] broken ESC navigation if authentication is used
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bfd05b42e14ef05182cd778
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::234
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
X-List-Received-Date: Wed, 10 Jun 2015 17:02:42 -0000

--047d7bfd05b42e14ef05182cd778
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Please fix mime type. I can't view your attachment on the phone
Le 10 juin 2015 19:00, "Florian Kaiser" <florian_kaiser@genua.de> a =C3=A9c=
rit :

> Hi,
>
> we are using grub2 with authentication enabled and multiple submenus.
> Unfortunately it is not possible to return to a previous menu with ESC
> without
> triggering a superuser password prompt. This is not the desired behavior =
in
> my opinion.
> I attached a patch to this email, which removes the password prompt when
> pressing escape.
>
>
>
> Thank you very much in advance
>
> Florian Kaiser
> Microkernel Systems
> tel +49 89 991950 - 0
> florian_kaiser@genua.de
>
> ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> genua
> Gesellschaft f=C3=BCr Netzwerk - und Unix-Administration mbH
> Domagkstr. 7, D-85551 Kirchheim. http://www.genua.de
> Tel: (089) 99 19 50-0, Fax: (089) 99 19 50 - 999
>
> Gesch=C3=A4ftsf=C3=BChrer: Dr. Magnus Harlander, Dr. Michaela Harlander,
> Bernhard Schneck. Amtsgericht M=C3=BCnchen HRB 98238
> ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--047d7bfd05b42e14ef05182cd778
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Please fix mime type. I can&#39;t view your attachment on th=
e phone</p>
<div class=3D"gmail_quote">Le=C2=A010 juin 2015 19:00, &quot;Florian Kaiser=
&quot; &lt;<a href=3D"mailto:florian_kaiser@genua.de">florian_kaiser@genua.=
de</a>&gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D=
"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding=
-left:1ex">Hi,<br>
<br>
we are using grub2 with authentication enabled and multiple submenus.<br>
Unfortunately it is not possible to return to a previous menu with ESC with=
out<br>
triggering a superuser password prompt. This is not the desired behavior in=
<br>
my opinion.<br>
I attached a patch to this email, which removes the password prompt when<br=
>
pressing escape.<br>
<br>
<br>
<br>
Thank you very much in advance<br>
<br>
Florian Kaiser<br>
Microkernel Systems<br>
tel <a href=3D"tel:%2B49%2089%20991950%20-%200" value=3D"+49899919500">+49 =
89 991950 - 0</a><br>
<a href=3D"mailto:florian_kaiser@genua.de">florian_kaiser@genua.de</a><br>
<br>
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~<br>
genua<br>
Gesellschaft f=C3=BCr Netzwerk - und Unix-Administration mbH<br>
Domagkstr. 7, D-85551 Kirchheim. <a href=3D"http://www.genua.de" target=3D"=
_blank">http://www.genua.de</a><br>
Tel: (089) 99 19 50-0, Fax: (089) 99 19 50 - 999<br>
<br>
Gesch=C3=A4ftsf=C3=BChrer: Dr. Magnus Harlander, Dr. Michaela Harlander,<br=
>
Bernhard Schneck. Amtsgericht M=C3=BCnchen HRB 98238<br>
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~<br>
<br>
<br>
<br>
<br>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div>

--047d7bfd05b42e14ef05182cd778--

