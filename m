Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WNdf0-0007S0-QV
	for mharc-grub-devel@gnu.org; Wed, 12 Mar 2014 03:33:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38168)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <linbinbin9527@gmail.com>) id 1WNZPS-0004R8-Bi
	for grub-devel@gnu.org; Tue, 11 Mar 2014 23:00:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <linbinbin9527@gmail.com>) id 1WNZPR-0004iX-2P
	for grub-devel@gnu.org; Tue, 11 Mar 2014 23:00:46 -0400
Received: from mail-ve0-x232.google.com ([2607:f8b0:400c:c01::232]:47505)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <linbinbin9527@gmail.com>) id 1WNZPQ-0004hO-Bc
	for grub-devel@gnu.org; Tue, 11 Mar 2014 23:00:44 -0400
Received: by mail-ve0-f178.google.com with SMTP id jw12so9363763veb.23
	for <grub-devel@gnu.org>; Tue, 11 Mar 2014 20:00:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=5ZNqzqHXjkN7H0ie2IPa/PzoMkVTw/Mw6rfKaQerSH0=;
	b=ljQEkTOlIi73f8kWusY23WbHQVXuYNQK/HRCe8H+7fAG1bAQOYUSvNUy4rDrKfXEud
	wK0g4qU1dQ2hIVF93dA9SsRcYEA5X/AsYK84W641XgtAUTY3+w2mnU1T9czGygpAg0pl
	P4jJ9XxJFLk24XP6IOCdInBfTpP2a0Gi4hxWmwkxz57hh3H3CZq6qICa6pY2DYtIY4+n
	X+79yqrE14H5WyxcLJjkINCj+upIhahDQ0I7mJ2taJft6ebnbCEroscjORl7BLKvZBjv
	f8yDrdDcbdVdH+NQq2iS4/U+9RswtjAv98WceheBF7CTcc+TNGvoRa9wKt6vxcY7AHfl
	mY1g==
MIME-Version: 1.0
X-Received: by 10.52.175.166 with SMTP id cb6mr15409577vdc.1.1394593243319;
	Tue, 11 Mar 2014 20:00:43 -0700 (PDT)
Received: by 10.58.99.233 with HTTP; Tue, 11 Mar 2014 20:00:43 -0700 (PDT)
Date: Wed, 12 Mar 2014 11:00:43 +0800
Message-ID: <CA+iBv_Zt1HfXiSxkunAdJ+ZMQC_g199QREu3vfkXAfsXnooy5A@mail.gmail.com>
Subject: Questions about booting Linux kernel using AARCH64 GRUB
From: =?UTF-8?B?5p6X5o+G5paM?= <linbinbin9527@gmail.com>
To: Leif Lindholm <leif.lindholm@linaro.org>, grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=bcaec50fdff3dfd56004f4600aea
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c01::232
X-Mailman-Approved-At: Wed, 12 Mar 2014 03:33:04 -0400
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
X-List-Received-Date: Wed, 12 Mar 2014 03:00:47 -0000

--bcaec50fdff3dfd56004f4600aea
Content-Type: text/plain; charset=ISO-8859-1

Dear Leif:

I got some questions about the routine "grub_linux_boot" in
"grub-core/loader/arm64/linux.c"
from master branch of this repo: "git://git.savannah.gnu.org/grub.git" and
would like your help.
The questions are as follows:

1. From my understanding, this routine uses bootservice->load_image in line
274 and bootservice->start_image in line 297 to load/start the Linux kernel
(i.e. zImage), is it correct?
Or it is actually loading something else?

2. If question 1 were true, does it mean that the Linux kernel should be in
PE format? Because
bootservice->load_image requires the file to be in that format otherwise it
will return "UNSUPPORTED", which is the problem I'm facing now.

3. If question 2 were true, how to solve this problem? Do I have to tweak
zImage to PE format?


Best regards and thanks,
Cedric

--bcaec50fdff3dfd56004f4600aea
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><span style=3D"font-family:arial,sans-serif;font-size:13px=
">Dear Leif:</span><div style=3D"font-family:arial,sans-serif;font-size:13p=
x"><br></div><div style=3D"font-family:arial,sans-serif;font-size:13px">I g=
ot some questions about the routine &quot;grub_linux_boot&quot; in &quot;gr=
ub-core/loader/arm64/linux.c&quot;</div>
<div style=3D"font-family:arial,sans-serif;font-size:13px">from master bran=
ch of this repo: &quot;git://<a href=3D"http://git.savannah.gnu.org/grub.gi=
t" target=3D"_blank">git.savannah.gnu.org/grub.git</a>&quot; and would like=
 your help.</div>
<div style=3D"font-family:arial,sans-serif;font-size:13px">The questions ar=
e as follows:</div><div style=3D"font-family:arial,sans-serif;font-size:13p=
x"><br></div><div style=3D"font-family:arial,sans-serif;font-size:13px">1. =
From my understanding, this routine uses bootservice-&gt;load_image in line=
 274 and bootservice-&gt;start_image in line 297 to load/start the Linux ke=
rnel (i.e. zImage), is it correct?</div>
<div style=3D"font-family:arial,sans-serif;font-size:13px">Or it is actuall=
y loading something else?<br></div><div style=3D"font-family:arial,sans-ser=
if;font-size:13px"><br></div><div style=3D"font-family:arial,sans-serif;fon=
t-size:13px">
2. If question 1 were true, does it mean that the Linux kernel should be in=
 PE format? Because=A0<br>bootservice-&gt;load_image requires the file to b=
e in that format otherwise it will return &quot;UNSUPPORTED&quot;, which is=
 the problem I&#39;m facing now.<br>
<br></div><div style=3D"font-family:arial,sans-serif;font-size:13px">3. If =
question 2 were true, how to solve this problem? Do I have to tweak zImage =
to PE format?<br><br></div><div style=3D"font-family:arial,sans-serif;font-=
size:13px">
<br></div><div style=3D"font-family:arial,sans-serif;font-size:13px">Best r=
egards and thanks,<br></div><div style=3D"font-family:arial,sans-serif;font=
-size:13px">Cedric</div></div>

--bcaec50fdff3dfd56004f4600aea--

