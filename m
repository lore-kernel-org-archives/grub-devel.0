Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aVq56-0005M1-HR
	for mharc-grub-devel@gnu.org; Tue, 16 Feb 2016 19:35:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54313)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <amdunn@google.com>) id 1aVq54-0005LH-JI
	for grub-devel@gnu.org; Tue, 16 Feb 2016 19:34:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <amdunn@google.com>) id 1aVq53-0002vW-97
	for grub-devel@gnu.org; Tue, 16 Feb 2016 19:34:58 -0500
Received: from mail-vk0-x229.google.com ([2607:f8b0:400c:c05::229]:33731)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <amdunn@google.com>) id 1aVq53-0002vI-2O
	for grub-devel@gnu.org; Tue, 16 Feb 2016 19:34:57 -0500
Received: by mail-vk0-x229.google.com with SMTP id k196so922654vka.0
	for <grub-devel@gnu.org>; Tue, 16 Feb 2016 16:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=gl4mrULIomtJMbwKi084Lbw18ZJeWqI8tLblzMkdzh8=;
	b=L2GImamM7CTHYcj5TWPXmS1m3ZBnWk7nVROqXiYBBE2tUmufivmlvEKR4r1zG/ylCn
	U1FJiCx2UebVbPLSoalkMP+pLKmjRK9yPP7/xkPP4Zvpa9gcY1xafcS1+VCS38jLSWm9
	ed9WqPrQ7oOvulo70GqrSES1k7e5oyP0tjUYR3x59jDKNqGNrVJE2wk+lWAC4D0alEFl
	bIsCKF5rcWk1lT6Pg7FfJEhpVaH1tewNz7mISyvU+7R3rkbVKTDZ6x+tTiPKF40+SBrv
	YN9b3l2PZlVp8iLAazd6qmeCl5KWUlbH2ICRSgv2+2A/egCeyBEFHEgIs1I0SShhuDqh
	MBfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to
	:content-type;
	bh=gl4mrULIomtJMbwKi084Lbw18ZJeWqI8tLblzMkdzh8=;
	b=FnZpGdhyGRscv4mcPpdXi52Ukk4+3JUDqdlwnNMwQrvIHcU03i5pem/WBMWxmEHEgy
	fk7xlBV1lA9HEH04w/gMJ6VeOoOsmlM5d11F4ZWKsGSYXqSlkn8wEegrj1opkuk+ynML
	TgcukH5GzgADeBfmJDsBNeoJ1xoR9u/dXiPmTVIhuau4MuDfQ+eaxKkoB2dTKGnp7b+M
	64egA09SaIQ7EFQktJWZs5yR8IszF7yrk3hZG8U1nQqP+3LWZL0nPr5uOiko2c53DwT3
	bCsmlYaxL4Q01C9MjCPun58yMCGc5lBQ/CP7UBWXu1zyK9Ksj+TGbHsV1cstfNVdDFbx
	Eu2A==
X-Gm-Message-State: AG10YOSj1iQkU2aluYcAA7IFJL8OhAzDVG1YFwpuImZ2ib3lMQKJWl3Yik/vxULPQeFDrapCjoAM5MSGpVJ1zrvL
MIME-Version: 1.0
X-Received: by 10.31.149.135 with SMTP id x129mr20247641vkd.62.1455669295977; 
	Tue, 16 Feb 2016 16:34:55 -0800 (PST)
Received: by 10.31.33.151 with HTTP; Tue, 16 Feb 2016 16:34:55 -0800 (PST)
Date: Tue, 16 Feb 2016 16:34:55 -0800
Message-ID: <CALKzxMRzdJuZj6vkTOJ_kh=M5dqTrQ2ocufx4kGaJsec573gTA@mail.gmail.com>
Subject: Behavior of file test operations on symlinks
From: Alan Dunn <amdunn@google.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a1141c87e4ca17d052bec6b40
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::229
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
X-List-Received-Date: Wed, 17 Feb 2016 00:34:59 -0000

