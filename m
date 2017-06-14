Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dLFbs-00007G-2I
	for mharc-grub-devel@gnu.org; Wed, 14 Jun 2017 17:13:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43238)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1dLFbo-00006v-Mm
	for grub-devel@gnu.org; Wed, 14 Jun 2017 17:13:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1dLFbm-0001NP-KO
	for grub-devel@gnu.org; Wed, 14 Jun 2017 17:13:48 -0400
Received: from mail-vk0-x22e.google.com ([2607:f8b0:400c:c05::22e]:34955)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1dLFbm-0001N5-Ci
	for grub-devel@gnu.org; Wed, 14 Jun 2017 17:13:46 -0400
Received: by mail-vk0-x22e.google.com with SMTP id 191so7676524vko.2
	for <grub-devel@gnu.org>; Wed, 14 Jun 2017 14:13:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=xLRHryGu4hoOIwl0fVdi1V1Pbq+JQ4WGU+Qirlss7nU=;
	b=puwH2E1e2NyJy7CRFux15DMpvnlGXP17NrsCvMvwDhwxH8T8UBsLz7EZnuph/an3uY
	QdprySZRYFpMHmUhtw/8+8z7lSmacvP96j7eUPeewJsr5tWWg7WFq7Q34nQcJQG8AvlO
	i8zyUTIkXhSJlW6GsflfQNnc0rdTfzfUsNhXoYw6iIrZZpB/1FzRWAGWFqADBVmL3TeT
	lIJUaUP+cYt8UjcfH+P0D1fnR0bTgyztCwFNQk7SW4m8MwybCgfnMxn7Je3a53eykwGZ
	r17wGFnvyR1cAUWBkNGNWalEiGnAyObhhz2wtHpM04Kb8KXJeROKO1DisMPbfO/BsfOQ
	06mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=xLRHryGu4hoOIwl0fVdi1V1Pbq+JQ4WGU+Qirlss7nU=;
	b=HfGgt9Owbo9kPy3FVv9Irt0xvk9d4ZauRANfBzm/XWuXJZpkVEbyAUysjpDUR1tswN
	ez/lYj/PWDCmFkviaCFhAKOMmBJCMPa+L6zsi4H86bwv17z1d+PGB5iIYTGug1YRgvw4
	3MXdYcEkbC9iykqFBs3Qj5UGTtvArMQInLVspUH+UMhGV0WE6gcEDVh4OHFRK0lYLBGt
	CPRSxaCHSsMK34DICj/2d3jG1+inbDNI5Bj+VOe6KgA6WPLocLk0aJQTWwdJKuns6ssv
	S3jqCejy5CSovJbHkHyI6lqxiJfVkIQo8oW4y4zQ8ZLvU7dW7fGB2PhUUSBhtGGvesqS
	Xyig==
X-Gm-Message-State: AKS2vOyJ2UPxEJ7TAGeh3sN+J+vFvGKpZ0yJCQ03xUoVbhQfu5PX2urT
	cswUx+34kwm95Lvj+8IsZsO7Ha3ii01T
X-Received: by 10.31.254.199 with SMTP id l190mr1199021vki.114.1497474823874; 
	Wed, 14 Jun 2017 14:13:43 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.159.37.234 with HTTP; Wed, 14 Jun 2017 14:13:43 -0700 (PDT)
In-Reply-To: <CAOifn+3D9D4+XXbSgtzmd75wd_UDdPpZrtzXxtetAP6nKN2=Gg@mail.gmail.com>
References: <CAOifn+3D9D4+XXbSgtzmd75wd_UDdPpZrtzXxtetAP6nKN2=Gg@mail.gmail.com>
From: Gailu Singh <gailu96@gmail.com>
Date: Thu, 15 Jun 2017 02:43:43 +0530
Message-ID: <CAOifn+1kDdsZ9AFYBrMJErHifco=_HEJ2yNkv_GF+oDS-tjTZw@mail.gmail.com>
Subject: Re: Grub fails to detect CBFS when CONFIG_ROM_SIZE and
	CONFIG_CBFS_SIZE are same in coreboot
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="94eb2c14b196efed610551f206de"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c05::22e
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
X-List-Received-Date: Wed, 14 Jun 2017 21:13:50 -0000

