Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dn3Ua-0001iY-GR
	for mharc-grub-devel@gnu.org; Wed, 30 Aug 2017 09:57:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34412)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dn3UX-0001gK-Cp
	for grub-devel@gnu.org; Wed, 30 Aug 2017 09:57:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dn3US-0005zI-9a
	for grub-devel@gnu.org; Wed, 30 Aug 2017 09:57:13 -0400
Received: from mail-oi0-x231.google.com ([2607:f8b0:4003:c06::231]:33951)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dn3US-0005z4-21
	for grub-devel@gnu.org; Wed, 30 Aug 2017 09:57:08 -0400
Received: by mail-oi0-x231.google.com with SMTP id w10so51639925oie.1
	for <grub-devel@gnu.org>; Wed, 30 Aug 2017 06:57:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=HdH6c0O2sDXBIcByQmbaxJx49CA8cdt33nB2V94Bso0=;
	b=OPxVym93t0IX2Kyg3OMWf/ZDX5USl2ZK7akklNWZwFjNKtgONSk+nEiI/ogrCkWzpp
	dhE76pG55odOK70c4WKkC9t8eJydkhqc/PvpOOonFH1fn9LL8jcdnNKVQQA+/Jx/F+4B
	bvTFyZaqap+Y3yNi0lycY1QJxQtAEZX/tOB4OlGiThxyXGzejVcueqSm5CERJQX4h0i8
	LCmj7KAJvaKLmWjzgQJ9TfkrDb1/rB1a0Wp743WwEfFKITs/fPaTBOB6wk+Daci0swXO
	lRfrJSbUfl0rgiPv8GTbLSXm3YxAL5Of1dY/0juU9ONnLthRLg0EVauaQwAN/0//dDDx
	xrXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=HdH6c0O2sDXBIcByQmbaxJx49CA8cdt33nB2V94Bso0=;
	b=OkESQ9FSxkncGEW8unlgaOfYbJozoUOxppoa5lCRLZVOzraSk9Z5NxTVAgcxCprsCz
	E5U62kWM7k7CimWsB6uoT/75+xc+fGjsOjNiyzKRCw25iPEhruvs/LRtCjcd2T64WliT
	s8b8W3rZxAI6w5Sw0/myX69/4nUVWaIkAna11K76fd+9QigGpzg+f7+iQom/a5O95tTO
	ZKLZaJkTD9Udnmbr5E+E2vdYsBUVVkfABHQhzA9wpw4ec4pvWbM6BIEZ7xhylfu08jnu
	DH8ncPNfSSbckmigCg5AMbNYIEk73FgxVSnEgXc7J4R769cT4zZVDzzqsYIW8tXdb708
	sCCA==
X-Gm-Message-State: AHYfb5hCDHutO8/5tY4ZlMYE5MAm4+MbHhb1tNIR4OXldaQnP1RCgmD7
	sKQCRqmLxa+UloMtjQEBQe2EXQHSF00p
X-Received: by 10.202.72.19 with SMTP id v19mr1628794oia.285.1504101426784;
	Wed, 30 Aug 2017 06:57:06 -0700 (PDT)
MIME-Version: 1.0
References: <20170821122832.10343-1-tuomas.tynkkynen@iki.fi>
In-Reply-To: <20170821122832.10343-1-tuomas.tynkkynen@iki.fi>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 30 Aug 2017 13:56:56 +0000
Message-ID: <CAEaD8JOjhUOXcwZi8vRjEJbTtz=YGiumd_pSut+bTg2Ek1-Z+A@mail.gmail.com>
Subject: Re: XFS in GRUB and sparse directories
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="001a1134f9c04005e10557f8e78a"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c06::231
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
X-List-Received-Date: Wed, 30 Aug 2017 13:57:15 -0000

--001a1134f9c04005e10557f8e78a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Fixed, thanks

Le Mon, Aug 21, 2017 =C3=A0 3:37 PM, Tuomas Tynkkynen <tuomas.tynkkynen@iki=
.fi>
a =C3=A9crit :

