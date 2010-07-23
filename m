Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OcKbs-0004b4-Ul
	for mharc-grub-devel@gnu.org; Fri, 23 Jul 2010 11:56:28 -0400
Received: from [140.186.70.92] (port=54063 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OcKbq-0004av-So
	for grub-devel@gnu.org; Fri, 23 Jul 2010 11:56:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1OcKbp-0002nJ-Kp
	for grub-devel@gnu.org; Fri, 23 Jul 2010 11:56:26 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:45489)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1OcKbp-0002nA-I3
	for grub-devel@gnu.org; Fri, 23 Jul 2010 11:56:25 -0400
Received: by vws16 with SMTP id 16so403761vws.0
	for <grub-devel@gnu.org>; Fri, 23 Jul 2010 08:56:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=3UTYGsEjlWKeGXhaofuUQAFXktVqgaUznoR1bFbr7nM=;
	b=n8dsi2cRoF1lGEiGsBqn9fw6QmooYVv/Z+LRPVTlKeo0+5IZRexWBBI2UBbumCp+RH
	VDH+cVAq0v8H0qs6HDIkTJjnJTtIfiow+4iGP0oqyRAe7I9Yu3CyQEpcxpp+7ZENWjv3
	dHrk5lxfkkEYwHHXI6/6lIZ2wb435xn52IhQY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=T2cwea6L0qvqJlh9GknqVLzY6uTB4Ky1suCpVrJI3934X72b+1LMbuMsYZGNWNU/O5
	smtTV305hbGiuJGxXDDX3W5G+177JWIuiHPUc0AR0ovUgvmULBy8pesrKLAOuD0ldfyx
	ZhxvKs8Kb4sLTT45zBhbvaaDoKRuOXGWjAmfE=
MIME-Version: 1.0
Received: by 10.220.88.138 with SMTP id a10mr1840435vcm.96.1279900584474; Fri, 
	23 Jul 2010 08:56:24 -0700 (PDT)
Received: by 10.220.175.87 with HTTP; Fri, 23 Jul 2010 08:56:24 -0700 (PDT)
In-Reply-To: <20100723111440.GU21862@riva.ucam.org>
References: <20100623213838.GI21862@riva.ucam.org> <4C24F508.6040501@gmail.com>
	<20100723111440.GU21862@riva.ucam.org>
Date: Fri, 23 Jul 2010 10:56:24 -0500
Message-ID: <AANLkTimsSzu6rMXAHenwjrV_uRJ8+MoHFtxAToJB4Qth@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016363b7b70af779b048c10130b
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Optimise memset on i386
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 23 Jul 2010 15:56:28 -0000

--0016363b7b70af779b048c10130b
Content-Type: text/plain; charset=UTF-8

[snip]

> +      unsigned long patternl = 0;
> +      grub_size_t i;
> +
> +      for (i = 0; i < sizeof (unsigned long); i++)
> +       patternl |= ((unsigned long) pattern8) << (8 * i);
> +
>

might I suggest:

unsigned long patternl = pattern8;
patternl |= patternl << 8;
patternl |= patternl << 16;
patternl |= patternl << 32;
patternl |= patternl << 64;

O(lg N) instead of O(N), no loop, no branches, and the compiler should be
smart enough to optimize away the last two lines on systems with narrower
long.

--0016363b7b70af779b048c10130b
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote"><div>[snip]=C2=A0</div><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex;">
+ =C2=A0 =C2=A0 =C2=A0unsigned long patternl =3D 0;<br>
+ =C2=A0 =C2=A0 =C2=A0grub_size_t i;<br>
+<br>
+ =C2=A0 =C2=A0 =C2=A0for (i =3D 0; i &lt; sizeof (unsigned long); i++)<br>
+ =C2=A0 =C2=A0 =C2=A0 patternl |=3D ((unsigned long) pattern8) &lt;&lt; (8=
 * i);<br>
+<br></blockquote><div><br></div><div>might I suggest:</div><div><br></div>=
<div>unsigned long patternl =3D pattern8;=C2=A0</div><div>patternl |=3D pat=
ternl &lt;&lt; 8;</div><div>patternl |=3D patternl &lt;&lt; 16;</div><div>p=
atternl |=3D patternl &lt;&lt; 32;</div>
<div>patternl |=3D patternl &lt;&lt; 64;</div><div><br></div><div>O(lg N) i=
nstead of O(N), no loop, no branches, and the compiler should be smart enou=
gh to optimize away the last two lines on systems with narrower long.</div>
</div>

--0016363b7b70af779b048c10130b--

