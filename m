Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZK8PZ-0003mw-JT
	for mharc-grub-devel@gnu.org; Tue, 28 Jul 2015 13:11:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41584)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <oortwijn@gmail.com>) id 1ZK8PR-0003lo-NP
	for grub-devel@gnu.org; Tue, 28 Jul 2015 13:11:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <oortwijn@gmail.com>) id 1ZK8PQ-00058h-LU
	for grub-devel@gnu.org; Tue, 28 Jul 2015 13:11:21 -0400
Received: from mail-ig0-x22a.google.com ([2607:f8b0:4001:c05::22a]:38835)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <oortwijn@gmail.com>) id 1ZK8PQ-00058P-GD
	for grub-devel@gnu.org; Tue, 28 Jul 2015 13:11:20 -0400
Received: by iggf3 with SMTP id f3so130332923igg.1
	for <grub-devel@gnu.org>; Tue, 28 Jul 2015 10:11:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=298qhkJT/VYZi2+MsXTZTglK1q5xARpRUtIzsD+ZiFU=;
	b=f6AJbEVXfdjAzTGE9XJL81eLH4dJPdl/faT4OdsWUO3XvfCY/8/zrUwGJHKMK/B3+D
	geO3oHRA6YZQgQH0pg6rjy6Pk77w77nBGcNRWKF3B3XksCJZEzImnx+h4RPoXLPKhDA5
	UBFYAY/1xPfX7OsHZcMQJ/z/PjhtBD4d7I4M0zVm1hqusT9LPbIZ67nyV+SWpx1hVauY
	9o5mIRHiLwNcRi/HiZqtzERFGeb7htk03LjJH+zmQS81PC1PvmGKyRx/r5Ua9uL1Mjjf
	BfLcuzB9yRqlu5oa0Hj7Izj0soKrD5xdBMjrNOW7OF1V7hUfpMdnSX6Kn2cjh5X9VQCH
	JwMA==
X-Received: by 10.50.93.33 with SMTP id cr1mr8820920igb.35.1438103478608; Tue,
	28 Jul 2015 10:11:18 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.36.4.5 with HTTP; Tue, 28 Jul 2015 10:10:39 -0700 (PDT)
From: Jeroen Oortwijn <oortwijn@gmail.com>
Date: Tue, 28 Jul 2015 19:10:39 +0200
Message-ID: <CACRch+Y1Y5gAkwAZ62m9qWp84cxfwd8Y_3zmrc-18u5NUDTzLg@mail.gmail.com>
Subject: Be File System identified as bfs
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=047d7b4140fcfe2b36051bf28ee9
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c05::22a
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
X-List-Received-Date: Tue, 28 Jul 2015 17:11:27 -0000

--047d7b4140fcfe2b36051bf28ee9
Content-Type: text/plain; charset=UTF-8

Hello,

Currently Grub identifies the Be File System as 'bfs'.
In Linux however, 'bfs' refers to the Boot File System [1] and 'befs'
refers to the Be File System.

As a result, the os-prober utility (which uses grub-probe) doesn't
correctly recognize the Be File System. And because the grub-mkconfig utility
uses os-prober to detect other operating systems, it will never add a Haiku
installation to the Grub menu.

I see two ways of fixing this:
1) Modify Grub's Be File System module [2] to identify it as 'befs'.
2) Modify os-prober to assume 'befs' on Linux systems when grub-probe
returns 'bfs'.

I would prefer option 1, but what are your thoughts?


Kind regards,

Jeroen Oortwijn

[1] https://en.wikipedia.org/wiki/Boot_File_System
[2] http://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/fs/bfs.c

--047d7b4140fcfe2b36051bf28ee9
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello,<div><br></div><div>Currently Grub identifies the Be=
 File System as &#39;bfs&#39;.</div><div>In Linux however, &#39;bfs&#39; re=
fers to the Boot File System [1] and &#39;befs&#39; refers to the Be File S=
ystem.</div><div><br></div><div>As a result, the os-prober utility (which u=
ses grub-probe) doesn&#39;t correctly recognize the Be File System. And bec=
ause the=C2=A0<span style=3D"color:rgb(0,0,0)">grub-mkconfig</span>=C2=A0ut=
ility uses os-prober to detect other operating systems, it will never add a=
=C2=A0Haiku installation to the Grub menu.<br></div><div><br></div><div>I s=
ee two ways of fixing this:</div><div>1) Modify Grub&#39;s Be File System m=
odule [2] to identify it as &#39;befs&#39;.</div><div>2) Modify os-prober t=
o assume &#39;befs&#39; on Linux systems when grub-probe returns &#39;bfs&#=
39;.</div><div><br></div><div>I would prefer option 1, but what are your th=
oughts?</div><div><br></div><div><br></div><div>Kind regards,</div><div><br=
></div><div>Jeroen Oortwijn</div><div><br></div><div>[1]=C2=A0<a href=3D"ht=
tps://en.wikipedia.org/wiki/Boot_File_System">https://en.wikipedia.org/wiki=
/Boot_File_System</a></div><div>[2]=C2=A0<a href=3D"http://git.savannah.gnu=
.org/cgit/grub.git/tree/grub-core/fs/bfs.c">http://git.savannah.gnu.org/cgi=
t/grub.git/tree/grub-core/fs/bfs.c</a></div></div>

--047d7b4140fcfe2b36051bf28ee9--