> Hi,
>
> The XFS driver in GRUB doesn't seem to handle sparse blocks in directorie=
s
> correctly. This can be reproduced by creating a simple XFS filesystem
> with a couple of files removed from the 'middle:
>
> ------------------------------------------------------
> truncate -s 16M /tmp/xfstest.img
> mkfs.xfs /tmp/xfstest.img
> mount /tmp/xfstest.img /media
>
> mkdir /media/dir
> for i in A B C D E F G; do
>     for j in {000..999}; do
>         touch /media/dir/$i$j
>     done
> done
> rm -rf /media/dir/B* /media/dir/C*
>
> umount /media
> ------------------------------------------------------
> Or grab it from https://cs.helsinki.fi/u/tmtynkky/xfs-sparse-dir.img.xz
> (181K <https://cs.helsinki.fi/u/tmtynkky/xfs-sparse-dir.img.xz(181K>
> compressed).
>
> Now running `grub-fstest /tmp/xfstest.img ls /dir` on that gives a
> decent spam of 'error: not a correct XFS inode.', coming from:
>
> #0  grub_error (n=3DGRUB_ERR_BAD_FS, fmt=3D0x4bd332 "not a correct XFS in=
ode")
> at grub-core/kern/err.c:41
> #1  0x000000000043baf6 in grub_xfs_read_inode (data=3D0x720d40, ino=3D0,
> inode=3D0x7216a4) at grub-core/fs/xfs.c:491
> #2  0x000000000043c21b in iterate_dir_call_hook (ino=3D0, filename=3D0x77=
da79
> "", ctx=3D0x7fffffffb590) at grub-core/fs/xfs.c:712
> #3  0x000000000043c766 in grub_xfs_iterate_dir (dir=3D0x721060,
> hook=3D0x43ca5f <grub_xfs_dir_iter>, hook_data=3D0x7fffffffb690) at
> grub-core/fs/xfs.c:856
> #4  0x000000000043cbad in grub_xfs_dir (device=3D0x720850, path=3D0x7205b=
0
> "/dir", hook=3D0x4070c8 <print_files>, hook_data=3D0x7fffffffb6f0) at
> grub-core/fs/xfs.c:984
> #5  0x000000000040750b in grub_ls_list_files (dirname=3D0x7205b0 "/dir",
> longlist=3D0, all=3D0, human=3D0) at grub-core/commands/ls.c:217
> #6  0x00000000004076db in grub_cmd_ls (ctxt=3D0x7fffffffb7a0, argc=3D1,
> args=3D0x720830) at grub-core/commands/ls.c:275
> #7  0x00000000004a2167 in grub_extcmd_dispatcher (cmd=3D0x71f270, argc=3D=
1,
> args=3D0x71f0c0, script=3D0x0) at grub-core/commands/extcmd.c:54
> #8  0x00000000004a21c6 in grub_extcmd_dispatch (cmd=3D0x71f270, argc=3D1,
> args=3D0x71f0c0) at grub-core/commands/extcmd.c:67
> #9  0x0000000000403763 in execute_command (name=3D0x4ba178 "ls", n=3D1,
> args=3D0x71f0c0) at util/grub-fstest.c:59
> #10 0x000000000040449e in fstest (n=3D1) at util/grub-fstest.c:433
> #11 0x0000000000405189 in main (argc=3D4, argv=3D0x7fffffffba38) at
> util/grub-fstest.c:769
>
> Some poking in GDB tells that grub_xfs_iterate_dir is processing a zeroed
> out direntry
> in block 4 of the directory inode 6915. That appears to be a sparse block
> if I'm understanding the xfs_db correctly:
>
> ------------------------------------------------------
> xfs_db> inode 6915
> xfs_db> p
> core.magic =3D 0x494e
> core.mode =3D 040755
> core.version =3D 3
> core.format =3D 3 (btree)
> ...
> core.size =3D 114688
> core.nblocks =3D 43
> core.extsize =3D 0
> core.nextents =3D 41
> core.naextents =3D 0
> core.forkoff =3D 0
> core.aformat =3D 2 (extents)
> ...
> xfs_db> bmap
>
> data offset 0 startblock 872 (0/872) count 1 flag 0
> data offset 1 startblock 874 (0/874) count 1 flag 0
> data offset 2 startblock 932 (0/932) count 1 flag 0
> data offset 3 startblock 935 (0/935) count 1 flag 0
> data offset 11 startblock 1240 (0/1240) count 1 flag 0
> data offset 12 startblock 1242 (0/1242) count 1 flag 0
> data offset 13 startblock 1308 (0/1308) count 1 flag 0
> data offset 14 startblock 1310 (0/1310) count 1 flag 0
> data offset 15 startblock 1376 (0/1376) count 1 flag 0
> data offset 16 startblock 1378 (0/1378) count 1 flag 0
> data offset 17 startblock 1436 (0/1436) count 1 flag 0
> data offset 18 startblock 1438 (0/1438) count 1 flag 0
> data offset 19 startblock 1504 (0/1504) count 1 flag 0
> data offset 20 startblock 1506 (0/1506) count 1 flag 0
> data offset 21 startblock 1572 (0/1572) count 1 flag 0
> data offset 22 startblock 1574 (0/1574) count 1 flag 0
> data offset 23 startblock 1640 (0/1640) count 1 flag 0
> data offset 24 startblock 1642 (0/1642) count 1 flag 0
> data offset 25 startblock 1708 (0/1708) count 1 flag 0
> data offset 26 startblock 1710 (0/1710) count 1 flag 0
> data offset 27 startblock 1776 (0/1776) count 1 flag 0
> data offset 8388608 startblock 873 (0/873) count 1 flag 0
> data offset 8388609 startblock 933 (0/933) count 2 flag 0
> data offset 8388611 startblock 968 (0/968) count 1 flag 0
> data offset 8388612 startblock 970 (0/970) count 1 flag 0
> data offset 8388621 startblock 1309 (0/1309) count 1 flag 0
> data offset 8388622 startblock 1311 (0/1311) count 1 flag 0
> data offset 8388623 startblock 1377 (0/1377) count 1 flag 0
> data offset 8388624 startblock 1379 (0/1379) count 1 flag 0
> data offset 8388625 startblock 1437 (0/1437) count 1 flag 0
> data offset 8388626 startblock 1439 (0/1439) count 1 flag 0
> data offset 8388627 startblock 1505 (0/1505) count 1 flag 0
> data offset 8388628 startblock 1507 (0/1507) count 1 flag 0
> data offset 8388629 startblock 1573 (0/1573) count 1 flag 0
> data offset 8388630 startblock 1575 (0/1575) count 1 flag 0
> data offset 8388631 startblock 1641 (0/1641) count 1 flag 0
> data offset 8388632 startblock 1643 (0/1643) count 1 flag 0
> data offset 8388633 startblock 1709 (0/1709) count 1 flag 0
> data offset 8388634 startblock 1711 (0/1711) count 1 flag 0
> data offset 8388635 startblock 1777 (0/1777) count 1 flag 0
> data offset 16777216 startblock 875 (0/875) count 1 flag 0
> ------------------------------------------------------
>
> I suppose grub_xfs_iterate_dir() should be taught to skip
> over sparse blocks in directory allocations, or maybe
> there is something more wrong with the directory code?
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1134f9c04005e10557f8e78a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Fixed, thanks</div><br><div class=3D"gmail_quote"><div dir=
=3D"ltr">Le=C2=A0Mon, Aug 21, 2017 =C3=A0=C2=A03:37 PM, Tuomas Tynkkynen &l=
t;<a href=3D"mailto:tuomas.tynkkynen@iki.fi">tuomas.tynkkynen@iki.fi</a>&gt=
; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi,<br>
<br>
The XFS driver in GRUB doesn&#39;t seem to handle sparse blocks in director=
ies<br>
correctly. This can be reproduced by creating a simple XFS filesystem<br>
with a couple of files removed from the &#39;middle:<br>
<br>
------------------------------------------------------<br>
truncate -s 16M /tmp/xfstest.img<br>
mkfs.xfs /tmp/xfstest.img<br>
mount /tmp/xfstest.img /media<br>
<br>
mkdir /media/dir<br>
for i in A B C D E F G; do<br>
=C2=A0 =C2=A0 for j in {000..999}; do<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 touch /media/dir/$i$j<br>
=C2=A0 =C2=A0 done<br>
done<br>
rm -rf /media/dir/B* /media/dir/C*<br>
<br>
umount /media<br>
------------------------------------------------------<br>
Or grab it from <a href=3D"https://cs.helsinki.fi/u/tmtynkky/xfs-sparse-dir=
.img.xz(181K" rel=3D"noreferrer" target=3D"_blank">https://cs.helsinki.fi/u=
/tmtynkky/xfs-sparse-dir.img.xz<br>
(181K</a> compressed).<br>
<br>
Now running `grub-fstest /tmp/xfstest.img ls /dir` on that gives a<br>
decent spam of &#39;error: not a correct XFS inode.&#39;, coming from:<br>
<br>
#0=C2=A0 grub_error (n=3DGRUB_ERR_BAD_FS, fmt=3D0x4bd332 &quot;not a correc=
t XFS inode&quot;) at grub-core/kern/err.c:41<br>
#1=C2=A0 0x000000000043baf6 in grub_xfs_read_inode (data=3D0x720d40, ino=3D=
0, inode=3D0x7216a4) at grub-core/fs/xfs.c:491<br>
#2=C2=A0 0x000000000043c21b in iterate_dir_call_hook (ino=3D0, filename=3D0=
x77da79 &quot;&quot;, ctx=3D0x7fffffffb590) at grub-core/fs/xfs.c:712<br>
#3=C2=A0 0x000000000043c766 in grub_xfs_iterate_dir (dir=3D0x721060, hook=
=3D0x43ca5f &lt;grub_xfs_dir_iter&gt;, hook_data=3D0x7fffffffb690) at grub-=
core/fs/xfs.c:856<br>
#4=C2=A0 0x000000000043cbad in grub_xfs_dir (device=3D0x720850, path=3D0x72=
05b0 &quot;/dir&quot;, hook=3D0x4070c8 &lt;print_files&gt;, hook_data=3D0x7=
fffffffb6f0) at grub-core/fs/xfs.c:984<br>
#5=C2=A0 0x000000000040750b in grub_ls_list_files (dirname=3D0x7205b0 &quot=
;/dir&quot;, longlist=3D0, all=3D0, human=3D0) at grub-core/commands/ls.c:2=
17<br>
#6=C2=A0 0x00000000004076db in grub_cmd_ls (ctxt=3D0x7fffffffb7a0, argc=3D1=
, args=3D0x720830) at grub-core/commands/ls.c:275<br>
#7=C2=A0 0x00000000004a2167 in grub_extcmd_dispatcher (cmd=3D0x71f270, argc=
=3D1, args=3D0x71f0c0, script=3D0x0) at grub-core/commands/extcmd.c:54<br>
#8=C2=A0 0x00000000004a21c6 in grub_extcmd_dispatch (cmd=3D0x71f270, argc=
=3D1, args=3D0x71f0c0) at grub-core/commands/extcmd.c:67<br>
#9=C2=A0 0x0000000000403763 in execute_command (name=3D0x4ba178 &quot;ls&qu=
ot;, n=3D1, args=3D0x71f0c0) at util/grub-fstest.c:59<br>
#10 0x000000000040449e in fstest (n=3D1) at util/grub-fstest.c:433<br>
#11 0x0000000000405189 in main (argc=3D4, argv=3D0x7fffffffba38) at util/gr=
ub-fstest.c:769<br>
<br>
Some poking in GDB tells that grub_xfs_iterate_dir is processing a zeroed o=
ut direntry<br>
in block 4 of the directory inode 6915. That appears to be a sparse block<b=
r>
if I&#39;m understanding the xfs_db correctly:<br>
<br>
------------------------------------------------------<br>
xfs_db&gt; inode 6915<br>
xfs_db&gt; p<br>
core.magic =3D 0x494e<br>
core.mode =3D 040755<br>
core.version =3D 3<br>
core.format =3D 3 (btree)<br>
...<br>
core.size =3D 114688<br>
core.nblocks =3D 43<br>
core.extsize =3D 0<br>
core.nextents =3D 41<br>
core.naextents =3D 0<br>
core.forkoff =3D 0<br>
core.aformat =3D 2 (extents)<br>
...<br>
xfs_db&gt; bmap<br>
<br>
data offset 0 startblock 872 (0/872) count 1 flag 0<br>
data offset 1 startblock 874 (0/874) count 1 flag 0<br>
data offset 2 startblock 932 (0/932) count 1 flag 0<br>
data offset 3 startblock 935 (0/935) count 1 flag 0<br>
data offset 11 startblock 1240 (0/1240) count 1 flag 0<br>
data offset 12 startblock 1242 (0/1242) count 1 flag 0<br>
data offset 13 startblock 1308 (0/1308) count 1 flag 0<br>
data offset 14 startblock 1310 (0/1310) count 1 flag 0<br>
data offset 15 startblock 1376 (0/1376) count 1 flag 0<br>
data offset 16 startblock 1378 (0/1378) count 1 flag 0<br>
data offset 17 startblock 1436 (0/1436) count 1 flag 0<br>
data offset 18 startblock 1438 (0/1438) count 1 flag 0<br>
data offset 19 startblock 1504 (0/1504) count 1 flag 0<br>
data offset 20 startblock 1506 (0/1506) count 1 flag 0<br>
data offset 21 startblock 1572 (0/1572) count 1 flag 0<br>
data offset 22 startblock 1574 (0/1574) count 1 flag 0<br>
data offset 23 startblock 1640 (0/1640) count 1 flag 0<br>
data offset 24 startblock 1642 (0/1642) count 1 flag 0<br>
data offset 25 startblock 1708 (0/1708) count 1 flag 0<br>
data offset 26 startblock 1710 (0/1710) count 1 flag 0<br>
data offset 27 startblock 1776 (0/1776) count 1 flag 0<br>
data offset 8388608 startblock 873 (0/873) count 1 flag 0<br>
data offset 8388609 startblock 933 (0/933) count 2 flag 0<br>
data offset 8388611 startblock 968 (0/968) count 1 flag 0<br>
data offset 8388612 startblock 970 (0/970) count 1 flag 0<br>
data offset 8388621 startblock 1309 (0/1309) count 1 flag 0<br>
data offset 8388622 startblock 1311 (0/1311) count 1 flag 0<br>
data offset 8388623 startblock 1377 (0/1377) count 1 flag 0<br>
data offset 8388624 startblock 1379 (0/1379) count 1 flag 0<br>
data offset 8388625 startblock 1437 (0/1437) count 1 flag 0<br>
data offset 8388626 startblock 1439 (0/1439) count 1 flag 0<br>
data offset 8388627 startblock 1505 (0/1505) count 1 flag 0<br>
data offset 8388628 startblock 1507 (0/1507) count 1 flag 0<br>
data offset 8388629 startblock 1573 (0/1573) count 1 flag 0<br>
data offset 8388630 startblock 1575 (0/1575) count 1 flag 0<br>
data offset 8388631 startblock 1641 (0/1641) count 1 flag 0<br>
data offset 8388632 startblock 1643 (0/1643) count 1 flag 0<br>
data offset 8388633 startblock 1709 (0/1709) count 1 flag 0<br>
data offset 8388634 startblock 1711 (0/1711) count 1 flag 0<br>
data offset 8388635 startblock 1777 (0/1777) count 1 flag 0<br>
data offset 16777216 startblock 875 (0/875) count 1 flag 0<br>
------------------------------------------------------<br>
<br>
I suppose grub_xfs_iterate_dir() should be taught to skip<br>
over sparse blocks in directory allocations, or maybe<br>
there is something more wrong with the directory code?<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a1134f9c04005e10557f8e78a--

