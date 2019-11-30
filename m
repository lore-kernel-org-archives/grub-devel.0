Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ib7lw-0008IJ-7i
	for mharc-grub-devel@gnu.org; Sat, 30 Nov 2019 13:47:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:47088)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <tsoome@me.com>) id 1ib7lr-0008Gw-Jk
 for grub-devel@gnu.org; Sat, 30 Nov 2019 13:47:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <tsoome@me.com>) id 1ib7lp-0005vB-R7
 for grub-devel@gnu.org; Sat, 30 Nov 2019 13:47:07 -0500
Received: from pv50p00im-hyfv10021501.me.com ([17.58.6.48]:49479)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <tsoome@me.com>) id 1ib7lp-0005u3-ID
 for grub-devel@gnu.org; Sat, 30 Nov 2019 13:47:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=me.com; s=1a1hai;
 t=1575139622; bh=04Dj9NiKB0M9760oxNIpVR7QPfxsIGh0lMOSt9fWm7A=;
 h=From:Content-Type:Subject:Date:To:Message-Id;
 b=pLCWG9AXUF9ALvGF7hKGg/+AtgKB7O6BM7GL9wJ5z5Z/ysv5B0xLCS5msGjyxxhhT
 AHWSc+VuVdWqfYmij99J5vfc8+RoPfndM+f75T2C1wohK2vw0wK8nShgG23lQmND+T
 M55k7bO0LY3+Cls4Xi9wPoWp+0StxKmGPl6yTo9bq+CvUohAcUvh07hFLB/1YsI+7r
 xpQri4htwTczIaHwWCFBRtC9Pa48fu0O70sQkc61k1dWvXlvtgZE4PfCeOkghCajIL
 uVV0TgA9NQKblewXXGvm+8gBAJ8bBUY04fMKW1xy1EiI9Q3i/O5vMFAIIsqfFQJuzf
 tOIQ5x0gJiR7A==
Received: from nazgul.lan (148-52-235-80.sta.estpak.ee [80.235.52.148])
 by pv50p00im-hyfv10021501.me.com (Postfix) with ESMTPSA id 7F430B4095B
 for <grub-devel@gnu.org>; Sat, 30 Nov 2019 18:47:02 +0000 (UTC)
From: Toomas Soome <tsoome@me.com>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (Mac OS X Mail 13.0 \(3601.0.10\))
Subject: Re: phantom drives in GRUB on Apple Macbook Pro
Date: Sat, 30 Nov 2019 20:46:59 +0200
References: <CAJCQCtQEgmhSmxgfZMjo0DrKVMPbqEyMisxM1gHuNHVPLfSNDA@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <CAJCQCtQEgmhSmxgfZMjo0DrKVMPbqEyMisxM1gHuNHVPLfSNDA@mail.gmail.com>
Message-Id: <AA09FA44-2CDB-4B34-A827-4777E3BCA8D0@me.com>
X-Mailer: Apple Mail (2.3601.0.10)
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:, ,
 definitions=2019-11-30_06:, , signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 mlxscore=0
 mlxlogscore=999 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.0.1-1908290000 definitions=main-1911300166
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 17.58.6.48
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 30 Nov 2019 18:47:08 -0000

hi!

APFS is not just stand alone partition, APFS is container for subvolumes =
(vendor media paths) - like having partition table inside the partition. =
It sounds like grub is sorting them out wrong.

rgds,
toomas

> On 30. Nov 2019, at 19:02, Chris Murphy <lists@colorremedies.com> =
wrote:
>=20
> Hi,
>=20
> First reported on Btrfs list, because I'm pretty sure it's a related =
factor
> =
https://lore.kernel.org/linux-btrfs/CAJCQCtQxR4Xnikz7vVxOX-gzU6aWzu5eHeG95=
HOKsx40ziTGLg@mail.gmail.com/T/#t
>=20
> Hardware:
> Macboo Pro 8,2 (2001)
> (1) Samsung SSD drive
> (1) internal DVD-ROM drive
> (2) USB 2, nothing external connected but built-in keyboard shows up
> as USB device
> (1) wired ethernet
> firmware,
>=20
> GRUB 2.04-3.fc32.x86_64 (Fedora Rawhide GRUB)
>=20
> SSD partition layout:
> 1 FAT32 EFI system partition (unused)
> 2 APFS (macOS)
> 3 HFS+ (used as ESP by Fedora)
> 4 Btrfs, sysroot
> 5 swap
> 6 Btrfs, sysroot
>=20
> That is, partitions 4 and 6 are member devices for the Btrfs used as
> system root, using single profile for both metadata and data. The
> typical case is partition 4 alone is used for sysroot, but it started
> to get full so instead of deleting a bunch of stuff I just added
> partition 6 to the Btrfs volume. Following a kernel update is when the
> GRUB errors show up. I have no proof yet but I think there's more than
> one thing going on, interacting with each other.
>=20
> Shaky cam video of the boot is here:
> https://photos.app.goo.gl/wvJbB6kBEFzNwogo6
>=20
> a. Pretty sure the h0, hd1, hd2, hd3, hd4 phantom drives have been
> present for some time, not new in 2.04
> b. The "failure reading sector" error by efidisk.c is something that
> only showed up soon after adding sda6 to Btrfs sysroot, and
> immediately after installing a new kernel while it was in this two
> device volume state.
> c. This system has been in this state before (months ago) and
> immediately after removing the 2nd btrfs device, the failure errors
> went away - although I'm still fairly sure the phantom GRUB hdX
> devices were present. Nevertheless I have no proof the two device
> Btrfs is related, and isn't just a coincidence.
>=20
> Photos of "lsefi" output
> https://photos.app.goo.gl/pBxLJNdbzz6J9Vo56
>=20
>=20
> --=20
> Chris Murphy
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


