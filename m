Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Me2Hi-0007wP-BZ
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 03:42:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Me2Hg-0007vT-RD
	for grub-devel@gnu.org; Thu, 20 Aug 2009 03:42:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Me2Hg-0007vH-6n
	for grub-devel@gnu.org; Thu, 20 Aug 2009 03:42:08 -0400
Received: from [199.232.76.173] (port=54413 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Me2Hg-0007vE-0G
	for grub-devel@gnu.org; Thu, 20 Aug 2009 03:42:08 -0400
Received: from mx20.gnu.org ([199.232.41.8]:31643)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <michael@gorven.za.net>)
	id 1Me2Hf-0001j1-A9
	for grub-devel@gnu.org; Thu, 20 Aug 2009 03:42:07 -0400
Received: from mammon.mene.za.net ([78.46.253.195] helo=mail.mene.za.net)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1Me2He-00028a-DU
	for grub-devel@gnu.org; Thu, 20 Aug 2009 03:42:06 -0400
Received: from mail.mene.za.net (localhost [127.0.0.1])
	by mail.mene.za.net (Postfix) with ESMTP id EDFAA7E2F6
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 09:42:04 +0200 (SAST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; s=alpha; bh=xvpjfoq3eUPu/
	aHpwCgLRSZO9UQ=; b=1FNmRI9FJQDahpB9czicxxMTltdldlYzwcEqzcua1FuEj
	u89P2YBudMHYsm9Hi3W9mYgcdIZ2lIZo7/1m/raw/LZmMRo94H+ZBneUp87dztKF
	w9iU2jH4pXCxHS4gv2o1zyqdN/Y8HR46Sh9OZcMMM1J5mNBFXKKggjdN3Lw6UE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; q=dns; s=alpha; b=yGd/Ml/
	2PobI2e6agY/ZpSQ+NXVJt3isLGau82ja01B9i3MrB9KtyDlQlO7UikSmpYY0+E3
	DEgkbrZfKxBki9C+urAvtCF0i0WWcXAsbnyuUsn041LsBwf55b3fRnVbTMfBG/yE
	CbDT58WdA0SKxnkOFSoR8u6zPG3ILUXLxXTM=
Received: from molech (dsl-241-125-225.telkomadsl.co.za [41.241.125.225])
	by mail.mene.za.net (Postfix) with ESMTPSA id 85B167E2EE
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 09:42:04 +0200 (SAST)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 20 Aug 2009 09:41:54 +0200
User-Agent: KMail/1.9.10
References: <4A8BDB5B.5000407@labri.fr>
	<d7ead6de0908191137p515fb213s6ae3504e26e5b86c@mail.gmail.com>
	<a5d587fb0908191221q119890fbr7d3bd904d0036411@mail.gmail.com>
In-Reply-To: <a5d587fb0908191221q119890fbr7d3bd904d0036411@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1467335.snYnfZ04IS";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200908200941.55245.michael@gorven.za.net>
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: TPM support status ?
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
X-List-Received-Date: Thu, 20 Aug 2009 07:42:09 -0000

--nextPart1467335.snYnfZ04IS
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Wednesday 19 August 2009 21:21:28 Michal Suchanek wrote:
> Tell me one technical benefit of TPM over coreboot.

Coreboot doesn't provide protected storage of secrets (e.g. harddrive=20
decryption keys).

=2D-=20
http://michael.gorven.za.net
PGP Key ID 1E016BE8
S/MIME Key ID AAF09E0E

--nextPart1467335.snYnfZ04IS
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASoz+QoOxIz1l+OmhAQqtww//TRSYdHFxKMEO7VSYotnJt8DWvXsuqp0J
OgFEoIBIVXTRmgLBqlIn2vTq4EhRERsLK1aPlc9KoX5nN0Ta8Lf9CLZucCBAMQsQ
0JPXF+kp4xmNEKQoOEnH3Icymm/hUE2ZTl0asuH76YSi720KB14d+bshShy4zfnU
/PD09bClRcRR6SfjN2qS9ff1Pz91SD6aNDUH6VHbcd0gZueCsRq9SjJPpm72Bh3W
KQKzjfWYXosvtXkMyH56HELwor3msd2ccIV5zK55+JHawgJxe7/Sh7AU3mZawj3P
6Y/WhUKUnEsDe09TyeLQWB1wFYg1E/vgJSquaBPeqbenZ9jNeSG9plIj3UgjRb32
VJH71V/VYpCcltQ8ZyD8M58+2l4MAmQg0DY1SzduaoRSeFJncEGQ12+yCpnzswNr
5MCf5fhu+C+djazq2GrlPQjF+C3ZfKv1E0sJNMOTco6I8j/DxuwiE5lowQErUGp1
Q3NldpFUmh9kEVNLARfK9uRvBYojko3gxwU0w9x17O8st0gBPxGs9jRQCBTbW86D
6/oDMFqtn+LW1DJolWVqyFzcjC8pEjVRszn4FpBRgDr7arzbfLPVs+5y4TGNuFJ5
IMhEPu/uvwXCoMNRmtyg0bnKZpxjZwBQDc69cxkG14GoM6ucIvSHxVTfpDN8EIuC
fekBeeXm64M=
=7j8N
-----END PGP SIGNATURE-----

--nextPart1467335.snYnfZ04IS--


