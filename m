Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RtmWt-0006s3-B7
	for mharc-grub-devel@gnu.org; Sat, 04 Feb 2012 15:48:15 -0500
Received: from eggs.gnu.org ([140.186.70.92]:58028)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1RtmWq-0006qH-Ff
	for grub-devel@gnu.org; Sat, 04 Feb 2012 15:48:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1RtmWp-00047k-DC
	for grub-devel@gnu.org; Sat, 04 Feb 2012 15:48:12 -0500
Received: from spam1.wiktel.com ([69.89.207.151]:56146)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1RtmWp-00047T-4x
	for grub-devel@gnu.org; Sat, 04 Feb 2012 15:48:11 -0500
Received: from [172.16.0.253] (thief-pool2-121-14.mncable.net [24.225.121.14])
	(authenticated bits=0)
	by spam1.wiktel.com (8.13.5.20060308/8.13.5/Debian-3ubuntu1.1) with
	ESMTP id q14Km5fP026126; Sat, 4 Feb 2012 14:48:06 -0600
Subject: Re: [PATCH] Fix format-security compile warnings/errors
From: Richard Laager <rlaager@wiktel.com>
To: Vladimir =?UTF-8?Q?=27=CF=86-coder/phcoder=27?= Serbinenko
	<phcoder@gmail.com>
In-Reply-To: <4F2BB1DF.8030301@gmail.com>
References: <1328078721.2878.291.camel@watermelon.coderich.net>
	<4F2BB1DF.8030301@gmail.com>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-7O4dRJAglwMAd1dfxiab"
Date: Sat, 04 Feb 2012 14:48:05 -0600
Message-ID: <1328388485.5007.20.camel@watermelon.coderich.net>
Mime-Version: 1.0
X-Mailer: Evolution 2.32.2 
X-bounce-key: wiktel.com-1; rlaager@wiktel.com; 1328388486;
	Wa7Dv4jfCC3HtzBNbT7SoaU0bcw; 
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 69.89.207.151
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Sat, 04 Feb 2012 20:48:13 -0000


--=-7O4dRJAglwMAd1dfxiab
Content-Type: multipart/mixed; boundary="=-VunNh/sLAR/tIauCCLod"


--=-VunNh/sLAR/tIauCCLod
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

You introduced another one of these in revision 3830. Patch attached.

--=20
Richard

--=-VunNh/sLAR/tIauCCLod
Content-Disposition: attachment; filename="xnu-compile-warning.patch"
Content-Type: text/x-patch; name="xnu-compile-warning.patch"; charset="UTF-8"
Content-Transfer-Encoding: base64

SW5kZXg6IGdydWIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L3hudS5jDQo9PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09DQotLS0g
Z3J1Yi5vcmlnL2dydWItY29yZS9sb2FkZXIvaTM4Ni94bnUuYwkyMDEyLTAyLTA0IDE0OjQ0OjA0
LjAyMjkxODAwOCAtMDYwMA0KKysrIGdydWIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L3hudS5jCTIw
MTItMDItMDQgMTQ6NDQ6MzYuNzI2MjY3MDAwIC0wNjAwDQpAQCAtMTAwMyw3ICsxMDAzLDcgQEAg
Z3J1Yl94bnVfYm9vdCAodm9pZCkNCiANCiAgIGlmIChkZWJ1ZyAmJiAoZ3J1Yl9zdHJ3b3JkIChk
ZWJ1ZywgImFsbCIpIHx8IGdydWJfc3Ryd29yZCAoZGVidWcsICJ4bnUiKSkpDQogICAgIHsNCi0g
ICAgICBncnViX3ByaW50ZiAoXygiUHJlc3MgYW55IGtleSB0byBsYXVuY2ggeG51XG4iKSk7DQor
ICAgICAgZ3J1Yl9wcmludGYgKCIlcyIsIF8oIlByZXNzIGFueSBrZXkgdG8gbGF1bmNoIHhudVxu
IikpOw0KICAgICAgIGdydWJfZ2V0a2V5ICgpOw0KICAgICB9DQogDQo=


--=-VunNh/sLAR/tIauCCLod--

--=-7O4dRJAglwMAd1dfxiab
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)

iEYEABECAAYFAk8tmYAACgkQbfU6uV4fG85KmgCfe73tLHm6GUNOzIx3rwlbEuU8
Rl8AniqJ7DMInOFY2qc+2ErM5BDJDwVf
=9CMT
-----END PGP SIGNATURE-----

--=-7O4dRJAglwMAd1dfxiab--


