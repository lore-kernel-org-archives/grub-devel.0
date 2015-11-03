Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZthQT-0006qv-2u
	for mharc-grub-devel@gnu.org; Tue, 03 Nov 2015 14:39:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45806)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1ZthQQ-0006qS-OR
	for grub-devel@gnu.org; Tue, 03 Nov 2015 14:39:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1ZthQP-0008U8-PE
	for grub-devel@gnu.org; Tue, 03 Nov 2015 14:39:22 -0500
Received: from mail-io0-x22a.google.com ([2607:f8b0:4001:c06::22a]:33790)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1ZthQP-0008Ty-LD
	for grub-devel@gnu.org; Tue, 03 Nov 2015 14:39:21 -0500
Received: by iodd200 with SMTP id d200so30327460iod.0
	for <grub-devel@gnu.org>; Tue, 03 Nov 2015 11:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=yrqlAvmg6jsB+oqtfhn9+fg+zCNkDrM4dAXL60NvfZU=;
	b=oImwph5NVYJPlaOEigcCP5tvbpSE0yUq39P5Zu+pQae7EH1Ih0i6N6iyp9ZLSxcU2c
	i2U0cxt+5HJwrYF9pxniWpMCH54FfP1OxYQj/zq5ZgxILinaUzGI/s6iLv+wWpZNcpXP
	3kJAp9EcVtvwUhdWtfjJjJVwhoXTq6LQBeu5r0kN6/dvLUQsvH4bFLcuWE0K5kGNgmQM
	pbSAvNOjr5FsVVG55pPOdSkNPh0CI19XCX7FIGrXNy8sUtEGi/Csl3xHR28v5c1R7D/n
	wUgSOjSC54kSp/JFchWLVyiypxMX+AnFo9Xvz6jJD343SavR4/Ap32P6mPAeYwiXrA+H
	JCfw==
MIME-Version: 1.0
X-Received: by 10.107.31.138 with SMTP id f132mr30427486iof.84.1446579560953; 
	Tue, 03 Nov 2015 11:39:20 -0800 (PST)
Received: by 10.36.51.74 with HTTP; Tue, 3 Nov 2015 11:39:20 -0800 (PST)
Date: Tue, 3 Nov 2015 11:39:20 -0800
Message-ID: <CAA0a8nXjwS-uRZnTsVL4_-k_N=_USkJ+_19SJrv8Wic6HdmWvg@mail.gmail.com>
Subject: Grub get and set efi variables
From: Mat Troi <mattroisang@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11409c5adebc840523a80cf4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c06::22a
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
X-List-Received-Date: Tue, 03 Nov 2015 19:39:23 -0000

--001a11409c5adebc840523a80cf4
Content-Type: text/plain; charset=UTF-8

Hi,

Searching through google, I see there was an email thread to add a patch
for getting and setting efi variable in GRUB2.
https://lists.gnu.org/archive/html/grub-devel/2013-11/msg00328.html

However, looking at the tree, it doesn't look like this patch was added, am
I missing something?  Does anyone know if we have command to get/set efi
variables in GRUB2?
http://git.savannah.gnu.org/gitweb/?p=grub.git;a=tree;f=grub-core/commands/efi;h=005fd2efc9a2eede2a1eb1cab8081c360219107b;hb=HEAD

Thanks,
Mat

--001a11409c5adebc840523a80cf4
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div><div><div>Hi,<br><br></div>Searching through goo=
gle, I see there was an email thread to add a patch for getting and setting=
 efi variable in GRUB2.<br><a href=3D"https://lists.gnu.org/archive/html/gr=
ub-devel/2013-11/msg00328.html">https://lists.gnu.org/archive/html/grub-dev=
el/2013-11/msg00328.html</a><br><br></div>However, looking at the tree, it =
doesn&#39;t look like this patch was added, am I missing something?=C2=A0 D=
oes anyone know if we have command to get/set efi variables in GRUB2?<br><a=
 href=3D"http://git.savannah.gnu.org/gitweb/?p=3Dgrub.git;a=3Dtree;f=3Dgrub=
-core/commands/efi;h=3D005fd2efc9a2eede2a1eb1cab8081c360219107b;hb=3DHEAD">=
http://git.savannah.gnu.org/gitweb/?p=3Dgrub.git;a=3Dtree;f=3Dgrub-core/com=
mands/efi;h=3D005fd2efc9a2eede2a1eb1cab8081c360219107b;hb=3DHEAD</a><br><br=
></div>Thanks,<br></div>Mat<br></div>

--001a11409c5adebc840523a80cf4--

