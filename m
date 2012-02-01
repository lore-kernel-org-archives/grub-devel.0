Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RsTwr-0000b0-53
	for mharc-grub-devel@gnu.org; Wed, 01 Feb 2012 01:45:41 -0500
Received: from eggs.gnu.org ([140.186.70.92]:36121)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1RsTwj-0000Xm-6h
	for grub-devel@gnu.org; Wed, 01 Feb 2012 01:45:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1RsTwb-0007xE-C4
	for grub-devel@gnu.org; Wed, 01 Feb 2012 01:45:32 -0500
Received: from spam1.wiktel.com ([69.89.207.151]:32956)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1RsTwb-0007wR-4D
	for grub-devel@gnu.org; Wed, 01 Feb 2012 01:45:25 -0500
Received: from [172.16.0.253] (thief-pool2-121-14.mncable.net [24.225.121.14])
	(authenticated bits=0)
	by spam1.wiktel.com (8.13.5.20060308/8.13.5/Debian-3ubuntu1.1) with
	ESMTP id q116jMf4017347
	for <grub-devel@gnu.org>; Wed, 1 Feb 2012 00:45:22 -0600
Subject: [PATCH] Fix format-security compile warnings/errors
From: Richard Laager <rlaager@wiktel.com>
To: grub-devel@gnu.org
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-Og/+WrK2aTq63gD3lYc0"
Date: Wed, 01 Feb 2012 00:45:21 -0600
Message-ID: <1328078721.2878.291.camel@watermelon.coderich.net>
Mime-Version: 1.0
X-Mailer: Evolution 2.32.2 
X-bounce-key: wiktel.com-1; rlaager@wiktel.com; 1328078722;
	HiVKEeTCgxR68nXLtxV2Bmae6+g; 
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
X-List-Received-Date: Wed, 01 Feb 2012 06:45:38 -0000


--=-Og/+WrK2aTq63gD3lYc0
Content-Type: multipart/mixed; boundary="=-6mMWXT4PoiBCJzGjl2mI"


--=-6mMWXT4PoiBCJzGjl2mI
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

The attached trivial patch fixes a couple of format-security
warnings/errors (if -Werror=3Dformat-security is set, as is becoming more
popular on distros).

--=20
Richard

--=-6mMWXT4PoiBCJzGjl2mI
Content-Disposition: attachment; filename="compile-warnings.patch"
Content-Transfer-Encoding: base64
Content-Type: text/x-patch; name="compile-warnings.patch"; charset="UTF-8"

SW5kZXg6IGdydWIvdXRpbC9ncnViLW1raW1hZ2UuYw0KPT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQ0KLS0tIGdydWIub3Jp
Zy91dGlsL2dydWItbWtpbWFnZS5jCTIwMTItMDEtMzEgMDA6MzE6MzEuNDA5MjE1OTE5IC0wNjAw
DQorKysgZ3J1Yi91dGlsL2dydWItbWtpbWFnZS5jCTIwMTItMDEtMzEgMDA6MzE6NDIuMDYwMDQ3
MDAwIC0wNjAwDQpAQCAtMTgyMSw3ICsxODIxLDcgQEANCiANCiAgIGlmICghaW1hZ2VfdGFyZ2V0
KQ0KICAgICB7DQotICAgICAgcHJpbnRmIChfKCJUYXJnZXQgZm9ybWF0IG5vdCBzcGVjaWZpZWQg
KHVzZSB0aGUgLU8gb3B0aW9uKS5cbiIpKTsNCisgICAgICBwcmludGYgKCIlcyIsIF8oIlRhcmdl
dCBmb3JtYXQgbm90IHNwZWNpZmllZCAodXNlIHRoZSAtTyBvcHRpb24pLlxuIikpOw0KICAgICAg
IHVzYWdlICgxKTsNCiAgICAgfQ0KIA0KSW5kZXg6IGdydWIvdXRpbC9ncnViLW1rcmVscGF0aC5j
DQo9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09DQotLS0gZ3J1Yi5vcmlnL3V0aWwvZ3J1Yi1ta3JlbHBhdGguYwkyMDEyLTAx
LTMxIDAwOjMxOjM0LjQ5MzIwOTkyNyAtMDYwMA0KKysrIGdydWIvdXRpbC9ncnViLW1rcmVscGF0
aC5jCTIwMTItMDEtMzEgMDA6MzE6NDkuMjc2ODU4MDAwIC0wNjAwDQpAQCAtODksNyArODksNyBA
QA0KIA0KICAgaWYgKG9wdGluZCA+PSBhcmdjKQ0KICAgICB7DQotICAgICAgZnByaW50ZiAoc3Rk
ZXJyLCBfKCJObyBwYXRoIGlzIHNwZWNpZmllZC5cbiIpKTsNCisgICAgICBmcHJpbnRmIChzdGRl
cnIsICIlcyIsIF8oIk5vIHBhdGggaXMgc3BlY2lmaWVkLlxuIikpOw0KICAgICAgIHVzYWdlICgx
KTsNCiAgICAgfQ0KIA0KSW5kZXg6IGdydWIvdXRpbC9ncnViLXByb2JlLmMNCj09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0N
Ci0tLSBncnViLm9yaWcvdXRpbC9ncnViLXByb2JlLmMJMjAxMi0wMS0zMSAwMDozMjowNi4zMjkx
NjY1NjcgLTA2MDANCisrKyBncnViL3V0aWwvZ3J1Yi1wcm9iZS5jCTIwMTItMDEtMzEgMDA6MzI6
MTIuNjI3NzA1MDAwIC0wNjAwDQpAQCAtNzQ2LDcgKzc0Niw3IEBADQogICAvKiBPYnRhaW4gQVJH
VU1FTlQuICAqLw0KICAgaWYgKG9wdGluZCA+PSBhcmdjKQ0KICAgICB7DQotICAgICAgZnByaW50
ZiAoc3RkZXJyLCBfKCJObyBwYXRoIG9yIGRldmljZSBpcyBzcGVjaWZpZWQuXG4iKSk7DQorICAg
ICAgZnByaW50ZiAoc3RkZXJyLCAiJXMiLCBfKCJObyBwYXRoIG9yIGRldmljZSBpcyBzcGVjaWZp
ZWQuXG4iKSk7DQogICAgICAgdXNhZ2UgKDEpOw0KICAgICB9DQogDQo=


--=-6mMWXT4PoiBCJzGjl2mI--

--=-Og/+WrK2aTq63gD3lYc0
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)

iEYEABECAAYFAk8o33sACgkQbfU6uV4fG85dFACfb2gixrVSx+wNX1IZR2d4Didc
PygAoKv4VGh7MpQxeOOLfcMEdY6awb1Q
=zmOd
-----END PGP SIGNATURE-----

--=-Og/+WrK2aTq63gD3lYc0--