--001a1141c87e4ca17d052bec6b40
Content-Type: text/plain; charset=UTF-8

Hi folks,

Apologies if the following has already come up on this list; I looked for
it and could not find any mention of it.

I noticed that in a GRUB script "[ -f <dangling symlink path> ]" evaluates
to true.  This is unlike the behavior of the "test" binary, in which it
returns false: most file test operations dereference their symlinks
recursively (i.e., strace on Linux reveals they use stat, which does
this).  By contrast, "[ -s <dangling symlink path> ]" evaluates to false,
which seems inconsistent since if the file exists by -f, then it seems like
-f is referring to the symlink itself, which has non-zero file size.

I was curious whether there is some motivation with respect to any
deviations that GRUB has in interpreting file test operations in comparison
to the "test" binary, or whether this is considered a bug/thing that should
be improved in the documentation.  The GRUB manual (
http://git.savannah.gnu.org/cgit/grub.git/tree/docs/grub.texi) only
indicates that -f tests whether the "file exists and is not a directory"
without specifying the symlink behavior (unlike "man test").

Thanks,
- Alan

Note: To test how GRUB behaved here, I created a symlink
/boot/grub/dangling_symlink that linked to "nowhere".  Then I booted GRUB
with config file:

...
dangling_symlink_f=false
if [ -f /boot/grub/dangling_symlink ]
then dangling_symlink_f=true
fi

echo "dangling_symlink_f: $dangling_symlink_f"
...

and streamed the serial console output from GRUB to obtain the value of
$dangling_symlink_f.  Similar can be done for "-s".

--001a1141c87e4ca17d052bec6b40
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi folks,<div><br></div><div>Apologies if the following ha=
s already come up on this list; I looked for it and could not find any ment=
ion of it.</div><div><br></div><div>I noticed that in a GRUB script &quot;[=
 -f &lt;dangling symlink path&gt; ]&quot; evaluates to true.=C2=A0 This is =
unlike the behavior of the &quot;test&quot; binary, in which it returns fal=
se: most file test operations dereference their symlinks recursively (i.e.,=
 strace on Linux reveals they use stat, which does this).=C2=A0 By contrast=
, &quot;[ -s &lt;dangling symlink path&gt; ]&quot; evaluates to false, whic=
h seems inconsistent since if the file exists by -f, then it seems like -f =
is referring to the symlink itself, which has non-zero file size.</div><div=
><br></div><div>I was curious whether there is some motivation with respect=
 to any deviations that GRUB has in interpreting file test operations in co=
mparison to the &quot;test&quot; binary, or whether this is considered a bu=
g/thing that should be improved in the documentation.=C2=A0 The GRUB manual=
 (<a href=3D"http://git.savannah.gnu.org/cgit/grub.git/tree/docs/grub.texi"=
>http://git.savannah.gnu.org/cgit/grub.git/tree/docs/grub.texi</a>) only in=
dicates that -f tests whether the &quot;file exists and is not a directory&=
quot; without specifying the symlink behavior (unlike &quot;man test&quot;)=
.</div><div><br></div><div>Thanks,</div><div>- Alan</div><div><br></div><di=
v>Note: To test how GRUB behaved here, I created a symlink /boot/grub/dangl=
ing_symlink that linked to &quot;nowhere&quot;.=C2=A0 Then I booted GRUB wi=
th config file:</div><div><br></div><div>...</div><div>dangling_symlink_f=
=3Dfalse</div><div>if [ -f /boot/grub/dangling_symlink ]</div><div>then dan=
gling_symlink_f=3Dtrue</div><div>fi</div><div><br></div><div>echo &quot;dan=
gling_symlink_f: $dangling_symlink_f&quot;</div><div>...</div><div><br></di=
v><div>and streamed the serial console output from GRUB to obtain the value=
 of $dangling_symlink_f.=C2=A0 Similar can be done for &quot;-s&quot;.</div=
></div>

--001a1141c87e4ca17d052bec6b40--

