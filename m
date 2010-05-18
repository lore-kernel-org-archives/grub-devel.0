Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OEUvi-0004oL-VK
	for mharc-grub-devel@gnu.org; Tue, 18 May 2010 18:06:27 -0400
Received: from [140.186.70.92] (port=47466 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OEUve-0004nk-Pb
	for grub-devel@gnu.org; Tue, 18 May 2010 18:06:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OEUvc-0000jE-8M
	for grub-devel@gnu.org; Tue, 18 May 2010 18:06:22 -0400
Received: from mail-ew0-f216.google.com ([209.85.219.216]:58132)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OEUvb-0000j7-Up
	for grub-devel@gnu.org; Tue, 18 May 2010 18:06:20 -0400
Received: by ewy8 with SMTP id 8so1872211ewy.8
	for <grub-devel@gnu.org>; Tue, 18 May 2010 15:06:18 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.213.61.12 with SMTP id r12mr3051202ebh.80.1274220378702; Tue, 
	18 May 2010 15:06:18 -0700 (PDT)
Received: by 10.213.28.76 with HTTP; Tue, 18 May 2010 15:06:18 -0700 (PDT)
X-Originating-IP: [93.203.37.34]
In-Reply-To: <4BF2F68E.8090906@gmail.com>
References: <AANLkTikUe1KfFG2RPDESO4gyQksic6bpZGRL-b5SqjmJ@mail.gmail.com>
	<AANLkTinv0YLZWLLiv2uBS08qPpSTC4z_qhYY2fY-UFm7@mail.gmail.com>
	<4BF2DE4F.7070209@gmail.com>
	<AANLkTilWh112M9zv62M021h_b3vrQGwutWzRArCa83Qb@mail.gmail.com>
	<4BF2F68E.8090906@gmail.com>
Date: Wed, 19 May 2010 00:06:18 +0200
Message-ID: <AANLkTin9J7QOZKkJfRBwH8M6K_s6sAQ2QNBAX61NSuEj@mail.gmail.com>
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
X-List-Received-Date: Tue, 18 May 2010 22:06:25 -0000

2010/5/18 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> This bsdlabel has 2 strangenesses. First one is seen in your log:
>
> =C2=A0a: =C2=A0 497936 =C2=A0 =C2=A0 =C2=A0 16 =C2=A0 =C2=A0unused =C2=A0=
 =C2=A0 =C2=A0 =C2=A00 =C2=A0 =C2=A0 0
> In other words for some strange reason it's declared as unused entry slot=
.

Ah, you're right! My mistake. I'll edit the type to "4.2BSD"
and will try again.

> Second one is that offsets are stored relative to host partition, not rel=
ative to disk start.

Hmmm, that's interesting. On my (host) FreeBSD/amd64 system
(not the disk image), the bsdlabel looks like this:

phenom# bsdlabel /dev/ada0s1
# /dev/ada0s1:
8 partitions:
#        size   offset    fstype   [fsize bsize bps/cpg]
  a:  2097152        0    4.2BSD        0     0     0
  b:  8388608  2097152      swap
  c: 209712447        0    unused        0     0         # "raw" part,
don't edit
  d: 16777216 10485760    4.2BSD        0     0     0
  e: 16777216 27262976    4.2BSD        0     0     0
  f: 41943040 44040192    4.2BSD        0     0     0
  g: 123729215 85983232    4.2BSD        0     0     0

So it starts at offset 0. A separate slice (s3) on the same
disk with a single partition starts at offset 16 though:

phenom# bsdlabel /dev/ada0s3
# /dev/ada0s3:
8 partitions:
#        size   offset    fstype   [fsize bsize bps/cpg]
  a: 209712494       16    4.2BSD        0     0     0
  c: 209712510        0    unused        0     0         # "raw" part,
don't edit

It starts at offset 16, as specified in bsdlabel(8):

     offset  The offset of the start of the partition from the beginning of
             the drive in sectors, or * to have bsdlabel calculate the corr=
ect
             offset to use (the end of the previous partition plus one, ign=
or-
             ing partition `c').  For partition `c', * will be interpreted =
as
             an offset of 0.  The first partition should start at offset 16=
,
             because the first 16 sectors are reserved for metadata.

Strange....

Now, I'm somewhat confused. The man page says that it is relative
to the beginning of the *drive*, but bsdlabel shows offsets relative to
the beginning of the *slice*.

Here's the code of bsdlabel.c (and yes, I confirm that I'm using this
very precise SVN revision):

http://svn.freebsd.org/viewvc/base/stable/8/sbin/bsdlabel/bsdlabel.c?revisi=
on=3D196384&view=3Dmarkup&pathrev=3D196384

> While the first can be easily fixed by checking length instead of type,
> second one isproblematic since it would break all other images (I've
> checked with FreeBSD andNetBSD images I had under my hand).
> So we need areliable way to determine which way is used.

I'd say, don't worry about the type: this was clearly my mistake.
For the second one, please refer to the bsdlabel.c source code
above. I think this is the authoritative source, because that's the
one that creates this label in the first place. I didn't edit it manually
(just looked at it with "bsdlabel -e").

> I found few differing bytes between your image and my FreeBSD
> image (specifically bytes 0x(80)30-0x(80)3f) but nothing that would
> allow a reliable detection. If you can find out the reason and a way
> of detecting this diskrepancy it will help

That's interesting too. Will have to dig deeper into this. All I know
is that FreeBSD groks this image perfectly, when used as md(4)
device: I can edit and view slices with fdisk, set (and edit) the
bsdlabel, newfs a filesysteme on it, mount it, change it etc... So
it is clearly a valid image, at least as far as FreeBSD is concerned.

> =3D=3D=3D modified file 'partmap/bsdlabel.c'
> --- partmap/bsdlabel.c =C2=A0 =C2=A02010-03-26 14:44:13 +0000
> +++ partmap/bsdlabel.c =C2=A0 =C2=A02010-05-18 20:00:06 +0000
> @@ -64,11 +72,13 @@ bsdlabel_partition_map_iterate (grub_dis
> =C2=A0 =C2=A0 =C2=A0 if (grub_disk_read (disk, p.offset, p.index, sizeof =
(be), =C2=A0&be))
> =C2=A0 =C2=A0 return grub_errno;
>
> - =C2=A0 =C2=A0 =C2=A0p.start =3D grub_le_to_cpu32 (be.offset) - delta;
> + =C2=A0 =C2=A0 =C2=A0p.start =3D grub_le_to_cpu32 (be.offset);// - delta=
;
> =C2=A0 =C2=A0 =C2=A0 p.len =3D grub_le_to_cpu32 (be.size);
> =C2=A0 =C2=A0 =C2=A0 p.partmap =3D &grub_bsdlabel_partition_map;
>
> - =C2=A0 =C2=A0 =C2=A0if (be.fs_type !=3D GRUB_PC_PARTITION_BSD_TYPE_UNUS=
ED)
> + =C2=A0 =C2=A0 =C2=A0grub_dprintf ("bsdlabel", "%d, %d, %d\n", be.offset=
, be.size,
> be.fs_type);
> +
> + =C2=A0 =C2=A0 =C2=A0if (p.len !=3D 0)
> =C2=A0 =C2=A0 if (hook (disk, &p))
> =C2=A0 =C2=A0 =C2=A0 return grub_errno;

I'll try this patch as soon as I can (hopefully tomorrow, I'm away
from that system right now). Will get back to you and report back
what it says. ;-)

Thanks again for your help. Greatly appreciated.

-cpghost.

--=20
Cordula's Web. http://www.cordula.ws/

