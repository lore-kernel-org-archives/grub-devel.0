Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UqSj7-0002UP-14
	for mharc-grub-devel@gnu.org; Sat, 22 Jun 2013 14:39:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43727)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1UqSj3-0002Tk-PF
	for grub-devel@gnu.org; Sat, 22 Jun 2013 14:39:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1UqSj2-0006Ce-Hq
	for grub-devel@gnu.org; Sat, 22 Jun 2013 14:39:53 -0400
Received: from mail-ob0-x233.google.com ([2607:f8b0:4003:c01::233]:47888)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1UqSj2-0006CQ-Aw
	for grub-devel@gnu.org; Sat, 22 Jun 2013 14:39:52 -0400
Received: by mail-ob0-f179.google.com with SMTP id xk17so9487975obc.24
	for <grub-devel@gnu.org>; Sat, 22 Jun 2013 11:39:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=Ay0heG8txG7Yck70IydiTZrWLfYNAahxQ174En/mpwQ=;
	b=I80lpB/uNXv8HpvbH4ePwqw39C2zRw4TS/lYZdoEf7KGv/yBdPHbDKPSVb0n5RbcCH
	D7RvVxF2K/SuFq6VKekRNxLwNNYgHLDTXZcFqdKfVlswTe3hmCVieFJ8lwDeit9kLo+M
	qZqjiqg6x1uRHLhEBR+RJ/0gIPztYa+ZtbDanhFzxdiuUFpRZW9kL0SJuCgW9rawkt8J
	5ZARypUURQZsZrDC9S6zDZOYmzHZVHmQbC7k3mB9FbgW8s8w9ak86rk58HAopB8osnUY
	O12BjdB4ciXsuF/OiGElSXU4Ewj7XIlsDOM6z5qcz9FSgax2hKrbO4zMPlP2ujRCtNVT
	IElw==
X-Received: by 10.60.144.163 with SMTP id sn3mr8388175oeb.112.1371926391440;
	Sat, 22 Jun 2013 11:39:51 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.182.123.17 with HTTP; Sat, 22 Jun 2013 11:39:31 -0700 (PDT)
In-Reply-To: <1371924016.6521.24.camel@mattotaupa>
References: <1371924016.6521.24.camel@mattotaupa>
From: Keshav Padram <the.ridikulus.rat@gmail.com>
Date: Sun, 23 Jun 2013 00:09:31 +0530
Message-ID: <CAMPnHXwgP04HCoJvRJzyoUiN57hGH2kigvu+WRu6hjsfJOP0AA@mail.gmail.com>
Subject: Re: [RFC] Moving from Bazaar (bzr) to git
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b339f39384d7904dfc28164
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::233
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
X-List-Received-Date: Sat, 22 Jun 2013 18:39:55 -0000

--047d7b339f39384d7904dfc28164
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 22 June 2013 23:30, Paul Menzel <paulepanter@users.sourceforge.net>wrote=
:

> Dear GRUB folks,
>
>
> this is *not* the start of a flame war about what VCS is the best.
>
> Hopefully everyone will agree, that git is the most popular one in the
> FOSS world (Linux, freedesktop.org, GNOME, KDE, =E2=80=A6) and a lot of p=
eople
> are now familiar with the basic git commands. So using Bazaar is one
> more thing to deal with for new contributors before making a
> contribution to GRUB. (I know there is git-bzr-ng, but it is still one
> more step.)
>
> Talking to Vladimir and Colin in #grub, they did not oppose a migration
> to git and Vladimir asked me to bring it up on the list.
>
> Does anyone have experience with such a move and how to do it on
> Savannah? Could you please share these? That would be great.
>
>
I don't have an idea how to do it in Savannah. But you can also use
git-remote-bzr (
http://felipec.wordpress.com/2012/11/13/git-remote-hg-bzr-2/ ) apart from
git-bzr-ng to checkout bzr repo via git. git-remote-bzr is part of git
contrib scripts and is already shipped as part of git pkg in many distros
(/usr/share/git/remote-helpers/git-remote-bzr in Arch Linux). I currently
use grub bzr via git-remote-bzr.


> Thanks,
>
> Paul
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--047d7b339f39384d7904dfc28164
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">On 22 June 2013 23:30, Paul Menzel <span dir=3D"ltr">&lt;<=
a href=3D"mailto:paulepanter@users.sourceforge.net" target=3D"_blank">paule=
panter@users.sourceforge.net</a>&gt;</span> wrote:<br><div class=3D"gmail_e=
xtra"><div class=3D"gmail_quote">

<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left-width:1px;border-left-color:rgb(204,204,204);border-left-style:solid;p=
adding-left:1ex">Dear GRUB folks,<br>
<br>
<br>
this is *not* the start of a flame war about what VCS is the best.<br>
<br>
Hopefully everyone will agree, that git is the most popular one in the<br>
FOSS world (Linux, <a href=3D"http://freedesktop.org" target=3D"_blank">fre=
edesktop.org</a>, GNOME, KDE, =E2=80=A6) and a lot of people<br>
are now familiar with the basic git commands. So using Bazaar is one<br>
more thing to deal with for new contributors before making a<br>
contribution to GRUB. (I know there is git-bzr-ng, but it is still one<br>
more step.)<br>
<br>
Talking to Vladimir and Colin in #grub, they did not oppose a migration<br>
to git and Vladimir asked me to bring it up on the list.<br>
<br>
Does anyone have experience with such a move and how to do it on<br>
Savannah? Could you please share these? That would be great.<br>
<br></blockquote><div><br></div><div style>I don&#39;t have an idea how to =
do it in Savannah. But you can also use git-remote-bzr (=C2=A0<a href=3D"ht=
tp://felipec.wordpress.com/2012/11/13/git-remote-hg-bzr-2/">http://felipec.=
wordpress.com/2012/11/13/git-remote-hg-bzr-2/</a>=C2=A0) apart from git-bzr=
-ng to checkout bzr repo via git. git-remote-bzr is part of git contrib scr=
ipts and is already shipped as part of git pkg in many distros (/usr/share/=
git/remote-helpers/git-remote-bzr in Arch Linux). I currently use grub bzr =
via git-remote-bzr.</div>

<div style><br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px =
0px 0px 0.8ex;border-left-width:1px;border-left-color:rgb(204,204,204);bord=
er-left-style:solid;padding-left:1ex">
<br>
Thanks,<br>
<br>
Paul<br>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br></div></div>

--047d7b339f39384d7904dfc28164--

