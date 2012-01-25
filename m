Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RpvUF-0001Jx-Oz
	for mharc-grub-devel@gnu.org; Wed, 25 Jan 2012 00:33:35 -0500
Received: from eggs.gnu.org ([140.186.70.92]:39465)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1RpvUC-0001Gb-BX
	for grub-devel@gnu.org; Wed, 25 Jan 2012 00:33:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1RpvUB-0006Cq-8W
	for grub-devel@gnu.org; Wed, 25 Jan 2012 00:33:32 -0500
Received: from spam1.wiktel.com ([69.89.207.151]:37245)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1RpvUB-0006Cj-2u
	for grub-devel@gnu.org; Wed, 25 Jan 2012 00:33:31 -0500
Received: from [172.16.0.253] (thief-pool2-121-14.mncable.net [24.225.121.14])
	(authenticated bits=0)
	by spam1.wiktel.com (8.13.5.20060308/8.13.5/Debian-3ubuntu1.1) with
	ESMTP id q0P5XS64000741
	for <grub-devel@gnu.org>; Tue, 24 Jan 2012 23:33:28 -0600
Subject: [PATCH] Spaces in ZFS Pool Names
From: Richard Laager <rlaager@wiktel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-CF41bbBhlC2OrgHJVkn1"
Date: Tue, 24 Jan 2012 23:33:28 -0600
Message-ID: <1327469608.3844.10.camel@watermelon.coderich.net>
Mime-Version: 1.0
X-Mailer: Evolution 2.32.2 
X-bounce-key: wiktel.com-1; rlaager@wiktel.com; 1327469608;
	sAaju61jMXo0os4SmE0/KxNecXo; 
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
X-List-Received-Date: Wed, 25 Jan 2012 05:33:33 -0000


--=-CF41bbBhlC2OrgHJVkn1
Content-Type: multipart/mixed; boundary="=-jZm63zWf6tu4GGXR7LaB"


--=-jZm63zWf6tu4GGXR7LaB
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

ZFS pool names can contain spaces.

--=20
Richard

--=-jZm63zWf6tu4GGXR7LaB
Content-Disposition: attachment; filename="grub-zfs-poolname-spaces.patch"
Content-Type: text/x-patch; name="grub-zfs-poolname-spaces.patch"; charset="UTF-8"
Content-Transfer-Encoding: base64

PT09IG1vZGlmaWVkIGZpbGUgJ3V0aWwvZ2V0cm9vdC5jJw0KLS0tIHV0aWwvZ2V0cm9vdC5jCTIw
MTEtMTItMjMgMTg6MjU6MjQgKzAwMDANCisrKyB1dGlsL2dldHJvb3QuYwkyMDEyLTAxLTI1IDA1
OjI4OjUyICswMDAwDQpAQCAtMzU3LDcgKzM1Nyw3IEBADQogICAgIGNoYXIgY2tzdW1bMjU3XSwg
bm90ZXNbMjU3XTsNCiAgICAgdW5zaWduZWQgaW50IGR1bW15Ow0KIA0KLSAgICBjbWQgPSB4YXNw
cmludGYgKCJ6cG9vbCBzdGF0dXMgJXMiLCBwb29sbmFtZSk7DQorICAgIGNtZCA9IHhhc3ByaW50
ZiAoInpwb29sIHN0YXR1cyBcIiVzXCIiLCBwb29sbmFtZSk7DQogICAgIGZwID0gcG9wZW4gKGNt
ZCwgInIiKTsNCiAgICAgZnJlZSAoY21kKTsNCiANCkBAIC0zODIsNyArMzgyLDEwIEBADQogCQlz
dCsrOw0KIAkgICAgICBicmVhazsNCiAJICAgIGNhc2UgMToNCi0JICAgICAgaWYgKCFzdHJjbXAg
KG5hbWUsIHBvb2xuYW1lKSkNCisJICAgICAgLyogVXNlIHN0cm5jbXAoKSBiZWNhdXNlIHBvb2xu
YW1lIGNhbiB0ZWNobmljYWxseSBoYXZlIHRyYWlsaW5nDQorCSAgICAgICAqIHNwYWNlcywgd2hp
Y2ggdGhlIHNzY2FuZigpIGFib3ZlIHdpbGwgbm90IGNhdGNoLiAgU2luY2Ugd2UndmUNCisJICAg
ICAgICogYXNrZWQgYWJvdXQgdGhpcyBwb29sIHNwZWNpZmljYWxseSwgdGhpcyBzaG91bGQgYmUg
c2FmZS4gKi8NCisJICAgICAgaWYgKCFzdHJuY21wIChuYW1lLCBwb29sbmFtZSwgc3RybGVuKG5h
bWUpKSkNCiAJCXN0Kys7DQogCSAgICAgIGJyZWFrOw0KIAkgICAgY2FzZSAyOg0KDQo=


--=-jZm63zWf6tu4GGXR7LaB--

--=-CF41bbBhlC2OrgHJVkn1
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)

iEYEABECAAYFAk8flBwACgkQbfU6uV4fG84R7wCeMmyuXNcDUEHe3FAuCjiT78Fb
0uAAoM7z+zlaSpaQutuLvBhidrznYxq5
=x//y
-----END PGP SIGNATURE-----

--=-CF41bbBhlC2OrgHJVkn1--


