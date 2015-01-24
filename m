Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YF3el-0000Tp-NC
	for mharc-grub-devel@gnu.org; Sat, 24 Jan 2015 11:33:55 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49168)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YF3ei-0000Pm-46
	for grub-devel@gnu.org; Sat, 24 Jan 2015 11:33:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YF3ee-0000CU-4s
	for grub-devel@gnu.org; Sat, 24 Jan 2015 11:33:52 -0500
Received: from mail-we0-x232.google.com ([2a00:1450:400c:c03::232]:36861)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YF3ed-0000CF-U7
	for grub-devel@gnu.org; Sat, 24 Jan 2015 11:33:48 -0500
Received: by mail-we0-f178.google.com with SMTP id k48so2488773wev.9
	for <grub-devel@gnu.org>; Sat, 24 Jan 2015 08:33:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type; bh=iRJVfKfvbwxZ+0CxJuTBTvpB0fNNRGZiJ45PQvdtCMQ=;
	b=Ka95+OuklISzZwzdO64YZ+vz2yJm0djFaikYEk+iu5d/QnwrLeFfAd3e6UXRvML/du
	gdHKj85vaY3ME0U4qtb/l8o3lhRJffv+DgERrmSPtbF4rcjpLQ2SjU+lAoAkoMvkVh9U
	s2Qwyldk4/LXqSUjiDnIBQKwwqEjSohiTTgrUinM6uDnOjL+g1j4h4PyGOXDj4QCyZ/U
	nd7sF5GTl6MscmWtFIIvh76rTVLmGGI4YEEXGcwVYIdgLUM02F1AVeAwsbhfVWm4dXqi
	IQtWhXdGTCnlNsIWd97nEN5e3TRAGixgNLtoO3UlIgnm0IjgIfVJXXmKWPNFuv/T5zGm
	uTCg==
X-Received: by 10.180.82.10 with SMTP id e10mr5437861wiy.18.1422117226359;
	Sat, 24 Jan 2015 08:33:46 -0800 (PST)
Received: from [192.168.42.143] (14-228.197-178.cust.bluewin.ch.
	[178.197.228.14]) by mx.google.com with ESMTPSA id
	er13sm6341946wjc.11.2015.01.24.08.33.45 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 24 Jan 2015 08:33:45 -0800 (PST)
Message-ID: <54C3C968.4040808@gmail.com>
Date: Sat, 24 Jan 2015 17:33:44 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.3.0
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: ChangeLog is generated from gitlog now.
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="SI2Rgox64JsmfImpO3p8XAwx8eXaWKr42"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::232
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
X-List-Received-Date: Sat, 24 Jan 2015 16:33:52 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--SI2Rgox64JsmfImpO3p8XAwx8eXaWKr42
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

It's generated only on creation of dist archive.
This also has implications to the git commit message format used.
Now git commit message follows standard git commit writing rules rather
than one-off rules which resulted from CSV->SVN->BZR->Git transitions.


--SI2Rgox64JsmfImpO3p8XAwx8eXaWKr42
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlTDyWgACgkQmBXlbbo5nOulsgEAijzH//0Dro2sPHE7tXcVrvnc
PdCxcXcpeyIwvDb2K9kA/1uEPM7OT894ltTx1gl31h9v7pAUnwr8P/zIX6105XAU
=6eYf
-----END PGP SIGNATURE-----

--SI2Rgox64JsmfImpO3p8XAwx8eXaWKr42--

