Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yh1J8-0008WQ-HB
	for mharc-grub-devel@gnu.org; Sat, 11 Apr 2015 15:43:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36446)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1Yh1J6-0008WJ-RI
	for grub-devel@gnu.org; Sat, 11 Apr 2015 15:43:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1Yh1J3-0004Zh-Jq
	for grub-devel@gnu.org; Sat, 11 Apr 2015 15:43:08 -0400
Received: from mail.gw90.de ([2a01:4f8:100:7463::3]:51427)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1Yh1J3-0004Zd-DP
	for grub-devel@gnu.org; Sat, 11 Apr 2015 15:43:05 -0400
Received: from [37.120.72.79] (helo=mattotaupa)
	by mail.gw90.de with esmtpsa (TLS1.2:RSA_AES_128_CBC_SHA1:128)
	(Exim 4.80) (envelope-from <paulepanter@users.sourceforge.net>)
	id 1Yh1J3-0003Yl-9n
	for grub-devel@gnu.org; Sat, 11 Apr 2015 19:43:06 +0000
Message-ID: <1428781357.2723.7.camel@users.sourceforge.net>
Subject: [PATCH] docs/grub.texi: Fix spelling of cbfstool
From: Paul Menzel <paulepanter@users.sourceforge.net>
To: grub-devel@gnu.org
Date: Sat, 11 Apr 2015 21:42:37 +0200
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature"; 
	boundary="=-uhklqbyW7RV4XJ3DuJjN"
X-Mailer: Evolution 3.12.10-1 
Mime-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a01:4f8:100:7463::3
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
X-List-Received-Date: Sat, 11 Apr 2015 19:43:09 -0000


--=-uhklqbyW7RV4XJ3DuJjN
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Date: Sat, 11 Apr 2015 21:40:50 +0200

---
 docs/grub.texi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 46b9e7f..4af22af 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -5848,7 +5848,7 @@ Following variables must be defined:
=20
 @multitable  @columnfractions .30 .65
 @item GRUB_PAYLOADS_DIR @tab directory containing the required kernels
-@item GRUB_CBFSTOOL @tab cbfstoll from Coreboot package (for coreboot plat=
form only)
+@item GRUB_CBFSTOOL @tab cbfstool from Coreboot package (for coreboot plat=
form only)
 @item GRUB_COREBOOT_ROM @tab empty Coreboot ROM
 @item GRUB_QEMU_OPTS @tab additional options to be supplied to QEMU
 @end multitable
--=20
2.1.4

--=-uhklqbyW7RV4XJ3DuJjN
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iEYEABECAAYFAlUpeUUACgkQPX1aK2wOHVjOcwCeL7X2Ure0ZeT2zvp6ocQ9vhnC
444AnioGiTpKn6RQol6zMNLYVXaTz/l/
=R6qY
-----END PGP SIGNATURE-----

--=-uhklqbyW7RV4XJ3DuJjN--


