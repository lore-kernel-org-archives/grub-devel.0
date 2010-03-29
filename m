Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NwKQg-00038h-SH
	for mharc-grub-devel@gnu.org; Mon, 29 Mar 2010 15:15:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NwKMb-0001t4-M3
	for grub-devel@gnu.org; Mon, 29 Mar 2010 15:11:05 -0400
Received: from [140.186.70.92] (port=57755 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NwKMa-0001rY-FO
	for grub-devel@gnu.org; Mon, 29 Mar 2010 15:11:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NwKMZ-0006Zd-IK
	for grub-devel@gnu.org; Mon, 29 Mar 2010 15:11:04 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:49299)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>)
	id 1NwKMZ-0006ZM-9a; Mon, 29 Mar 2010 15:11:03 -0400
Received: by bwz19 with SMTP id 19so1832796bwz.26
	for <multiple recipients>; Mon, 29 Mar 2010 12:11:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:x-enigmail-version
	:content-type; bh=Hswlq1eVIf8k0xKdQa4FtdLnkXpnYTZftveEnJjWca0=;
	b=I32sMA9l/Ui3nwrUYkJrlpmOXbGVn3NDP8lFYa6wLJMHAopphXlf3SUR1x+yRFRiEe
	FJPqi4f2sQGu7/xJSpDrWZaojakPullxDcyHW1NtP9Y1+yHQNOBlENxQmd3DRivzhATP
	lSLiE62HrDkJr9+7e0TGe4chQxfejAIi+EEnY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:x-enigmail-version:content-type;
	b=Ku7v6cDNW7ng7gA1hV3+FHAfb2tn4wlKSZ/obZfivhHC5IcOcdLY0dolb8ICu4I3/H
	si9FF9kretHCyhN9ehCp3MPoTbWJsKpzGJNzHW3Rj4aNproyECT+e7yl+Qm040I1uTow
	Gg0nUaluCurwS/6S/XJ9YnK3SfUt+0pMTrstk=
Received: by 10.204.130.211 with SMTP id u19mr7688441bks.41.1269889861111;
	Mon, 29 Mar 2010 12:11:01 -0700 (PDT)
Received: from debian.bg45.phnet (gprs57.swisscom-mobile.ch [193.247.250.57])
	by mx.google.com with ESMTPS id 14sm2317650bwz.14.2010.03.29.12.10.58
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 29 Mar 2010 12:11:00 -0700 (PDT)
Message-ID: <4BB0FB37.2060906@gmail.com>
Date: Mon, 29 Mar 2010 21:10:47 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF1F095FFF5F8767CD3288023"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: gnu-prog-discuss@gnu.org
Subject: GRUB and Google Summer of Code
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 29 Mar 2010 19:11:05 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF1F095FFF5F8767CD3288023
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. As every year GNU participates as umbrella organisation at
Google Summer of Code. So if you willing to be a student or a mentor
feel free to discuss the ideas here. Just few ideas to start with:
-USB. It needs a lot of fixing and EHCI port.
-AHCI. Really needed
-Some other hardware which may contain something bootable. We will
probably have a network subsystem contributed by IBM before Summer so
making more cards to work would be a good project
-Multiboot mission. Port widespread payloads to multiboot (FreeBSD,
Linux, ...)
-New port. The best idea now is probably ARM. More info follow in
separate e-mail
-Better video cards support
-Native windows and ReactOS loading (not chainloading)
-Parted integration
-Booting time reductions by various means like using multicore and
parallely loading and decompressing
Have a look at https://savannah.gnu.org/task/?group=3Dgrub
This list is only an entry point into discussion. Feel free to propose.
Also some of items may be too small for a SoC. They can be bundled togeth=
er

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigF1F095FFF5F8767CD3288023
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkuw+z0ACgkQNak7dOguQglnuQD9Gu+o9tYG90F8/BMT24Kl/4uN
G38sGjUxHKRuy5rCKLsBAL3StE6x7wp4qsEduZoovT8uJZ+XGQSApdiS3dTmfv6r
=TRBS
-----END PGP SIGNATURE-----

--------------enigF1F095FFF5F8767CD3288023--


