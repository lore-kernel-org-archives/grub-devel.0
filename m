Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VMOmC-0005ZE-Ea
	for mharc-grub-devel@gnu.org; Wed, 18 Sep 2013 16:55:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60921)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <beanhams@gmail.com>) id 1VMNaO-0000ul-6m
	for grub-devel@gnu.org; Wed, 18 Sep 2013 15:38:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <beanhams@gmail.com>) id 1VMNaI-0003rS-5C
	for grub-devel@gnu.org; Wed, 18 Sep 2013 15:38:52 -0400
Received: from mail-lb0-f174.google.com ([209.85.217.174]:38219)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <beanhams@gmail.com>) id 1VMNaH-0003qy-UD
	for grub-devel@gnu.org; Wed, 18 Sep 2013 15:38:46 -0400
Received: by mail-lb0-f174.google.com with SMTP id w6so7031325lbh.33
	for <grub-devel@gnu.org>; Wed, 18 Sep 2013 12:38:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=CIUoJOD6b8wFXXwhH2qKsgms2xq+5281SKc4chlrSXo=;
	b=AV5j2Af25mbuwKBN0PvaBZdes07HRgZDc0EbutIGMhL0F8eJaVsSjBuSfl7O7NrvXC
	ubyGex7rKHpQtjiAzEhX0LK3ibPwrTcrjZ6fU1kjOisu5N662RKQwOiSkz/iEf7bvhf6
	X59O9x8NrldqhbOAb+ok9kCrNCwwMCMG2/KTWqEYwHVDkErfbZYj8pvx9K0nJ2nEuHpg
	FtPN9/9j/7n8TtgYH4/h87+DDqwwgp6M2cra+n2LOK1VPmgDlw+2LHKi9JYV0EohPpxc
	2leC5ezs8y/8GQGGH63bGUurRs6AgCA/POksnW634lk807B86ubZn7zFQH4AoXxxj7RV
	bmbA==
MIME-Version: 1.0
X-Received: by 10.112.167.230 with SMTP id zr6mr3019027lbb.35.1379533108921;
	Wed, 18 Sep 2013 12:38:28 -0700 (PDT)
Received: by 10.114.175.41 with HTTP; Wed, 18 Sep 2013 12:38:28 -0700 (PDT)
Date: Wed, 18 Sep 2013 15:38:28 -0400
Message-ID: <CAOs8Z2rQSRRjZOFsvDEpar8G=OAs_uEbiJO4-z4KBRWvHwmWxA@mail.gmail.com>
Subject: trusted grub2
From: Samuel Branham <beanhams@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a11c342ece9ca7504e6ad94fd
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.217.174
X-Mailman-Approved-At: Wed, 18 Sep 2013 16:55:06 -0400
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
X-List-Received-Date: Wed, 18 Sep 2013 19:38:58 -0000

--001a11c342ece9ca7504e6ad94fd
Content-Type: text/plain; charset=ISO-8859-1

I have been thinking of how to modify grub2 to check some files and then
set PCRs.

My current stumbling block is the directory system. The next problem is the
amazing build (Makefile) system.

Can some one explain these to me?   Yes I have seen reference to
autoconfig, autogen yac, ...

I have acopy of grub2.

Thanks

Sam

--001a11c342ece9ca7504e6ad94fd
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div><br>I have been thinking of how to modify grub2 =
to check some files and then set PCRs.<br><br>My current stumbling block is=
 the directory system. The next problem is the amazing build (Makefile) sys=
tem.<br>
<br>Can some one explain these to me?=A0=A0 Yes I have seen reference to au=
toconfig, autogen yac, ...<br><br></div><div>I have acopy of grub2. <br></d=
iv><div><br></div>Thanks<br><br></div>Sam<br></div>

--001a11c342ece9ca7504e6ad94fd--

