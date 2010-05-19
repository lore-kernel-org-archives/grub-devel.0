Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OEp95-0008FE-1A
	for mharc-grub-devel@gnu.org; Wed, 19 May 2010 15:41:35 -0400
Received: from [140.186.70.92] (port=46701 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OEp92-0008D4-4O
	for grub-devel@gnu.org; Wed, 19 May 2010 15:41:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OEp8z-0003uy-13
	for grub-devel@gnu.org; Wed, 19 May 2010 15:41:31 -0400
Received: from mail-ew0-f216.google.com ([209.85.219.216]:47772)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OEp8y-0003ui-Rq
	for grub-devel@gnu.org; Wed, 19 May 2010 15:41:28 -0400
Received: by ewy8 with SMTP id 8so2214075ewy.8
	for <grub-devel@gnu.org>; Wed, 19 May 2010 12:41:27 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.213.55.211 with SMTP id v19mr3834264ebg.86.1274298087481; Wed, 
	19 May 2010 12:41:27 -0700 (PDT)
Received: by 10.213.28.76 with HTTP; Wed, 19 May 2010 12:41:27 -0700 (PDT)
X-Originating-IP: [93.203.38.66]
In-Reply-To: <4BF43A0A.80801@gmail.com>
References: <AANLkTikUe1KfFG2RPDESO4gyQksic6bpZGRL-b5SqjmJ@mail.gmail.com>
	<4BF2F68E.8090906@gmail.com>
	<AANLkTin9J7QOZKkJfRBwH8M6K_s6sAQ2QNBAX61NSuEj@mail.gmail.com>
	<AANLkTilE-pmPXwkzqasVLGIkVixUF1KmF2sVmk8k4t0I@mail.gmail.com>
	<4BF42759.1010503@gmail.com>
	<AANLkTilM_rdrTmH_NP-TZYGX2vrtnc4XSQ-zse_sKffd@mail.gmail.com>
	<AANLkTik2lzjb6fSQtQxKLT74tZT29E8ED5xf3fwK6wyA@mail.gmail.com>
	<4BF43302.6080106@gmail.com>
	<AANLkTikfVzzQnIUyOKr6SqAuanrDSB_uoHV-3aWLBz8e@mail.gmail.com>
	<4BF43A0A.80801@gmail.com>
Date: Wed, 19 May 2010 21:41:27 +0200
Message-ID: <AANLkTil9nLlYpUJV2tdoXrdtREHSehxTTCQ_8Psb0wg9@mail.gmail.com>
From: "C. P. Ghost" <cpghost@cordula.ws>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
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
X-List-Received-Date: Wed, 19 May 2010 19:41:34 -0000

2010/5/19 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko

Trying the *second* patch (now with -L/usr/lib32 instead of removing
-lgcc):

phenom# grub-install --root-directory=3D/mnt --modules=3Dufs2 /dev/md5555
/usr/local/sbin/grub-setup: warn: Your embedding area is unusually
small.  core.img won't fit in it..
/usr/local/sbin/grub-setup: warn: Embedding is not possible.  GRUB can
only be installed in this setup by using blocklists.  However,
blocklists are UNRELIABLE and their use is discouraged..
/usr/local/sbin/grub-setup: error: if you really want blocklists, use --for=
ce.

phenom# grub-install --force --root-directory=3D/mnt --modules=3Dufs2 /dev/=
md5555
/usr/local/sbin/grub-setup: warn: Your embedding area is unusually
small.  core.img won't fit in it..
/usr/local/sbin/grub-setup: warn: Embedding is not possible.  GRUB can
only be installed in this setup by using blocklists.  However,
blocklists are UNRELIABLE and their use is discouraged..
Installation finished. No error reported.

With the new patch, grub boots successfully:

grub> root (hd0,<TAB>
Possible partitions are:

Partition hd0,msdos1: Unknown filesystem
Partition hd0,msdos1,bsd1: Filesystem type ufs2 - Last
modification time 2010-05-19 19:30:34 Wednesday,
UUID 4bf43c35b902989d

grub> root (hd0,msdos1,a)
error: no such partition.

grub> root (hd0,msdos1,bsd1)
(hd0,msdos1,bsd1): Filesystem is ufs2.

grub> ls /
boot/

grub> ls /boot
grub/

grub> halt

That's great! :-)

Here's the updated image:

http://www.cordula.ws/tempdir/bsddisk_3.7z

The next test would be to create two slices on an image,
and redo the tests on the second slice (which won't start
at offset 0 of the disk, so we can be sure the logic is
correct). Will do this tomorrow with the patched grub,
and report back.

Thanks again for the great help. :-)
-cpghost.

--=20
Cordula's Web. http://www.cordula.ws/

