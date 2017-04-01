Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cuJCK-00046I-Fk
	for mharc-grub-devel@gnu.org; Sat, 01 Apr 2017 09:36:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47857)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric@metricspace.net>) id 1cuJCH-00044W-Rl
	for grub-devel@gnu.org; Sat, 01 Apr 2017 09:36:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric@metricspace.net>) id 1cuJCG-0007rB-GX
	for grub-devel@gnu.org; Sat, 01 Apr 2017 09:36:05 -0400
Received: from mail.metricspace.net ([2001:470:1f11:617::107]:64596)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric@metricspace.net>) id 1cuJCG-0007qD-At
	for grub-devel@gnu.org; Sat, 01 Apr 2017 09:36:04 -0400
Received: from [IPv6:2001:470:1f11:617:3210:b3ff:fe77:becd] (unknown
	[IPv6:2001:470:1f11:617:3210:b3ff:fe77:becd])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(Client did not present a certificate) (Authenticated sender: eric)
	by mail.metricspace.net (Postfix) with ESMTPSA id AE662106A
	for <grub-devel@gnu.org>; Sat,  1 Apr 2017 12:57:11 +0000 (UTC)
To: grub-devel@gnu.org
From: Eric McCorkle <eric@metricspace.net>
Subject: Integrating a FreeBSD/GELI change
Message-ID: <5098c6fc-7ab5-6386-4ae2-a3fe2a343de4@metricspace.net>
Date: Sat, 1 Apr 2017 08:57:06 -0400
User-Agent: Mozilla/5.0 (X11; FreeBSD amd64; rv:45.0) Gecko/20100101
	Thunderbird/45.8.0
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature";
	boundary="vfAJrbXixJQQiUvpUveNx2IMaeDcsunmM"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2001:470:1f11:617::107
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
X-List-Received-Date: Sat, 01 Apr 2017 13:36:07 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--vfAJrbXixJQQiUvpUveNx2IMaeDcsunmM
Content-Type: multipart/mixed; boundary="rPuAIoqS29HWqb2aACFrrF2KBTxbUgkvV";
 protected-headers="v1"
From: Eric McCorkle <eric@metricspace.net>
To: grub-devel@gnu.org
Message-ID: <5098c6fc-7ab5-6386-4ae2-a3fe2a343de4@metricspace.net>
Subject: Integrating a FreeBSD/GELI change

--rPuAIoqS29HWqb2aACFrrF2KBTxbUgkvV
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello,

I've been working on a series of changes designed to expand FreeBSD's
full-disk encryption support via GELI (its preferred disk encryption
mechanism).  One of the important parts of this landed in HEAD last night=
:

https://github.com/freebsd/freebsd/commit/6a205a32527153697eb4df4114ff0cd=
3c7cd6fd8

This adds a general mechanism for passing keys into the FreeBSD kernel
at boot.  At present, this is used exclusively by the GELI subsystem.

FreeBSD currently supports full-disk encryption for i386 BIOS.  I am
actively working on EFI support and would like to make sure that GRUB
also supports full-disk encryption as well (as GRUB is our best option
for a coreboot setup).


Basically, to add support for this, I'd need to do two things:

1) Ensure that GRUB can handle an entirely GELI-encrypted disk hosting a
FreeBSD system (I suspect it can, but I've never done a GRUB/GELI setup
before)

2) An additional metadata item needs to get generated when booting the
FreeBSD kernel that contains all the GELI keys.  (For those who don't
know, FreeBSD has a kernel metadata mechanism that is used to pass some
information into the kernel: for example, the EFI console on EFI, some
BIOS information on i386 BIOS, and so on)


I've never submitted a patch to GRUB before, so I'm interested in 1) how
hard would this be, 2) where should I look in the source code, and 3)
what is the procedure for submitting patches like this?


Best,
Eric


--rPuAIoqS29HWqb2aACFrrF2KBTxbUgkvV--

--vfAJrbXixJQQiUvpUveNx2IMaeDcsunmM
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEARYIAB0WIQRELMWN3SgpoYkrmidWwohAqoAEjQUCWN+jowAKCRBWwohAqoAE
jcbmAQCeiLI5nhl3oSKLgDLilTuU58+qaLs2xnxmdrhzMc2howEA13Ntz7Oz/Twv
yTkuennH7nHHXci+nb056NL/OGeUMw8=
=RbHY
-----END PGP SIGNATURE-----

--vfAJrbXixJQQiUvpUveNx2IMaeDcsunmM--

