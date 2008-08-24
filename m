Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KXCTj-0001Ry-Sa
	for mharc-grub-devel@gnu.org; Sun, 24 Aug 2008 06:05:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KXCTh-0001QO-MS
	for grub-devel@gnu.org; Sun, 24 Aug 2008 06:05:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KXCTg-0001PS-OD
	for grub-devel@gnu.org; Sun, 24 Aug 2008 06:05:45 -0400
Received: from [199.232.76.173] (port=58448 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KXCTg-0001PA-JH
	for grub-devel@gnu.org; Sun, 24 Aug 2008 06:05:44 -0400
Received: from moutng.kundenserver.de ([212.227.126.183]:55792)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KXCTf-00010m-SY
	for grub-devel@gnu.org; Sun, 24 Aug 2008 06:05:44 -0400
Received: from [85.180.57.8] (e180057008.adsl.alicedsl.de [85.180.57.8])
	by mrelayeu.kundenserver.de (node=mrelayeu6) with ESMTP (Nemesis)
	id 0ML29c-1KXCTQ2PzE-0001ql; Sun, 24 Aug 2008 12:05:28 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: "Jean-Luc Coulon (f5ibh)" <jean-luc.coulon@wanadoo.fr>
In-Reply-To: <1219341901.4090.69.camel@fz.local>
References: <1219336815.5591.0@tangerine>
	<1219338223.4090.50.camel@fz.local> <1219338766.5591.1@tangerine>
	<1219339864.4090.58.camel@fz.local> <1219341901.4090.69.camel@fz.local>
Content-Type: multipart/mixed; boundary="=-AMDx0FfX6jZBMtzKuglU"
Date: Sun, 24 Aug 2008 12:05:28 +0200
Message-Id: <1219572328.4133.14.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
X-Provags-ID: V01U2FsdGVkX1+6ycZimFudJmU0FGtY94MDRI+wdKJBUJSgyPY
	VbJJBw2Dl5WEb2IPKhgab8uC4NJ3CH0mvooz5VMggvZtBgERdD
	hX4YAR5XQ/G2fJFRJASptkhBOpRumWe
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [Fwd: Bug#495949: grub-common: grub-probe segfaults]
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 24 Aug 2008 10:05:46 -0000


--=-AMDx0FfX6jZBMtzKuglU
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Thanks very much for your reply
Jean-Luc please make sure you're subscribed to grub-devel and then
please reply there.
If you want you can CC bugs.debian.org but it isn't needed.
Both Robert and me are actively on grub-devel too.
We're just not alone there and I don't feel myself able to trace this
down alone.

It has probable to do with your crypted LVM, but this should never ever
cause memory corruption

-------- Weitergeleitete Nachricht --------
> Von: Jean-Luc Coulon (f5ibh) <jean-luc.coulon@wanadoo.fr>
> Antwort an: Jean-Luc Coulon (f5ibh) <jean-luc.coulon@wanadoo.fr>, 495949@=
bugs.debian.org
> An: 495949@bugs.debian.org
> Kopie: grub-devel@gnu.org
> Betreff: Bug#495949: grub-common: grub-probe segfaults
> Datum: Sun, 24 Aug 2008 10:40:45 +0200
>=20
> Hi Felix
>=20
> Le 21.08.2008 17:29:57, Felix Zielcke a =C3=A9crit :
> >
> >>=20
> >> There is no disk *removed*. BUT the device name of the disks
> >allocated=20
> >> by the system to the disks is not consistant from one boot to the=20
> >> other.
> >Well I mean something like that in `mdadm -Q --detail /dev/md0'=20
> > output:
> >
>=20
> Today, the disks where affected an other way:
> - sda and sdb for the raid1 and sdc for the other disk
> This way, the latest available version of grub-common (20080724) works.
>=20
> Attached the output of mdadm -Q -D for each of the arrays.
>=20
> Regards
>=20
> Jean-Luc
> _______________________________________________
> Pkg-grub-devel mailing list
> Pkg-grub-devel@lists.alioth.debian.org
> http://lists.alioth.debian.org/mailman/listinfo/pkg-grub-devel

--=-AMDx0FfX6jZBMtzKuglU
Content-Disposition: attachment; filename=md0
Content-Type: text/plain; name=md0; charset=UTF-8
Content-Transfer-Encoding: 7bit

/dev/md0:
        Version : 00.90
  Creation Time : Sun Feb 17 17:50:51 2008
     Raid Level : raid1
     Array Size : 232832 (227.41 MiB 238.42 MB)
  Used Dev Size : 232832 (227.41 MiB 238.42 MB)
   Raid Devices : 2
  Total Devices : 2
Preferred Minor : 0
    Persistence : Superblock is persistent

    Update Time : Sun Aug 24 10:22:47 2008
          State : clean
 Active Devices : 2
Working Devices : 2
 Failed Devices : 0
  Spare Devices : 0

           UUID : 19628d78:d50fb284:cc328929:8db8e0da
         Events : 0.199

    Number   Major   Minor   RaidDevice State
       0       8        1        0      active sync   /dev/sda1
       1       8       17        1      active sync   /dev/sdb1


--=-AMDx0FfX6jZBMtzKuglU
Content-Disposition: attachment; filename=md1
Content-Type: text/plain; name=md1; charset=UTF-8
Content-Transfer-Encoding: 7bit

/dev/md0:
        Version : 00.90
  Creation Time : Sun Feb 17 17:50:51 2008
     Raid Level : raid1
     Array Size : 232832 (227.41 MiB 238.42 MB)
  Used Dev Size : 232832 (227.41 MiB 238.42 MB)
   Raid Devices : 2
  Total Devices : 2
Preferred Minor : 0
    Persistence : Superblock is persistent

    Update Time : Sun Aug 24 10:22:53 2008
          State : clean
 Active Devices : 2
Working Devices : 2
 Failed Devices : 0
  Spare Devices : 0

           UUID : 19628d78:d50fb284:cc328929:8db8e0da
         Events : 0.198

    Number   Major   Minor   RaidDevice State
       0       8        1        0      active sync   /dev/sda1
       1       8       17        1      active sync   /dev/sdb1


--=-AMDx0FfX6jZBMtzKuglU
Content-Disposition: attachment; filename=md2
Content-Type: text/plain; name=md2; charset=UTF-8
Content-Transfer-Encoding: 7bit

/dev/md0:
        Version : 00.90
  Creation Time : Sun Feb 17 17:50:51 2008
     Raid Level : raid1
     Array Size : 232832 (227.41 MiB 238.42 MB)
  Used Dev Size : 232832 (227.41 MiB 238.42 MB)
   Raid Devices : 2
  Total Devices : 2
Preferred Minor : 0
    Persistence : Superblock is persistent

    Update Time : Sun Aug 24 10:22:54 2008
          State : clean
 Active Devices : 2
Working Devices : 2
 Failed Devices : 0
  Spare Devices : 0

           UUID : 19628d78:d50fb284:cc328929:8db8e0da
         Events : 0.198

    Number   Major   Minor   RaidDevice State
       0       8        1        0      active sync   /dev/sda1
       1       8       17        1      active sync   /dev/sdb1


--=-AMDx0FfX6jZBMtzKuglU--



