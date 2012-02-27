Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S1rGk-00019G-JV
	for mharc-grub-devel@gnu.org; Sun, 26 Feb 2012 22:28:58 -0500
Received: from eggs.gnu.org ([208.118.235.92]:38583)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1S1rGh-00018K-RR
	for grub-devel@gnu.org; Sun, 26 Feb 2012 22:28:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1S1rGg-0000tB-LP
	for grub-devel@gnu.org; Sun, 26 Feb 2012 22:28:55 -0500
Received: from che.mayfirst.org ([209.234.253.108]:38178)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1S1rGg-0000q1-Gg
	for grub-devel@gnu.org; Sun, 26 Feb 2012 22:28:54 -0500
Received: from pip.fifthhorseman.net (lair.fifthhorseman.net [108.58.6.98])
	by che.mayfirst.org (Postfix) with ESMTPSA id 4C16AF970;
	Sun, 26 Feb 2012 22:28:50 -0500 (EST)
Received: by pip.fifthhorseman.net (Postfix, from userid 1000)
	id E9A501569E; Sun, 26 Feb 2012 22:29:23 -0500 (EST)
From: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, grub-devel@gnu.org
Subject: Re: grub RAID heuristics (how can we avoid "superfluous RAID member
	(2 found)")
In-Reply-To: <87ipiuwpmb.fsf@pip.fifthhorseman.net>
References: <4F29DEF7.80009@fifthhorseman.net> <4F45D1FB.2070205@gmail.com>
	<87ipiuwpmb.fsf@pip.fifthhorseman.net>
User-Agent: Notmuch/0.11.1 (http://notmuchmail.org) Emacs/23.3.1
	(i486-pc-linux-gnu)
Date: Sun, 26 Feb 2012 22:29:12 -0500
Message-ID: <87ipitc5tj.fsf@pip.fifthhorseman.net>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha512; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 209.234.253.108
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
X-List-Received-Date: Mon, 27 Feb 2012 03:28:56 -0000

--=-=-=
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Sat, 25 Feb 2012 16:49:00 -0500, Daniel Kahn Gillmor <dkg@fifthhorseman.=
net> wrote:
> On Thu, 23 Feb 2012 06:43:23 +0100, Vladimir '=CF=86-coder/phcoder' Serbi=
nenko <phcoder@gmail.com> wrote:
> > [dkg wrote:]
> > > Select the smallest known block device that can completely enclose the
> > > RAID member.  The larger block device(s) should not be considered to =
be
> > > exporting that RAID.

I just built the latest (r4008) bzr head, which i believe includes the
proposed changes, and installed it on a machine with two disks in RAID1:

0 root@trash:/home/dkg/src/grub/grub# cat /proc/partitions=20
major minor  #blocks  name

   8        0   19531250 sda
   8        1    6266913 sda1
   8        2   13256178 sda2
   8       16   13260240 sdb
   8       17   13258192 sdb1
   9        0   13256064 md0
 253        0    3145728 dm-0
0 root@trash:/home/dkg/src/grub/grub# cat /proc/mdstat=20
Personalities : [raid1]=20
md0 : active raid1 sdb1[0] sda2[1]
      13256064 blocks [2/2] [UU]
=20=20=20=20=20=20
unused devices: <none>
0 root@trash:/home/dkg/src/grub/grub# pvs
  PV         VG        Fmt  Attr PSize  PFree
  /dev/md0   vg_trash0 lvm2 a--  12.64g 9.64g
0 root@trash:/home/dkg/src/grub/grub# vgs
  VG        #PV #LV #SN Attr   VSize  VFree
  vg_trash0   1   1   0 wz--n- 12.64g 9.64g
0 root@trash:/home/dkg/src/grub/grub# lvs
  LV   VG        Attr   LSize Origin Snap%  Move Log Copy%  Convert
  root vg_trash0 -wi-ao 3.00g=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
0 root@trash:/home/dkg/src/grub/grub#=20


it boots correctly on this setup, yay!

booting to the grub command line, however, i do see some weirdness:

grub> ls
(lvm/vg_trash0-root) (hd0) (hd0,msdos2) (hd0,msdos1) (hd1) (hd1,msdos1)
(fd0) (lvm/vg_trash0-root)

grub> insmod mdraid09
grub> ls
(lvm/vg_trash0-root) (hd0) (hd0,msdos2) (hd0,msdos1) (hd1) (hd1,msdos1)
(fd0) (md/md0) (md/md0,msdos2) (md/md0,msdos1) (lvm/vg_trash0-root)

grub> rmmod mdraid09
grub> ls
(md/md0) (lvm/vg_trash0-root) (hd0) (hd0,msdos2) (hd0,msdos1) (hd1)
(hd1,msdos1) (fd0) (md/md0)

grub> insmod mdraid09
grub> ls
(md/md0) (lvm/vg_trash0-root) (hd0) (hd0,msdos2) (hd0,msdos1) (hd1)
(hd1,msdos1) (fd0) (md/md0)


             --dkg

--=-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)

iQJ8BAEBCgBmBQJPSviJXxSAAAAAAC4AKGlzc3Vlci1mcHJAbm90YXRpb25zLm9w
ZW5wZ3AuZmlmdGhob3JzZW1hbi5uZXQwRUU1QkU5NzkyODJEODBCOUY3NTQwRjFD
Q0QyRUQ5NEQyMTczOUU5AAoJEMzS7ZTSFznpfDsQAJK7LzK0NnXcmF3sXDh++h+5
u18MmJKLheEDw4EelqaSG361dSR9SjGV6aTedKNtQ1D+yCf4gYLd7veMRStWcO9m
Yo8+xwjDgF4LjZ2YHDkv5NK8qhoEogmf9mFpofyE5NFM+YiZ+lyA/Hj10igqJV0D
yPlTHXNJnsgmxqKOJlIwiypktRUrCqQFnGOUfd22oNXZsNCCfelWHTrVJSoEdVoA
n7kBvO/8e8zkleBlrUSpSZHM43SaozXfoOK8j8sonWMlWgVoOl4FRm4c1AI5HvIi
mjjlrOtCqPJkG+G05S3cNYIdqTmxWgkMY8VAN1oMK63b18oBqGdyHUne4XNTUi2g
y/nYuM8+gxPTs2apFp0PAMVifOjlf2vSQaQ/J/o/D/M0Pa79GGXmtCiLjYjHzsqh
C7MF5eoRnQej4A2bTtOFDss3yrVeOh/d1H0P/539qY12tOLOaBW1P6x6t88w3fjO
FAnFiJsP6X5CbpdJEQpU6G3o4ArFXfH0r2/ypufC70dDk+3SBaH6CosUmW6dA24E
6vPzzzZj1fOxi7lTFUZyddYO69wPvhuzCNypAvA2YKU4HDTh7ZACVev2T51xFjg6
k4gcQ6/++jrstSuFnfyj9mVWho51Z5f1940E3+SvSNV33w75O8OevYq4XR5VfoMK
xgwJEUke9iMgbEKjUN6f
=1xnQ
-----END PGP SIGNATURE-----
--=-=-=--

