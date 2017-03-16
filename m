Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1coaus-0007T5-Kx
	for mharc-grub-devel@gnu.org; Thu, 16 Mar 2017 15:18:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59987)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1coauq-0007Si-8c
	for grub-devel@gnu.org; Thu, 16 Mar 2017 15:18:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1coaup-00080b-Hf
	for grub-devel@gnu.org; Thu, 16 Mar 2017 15:18:28 -0400
Received: from mail-ua0-x22d.google.com ([2607:f8b0:400c:c08::22d]:35839)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1coaup-00080P-Cv
	for grub-devel@gnu.org; Thu, 16 Mar 2017 15:18:27 -0400
Received: by mail-ua0-x22d.google.com with SMTP id q7so32318676uaf.2
	for <grub-devel@gnu.org>; Thu, 16 Mar 2017 12:18:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=50dVMgyGLZLOaMHIZ8uIhVJXVJ3a5TKFEBok3o+qxWY=;
	b=Gkqczx4eLXjbu0mUZTYYVYPLhnS5TKpUZ3PkD83j6Lc+q0zwVLer+qsU0JjEwLrwX8
	qCRXjhNsXIO/ckfTgaSURD/zomwI+7JLLgMRc7TIqPH1+el0GvAjRrHJmCnnEd1sd7Fa
	/Is40BCzcA9GTUMcrwnoiJaH9UTMNGR8eGfoota8p3iCdkSIygFnek51wOWB2G7Bo7yw
	XkGnSHxEeoOBOA8ict/6imyLYc/gX/ND1uTI/E9KgO4N6uv8lzKkpqKMW180yAdW8QIV
	sM3nHBRK6dKrrYcjO3eCN/sIHvzFxqWCNfYQu9lh/SsUEWEpmpV68pRpwr7fBZnzhOg9
	bR/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=50dVMgyGLZLOaMHIZ8uIhVJXVJ3a5TKFEBok3o+qxWY=;
	b=Gm7//13eVH5+0AbgR3ETp7nzYpCUPJBUNut3iDUkJ8Jnz0jCkWVIUAX1b1dgTnoh3r
	9qpqU/JTTHWynuGVnxMTsncepjGwf8TWHQ5DT+jXfiD4RHCzZiE0X1/uc0I9TIjzF9Ld
	wP7E2bVYBvIP6CYTaN8qa1H6DZzfoyOLIv2TSF1huSMueGRlVD/uh8RfjKz/rS8Of5lx
	OCzxEs9Wkmb56TPMWUfskcV8DRYpv0qD85qWEKV+AgJoepkgNlFqdDVYMFlN2PvMXxp0
	PxUaN4aDzR4dGCRrG5iKRMlnYcL7Jr7+ipM2o5WNUSghvcdRjbfPlJlmbbZdw/s+qO09
	Ah9g==
X-Gm-Message-State: AFeK/H3jmkhFuN+4d6Rm1QPJMnn3lwWVWbPcrvvMCUcwJkGcszh8CU/KP6RltZw3adFl5ZBhCeo4w5xCrusQug==
X-Received: by 10.159.56.130 with SMTP id t2mr4843849uaf.160.1489691906603;
	Thu, 16 Mar 2017 12:18:26 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Thu, 16 Mar 2017 12:18:26 -0700 (PDT)
From: Gailu Singh <gailu96@gmail.com>
Date: Fri, 17 Mar 2017 00:48:26 +0530
Message-ID: <CAOifn+3JbejQo8i0-tBv2yrpy3DD1Y3hAxqLsed1WpHB+_2f9A@mail.gmail.com>
Subject: cbfsdisk not found
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f403045e6484eb23e8054addec15
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c08::22d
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
X-List-Received-Date: Thu, 16 Mar 2017 19:18:29 -0000

--f403045e6484eb23e8054addec15
Content-Type: text/plain; charset=UTF-8

Hi Experts,

I am using grub2 with coreboot and configured with --with-platform=coreboot.


I am able to load grub2 from coreboot. However when I run ls command, I do
not see cbfsdisk. ls only shows

(memdisk) (ahci0) (ahci0,msdos1) (ahci0,msdos2)

I have added file in the cbfs as follows and need to access it but when I
try (cbfsdisk)/myfile I get error disk 'cbfsdisk' not found.

build/util/cbfstool/cbfstool build/coreboot.rom add -f myfile -n myfile -t
raw

Any idea how to access myfile on cbfsdisk?

Thanks.

--f403045e6484eb23e8054addec15
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Experts,<div><br></div><div>I am using grub2 with coreb=
oot and configured with=C2=A0<span style=3D"background-color:rgb(249,249,24=
9);color:black;font-family:monospace,courier;font-size:14px;white-space:pre=
-wrap">--with-platform=3Dcoreboot. </span></div><div><br></div><div>I am ab=
le to load grub2 from coreboot. However when I run ls command, I do not see=
 cbfsdisk. ls only shows</div><div><br></div><div>(memdisk) (ahci0) (ahci0,=
msdos1) (ahci0,msdos2)</div><div><br></div><div>I have added file in the cb=
fs as follows and need to access it but when I try (cbfsdisk)/myfile I get =
error disk &#39;cbfsdisk&#39; not found. =C2=A0</div><div><br></div><div><d=
iv>build/util/cbfstool/cbfstool build/coreboot.rom add -f myfile -n myfile =
-t raw</div></div><div><br></div><div>Any idea how to access myfile on cbfs=
disk?</div><div><br></div><div>Thanks.</div></div>

--f403045e6484eb23e8054addec15--

