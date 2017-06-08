Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dJ20t-0002H1-9m
	for mharc-grub-devel@gnu.org; Thu, 08 Jun 2017 14:18:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38494)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1dJ20q-0002GO-6x
	for grub-devel@gnu.org; Thu, 08 Jun 2017 14:18:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1dJ20o-0001Hl-A9
	for grub-devel@gnu.org; Thu, 08 Jun 2017 14:18:28 -0400
Received: from mail-ua0-x22d.google.com ([2607:f8b0:400c:c08::22d]:35850)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1dJ20o-0001GF-2g
	for grub-devel@gnu.org; Thu, 08 Jun 2017 14:18:26 -0400
Received: by mail-ua0-x22d.google.com with SMTP id h39so23525335uaa.3
	for <grub-devel@gnu.org>; Thu, 08 Jun 2017 11:18:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=X/7fUOs/DHVpPa2bxf34aaJ4UZb2xtuW5uqHxo/NgMo=;
	b=OwrVmWfp3H7NpkpxTXOYkos7lV/adxt8++oMF2ILOBW7zCtsycTzTMagE4pjkgSSnM
	BYKdvMCcdDYVGMGg3QaT6bLr8zqd8Vc3xLW2mreTreYJB9OLbcOSZHlvsyeo4KUlyg2v
	1vYZ5+DPmFvnvDmzCWr2N8b2BhEBLzy72s+kxDQ1DY4tfR0QkmO999uA+rtYO9uSbdks
	3VSoITIKDpzilEMJlN3y4sQMS9tjiVgEczLsyfauXK4zRy7ZlrcHMW7ZR/Y8fqdgrsw3
	rNDzAr1eymF8vioxTIZd0S1I21YIk4wBm5vbC2Rq8qqNAWJHoE+Kq914HeJocQwABtWn
	ChkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=X/7fUOs/DHVpPa2bxf34aaJ4UZb2xtuW5uqHxo/NgMo=;
	b=AVmExXYddj+ZndHChWxCAbnxD5LEQD1V6KK4Al6yzeHYlFjBHOnvCrUvI1rxT6M/jp
	6NVI/YgVTztjBQLvfPqfulwisCfYZmWcN9JMX3ww/gbrgJHW91fXglJUunGCw16sSZIA
	xdxyZo+cA+loUe80VQtew8GX7gzopIvixm+LuT8Kb0YMNZYfK6mcfIex6VvFgVnV2fBb
	vuJOcpJVSc0LFNUXDadE75CxPZDzULraezf8AAk24sBNeVWQmmy3zJk6mofPzcejLZhX
	36rVvvKp5ebMSKvCXM3w7XHiG8f+fM2tPZnhF4LetKbK47Om3djwfjIEQx/GyvK2E+ug
	1eeQ==
X-Gm-Message-State: AODbwcCKQleigOGlY7qm6mNhfwV+iN/xPbtG4HuSSkG/N7Oj19BdypaQ
	gnCzxqEzNbkT/cqdfupWUFNsQftI2Fz+
X-Received: by 10.159.41.66 with SMTP id t60mr22295742uat.35.1496945903684;
	Thu, 08 Jun 2017 11:18:23 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.159.37.234 with HTTP; Thu, 8 Jun 2017 11:18:23 -0700 (PDT)
From: Gailu Singh <gailu96@gmail.com>
Date: Thu, 8 Jun 2017 23:48:23 +0530
Message-ID: <CAOifn+3D9D4+XXbSgtzmd75wd_UDdPpZrtzXxtetAP6nKN2=Gg@mail.gmail.com>
Subject: Grub fails to detect CBFS when CONFIG_ROM_SIZE and CONFIG_CBFS_SIZE
	are same in coreboot
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="001a114bf1ecd65490055176e083"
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
X-List-Received-Date: Thu, 08 Jun 2017 18:18:30 -0000

--001a114bf1ecd65490055176e083
Content-Type: text/plain; charset="UTF-8"

Hi Experts,

When I try to configure CBFS_SIZE and ROM_SIZE to be same in coreboot, grub
fails to detect CBFS file system. If I keep min 64KB difference between
ROM_SIZE and CBFS_SIZE then it works fine.

Can someone please explain why can't I have ROM_SIZE and CBFS_SIZE to be
same.

Below are the debug prints (debug="fs")

