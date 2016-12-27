Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cLtYf-0001Fa-IS
	for mharc-grub-devel@gnu.org; Tue, 27 Dec 2016 10:20:57 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35054)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1cLtYa-0001FE-Bu
	for grub-devel@gnu.org; Tue, 27 Dec 2016 10:20:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1cLtYW-0000wl-Vo
	for grub-devel@gnu.org; Tue, 27 Dec 2016 10:20:52 -0500
Received: from mail.gw90.de ([2a01:4f8:100:7463::3]:43012)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <paulepanter@users.sourceforge.net>)
	id 1cLtYW-0000wb-Q7
	for grub-devel@gnu.org; Tue, 27 Dec 2016 10:20:48 -0500
Received: from ipservice-092-214-153-236.092.214.pools.vodafone-ip.de
	([92.214.153.236] helo=mattotaupa)
	by mail.gw90.de with esmtpsa (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.84_2) (envelope-from <paulepanter@users.sourceforge.net>)
	id 1cLtYT-0005ww-Vt
	for grub-devel@gnu.org; Tue, 27 Dec 2016 15:20:46 +0000
Message-ID: <1482852038.3916.198.camel@users.sourceforge.net>
Subject: [PATCH] INSTALL: Remove spaces from blank line
From: Paul Menzel <paulepanter@users.sourceforge.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Tue, 27 Dec 2016 16:20:38 +0100
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature"; 
	boundary="=-o6Mwvn74cfkALVeLCE5v"
X-Mailer: Evolution 3.22.3-1 
Mime-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:4f8:100:7463::3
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
X-List-Received-Date: Tue, 27 Dec 2016 15:20:54 -0000


--=-o6Mwvn74cfkALVeLCE5v
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Date: Tue, 27 Dec 2016 16:15:34 +0100

---
=C2=A0INSTALL | 2 +-
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/INSTALL b/INSTALL
index e5b081105..0c8ef51ec 100644
--- a/INSTALL
+++ b/INSTALL
@@ -101,7 +101,7 @@ The simplest way to compile this package is:
=C2=A0
=C2=A0=C2=A0=C2=A02. Skip this and following step if you use release tarbal=
l and proceed to
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0step 4. If you want translations type `=
./linguas.sh'.
-=C2=A0=C2=A0
+
=C2=A0=C2=A0=C2=A03. Type `./autogen.sh'.
=C2=A0
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0* autogen.sh uses python. By default in=
vocation is "python" but can be
--=C2=A0
2.11.0
--=-o6Mwvn74cfkALVeLCE5v
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQQ8+w9d414FAVARIpk9fVorbA4dWAUCWGKGxwAKCRA9fVorbA4d
WI5jAJ0bbUKiTwknmxV5gE9vS0/PhyIMmgCfRk7D/38+5vZCWR64y9DRtCq/lzc=
=eZZn
-----END PGP SIGNATURE-----

--=-o6Mwvn74cfkALVeLCE5v--