--94eb2c14b196efed610551f206de
Content-Type: text/plain; charset="UTF-8"

Hi Again,

After adding debug prints in grub_cbfs_mount function in
grub-core/fs/cbfs.c we found that mounting fails due to following check.

  ptr = grub_cpu_to_le32 (ptr);
  header_off = (grub_disk_get_size (disk) << GRUB_DISK_SECTOR_BITS)
    + (grub_int32_t) ptr;

  if (grub_disk_read (disk, 0, header_off,
     sizeof (head), &head))
  {
    grub_dprintf ("cbfs", "FAIL:: :%s:%d\n",__FILE__,__LINE__);
    goto fail;
  }

Does this gives any idea what could be the problem when CONFIG_CBFS_SIZE
and CONFIG_ROM_SIZE is same in coreboot configuration?

On Thu, Jun 8, 2017 at 11:48 PM, Gailu Singh <gailu96@gmail.com> wrote:

> Hi Experts,
>
> When I try to configure CBFS_SIZE and ROM_SIZE to be same in coreboot,
> grub fails to detect CBFS file system. If I keep min 64KB difference
> between ROM_SIZE and CBFS_SIZE then it works fine.
>
> Can someone please explain why can't I have ROM_SIZE and CBFS_SIZE to be
> same.
>
> Below are the debug prints (debug="fs")
>
> grub> debug="fs"
> grub> ls (cbfsdisk)
> kern/fs.c:56: Detecting affs...
> kern/fs.c:78: affs detection failed.
> kern/fs.c:56: Detecting afs...
> kern/fs.c:78: afs detection failed.
> kern/fs.c:56: Detecting bfs...
> kern/fs.c:78: bfs detection failed.
> kern/fs.c:56: Detecting btrfs...
> kern/fs.c:78: btrfs detection failed.
> kern/fs.c:56: Detecting cpiofs...
> kern/fs.c:78: cpiofs detection failed.
> kern/fs.c:56: Detecting cpiofs_be...
> kern/fs.c:78: cpiofs_be detection failed.
> kern/fs.c:56: Detecting exfat...
> kern/fs.c:78: exfat detection failed.
> kern/fs.c:56: Detecting hfs...
> kern/fs.c:78: hfs detection failed.
> kern/fs.c:56: Detecting hfsplus...
> kern/fs.c:78: hfsplus detection failed.
> kern/fs.c:56: Detecting iso9660...
> kern/fs.c:78: iso9660 detection failed.
> kern/fs.c:56: Detecting jfs...
> kern/fs.c:78: jfs detection failed.
> kern/fs.c:56: Detecting minix...
> kern/fs.c:78: minix detection failed.
> kern/fs.c:56: Detecting minix2...
> kern/fs.c:78: minix2 detection failed.
> kern/fs.c:56: Detecting minix2_be...
> kern/fs.c:78: minix2_be detection failed.
> kern/fs.c:56: Detecting minix3...
> kern/fs.c:78: minix3 detection failed.
> kern/fs.c:56: Detecting minix3_be...
> kern/fs.c:78: minix3_be detection failed.
> kern/fs.c:56: Detecting minix_be...
> kern/fs.c:78: minix_be detection failed.
> kern/fs.c:56: Detecting newc...
> kern/fs.c:78: newc detection failed.
> kern/fs.c:56: Detecting nilfs2...
> kern/fs.c:78: nilfs2 detection failed.
> kern/fs.c:56: Detecting ntfs...
> kern/fs.c:78: ntfs detection failed.
> kern/fs.c:56: Detecting odc...
> kern/fs.c:78: odc detection failed.
> kern/fs.c:56: Detecting procfs...
> kern/fs.c:78: procfs detection failed.
> kern/fs.c:56: Detecting reiserfs...
> kern/fs.c:78: reiserfs detection failed.
> kern/fs.c:56: Detecting romfs...
> kern/fs.c:78: romfs detection failed.
> kern/fs.c:56: Detecting sfs...
> kern/fs.c:78: sfs detection failed.
> kern/fs.c:56: Detecting squash4...
> kern/fs.c:78: squash4 detection failed.
> kern/fs.c:56: Detecting udf...
> kern/fs.c:78: udf detection failed.
> kern/fs.c:56: Detecting ufs1...
> kern/fs.c:78: ufs1 detection failed.
> kern/fs.c:56: Detecting ufs1_be...
> kern/fs.c:78: ufs1_be detection failed.
> kern/fs.c:56: Detecting ufs2...
> kern/fs.c:78: ufs2 detection failed.
> kern/fs.c:56: Detecting xfs...
> kern/fs.c:78: xfs detection failed.
> kern/fs.c:56: Detecting zfs...
> kern/fs.c:78: zfs detection failed.
> kern/fs.c:56: Detecting tarfs...
> kern/fs.c:78: tarfs detection failed.
> kern/fs.c:56: Detecting cbfs...
> kern/fs.c:78: cbfs detection failed.
> kern/fs.c:56: Detecting fat...
> kern/fs.c:78: fat detection failed.
> kern/fs.c:56: Detecting ext2...
> kern/fs.c:78: ext2 detection failed.
> Device cbfsdisk: kern/fs.c:56: Detecting affs...
> kern/fs.c:78: affs detection failed.
> kern/fs.c:56: Detecting afs...
> kern/fs.c:78: afs detection failed.
> kern/fs.c:56: Detecting bfs...
> kern/fs.c:78: bfs detection failed.
> kern/fs.c:56: Detecting btrfs...
> kern/fs.c:78: btrfs detection failed.
> kern/fs.c:56: Detecting cpiofs...
> kern/fs.c:78: cpiofs detection failed.
> kern/fs.c:56: Detecting cpiofs_be...
> kern/fs.c:78: cpiofs_be detection failed.
> kern/fs.c:56: Detecting exfat...
> kern/fs.c:78: exfat detection failed.
> kern/fs.c:56: Detecting hfs...
> kern/fs.c:78: hfs detection failed.
> kern/fs.c:56: Detecting hfsplus...
> kern/fs.c:78: hfsplus detection failed.
> kern/fs.c:56: Detecting iso9660...
> kern/fs.c:78: iso9660 detection failed.
> kern/fs.c:56: Detecting jfs...
> kern/fs.c:78: jfs detection failed.
> kern/fs.c:56: Detecting minix...
> kern/fs.c:78: minix detection failed.
> kern/fs.c:56: Detecting minix2...
> kern/fs.c:78: minix2 detection failed.
> kern/fs.c:56: Detecting minix2_be...
> kern/fs.c:78: minix2_be detection failed.
> kern/fs.c:56: Detecting minix3...
> kern/fs.c:78: minix3 detection failed.
> kern/fs.c:56: Detecting minix3_be...
> kern/fs.c:78: minix3_be detection failed.
> kern/fs.c:56: Detecting minix_be...
> kern/fs.c:78: minix_be detection failed.
> kern/fs.c:56: Detecting newc...
> kern/fs.c:78: newc detection failed.
> kern/fs.c:56: Detecting nilfs2...
> kern/fs.c:78: nilfs2 detection failed.
> kern/fs.c:56: Detecting ntfs...
> kern/fs.c:78: ntfs detection failed.
> kern/fs.c:56: Detecting odc...
> kern/fs.c:78: odc detection failed.
> kern/fs.c:56: Detecting procfs...
> kern/fs.c:78: procfs detection failed.
> kern/fs.c:56: Detecting reiserfs...
> kern/fs.c:78: reiserfs detection failed.
> kern/fs.c:56: Detecting romfs...
> kern/fs.c:78: romfs detection failed.
> kern/fs.c:56: Detecting sfs...
> kern/fs.c:78: sfs detection failed.
> kern/fs.c:56: Detecting squash4...
> kern/fs.c:78: squash4 detection failed.
> kern/fs.c:56: Detecting udf...
> kern/fs.c:78: udf detection failed.
> kern/fs.c:56: Detecting ufs1...
> kern/fs.c:78: ufs1 detection failed.
> kern/fs.c:56: Detecting ufs1_be...
> kern/fs.c:78: ufs1_be detection failed.
> kern/fs.c:56: Detecting ufs2...
> kern/fs.c:78: ufs2 detection failed.
> kern/fs.c:56: Detecting xfs...
> kern/fs.c:78: xfs detection failed.
> kern/fs.c:56: Detecting zfs...
> kern/fs.c:78: zfs detection failed.
> kern/fs.c:56: Detecting tarfs...
> kern/fs.c:78: tarfs detection failed.
> kern/fs.c:56: Detecting cbfs...
> kern/fs.c:78: cbfs detection failed.
> kern/fs.c:56: Detecting fat...
> kern/fs.c:78: fat detection failed.
> kern/fs.c:56: Detecting ext2...
> kern/fs.c:78: ext2 detection failed.
> No known filesystem detected - Sector size 512B - Total size 13024KiB
> grub>
>
>