grub> debug="fs"
grub> ls (cbfsdisk)
kern/fs.c:56: Detecting affs...
kern/fs.c:78: affs detection failed.
kern/fs.c:56: Detecting afs...
kern/fs.c:78: afs detection failed.
kern/fs.c:56: Detecting bfs...
kern/fs.c:78: bfs detection failed.
kern/fs.c:56: Detecting btrfs...
kern/fs.c:78: btrfs detection failed.
kern/fs.c:56: Detecting cpiofs...
kern/fs.c:78: cpiofs detection failed.
kern/fs.c:56: Detecting cpiofs_be...
kern/fs.c:78: cpiofs_be detection failed.
kern/fs.c:56: Detecting exfat...
kern/fs.c:78: exfat detection failed.
kern/fs.c:56: Detecting hfs...
kern/fs.c:78: hfs detection failed.
kern/fs.c:56: Detecting hfsplus...
kern/fs.c:78: hfsplus detection failed.
kern/fs.c:56: Detecting iso9660...
kern/fs.c:78: iso9660 detection failed.
kern/fs.c:56: Detecting jfs...
kern/fs.c:78: jfs detection failed.
kern/fs.c:56: Detecting minix...
kern/fs.c:78: minix detection failed.
kern/fs.c:56: Detecting minix2...
kern/fs.c:78: minix2 detection failed.
kern/fs.c:56: Detecting minix2_be...
kern/fs.c:78: minix2_be detection failed.
kern/fs.c:56: Detecting minix3...
kern/fs.c:78: minix3 detection failed.
kern/fs.c:56: Detecting minix3_be...
kern/fs.c:78: minix3_be detection failed.
kern/fs.c:56: Detecting minix_be...
kern/fs.c:78: minix_be detection failed.
kern/fs.c:56: Detecting newc...
kern/fs.c:78: newc detection failed.
kern/fs.c:56: Detecting nilfs2...
kern/fs.c:78: nilfs2 detection failed.
kern/fs.c:56: Detecting ntfs...
kern/fs.c:78: ntfs detection failed.
kern/fs.c:56: Detecting odc...
kern/fs.c:78: odc detection failed.
kern/fs.c:56: Detecting procfs...
kern/fs.c:78: procfs detection failed.
kern/fs.c:56: Detecting reiserfs...
kern/fs.c:78: reiserfs detection failed.
kern/fs.c:56: Detecting romfs...
kern/fs.c:78: romfs detection failed.
kern/fs.c:56: Detecting sfs...
kern/fs.c:78: sfs detection failed.
kern/fs.c:56: Detecting squash4...
kern/fs.c:78: squash4 detection failed.
kern/fs.c:56: Detecting udf...
kern/fs.c:78: udf detection failed.
kern/fs.c:56: Detecting ufs1...
kern/fs.c:78: ufs1 detection failed.
kern/fs.c:56: Detecting ufs1_be...
kern/fs.c:78: ufs1_be detection failed.
kern/fs.c:56: Detecting ufs2...
kern/fs.c:78: ufs2 detection failed.
kern/fs.c:56: Detecting xfs...
kern/fs.c:78: xfs detection failed.
kern/fs.c:56: Detecting zfs...
kern/fs.c:78: zfs detection failed.
kern/fs.c:56: Detecting tarfs...
kern/fs.c:78: tarfs detection failed.
kern/fs.c:56: Detecting cbfs...
kern/fs.c:78: cbfs detection failed.
kern/fs.c:56: Detecting fat...
kern/fs.c:78: fat detection failed.
kern/fs.c:56: Detecting ext2...
kern/fs.c:78: ext2 detection failed.
Device cbfsdisk: kern/fs.c:56: Detecting affs...
kern/fs.c:78: affs detection failed.
kern/fs.c:56: Detecting afs...
kern/fs.c:78: afs detection failed.
kern/fs.c:56: Detecting bfs...
kern/fs.c:78: bfs detection failed.
kern/fs.c:56: Detecting btrfs...
kern/fs.c:78: btrfs detection failed.
kern/fs.c:56: Detecting cpiofs...
kern/fs.c:78: cpiofs detection failed.
kern/fs.c:56: Detecting cpiofs_be...
kern/fs.c:78: cpiofs_be detection failed.
kern/fs.c:56: Detecting exfat...
kern/fs.c:78: exfat detection failed.
kern/fs.c:56: Detecting hfs...
kern/fs.c:78: hfs detection failed.
kern/fs.c:56: Detecting hfsplus...
kern/fs.c:78: hfsplus detection failed.
kern/fs.c:56: Detecting iso9660...
kern/fs.c:78: iso9660 detection failed.
kern/fs.c:56: Detecting jfs...
kern/fs.c:78: jfs detection failed.
kern/fs.c:56: Detecting minix...
kern/fs.c:78: minix detection failed.
kern/fs.c:56: Detecting minix2...
kern/fs.c:78: minix2 detection failed.
kern/fs.c:56: Detecting minix2_be...
kern/fs.c:78: minix2_be detection failed.
kern/fs.c:56: Detecting minix3...
kern/fs.c:78: minix3 detection failed.
kern/fs.c:56: Detecting minix3_be...
kern/fs.c:78: minix3_be detection failed.
kern/fs.c:56: Detecting minix_be...
kern/fs.c:78: minix_be detection failed.
kern/fs.c:56: Detecting newc...
kern/fs.c:78: newc detection failed.
kern/fs.c:56: Detecting nilfs2...
kern/fs.c:78: nilfs2 detection failed.
kern/fs.c:56: Detecting ntfs...
kern/fs.c:78: ntfs detection failed.
kern/fs.c:56: Detecting odc...
kern/fs.c:78: odc detection failed.
kern/fs.c:56: Detecting procfs...
kern/fs.c:78: procfs detection failed.
kern/fs.c:56: Detecting reiserfs...
kern/fs.c:78: reiserfs detection failed.
kern/fs.c:56: Detecting romfs...
kern/fs.c:78: romfs detection failed.
kern/fs.c:56: Detecting sfs...
kern/fs.c:78: sfs detection failed.
kern/fs.c:56: Detecting squash4...
kern/fs.c:78: squash4 detection failed.
kern/fs.c:56: Detecting udf...
kern/fs.c:78: udf detection failed.
kern/fs.c:56: Detecting ufs1...
kern/fs.c:78: ufs1 detection failed.
kern/fs.c:56: Detecting ufs1_be...
kern/fs.c:78: ufs1_be detection failed.
kern/fs.c:56: Detecting ufs2...
kern/fs.c:78: ufs2 detection failed.
kern/fs.c:56: Detecting xfs...
kern/fs.c:78: xfs detection failed.
kern/fs.c:56: Detecting zfs...
kern/fs.c:78: zfs detection failed.
kern/fs.c:56: Detecting tarfs...
kern/fs.c:78: tarfs detection failed.
kern/fs.c:56: Detecting cbfs...
kern/fs.c:78: cbfs detection failed.
kern/fs.c:56: Detecting fat...
kern/fs.c:78: fat detection failed.
kern/fs.c:56: Detecting ext2...
kern/fs.c:78: ext2 detection failed.
No known filesystem detected - Sector size 512B - Total size 13024KiB
grub>

