Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Wqjm7-0004Hy-6s
	for mharc-grub-devel@gnu.org; Sat, 31 May 2014 09:56:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41292)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chipzhang@gmail.com>) id 1Wqjm4-0004D4-Ls
	for grub-devel@gnu.org; Sat, 31 May 2014 09:56:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chipzhang@gmail.com>) id 1Wqjm3-0008Tc-Sz
	for grub-devel@gnu.org; Sat, 31 May 2014 09:56:40 -0400
Received: from mail-oa0-x234.google.com ([2607:f8b0:4003:c02::234]:52873)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chipzhang@gmail.com>) id 1Wqjm3-0008TV-Ny
	for grub-devel@gnu.org; Sat, 31 May 2014 09:56:39 -0400
Received: by mail-oa0-f52.google.com with SMTP id eb12so2954134oac.25
	for <grub-devel@gnu.org>; Sat, 31 May 2014 06:56:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:from:date:message-id:subject:to:content-type;
	bh=BI8y4nNoLwRiTh0Kq3XI9P3FPBYN6RtLQsprgzUjMFg=;
	b=PhwUlty+hreh79d55eY54W6uKb8JLBXIcOfIGcdgU7XMpnG3CdZ6zg3KIiXiPBv5BF
	lAAMTXBbaC2FHtb7R5GmQVSGsLzW31ugPQtyQnpYsfKdjH5UFbOUxvzwDgNOZ/60L9Vk
	YBZi872DsGqnv59MAFDqrq0PppPmhLoko9XGveEOyQlRLc6aLJy13xbsGGV83ojxDITR
	z9uASO3h1vFZ524ZahrItz97Y2f3n4C9BVIjFLJSgCeAaVVL9kgIirWWFSo/NDAzGpKZ
	NHzfJkypVXb/bCGmI+8/5qCqEZ7aQ4H72B8qXIooIZLSUpuaPgYCJkBc+1E8RHaCYPyJ
	Fj9g==
X-Received: by 10.182.153.163 with SMTP id vh3mr2819629obb.85.1401544598574;
	Sat, 31 May 2014 06:56:38 -0700 (PDT)
MIME-Version: 1.0
Sender: chipzhang@gmail.com
Received: by 10.76.180.33 with HTTP; Sat, 31 May 2014 06:55:57 -0700 (PDT)
From: Z C <zcnnbb@gmail.com>
Date: Sat, 31 May 2014 21:55:57 +0800
X-Google-Sender-Auth: 1Kdk-0RASGo7uumfQoWEng9Skgs
Message-ID: <CAD=SU=eQLV=Kda-nT2V7tm_Wj2FJX164exZKK+hsHehjE5qrqQ@mail.gmail.com>
Subject: Weird bug about wildcard behavior in for statement
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=089e013d0d5cef5c1004fab287cd
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c02::234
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
X-List-Received-Date: Sat, 31 May 2014 13:56:41 -0000

--089e013d0d5cef5c1004fab287cd
Content-Type: text/plain; charset=UTF-8

I am currently using grub version 2.02 beta 2 got from git

In the grub command shell, if the first command I execute is

* for i in /*; do echo $i; done*

What I expect is the file/directory list of my $root partition. But the
result is just /* itself

Then if I execute the second command

*for i in /*; do echo $i; regexp '' $i; done*

I got the same result: /*

And if I execute the second command again, the result varies and I got the
file list as what I expected at the beginning.

Then if I execute the first command again, the result is still the file
list.

This test really shocked me, because the same command may produce different
result randomly. I really wonder what is the intended behavior of *
character in for statement

--089e013d0d5cef5c1004fab287cd
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I am currently using grub version 2.02 beta 2 got from git=
<div><br><div>In the grub command shell, if the first command I execute is<=
/div><div><br></div><div><div><i><span class=3D"" style=3D"white-space:pre"=
>	</span>for i in /*; do echo $i; done</i></div>

</div><div><i><br></i></div><div>What I expect is the file/directory list o=
f my $root partition. But the result is just /* itself</div><div><br></div>=
<div>Then if I execute the second command</div><div><br></div><div><i><span=
 class=3D"" style=3D"white-space:pre">	</span></i><i>for i in /*; do echo $=
i; regexp &#39;&#39; $i; done</i><br>

</div><div><i><br></i></div><div>I got the same result: /*</div><div><br></=
div><div>And if I execute the second command again, the result varies and I=
 got the file list as what I expected at the beginning.</div><div><br>
</div>
<div>Then if I execute the first command again, the result is still the fil=
e list.</div><div><br></div><div>This test really shocked me, because the s=
ame command may produce different result randomly. I really wonder what is =
the intended behavior of * character in for statement</div>

</div></div>

--089e013d0d5cef5c1004fab287cd--

