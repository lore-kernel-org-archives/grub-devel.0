Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xc4fB-0006fD-Q7
	for mharc-grub-devel@gnu.org; Wed, 08 Oct 2014 23:45:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36936)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <madeline.dor@gmail.com>) id 1Xc0hf-0001H4-1C
	for grub-devel@gnu.org; Wed, 08 Oct 2014 19:31:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <madeline.dor@gmail.com>) id 1Xc0he-00079D-7Q
	for grub-devel@gnu.org; Wed, 08 Oct 2014 19:31:30 -0400
Received: from mail-qg0-x229.google.com ([2607:f8b0:400d:c04::229]:58936)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <madeline.dor@gmail.com>) id 1Xc0he-00078p-0c
	for grub-devel@gnu.org; Wed, 08 Oct 2014 19:31:30 -0400
Received: by mail-qg0-f41.google.com with SMTP id f51so103476qge.28
	for <grub-devel@gnu.org>; Wed, 08 Oct 2014 16:31:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=5+zHf7zOBWHa/49UBqsgAvKbOUwXHedgtuT2vgcKJ4g=;
	b=LbnjUw3I08z6L0C6AhnfftmW4dReqWDQbuXG+kfNyUHLsc285pq1I1zWdndYfJwZlT
	B6o9ohRPDNx+ZR1PGSXolV7JXT+sbHrZ286mL8p3cdimfrW44ElULyT158sf3PP+3C4P
	YaHSPq3SAc/FKCTxyNTJ071/j6P92kIz7A9QuId+xmNfWGgT/dUe3BEV7oQeSSoEHFdH
	eZJgYeAbTIsy1+7z+gwm+ykcT5b6AgHRuMubPt3C2Xq/eCJcVNjaFnZJ6AauQyQaM4MT
	SOSHQhRCKrougBASPpUPpKuKEkP0IdJ/9plQBSglhEj9fTksmMAzNEqTU6JWd/pDhYRa
	0vAQ==
MIME-Version: 1.0
X-Received: by 10.224.80.10 with SMTP id r10mr18195652qak.24.1412811088168;
	Wed, 08 Oct 2014 16:31:28 -0700 (PDT)
Received: by 10.140.93.53 with HTTP; Wed, 8 Oct 2014 16:31:28 -0700 (PDT)
Date: Wed, 8 Oct 2014 16:31:28 -0700
Message-ID: <CALZkKAZZgiHPoiS7Sbq_wmPA1R=m52T2HyMjLOSOxOnjDejuPw@mail.gmail.com>
Subject: How to statically linked a library to GRUB2?
From: Madeline Dor <madeline.dor@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a11c2dba80b8dae0504f1b7b5
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c04::229
X-Mailman-Approved-At: Wed, 08 Oct 2014 23:45:11 -0400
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
X-List-Received-Date: Wed, 08 Oct 2014 23:31:32 -0000

--001a11c2dba80b8dae0504f1b7b5
Content-Type: text/plain; charset=UTF-8

Hi experts,

I am new to GRUB2 and I have a library (libuser.a) that I would like to
statically linked to GRUB2.  Is this possible?

I have looked at grub2/grub-core's Makefile.core.def and I saw:

module = {
    name = regexp;
    common = commands/regexp.c;
    common = commands/wildcard.c
    ldadd = libgnulib.a;
    cflags = '$(CFLAGS_POSIX) $(CFLAGS_GNULIB)';
    cppflags = '$(CPPFLAGS_POSIX) $(CPPFLAGS_GNULIB)'
};

What does ldadd do? Where does libgnulib.a live? I tried to search for
libgnulib.a in the grub directory but I couldn't find it. I also tried to
search online but couldn't find any info.

Thanks.

--001a11c2dba80b8dae0504f1b7b5
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi experts,<br><br></div>I am new to GRUB2 and I have=
 a library (libuser.a) that I would like to statically linked to GRUB2.=C2=
=A0 Is this possible?<br><br>I have looked at  grub2/grub-core&#39;s Makefi=
le.core.def and I saw:<br><pre><code>module =3D {
    name =3D regexp;
    common =3D commands/regexp.c;
    common =3D commands/wildcard.c
    ldadd =3D libgnulib.a;
    cflags =3D &#39;$(CFLAGS_POSIX) $(CFLAGS_GNULIB)&#39;;
    cppflags =3D &#39;$(CPPFLAGS_POSIX) $(CPPFLAGS_GNULIB)&#39;
};</code></pre><p>What does ldadd do?  Where does libgnulib.a live? I tried=
 to search=20
for libgnulib.a in the grub directory but I couldn&#39;t find it.  I also=
=20
tried to search online but couldn&#39;t find any info.</p>

<p>Thanks.<br></p></div>

--001a11c2dba80b8dae0504f1b7b5--