--001a114bf1ecd65490055176e083
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Experts,<div><br></div><div>When I try to configure CBF=
S_SIZE and ROM_SIZE to be same in coreboot, grub fails to detect CBFS file =
system. If I keep min 64KB difference between ROM_SIZE and CBFS_SIZE then i=
t works fine.=C2=A0</div><div><br></div><div>Can someone please explain why=
 can&#39;t I have ROM_SIZE and CBFS_SIZE to be same.</div><div><br></div><d=
iv>Below are the debug prints (debug=3D&quot;fs&quot;)</div><div><br></div>=
<div><div>grub&gt; debug=3D&quot;fs&quot;</div><div>grub&gt; ls (cbfsdisk)<=
/div><div>kern/fs.c:56: Detecting affs...</div><div>kern/fs.c:78: affs dete=
ction failed.</div><div>kern/fs.c:56: Detecting afs...</div><div>kern/fs.c:=
78: afs detection failed.</div><div>kern/fs.c:56: Detecting bfs...</div><di=
v>kern/fs.c:78: bfs detection failed.</div><div>kern/fs.c:56: Detecting btr=
fs...</div><div>kern/fs.c:78: btrfs detection failed.</div><div>kern/fs.c:5=
6: Detecting cpiofs...</div><div>kern/fs.c:78: cpiofs detection failed.</di=
v><div>kern/fs.c:56: Detecting cpiofs_be...</div><div>kern/fs.c:78: cpiofs_=
be detection failed.</div><div>kern/fs.c:56: Detecting exfat...</div><div>k=
ern/fs.c:78: exfat detection failed.</div><div>kern/fs.c:56: Detecting hfs.=
..</div><div>kern/fs.c:78: hfs detection failed.</div><div>kern/fs.c:56: De=
tecting hfsplus...</div><div>kern/fs.c:78: hfsplus detection failed.</div><=
div>kern/fs.c:56: Detecting iso9660...</div><div>kern/fs.c:78: iso9660 dete=
ction failed.</div><div>kern/fs.c:56: Detecting jfs...</div><div>kern/fs.c:=
78: jfs detection failed.</div><div>kern/fs.c:56: Detecting minix...</div><=
div>kern/fs.c:78: minix detection failed.</div><div>kern/fs.c:56: Detecting=
 minix2...</div><div>kern/fs.c:78: minix2 detection failed.</div><div>kern/=
