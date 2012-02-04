Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rtnfg-0006j1-7l
	for mharc-grub-devel@gnu.org; Sat, 04 Feb 2012 17:01:24 -0500
Received: from eggs.gnu.org ([140.186.70.92]:56050)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1Rtnfe-0006hJ-3v
	for grub-devel@gnu.org; Sat, 04 Feb 2012 17:01:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1Rtnfc-0000nc-NL
	for grub-devel@gnu.org; Sat, 04 Feb 2012 17:01:21 -0500
Received: from spam1.wiktel.com ([69.89.207.151]:53842)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1Rtnfc-0000nS-I2
	for grub-devel@gnu.org; Sat, 04 Feb 2012 17:01:20 -0500
Received: from [172.16.0.253] (thief-pool2-121-14.mncable.net [24.225.121.14])
	(authenticated bits=0)
	by spam1.wiktel.com (8.13.5.20060308/8.13.5/Debian-3ubuntu1.1) with
	ESMTP id q14M1IuQ008714
	for <grub-devel@gnu.org>; Sat, 4 Feb 2012 16:01:18 -0600
Subject: [PATCH] diskfilter: Treat an unrecognized RAID level as an error
From: Richard Laager <rlaager@wiktel.com>
To: grub-devel@gnu.org
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-996rOZP8fgaxruM/hsfv"
Date: Sat, 04 Feb 2012 16:01:17 -0600
Message-ID: <1328392877.5007.38.camel@watermelon.coderich.net>
Mime-Version: 1.0
X-Mailer: Evolution 2.32.2 
X-bounce-key: wiktel.com-1; rlaager@wiktel.com; 1328392878;
	GX73CBgzVzKQifq6H19i7x4H8b8; 
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 69.89.207.151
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
X-List-Received-Date: Sat, 04 Feb 2012 22:01:23 -0000


--=-996rOZP8fgaxruM/hsfv
Content-Type: multipart/mixed; boundary="=-WvlJ7xrksrDJb74NcLWh"


--=-WvlJ7xrksrDJb74NcLWh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

disk/diskfilter.c: In function 'grub_diskfilter_make_raid':
disk/diskfilter.c:847:21: error: 'totsize' may be used uninitialized in
this function [-Werror=3Duninitialized]

Perhaps my patch should use assert() instead of return NULL?

--=20
Richard

--=-WvlJ7xrksrDJb74NcLWh
Content-Description: 
Content-Disposition: inline; filename="diskfilter-case-default.diff"
Content-Type: text/x-patch; name="diskfilter-case-default.diff"; charset="UTF-8"
Content-Transfer-Encoding: base64

ZGlza2ZpbHRlcjogVHJlYXQgYW4gdW5yZWNvZ25pemVkIFJBSUQgbGV2ZWwgYXMgYW4gZXJyb3IN
Cg0KZGlzay9kaXNrZmlsdGVyLmM6IEluIGZ1bmN0aW9uICdncnViX2Rpc2tmaWx0ZXJfbWFrZV9y
YWlkJzoNCmRpc2svZGlza2ZpbHRlci5jOjg0NzoyMTogZXJyb3I6ICd0b3RzaXplJyBtYXkgYmUg
dXNlZCB1bmluaXRpYWxpemVkIGluIHRoaXMgZnVuY3Rpb24gWy1XZXJyb3I9dW5pbml0aWFsaXpl
ZF0NCg0KUGVyaGFwcyB0aGlzIHNob3VsZCBiZSBhbiBhc3NlcnQoKSBpbnN0ZWFkIG9mIHJldHVy
biBOVUxMPw0KDQo9PT0gbW9kaWZpZWQgZmlsZSAnZ3J1Yi1jb3JlL2Rpc2svZGlza2ZpbHRlci5j
Jw0KSW5kZXg6IGdydWIvZ3J1Yi1jb3JlL2Rpc2svZGlza2ZpbHRlci5jDQo9PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09DQot
LS0gZ3J1Yi5vcmlnL2dydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYwkyMDEyLTAyLTA0IDE1OjQy
OjA1LjUxMTkxNjAwMCAtMDYwMA0KKysrIGdydWIvZ3J1Yi1jb3JlL2Rpc2svZGlza2ZpbHRlci5j
CTIwMTItMDItMDQgMTU6NTA6MTcuMDU5MjcwMDAwIC0wNjAwDQpAQCAtODM3LDYgKzgzNyw5IEBA
IGdydWJfZGlza2ZpbHRlcl9tYWtlX3JhaWQgKGdydWJfc2l6ZV90IHUNCiAgICAgY2FzZSA2Og0K
ICAgICAgIHRvdHNpemUgPSAobm1lbWIgLSBsZXZlbCAvIDMpICogZGlza19zaXplOw0KICAgICAg
IGJyZWFrOw0KKw0KKyAgICBkZWZhdWx0Og0KKyAgICAgIHJldHVybiBOVUxMOw0KICAgICB9DQog
DQogICBhcnJheSA9IGdydWJfZGlza2ZpbHRlcl9nZXRfdmdfYnlfdXVpZCAodXVpZGxlbiwgdXVp
ZCk7DQo=


--=-WvlJ7xrksrDJb74NcLWh--

--=-996rOZP8fgaxruM/hsfv
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)

iEYEABECAAYFAk8tqqgACgkQbfU6uV4fG87sNgCggQw4j/+6upH3Pg7PHk8DTFMQ
//gAn1E2KMzoFSHMjcjyTEK6C1MYPm4W
=DrKT
-----END PGP SIGNATURE-----

--=-996rOZP8fgaxruM/hsfv--


