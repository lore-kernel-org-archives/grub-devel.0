Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W71LO-0000Dk-Jc
	for mharc-grub-devel@gnu.org; Sat, 25 Jan 2014 06:24:10 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58685)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vengantivijay@gmail.com>) id 1W71LI-0000CC-I8
	for grub-devel@gnu.org; Sat, 25 Jan 2014 06:24:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <vengantivijay@gmail.com>) id 1W71LD-0003xl-Mh
	for grub-devel@gnu.org; Sat, 25 Jan 2014 06:24:04 -0500
Received: from mail-we0-x22b.google.com ([2a00:1450:400c:c03::22b]:51478)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vengantivijay@gmail.com>) id 1W71LD-0003xI-FL
	for grub-devel@gnu.org; Sat, 25 Jan 2014 06:23:59 -0500
Received: by mail-we0-f171.google.com with SMTP id w61so3572726wes.2
	for <grub-devel@gnu.org>; Sat, 25 Jan 2014 03:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=rEu0X47ij48Sl4gqpZbrwYXbAW80mxBJnWKiqvfEYhI=;
	b=G4d9vHVz9ivBlP3IW2IqKka3gl3nBwjLh2B/gHMJ7axd2kYO7M3jf+92K3AqtDxw2E
	2n5EhFskW81MiHT3aSITLqM2UbLv18dwMj4EKHuBIG8OppdLI0F7gTnFMaTdhsSblCvl
	IuXc9Samk1pmn3vkHc/HMMl4653u2fEMtOwdkKDMSGnPfA8Q0GPCsZWONXiKLG8GMNVq
	bCWzx0FcdHtB1U16c5Dpkl5TsCl0yxgu4LfIRZEXusDyk+EiOfgbPojd2F4Lz5U/2qz/
	kr+mHV3ebGPLQIaqZCTXfFaLZwZmOUbo09L1u4jZXzC4T0yT8TBGUWuAErORD5IEjtg+
	HRgA==
X-Received: by 10.180.14.231 with SMTP id s7mr6282955wic.1.1390649037822; Sat,
	25 Jan 2014 03:23:57 -0800 (PST)
MIME-Version: 1.0
Received: by 10.194.57.17 with HTTP; Sat, 25 Jan 2014 03:23:17 -0800 (PST)
From: Vijayakumar Venganti <vengantivijay@gmail.com>
Date: Sat, 25 Jan 2014 16:53:17 +0530
Message-ID: <CACixeCgbaQH+PzS1kaJ-2AnN2OcphbQ4aLAZE-EJThBKm9J4KA@mail.gmail.com>
Subject: call a function located in one module from another module
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=f46d040fa004e81f9e04f0c9b55c
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::22b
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
X-List-Received-Date: Sat, 25 Jan 2014 11:24:09 -0000

--f46d040fa004e81f9e04f0c9b55c
Content-Type: text/plain; charset=ISO-8859-1

Dear Friends,

I wanted to do some verification of bzImage before it is being loaded with
grub_cmd_linux() from /loader/i386/linux.c.

As a first step:
I have added a new module(Say abc.mod) into grub-core which does the
verification of bzImage(bzImage path is hardcoded in my abc.mod as
/boot/bzImage).And it works fine if i do below steps
> insmod abc.mod
> abc.mod

Now i wanted to call the verification function located in abc.mod before
loading the kernel  so that it do the verification automatically during
boot procedure.. But i could not able to call the verification function
from grub_cmd_linx()

So,I wanted to know
1. how to call a function  located in one module from another module.
2. If i want to pass bzImage path as a formal argument (which is received
as argv[0] to linux command) when calling the verification function what
are the changes needed?

Any help is greatly appreciated.

Thanks in Advance,
Vijay

--f46d040fa004e81f9e04f0c9b55c
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Dear Friends,<div><br></div><div>I wanted to do some verif=
ication of bzImage before it is being loaded with grub_cmd_linux() from /lo=
ader/i386/linux.c.</div><div><br></div><div>As a first step:</div><div>I ha=
ve added a new module(Say abc.mod) into grub-core which does the verificati=
on of bzImage(bzImage path is hardcoded in my abc.mod as /boot/bzImage).And=
 it works fine if i do below steps</div>

<div>&gt; insmod abc.mod</div><div>&gt; abc.mod=A0</div><div><br></div><div=
>Now i wanted to call the verification function located in abc.mod before l=
oading the kernel=A0=A0so that it do the verification automatically during =
boot procedure.. But i could not able to call the verification function fro=
m grub_cmd_linx()</div>

<div><br></div><div>So,I wanted to know=A0</div><div>1. how to call a funct=
ion =A0located in one module from another module.</div><div>2. If i want to=
 pass bzImage path as a formal argument=A0(which is received as argv[0] to =
linux command) when calling the verification function what are the changes =
needed?</div>

<div><br></div><div>Any help is greatly appreciated.</div><div><br></div><d=
iv>Thanks in Advance,</div><div>Vijay</div></div>

--f46d040fa004e81f9e04f0c9b55c--