fs.c:56: Detecting minix2_be...</div><div>kern/fs.c:78: minix2_be detection=
 failed.</div><div>kern/fs.c:56: Detecting minix3...</div><div>kern/fs.c:78=
: minix3 detection failed.</div><div>kern/fs.c:56: Detecting minix3_be...</=
div><div>kern/fs.c:78: minix3_be detection failed.</div><div>kern/fs.c:56: =
Detecting minix_be...</div><div>kern/fs.c:78: minix_be detection failed.</d=
iv><div>kern/fs.c:56: Detecting newc...</div><div>kern/fs.c:78: newc detect=
ion failed.</div><div>kern/fs.c:56: Detecting nilfs2...</div><div>kern/fs.c=
:78: nilfs2 detection failed.</div><div>kern/fs.c:56: Detecting ntfs...</di=
v><div>kern/fs.c:78: ntfs detection failed.</div><div>kern/fs.c:56: Detecti=
ng odc...</div><div>kern/fs.c:78: odc detection failed.</div><div>kern/fs.c=
:56: Detecting procfs...</div><div>kern/fs.c:78: procfs detection failed.</=
div><div>kern/fs.c:56: Detecting reiserfs...</div><div>kern/fs.c:78: reiser=
fs detection failed.</div><div>kern/fs.c:56: Detecting romfs...</div><div>k=
ern/fs.c:78: romfs detection failed.</div><div>kern/fs.c:56: Detecting sfs.=
..</div><div>kern/fs.c:78: sfs detection failed.</div><div>kern/fs.c:56: De=
tecting squash4...</div><div>kern/fs.c:78: squash4 detection failed.</div><=
div>kern/fs.c:56: Detecting udf...</div><div>kern/fs.c:78: udf detection fa=
iled.</div><div>kern/fs.c:56: Detecting ufs1...</div><div>kern/fs.c:78: ufs=
1 detection failed.</div><div>kern/fs.c:56: Detecting ufs1_be...</div><div>=
kern/fs.c:78: ufs1_be detection failed.</div><div>kern/fs.c:56: Detecting u=
fs2...</div><div>kern/fs.c:78: ufs2 detection failed.</div><div>kern/fs.c:5=
6: Detecting xfs...</div><div>kern/fs.c:78: xfs detection failed.</div><div=
>kern/fs.c:56: Detecting zfs...</div><div>kern/fs.c:78: zfs detection faile=
d.</div><div>kern/fs.c:56: Detecting tarfs...</div><div>kern/fs.c:78: tarfs=
 detection failed.</div><div>kern/fs.c:56: Detecting cbfs...</div><div>kern=
/fs.c:78: cbfs detection failed.</div><div>kern/fs.c:56: Detecting fat...</=
div><div>kern/fs.c:78: fat detection failed.</div><div>kern/fs.c:56: Detect=
ing ext2...</div><div>kern/fs.c:78: ext2 detection failed.</div><div>Device=
 cbfsdisk: kern/fs.c:56: Detecting affs...</div><div>kern/fs.c:78: affs det=
