Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OEnOT-0007nL-0r
	for mharc-grub-devel@gnu.org; Wed, 19 May 2010 13:49:21 -0400
Received: from [140.186.70.92] (port=59294 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OEnOP-0007jO-DQ
	for grub-devel@gnu.org; Wed, 19 May 2010 13:49:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OEnON-00045q-CJ
	for grub-devel@gnu.org; Wed, 19 May 2010 13:49:17 -0400
Received: from mail-ew0-f216.google.com ([209.85.219.216]:44018)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OEnON-00045h-7l
	for grub-devel@gnu.org; Wed, 19 May 2010 13:49:15 -0400
Received: by ewy8 with SMTP id 8so2182283ewy.8
	for <grub-devel@gnu.org>; Wed, 19 May 2010 10:49:14 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.213.98.197 with SMTP id r5mr3888211ebn.14.1274291353491; Wed, 
	19 May 2010 10:49:13 -0700 (PDT)
Received: by 10.213.28.76 with HTTP; Wed, 19 May 2010 10:49:13 -0700 (PDT)
X-Originating-IP: [93.203.38.66]
In-Reply-To: <AANLkTin9J7QOZKkJfRBwH8M6K_s6sAQ2QNBAX61NSuEj@mail.gmail.com>
References: <AANLkTikUe1KfFG2RPDESO4gyQksic6bpZGRL-b5SqjmJ@mail.gmail.com>
	<AANLkTinv0YLZWLLiv2uBS08qPpSTC4z_qhYY2fY-UFm7@mail.gmail.com>
	<4BF2DE4F.7070209@gmail.com>
	<AANLkTilWh112M9zv62M021h_b3vrQGwutWzRArCa83Qb@mail.gmail.com>
	<4BF2F68E.8090906@gmail.com>
	<AANLkTin9J7QOZKkJfRBwH8M6K_s6sAQ2QNBAX61NSuEj@mail.gmail.com>
Date: Wed, 19 May 2010 19:49:13 +0200
Message-ID: <AANLkTilE-pmPXwkzqasVLGIkVixUF1KmF2sVmk8k4t0I@mail.gmail.com>
From: "C. P. Ghost" <cpghost@cordula.ws>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Are BSD partitions not supported?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 19 May 2010 17:49:18 -0000

On Wed, May 19, 2010 at 12:06 AM, C. P. Ghost <cpghost@cordula.ws> wrote:
> 2010/5/18 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
>> This bsdlabel has 2 strangenesses. First one is seen in your log:
>>
>> =A0a: =A0 497936 =A0 =A0 =A0 16 =A0 =A0unused =A0 =A0 =A0 =A00 =A0 =A0 0
>> In other words for some strange reason it's declared as unused entry slo=
t.
>
> Ah, you're right! My mistake. I'll edit the type to "4.2BSD"
> and will try again.

Okay, first with the original non-patched 1.98 grub2 version,
after setting the type to 4.2BSD in bsdlabel:

phenom# bsdlabel /dev/md5555s1
# /dev/md5555s1:
8 partitions:
#        size   offset    fstype   [fsize bsize bps/cpg]
  a:    48116       16    4.2BSD        0     0     0
  c:    48132        0    unused        0     0         # "raw" part, don't=
 edit

phenom# newfs /dev/md5555s1a
/dev/md5555s1a: 23.5MB (48116 sectors) block size 16384, fragment size 2048
        using 4 cylinder groups of 5.88MB, 376 blks, 768 inodes.
super-block backups (for fsck -b #) at:
 160, 12192, 24224, 36256

phenom# mount /dev/md5555s1a /mnt

phenom# grub-install --root-directory=3D/mnt --modules=3Dufs2 /dev/md5555
/usr/local/sbin/grub-probe: error: unknown filesystem.
Installation finished. No error reported.

This copies /boot/grub/* to /mnt as before. Now, if I run qemu, I get
dropped into grub-rescue:

% qemu -hda bsddisk.img
GRUB loading.
Welcome to GRUB!

error: unknown filesystem.
Entering rescue mode...
grub rescue> _

grub rescue> insmod part_msdos
grub rescue> insmod part_bsd
error: unknown filesystem.

Unfortunately, the patch doesn't apply cleanly (against the
bzr version):

% patch -p0 < ../../patch-002
Hmm...  Looks like a unified diff to me...
The text leading up to this was:
--------------------------
|--- partmap/bsdlabel.c    2010-03-26 14:44:13 +0000
|+++ partmap/bsdlabel.c    2010-05-18 22:13:37 +0000
--------------------------
Patching file partmap/bsdlabel.c using Plan A...
Hunk #1 succeeded at 37 with fuzz 1.
Hunk #2 succeeded at 46.
Hunk #3 failed at 86.
1 out of 3 hunks failed--saving rejects to partmap/bsdlabel.c.rej
Hmm...  Ignoring the trailing garbage.
done

% cat partmap/bsdlabel.c.rej
***************
*** 68,78 ****
        p.len =3D grub_le_to_cpu32 (be.size);
        p.partmap =3D &grub_bsdlabel_partition_map;

-       if (be.fs_type !=3D GRUB_PC_PARTITION_BSD_TYPE_UNUSED)
      if (hook (disk, &p))
        return grub_errno;
-
-       pos +=3D sizeof (struct grub_partition_bsd_entry);
      }

    return GRUB_ERR_NONE;
--- 86,94 ----
        p.len =3D grub_le_to_cpu32 (be.size);
        p.partmap =3D &grub_bsdlabel_partition_map;

+       if (p.len !=3D 0)
      if (hook (disk, &p))
        return grub_errno;
      }

    return GRUB_ERR_NONE;

Any idea?

Thanks,
-cpghost.

--=20
Cordula's Web. http://www.cordula.ws/

