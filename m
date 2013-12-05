Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VoPLY-0000Vh-17
	for mharc-grub-devel@gnu.org; Wed, 04 Dec 2013 22:11:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55141)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1VoPLT-0000Uj-G7
	for grub-devel@gnu.org; Wed, 04 Dec 2013 22:11:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1VoPLS-0006Ql-Fi
	for grub-devel@gnu.org; Wed, 04 Dec 2013 22:11:19 -0500
Received: from mail-oa0-x233.google.com ([2607:f8b0:4003:c02::233]:65149)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1VoPLS-0006Qb-BE
	for grub-devel@gnu.org; Wed, 04 Dec 2013 22:11:18 -0500
Received: by mail-oa0-f51.google.com with SMTP id i7so17580853oag.24
	for <grub-devel@gnu.org>; Wed, 04 Dec 2013 19:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=HtTbmVU9zTRdGcivSECDsnM0KlNhDWqp87pYJ0vwwGE=;
	b=HUL0pM5PXXUtdJVw9Cy9ILPBhXJHCRfq40G9p0QJzmYgXot9e5Dgd06mb446QlFr3x
	26fpExGjo7lw4oAHHMPU212y6jU5WrE3x5WCL/4jdbS8QSH+PEkMmE2qqA9ePXGGs7Wm
	eMHSA5ZTcaKP/GiZOvKPsGn/xqQ8wmzlkrLIZQNiqCkia2RI7knrHSRw3qBWc4vX6xiG
	kNQWQMzjJmptNGJ4ArdXz1jTVXvRv8CrVHN2V/4mSmfsA9Xj8Oq349cu9HgtkiBIGwqb
	yJG75PTQ0lpPt5w19sg2rg2OhIxSJzF5942BFRraedzay5wsb9B5R/P8N9hrITIiQE23
	s93Q==
MIME-Version: 1.0
X-Received: by 10.60.33.74 with SMTP id p10mr66008792oei.18.1386213077588;
	Wed, 04 Dec 2013 19:11:17 -0800 (PST)
Received: by 10.182.161.71 with HTTP; Wed, 4 Dec 2013 19:11:17 -0800 (PST)
In-Reply-To: <CAHRe4pO9xK8mw5_9o-ucKtwRE3zykosHRQwaFDyOBA+pDwUcww@mail.gmail.com>
References: <CAHRe4pO9xK8mw5_9o-ucKtwRE3zykosHRQwaFDyOBA+pDwUcww@mail.gmail.com>
Date: Wed, 4 Dec 2013 22:11:17 -0500
Message-ID: <CAKCeAn_oWanfSDUKAyS1tBDk2v8W4MC3e2n0ohk15hZHUavLRA@mail.gmail.com>
Subject: Re: Built-in module
From: SevenBits <sevenbitstech@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e0115eef812a08604ecc0e20c
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c02::233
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
X-List-Received-Date: Thu, 05 Dec 2013 03:11:23 -0000

--089e0115eef812a08604ecc0e20c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Yes, have a look at the grub-mkimage command.

On Wednesday, December 4, 2013, Trinh Van Thanh wrote:

> Hi all,
>
> I see that there is many compiled modules in /boot/grub/. When necessary,
> it can load by using "insmod" command. But I want to integrate some modul=
es
> into grub. Is this possible?
>
> --
> *Tr=E1=BB=8Bnh V=C4=83n Th=C3=A0nh*
>
> Add: No.5, 64/25 Lane, Phan Dinh Giot Street, Thanh Xuan Dist, Hanoi.
>

--089e0115eef812a08604ecc0e20c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Yes, have a look at the grub-mkimage command.<br><br>On Wednesday, December=
 4, 2013, Trinh Van Thanh  wrote:<br><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div di=
r=3D"ltr">
<div class=3D"gmail_default" style=3D"color:rgb(51,102,255)">Hi all,</div><=
div class=3D"gmail_default" style=3D"color:rgb(51,102,255)"><br></div><div =
class=3D"gmail_default" style=3D"color:rgb(51,102,255)">I see that there is=
 many compiled modules in /boot/grub/. When necessary, it can load by using=
 &quot;insmod&quot; command. But I want to integrate some modules into grub=
. Is this possible?</div>

<div><br></div>-- <br><div dir=3D"ltr"><font><b style=3D"color:rgb(51,51,25=
5)">Tr=E1=BB=8Bnh V=C4=83n Th=C3=A0nh</b><br style=3D"color:rgb(51,51,255)"=
></font><font><span style=3D"color:rgb(51,51,255)"><br>Add: No.5, 64/25 Lan=
e, Phan Dinh Giot Street, Thanh Xuan Dist, Hanoi.<br>

</span></font></div>
</div>
</blockquote>

--089e0115eef812a08604ecc0e20c--