ection failed.</div><div>kern/fs.c:56: Detecting afs...</div><div>kern/fs.c=
:78: afs detection failed.</div><div>kern/fs.c:56: Detecting bfs...</div><d=
iv>kern/fs.c:78: bfs detection failed.</div><div>kern/fs.c:56: Detecting bt=
rfs...</div><div>kern/fs.c:78: btrfs detection failed.</div><div>kern/fs.c:=
56: Detecting cpiofs...</div><div>kern/fs.c:78: cpiofs detection failed.</d=
iv><div>kern/fs.c:56: Detecting cpiofs_be...</div><div>kern/fs.c:78: cpiofs=
_be detection failed.</div><div>kern/fs.c:56: Detecting exfat...</div><div>=
kern/fs.c:78: exfat detection failed.</div><div>kern/fs.c:56: Detecting hfs=
...</div><div>kern/fs.c:78: hfs detection failed.</div><div>kern/fs.c:56: D=
etecting hfsplus...</div><div>kern/fs.c:78: hfsplus detection failed.</div>=
<div>kern/fs.c:56: Detecting iso9660...</div><div>kern/fs.c:78: iso9660 det=
ection failed.</div><div>kern/fs.c:56: Detecting jfs...</div><div>kern/fs.c=
:78: jfs detection failed.</div><div>kern/fs.c:56: Detecting minix...</div>=
<div>kern/fs.c:78: minix detection failed.</div><div>kern/fs.c:56: Detectin=
g minix2...</div><div>kern/fs.c:78: minix2 detection failed.</div><div>kern=
/fs.c:56: Detecting minix2_be...</div><div>kern/fs.c:78: minix2_be detectio=
n failed.</div><div>kern/fs.c:56: Detecting minix3...</div><div>kern/fs.c:7=
8: minix3 detection failed.</div><div>kern/fs.c:56: Detecting minix3_be...<=
/div><div>kern/fs.c:78: minix3_be detection failed.</div><div>kern/fs.c:56:=
 Detecting minix_be...</div><div>kern/fs.c:78: minix_be detection failed.</=
div><div>kern/fs.c:56: Detecting newc...</div><div>kern/fs.c:78: newc detec=
tion failed.</div><div>kern/fs.c:56: Detecting nilfs2...</div><div>kern/fs.=
c:78: nilfs2 detection failed.</div><div>kern/fs.c:56: Detecting ntfs...</d=
iv><div>kern/fs.c:78: ntfs detection failed.</div><div>kern/fs.c:56: Detect=
ing odc...</div><div>kern/fs.c:78: odc detection failed.</div><div>kern/fs.=
c:56: Detecting procfs...</div><div>kern/fs.c:78: procfs detection failed.<=
/div><div>kern/fs.c:56: Detecting reiserfs...</div><div>kern/fs.c:78: reise=
rfs detection failed.</div><div>kern/fs.c:56: Detecting romfs...</div><div>=
kern/fs.c:78: romfs detection failed.</div><div>kern/fs.c:56: Detecting sfs=
...</div><div>kern/fs.c:78: sfs detection failed.</div><div>kern/fs.c:56: D=
etecting squash4...</div><div>kern/fs.c:78: squash4 detection failed.</div>=
<div>kern/fs.c:56: Detecting udf...</div><div>kern/fs.c:78: udf detection f=
ailed.</div><div>kern/fs.c:56: Detecting ufs1...</div><div>kern/fs.c:78: uf=
s1 detection failed.</div><div>kern/fs.c:56: Detecting ufs1_be...</div><div=
>kern/fs.c:78: ufs1_be detection failed.</div><div>kern/fs.c:56: Detecting =
ufs2...</div><div>kern/fs.c:78: ufs2 detection failed.</div><div>kern/fs.c:=
56: Detecting xfs...</div><div>kern/fs.c:78: xfs detection failed.</div><di=
v>kern/fs.c:56: Detecting zfs...</div><div>kern/fs.c:78: zfs detection fail=
ed.</div><div>kern/fs.c:56: Detecting tarfs...</div><div>kern/fs.c:78: tarf=
s detection failed.</div><div>kern/fs.c:56: Detecting cbfs...</div><div>ker=
n/fs.c:78: cbfs detection failed.</div><div>kern/fs.c:56: Detecting fat...<=
/div><div>kern/fs.c:78: fat detection failed.</div><div>kern/fs.c:56: Detec=
ting ext2...</div><div>kern/fs.c:78: ext2 detection failed.</div><div>No kn=
own filesystem detected - Sector size 512B - Total size 13024KiB</div><div>=
grub&gt;</div></div><div><br></div></div>

--001a114bf1ecd65490055176e083--

