Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1b2QWY-0001uL-68
	for mharc-grub-devel@gnu.org; Mon, 16 May 2016 17:58:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32814)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruno.doutriaux@gmail.com>) id 1b2QWV-0001p1-7T
	for grub-devel@gnu.org; Mon, 16 May 2016 17:58:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruno.doutriaux@gmail.com>) id 1b2QWT-0003No-0B
	for grub-devel@gnu.org; Mon, 16 May 2016 17:57:58 -0400
Received: from mail-wm0-x22d.google.com ([2a00:1450:400c:c09::22d]:36016)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruno.doutriaux@gmail.com>) id 1b2QWS-0003Nf-PK
	for grub-devel@gnu.org; Mon, 16 May 2016 17:57:56 -0400
Received: by mail-wm0-x22d.google.com with SMTP id n129so117538423wmn.1
	for <grub-devel@gnu.org>; Mon, 16 May 2016 14:57:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to;
	bh=hdpiaw68ySXCdl5sGXfp6ocvd9eR26zgp3xWRBpiMtY=;
	b=XtCw6/3KlCCZRHePsBQlA9OUZKpBicltNWhlIIvnaInUGcpwIUtiE0mGLuXjfVt9QF
	YJbfNEEwnNbmLHmwRGYfb2XUPLIIbBY/Wnq5H/Wwik6rFz/yTWNi1uTh2cSsR7pU3gyG
	LCdWN+OCNPRs00/l4oqJEpdGEvlGu41zg1gBLNo0P+h3O5UH2IkI5uVWXMqCaZSjV52w
	yXgN39ggx/JGC0kFWi9O3OaqgP8Q6M93HqfGRlUNmeXE1FY8P150c145LFo66ZOqeaPW
	gKJoBdhRRqPapaQXT37X8nav/YZS0KzR49Uwx2j0UGVkoL/bfi+xZXEiWLgUz7eSRWtJ
	Kf6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to;
	bh=hdpiaw68ySXCdl5sGXfp6ocvd9eR26zgp3xWRBpiMtY=;
	b=csZiQEyIS4M+2nzb5abMQJsN//ox873qH095SYotkcGwBX1hmkQ5scFWByec6REloA
	7XLKxvrsT9fWXLVV0pd2n1a2pvr1D8XS2y+5for5TLKRSllTi/lI3SVNqC6Gmr3K+xKR
	20ALl4xMfi4xZeBihumPaSXxNmA6tWGUjqHaHCWyLuI4PX5mwqQcG4SHzHRW4tnnvbxv
	yOhR0KtuPvrRjIc1JOcaThu1ofsViLxwpBiESLqrCyfJuJnE5oxFy9Wou4OZvh5fSUHD
	+FkxGQTsH3/O0tETl1+1hBzEEq+IUamBS3Hp2OIDkJ6H6YdnGEnPlJHGf/M1K2FCyy8d
	QLRw==
X-Gm-Message-State: AOPr4FUDREPX4yC8MqsxoORIkRtIwlugp7uzbCEoTNWE7+kOZrsZ7MOnHKNTQvtOK/LR7odZyvgJ3KzEwHCLMg==
MIME-Version: 1.0
X-Received: by 10.28.54.33 with SMTP id d33mr21024416wma.62.1463435875692;
	Mon, 16 May 2016 14:57:55 -0700 (PDT)
Received: by 10.194.58.167 with HTTP; Mon, 16 May 2016 14:57:55 -0700 (PDT)
Date: Mon, 16 May 2016 23:57:55 +0200
Message-ID: <CAA1V=fF3cTxnY5RBthBwoKtwpR6PN=g2HHro67E9KutFOvQMag@mail.gmail.com>
Subject: background image on grub
From: Bruno Doutriaux - ABCD Informatique <bruno.doutriaux@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a1143608c85b8b50532fcb72d
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22d
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 16 May 2016 21:58:00 -0000

--001a1143608c85b8b50532fcb72d
Content-Type: text/plain; charset=UTF-8

Hello,

i've tried to use the linux softwre grub-optmizer to make it easy to edit
my grub screen. but i was unable to put as background image a tux linux
background image

what should I do to make it possible to use this picture on the background
image ?


Cordialement,
-----------------------------
Bruno DOUTRIAUX
03 27 40 22 66
06 58 60 39 53

<http://depannages-informatique.herobo.com>

--001a1143608c85b8b50532fcb72d
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div>Hello,<br><br></div>i&#39;ve tried to use the li=
nux softwre grub-optmizer to make it easy to edit my grub screen. but i was=
 unable to put as background image a tux linux background image<br><br></di=
v>what should I do to make it possible to use this picture on the backgroun=
d image ?<br><br><br clear=3D"all"><div><div><div><div><div class=3D"gmail_=
signature"><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><di=
v><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div di=
r=3D"ltr"><div><div dir=3D"ltr"><div><div><div><div dir=3D"ltr"><div><div d=
ir=3D"ltr">Cordialement,<br>-----------------------------<br>Bruno DOUTRIAU=
X<br>03 27 40 22 66<br>06 58 60 39 53<br><br></div></div></div></div></div>
<a href=3D"http://depannages-informatique.herobo.com" target=3D"_blank"></a=
></div></div></div></div></div></div></div></div></div></div></div></div></=
div></div></div></div></div></div>
</div></div></div></div>

--001a1143608c85b8b50532fcb72d--

