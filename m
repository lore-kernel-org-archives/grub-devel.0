Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fq15s-0000SD-Ht
	for mharc-grub-devel@gnu.org; Wed, 15 Aug 2018 15:04:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60859)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fieldsjd@critical.com>) id 1fpzqg-000881-6Z
	for grub-devel@gnu.org; Wed, 15 Aug 2018 13:44:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fieldsjd@critical.com>) id 1fpzqb-0003SL-8C
	for grub-devel@gnu.org; Wed, 15 Aug 2018 13:44:46 -0400
Received: from mail.critical.com ([209.217.211.166]:37357)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fieldsjd@critical.com>) id 1fpzqb-0003R6-1V
	for grub-devel@gnu.org; Wed, 15 Aug 2018 13:44:41 -0400
Received: by mail.critical.com (Postfix, from userid 99)
	id EAC6F3801D; Wed, 15 Aug 2018 13:07:35 -0400 (EDT)
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com
	[209.85.167.46])
	by mail.critical.com (Postfix) with ESMTP id 21B064A6E
	for <grub-devel@gnu.org>; Wed, 15 Aug 2018 13:07:33 -0400 (EDT)
Received: by mail-lf1-f46.google.com with SMTP id f135-v6so1374201lfg.10
	for <grub-devel@gnu.org>; Wed, 15 Aug 2018 10:14:28 -0700 (PDT)
X-Gm-Message-State: AOUpUlEK3hedtEjaUuuQ+nFBMa+K66KlrSUK/hodz7ST5T85qAf5To8q
	Y4olrpH16517oSpcA0/xSonGE0e4WQ676HEis90=
X-Google-Smtp-Source: AA+uWPy54Vtbrgb9MNTf2NzK/RdRnhJkTNPU/VVbClb885rhKiNooCS5b6ZJD35qYV/CDeUL+xrP9BOZAstw8S3vfOQ=
X-Received: by 2002:a19:7b08:: with SMTP id
	w8-v6mr16844865lfc.22.1534353267846; 
	Wed, 15 Aug 2018 10:14:27 -0700 (PDT)
MIME-Version: 1.0
From: Jeremy Fields <fieldsjd@critical.com>
Date: Wed, 15 Aug 2018 13:13:50 -0400
X-Gmail-Original-Message-ID: <CAMtGqN93J+Psc0=e7rD471VgTbaVUoT9gsx-uhJ-6oZz9JW8uA@mail.gmail.com>
Message-ID: <CAMtGqN93J+Psc0=e7rD471VgTbaVUoT9gsx-uhJ-6oZz9JW8uA@mail.gmail.com>
Subject: Requirements to start Grub properly
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="0000000000007d769b05737c75d7"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x
X-Received-From: 209.217.211.166
X-Mailman-Approved-At: Wed, 15 Aug 2018 15:04:31 -0400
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
X-List-Received-Date: Wed, 15 Aug 2018 17:44:47 -0000

--0000000000007d769b05737c75d7
Content-Type: text/plain; charset="UTF-8"

Hello Grub developers;

I'm working on a project similar to Intel's trusted boot (tboot) project
(1) that uses Intel's TXT features to call the special GETSEC[SENTER]
instruction. If I try to start Grub at any point after executing that
instruction, Grub loads in its minimal mode, cannot find any partitions,
and has almost no commands available. Grub works fine when utilizing AMD's
equivalent secure kernel initialize (SKINIT) function.

I doubt this is any fault of Grub, but to diagnose, I'm struggling to find
what it is that Grub is looking for, that it can't find. When booting the
Linux kernel, the linux kernel boot protocol must be followed. Is there
something similar for Grub? Another way to phrase it would be: what does
Grub require to properly run? (this is in a standard x86 consumer
laptop/desktop environment)

My only thought thus far was to check that the MBR was not erased from
memory (512 bytes @ phys addr: 0x7c00), since that contains the partition
map that Grub seemingly isn't finding/loading, but this is not the case.

Any guidance or thoughts would be appreciated!

(1) https://sourceforge.net/p/tboot/wiki/Home/

-- 
Sincerely,
Jeremy
______________________________
Software Engineer
Critical Technologies Inc.

--0000000000007d769b05737c75d7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello Grub developers;<div><br></div><div>I&#39;m working =
on a project similar to Intel&#39;s trusted boot (tboot) project (1) that u=
ses Intel&#39;s TXT features to call the special GETSEC[SENTER] instruction=
. If I try to start Grub at any point after executing that instruction, Gru=
b loads in its minimal mode, cannot find any partitions, and has almost no =
commands available. Grub works fine when utilizing AMD&#39;s equivalent sec=
ure kernel initialize (SKINIT) function.=C2=A0</div><div><br></div><div>I d=
oubt this is any fault of Grub, but to diagnose, I&#39;m struggling to find=
 what it is that Grub is looking for, that it can&#39;t find. When booting =
the Linux kernel, the linux kernel boot protocol must be followed. Is there=
 something similar for Grub? Another way to phrase it would be: what does G=
rub require to properly run? (this is in a standard x86 consumer laptop/des=
ktop environment)</div><div><br></div><div>My only thought thus far was to =
check that the MBR was not erased from memory (512 bytes @ phys addr: 0x7c0=
0), since that contains the partition map that Grub seemingly isn&#39;t fin=
ding/loading, but this is not the case.</div><div><br></div><div>Any guidan=
ce or thoughts would be appreciated!</div><div><br></div><div>(1) <a href=
=3D"https://sourceforge.net/p/tboot/wiki/Home/">https://sourceforge.net/p/t=
boot/wiki/Home/</a><br clear=3D"all"><div><br></div>-- <br><div dir=3D"ltr"=
 class=3D"gmail_signature" data-smartmail=3D"gmail_signature"><div class=3D=
"gmail_signature" data-smartmail=3D"gmail_signature"><div dir=3D"ltr"><div>=
<div dir=3D"ltr"><div><div dir=3D"ltr"><div style=3D"font-size:12.8px"><spa=
n style=3D"font-size:12.8px">Sincerely,</span><br></div><span style=3D"font=
-size:12.8px">Jeremy=C2=A0</span><br style=3D"font-size:12.8px"><span style=
=3D"font-size:12.8px">______________________________</span><br style=3D"fon=
t-size:12.8px"><span style=3D"font-size:12.8px">Software Engineer</span><br=
 style=3D"font-size:12.8px"><span style=3D"font-size:12.8px">Critical Techn=
ologies Inc.</span><br></div></div></div></div></div></div></div><p></p></d=
iv></div>

--0000000000007d769b05737c75d7--