--94eb2c14b196efed610551f206de
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Again,<div><br></div><div>After adding debug prints in=
=C2=A0grub_cbfs_mount function in grub-core/fs/cbfs.c we found that mountin=
g fails due to following check.</div><div><br></div><div><div>=C2=A0 ptr =
=3D grub_cpu_to_le32 (ptr);</div><div>=C2=A0 header_off =3D (grub_disk_get_=
size (disk) &lt;&lt; GRUB_DISK_SECTOR_BITS)</div><div>=C2=A0 =C2=A0 + (grub=
_int32_t) ptr;</div><div><br></div><div>=C2=A0 if (grub_disk_read (disk, 0,=
 header_off,</div><div><span class=3D"gmail-Apple-tab-span" style=3D"white-=
space:pre">		</span> =C2=A0 =C2=A0 =C2=A0sizeof (head), &amp;head))</div><d=
iv>=C2=A0 {</div><div>=C2=A0 =C2=A0 grub_dprintf (&quot;cbfs&quot;, &quot;F=
AIL:: :%s:%d\n&quot;,__FILE__,__LINE__);</div><div>=C2=A0 =C2=A0 goto fail;=
</div><div>=C2=A0 }</div></div><div><br></div><div>Does this gives any idea=
 what could be the problem when CONFIG_CBFS_SIZE and CONFIG_ROM_SIZE is sam=
e in coreboot configuration?</div></div><div class=3D"gmail_extra"><br><div=
 class=3D"gmail_quote">On Thu, Jun 8, 2017 at 11:48 PM, Gailu Singh <span d=
ir=3D"ltr">&lt;<a href=3D"mailto:gailu96@gmail.com" target=3D"_blank">gailu=
96@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div d=
ir=3D"ltr">Hi Experts,<div><br></div><div>When I try to configure CBFS_SIZE=
 and ROM_SIZE to be same in coreboot, grub fails to detect CBFS file system=
. If I keep min 64KB difference between ROM_SIZE and CBFS_SIZE then it work=
s fine.=C2=A0</div><div><br></div><div>Can someone please explain why can&#=
39;t I have ROM_SIZE and CBFS_SIZE to be same.</div><div><br></div><div>Bel=
ow are the debug prints (debug=3D&quot;fs&quot;)</div><div><br></div><div><=
div>grub&gt; debug=3D&quot;fs&quot;</div><div>grub&gt; ls (cbfsdisk)</div><=
div>kern/fs.c:56: Detecting affs...</div><div>kern/fs.c:78: affs detection =
failed.</div><div>kern/fs.c:56: Detecting afs...</div><div>kern/fs.c:78: af=
s detection failed.</div><div>kern/fs.c:56: Detecting bfs...</div><div>kern=
/fs.c:78: bfs detection failed.</div><div>kern/fs.c:56: Detecting btrfs...<=
/div><div>kern/fs.c:78: btrfs detection failed.</div><div>kern/fs.c:56: Det=
ecting cpiofs...</div><div>kern/fs.c:78: cpiofs detection failed.</div><div=
>kern/fs.c:56: Detecting cpiofs_be...</div><div>kern/fs.c:78: cpiofs_be det=
ection failed.</div><div>kern/fs.c:56: Detecting exfat...</div><div>kern/fs=
.c:78: exfat detection failed.</div><div>kern/fs.c:56: Detecting hfs...</di=
v><div>kern/fs.c:78: hfs detection failed.</div><div>kern/fs.c:56: Detectin=
g hfsplus...</div><div>kern/fs.c:78: hfsplus detection failed.</div><div>ke=
rn/fs.c:56: Detecting iso9660...</div><div>kern/fs.c:78: iso9660 detection =
failed.</div><div>kern/fs.c:56: Detecting jfs...</div><div>kern/fs.c:78: jf=
s detection failed.</div><div>kern/fs.c:56: Detecting minix...</div><div>ke=
rn/fs.c:78: minix detection failed.</div><div>kern/fs.c:56: Detecting minix=
2...</div><div>kern/fs.c:78: minix2 detection failed.</div><div>kern/fs.c:5=
6: Detecting minix2_be...</div><div>kern/fs.c:78: minix2_be detection faile=
d.</div><div>kern/fs.c:56: Detecting minix3...</div><div>kern/fs.c:78: mini=
x3 detection failed.</div><div>kern/fs.c:56: Detecting minix3_be...</div><d=
iv>kern/fs.c:78: minix3_be detection failed.</div><div>kern/fs.c:56: Detect=
ing minix_be...</div><div>kern/fs.c:78: minix_be detection failed.</div><di=
v>kern/fs.c:56: Detecting newc...</div><div>kern/fs.c:78: newc detection fa=
iled.</div><div>kern/fs.c:56: Detecting nilfs2...</div><div>kern/fs.c:78: n=
ilfs2 detection failed.</div><div>kern/fs.c:56: Detecting ntfs...</div><div=
>kern/fs.c:78: ntfs detection failed.</div><div>kern/fs.c:56: Detecting odc=
...</div><div>kern/fs.c:78: odc detection failed.</div><div>kern/fs.c:56: D=
etecting procfs...</div><div>kern/fs.c:78: procfs detection failed.</div><d=
iv>kern/fs.c:56: Detecting reiserfs...</div><div>kern/fs.c:78: reiserfs det=
ection failed.</div><div>kern/fs.c:56: Detecting romfs...</div><div>kern/fs=
.c:78: romfs detection failed.</div><div>kern/fs.c:56: Detecting sfs...</di=
v><div>kern/fs.c:78: sfs detection failed.</div><div>kern/fs.c:56: Detectin=
g squash4...</div><div>kern/fs.c:78: squash4 detection failed.</div><div>ke=
rn/fs.c:56: Detecting udf...</div><div>kern/fs.c:78: udf detection failed.<=
/div><div>kern/fs.c:56: Detecting ufs1...</div><div>kern/fs.c:78: ufs1 dete=
ction failed.</div><div>kern/fs.c:56: Detecting ufs1_be...</div><div>kern/f=
s.c:78: ufs1_be detection failed.</div><div>kern/fs.c:56: Detecting ufs2...=
</div><div>kern/fs.c:78: ufs2 detection failed.</div><div>kern/fs.c:56: Det=
ecting xfs...</div><div>kern/fs.c:78: xfs detection failed.</div><div>kern/=
fs.c:56: Detecting zfs...</div><div>kern/fs.c:78: zfs detection failed.</di=
v><div>kern/fs.c:56: Detecting tarfs...</div><div>kern/fs.c:78: tarfs detec=
tion failed.</div><div>kern/fs.c:56: Detecting cbfs...</div><div>kern/fs.c:=
78: cbfs detection failed.</div><div>kern/fs.c:56: Detecting fat...</div><d=
iv>kern/fs.c:78: fat detection failed.</div><div>kern/fs.c:56: Detecting ex=
t2...</div><div>kern/fs.c:78: ext2 detection failed.</div><div>Device cbfsd=
isk: kern/fs.c:56: Detecting affs...</div><div>kern/fs.c:78: affs detection=
 failed.</div><div>kern/fs.c:56: Detecting afs...</div><div>kern/fs.c:78: a=
fs detection failed.</div><div>kern/fs.c:56: Detecting bfs...</div><div>ker=
n/fs.c:78: bfs detection failed.</div><div>kern/fs.c:56: Detecting btrfs...=
</div><div>kern/fs.c:78: btrfs detection failed.</div><div>kern/fs.c:56: De=
tecting cpiofs...</div><div>kern/fs.c:78: cpiofs detection failed.</div><di=
v>kern/fs.c:56: Detecting cpiofs_be...</div><div>kern/fs.c:78: cpiofs_be de=
tection failed.</div><div>kern/fs.c:56: Detecting exfat...</div><div>kern/f=
s.c:78: exfat detection failed.</div><div>kern/fs.c:56: Detecting hfs...</d=
iv><div>kern/fs.c:78: hfs detection failed.</div><div>kern/fs.c:56: Detecti=
ng hfsplus...</div><div>kern/fs.c:78: hfsplus detection failed.</div><div>k=
ern/fs.c:56: Detecting iso9660...</div><div>kern/fs.c:78: iso9660 detection=
 failed.</div><div>kern/fs.c:56: Detecting jfs...</div><div>kern/fs.c:78: j=
fs detection failed.</div><div>kern/fs.c:56: Detecting minix...</div><div>k=
ern/fs.c:78: minix detection failed.</div><div>kern/fs.c:56: Detecting mini=
x2...</div><div>kern/fs.c:78: minix2 detection failed.</div><div>kern/fs.c:=
56: Detecting minix2_be...</div><div>kern/fs.c:78: minix2_be detection fail=
ed.</div><div>kern/fs.c:56: Detecting minix3...</div><div>kern/fs.c:78: min=
ix3 detection failed.</div><div>kern/fs.c:56: Detecting minix3_be...</div><=
div>kern/fs.c:78: minix3_be detection failed.</div><div>kern/fs.c:56: Detec=
ting minix_be...</div><div>kern/fs.c:78: minix_be detection failed.</div><d=
iv>kern/fs.c:56: Detecting newc...</div><div>kern/fs.c:78: newc detection f=
ailed.</div><div>kern/fs.c:56: Detecting nilfs2...</div><div>kern/fs.c:78: =
nilfs2 detection failed.</div><div>kern/fs.c:56: Detecting ntfs...</div><di=
v>kern/fs.c:78: ntfs detection failed.</div><div>kern/fs.c:56: Detecting od=
c...</div><div>kern/fs.c:78: odc detection failed.</div><div>kern/fs.c:56: =
Detecting procfs...</div><div>kern/fs.c:78: procfs detection failed.</div><=
div>kern/fs.c:56: Detecting reiserfs...</div><div>kern/fs.c:78: reiserfs de=
tection failed.</div><div>kern/fs.c:56: Detecting romfs...</div><div>kern/f=
s.c:78: romfs detection failed.</div><div>kern/fs.c:56: Detecting sfs...</d=
iv><div>kern/fs.c:78: sfs detection failed.</div><div>kern/fs.c:56: Detecti=
ng squash4...</div><div>kern/fs.c:78: squash4 detection failed.</div><div>k=
ern/fs.c:56: Detecting udf...</div><div>kern/fs.c:78: udf detection failed.=
</div><div>kern/fs.c:56: Detecting ufs1...</div><div>kern/fs.c:78: ufs1 det=
ection failed.</div><div>kern/fs.c:56: Detecting ufs1_be...</div><div>kern/=
fs.c:78: ufs1_be detection failed.</div><div>kern/fs.c:56: Detecting ufs2..=
.</div><div>kern/fs.c:78: ufs2 detection failed.</div><div>kern/fs.c:56: De=
tecting xfs...</div><div>kern/fs.c:78: xfs detection failed.</div><div>kern=
/fs.c:56: Detecting zfs...</div><div>kern/fs.c:78: zfs detection failed.</d=
iv><div>kern/fs.c:56: Detecting tarfs...</div><div>kern/fs.c:78: tarfs dete=
ction failed.</div><div>kern/fs.c:56: Detecting cbfs...</div><div>kern/fs.c=
:78: cbfs detection failed.</div><div>kern/fs.c:56: Detecting fat...</div><=
div>kern/fs.c:78: fat detection failed.</div><div>kern/fs.c:56: Detecting e=
xt2...</div><div>kern/fs.c:78: ext2 detection failed.</div><div>No known fi=
lesystem detected - Sector size 512B - Total size 13024KiB</div><div>grub&g=
t;</div></div><div><br></div></div>
</blockquote></div><br></div>

--94eb2c14b196efed610551f206de--

